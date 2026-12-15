# Documentation Technique — SOC Wave Player & Mini-Console ULX3S

> **Cible matérielle** : Carte **ULX3S (Lattice ECP5 LFE5U-85F, 25 MHz)** + Écran OLED **SSD1351 128×128 SPI** + **Carte SD FAT32** + **Sortie Audio Stéréo Jack (DAC 4 bits L/R)** + **6 boutons** + **8 LEDs**.  
> **Processeur** : **Ice-V (RISC-V RV32I)** avec **64 Ko de RAM** (`ram[16384]` × 32 bits).

---

## 1. Vue d'ensemble de l'architecture (Co-design HW / SW)

```mermaid
flowchart LR
    subgraph FPGA["FPGA Lattice ECP5-85F — final.si (25 MHz)"]
        CPU["CPU RISC-V RV32I<br/>(ice-v + 64 Ko RAM)"]
        BUS["Bus MMIO<br/>(0x10000..0x1FFFF)"]
        CPU <--> BUS

        FB["Framebuffer BRAM 16 Ko<br/>RGB332 + Pipeline GFX_FX<br/>(Shake, Filtres, Inv, Lum)"]
        OLED["Driver SPI<br/>OLED SSD1351"]
        BUS --> FB --> OLED

        ABUF["Double-Buffer Audio<br/>2×512 o + Pitch + Écho 64ms"]
        SYNTH["Synthétiseur HW<br/>(NCO, LFSR Noise, Fade, Pan)"]
        DACL["DAC Audio L<br/>(4b / PWM / ΔΣ)"]
        DACR["DAC Audio R<br/>(4b / PWM / ΔΣ)"]
        BUS --> ABUF
        BUS --> SYNTH
        ABUF --> DACL
        ABUF --> DACR
        SYNTH --> DACL
        SYNTH --> DACR

        DEB["Anti-rebond HW<br/>(10,5 ms × 7 btns)"]
        RNG["LFSR 32-bit HW<br/>(*HWRNG @ 25 MHz)"]
        SD["Pins SPI SDCard"]
        LEDS["8 LEDs"]
        DEB --> BUS
        RNG --> BUS
        BUS <--> SD
        BUS --> LEDS
    end
```

---

## 2. Ce qui a été réalisé — Partie Matérielle (`final.si`)

### 2.1 Plan d'adressage MMIO (Memory-Mapped I/O)

Le CPU adresse par octets ; le bus interne `memio.addr` (`15 bits`) est aligné sur 32 bits (`prev_mem_addr = addr_octet >> 2`). Le bit 14 (`periph_bit`) distingue la RAM des périphériques.

| Adresse octet | Bit `prev_mem_addr` | Accès | Périphérique | Description |
|---|---:|:---:|---|---|
| `0x10004` | bit 0 | W | `LEDS` | Pilotage des 8 LEDs de la carte |
| `0x10008` | bit 1 | W | `OLED` | Commandes SPI directes d'initialisation SSD1351 |
| `0x10010` | bit 2 | W | `OLED_RST` | Reset matériel de l'écran OLED |
| `0x10080` | bit 5 | R/W | `SDCARD` | Broches SPI carte SD (`clk`, `mosi`, `csn`, lecture `miso`) |
| `0x10100` | bit 6 | R | `BUTTONS` | Lecture des 7 boutons (filtrés par `btn_debouncer`) |
| `0x10200` | bit 7 | W | **`SNDGEN`** | **Synthétiseur matériel (`hw_synth`)** — compatible `1/2/3` et mode étendu |
| `0x10400` | bit 8 | W | **`AUDIO_CTL`** | **Contrôle DSP Audio** : mode DAC (4b/PWM/ΔΣ), Écho 64 ms, Pitch |
| `0x10800` | bit 9 | W | **`GFX_FX`** | **Effets vidéo OLED** : filtres couleur, inversion, luminosité, screen-shake |
| `0x11000` | bit 10 | R | **`HWRNG`** | **Générateur aléatoire matériel** (Galois LFSR 32 bits à 25 MHz) |
| `0x14000..0x17FFF` | bit 12 | W | **`DISPLAY`** | **Framebuffer matériel RGB332** (`128×128` octets, 16 Ko BRAM) |
| `0x18000..0x183FF` | bit 13 | R/W | **`AUDIO`** | **Double-buffer streaming audio** (`2×512` octets, lecture = adresse d'écriture active) |

---

### 2.2 Détail des blocs matériels implémentés dans `final.si`

#### A. Framebuffer couleur RGB332 (`$$FEAT_RGB332`)
- Remplace le framebuffer niveaux de gris 6 bits d'origine **sans consommer un octet de BRAM supplémentaire** (`simple_dualport_bram uint8 frame_buffer[16384]`).
- Chaque pixel est encodé en **`RRR_GGG_BB`** (3 bits Rouge, 3 bits Vert, 2 bits Bleu = 256 couleurs).
- À la lecture vers l'écran OLED (`OLED_666`, ordre **B → G → R** piloté par `fb_channel`), le FPGA étend chaque composante sur 6 bits par réplication de bits (`{r, r}`, `{g, g}`, `{b, b, b}`), garantissant un noir parfait (`0`) et un blanc plein éclat (`63`).

#### B. Chaîne Audio DSP : DAC 3 modes (dont Sigma-Delta ΔΣ), Stéréo & Pitch (`$$FEAT_AUDIO_DSP`)
- **Deux DAC indépendants** (`dac_l` → `audio_l`, `dac_r` → `audio_r`) permettant un véritable son **stéréo**.
- **3 modes de conversion commutables en direct** via `*AUDIO_CTL[1:0]` :
  - `0` — **Passthrough 4 bits** : `audio_out = audio_in[4,4]` (qualité Step 5, utile pour comparaison A/B/C en soutenance).
  - `1` — **PWM 8 bits** : comparaison d'un compteur 8 bits à 25 MHz (porteuse **97,6 kHz**, qualité Step 6).
  - `2` — **Modulateur Sigma-Delta (ΔΣ) 1er ordre sur 4 bits** *(par défaut)* : combine les 4 bits de poids fort (`coarse = audio_in[4,4]`) et accumule l'erreur des 4 bits de poids faible (`frac = audio_in[0,4]`) à **25 MHz** :
    ```silice
    uint5 sd_sum = {1b0, sd_err} + {1b0, frac};
    uint4 out_sd = (coarse == 4d15) ? 4d15 : (coarse + {3b0, sd_sum[4,1]});
    sd_err       = sd_sum[0,4];
    ```
    *Avantage DSP* : réduit l'ondulation crête-à-crête d'un facteur 15 par rapport au PWM 1 bit et repousse le bruit de quantification dans les hautes fréquences (MHz), inaudibles et filtrées par le filtre RC de sortie.
- **Écho Stéréo matériel 64 ms** (`*AUDIO_CTL[2]`) : ligne à retard BRAM de 512 échantillons (`echo_buf[512]`) mixée sur le canal droit (`(sample + delayed) >> 1`).
- **Pitch / Vitesse de lecture matériel** (`*AUDIO_CTL[17:4]`) : recharge dynamique du diviseur `audio_period` (défaut `3124` = 8 kHz ; `4166` = 0,75× ; `2499` = 1,25× ; `2082` = 1,50×).

#### C. Synthétiseur matériel programmable (`hw_synth`, `$$FEAT_SYNTH`)
Mappé sur `*SNDGEN` (`0x10200`), 100 % non bloquant pour le CPU :
- **Mode rétro-compatible** (`cmd[31] == 0`) : `*SNDGEN = 1 / 2 / 3` fonctionne toujours sans modification des anciens firmwares.
- **Mode étendu** (`cmd[31] == 1`) :
  - `cmd[15:0]` : demi-période `half_period = 12 500 000 / freq_hz` (ou grain du bruit en mode LFSR).
  - `cmd[23:16]` : durée en unités de **~10,5 ms** (`duration × 2^18` cycles).
  - `cmd[25:24]` : **4 formes d'onde matérielles** :
    - `0` : Onde carrée
    - `1` : Carillon +1 octave automatique à mi-durée
    - `2` : **Bruit blanc LFSR 16 bits** (explosions du Démineur)
    - `3` : Sweep descendant (effet laser / Game Over)
  - `cmd[27:26]` : **Panoramique stéréo** (`0` = Centre, `1` = Oreille gauche, `2` = Oreille droite).
  - `cmd[28]` : **Enveloppe fade-out linéaire matérielle** sur exactement **256 pas** sans aucune division (sous-compteur rechargé à `duration × 1024` cycles car `duration × 262 144 / 256 = duration × 1024`).

#### D. Pipeline d'effets vidéo matériels (`*GFX_FX`, `$$FEAT_GFX_FX`)
Appliqué à la volée entre `frame_buffer` et l'interface SPI OLED (**0 % de temps CPU, 0 octet de BRAM supplémentaire**) :
- `GFX_FX[1:0]` — **4 filtres couleur temps réel** : `0` = RGB332 normal, `1` = Niveaux de gris (luminance matérielle `(R + 2G + B) >> 2`), `2` = Sépia rétro, `3` = GameBoy vert.
- `GFX_FX[2]` — **Inversion couleur** (`~R, ~G, ~B`, flash négatif instantané).
- `GFX_FX[4:3]` — **Atténuation de luminosité** (`>> 0 / 1 / 2 / 3`, soit 100 % / 50 % / 25 % / 12,5 %).
- `GFX_FX[11:5]` et `GFX_FX[18:12]` — **Scroll / Screen-Shake matériel `(dx, dy)`** ajouté directement sur `frame_buffer.addr0 = {x + dx, y + dy}`.

#### E. Générateur aléatoire matériel (`*HWRNG`, `$$FEAT_HW_RNG`)
- **Galois LFSR 32 bits** à longueur maximale ($2^{32}-1$, polynôme `0x80200003`) cadencé à 25 MHz.
- Lu en 1 cycle sur `0x11000` ; le logiciel bascule automatiquement sur un PRNG `xorshift32` si le bloc matériel est désactivé.

#### F. Anti-rebond matériel (`btn_debouncer`, `$$FEAT_HW_DEBOUNCE`)
- Filtre matériel de **10,5 ms** (`uint18` à 25 MHz) appliqué en parallèle sur les 7 entrées physiques `btns` avant lecture par le CPU.

---

## 3. Ce qui a été réalisé — Partie Logicielle (`firmware/`)

Le firmware final est découpé en modules C propres et indépendants, liés uniquement pour la cible `step_final` dans [firmware/Makefile](firmware/Makefile) (les `step0..step7` restent intacts).

| Fichier | Rôle & points logiciels clés |
|---|---|
| [proj_config.h](firmware/proj_config.h) | **Interrupteurs logiciels (`ENABLE_*`)** pour activer/désactiver chaque module ou bloc matériel en 1 ligne |
| [hw_regs.h](firmware/hw_regs.h) | Pilotes inline bas-niveau pour `*AUDIO_CTL`, `*GFX_FX`, `*SNDGEN` (synthé complet) et `*HWRNG` |
| [gfx.h](firmware/gfx.h) / [gfx.c](firmware/gfx.c) | Primitives 2D RGB332 sur `HWFBUFFER` : `gfx_clear`, `gfx_pixel`, `gfx_hline/vline`, `gfx_rect`, `gfx_box`, `gfx_bar`, `gfx_char`, `gfx_text` |
| [input.h](firmware/input.h) / [input.c](firmware/input.c) | Entrées non bloquantes (`rdcycle()` : front montant, relâchement, appui long), gestionnaire auto de screen-shake/flash matériel, état DSP audio, RNG HW + fallback SW |
| [storage.h](firmware/storage.h) / [storage.c](firmware/storage.c) | Montage SD FAT32 **à la demande** (boot instantané même sans carte SD), scan filtré `.raw`, chargement pochettes RGB332 `/<piste>.raw.img` par blocs de 512 o, lecteur de `/config.txt` (`VOL=`, `LOOP=`) |
| [player.h](firmware/player.h) / [player.c](firmware/player.c) | Lecteur audio temps réel (contrainte **64 ms/buffer**) : navigateur défilant + durées, pochette RGB332 ou vinyle généré, **volume logiciel `0..8`**, **VU-mètre 3 couleurs + 8 LEDs**, barre de progression + chrono, pause/reprise, piste préc./suiv., **changement de DAC 4b/PWM/ΔΣ en direct** (appui long `FIRE1`) |
| [game_snake.h](firmware/game_snake.h) / [game_snake.c](firmware/game_snake.c) | **Snake** 16×15 cases (`8×8` px), file circulaire statique (0 `malloc`), anti-demi-tour, vitesse progressive, son stéréo selon position de la pomme, sweep Game Over + screen-shake |
| [game_mines.h](firmware/game_mines.h) / [game_mines.c](firmware/game_mines.c) | **Démineur** 12×11 (16 mines), 1er coup sûr (zone 3×3), **flood-fill BFS itératif** (0 récursion), chiffres colorés 1..8, **chord** sur `FIRE1`, drapeau appui court `FIRE2` / quitter appui long `FIRE2`, **explosion bruit LFSR + screen-shake + flash** |
| [game_dvd.h](firmware/game_dvd.h) / [game_dvd.c](firmware/game_dvd.c) | **DVD Bounce** RGB332 non bloquant, vitesse réglable (`UP`/`DOWN`), pause (`FIRE1`), rebonds stéréo gauche/droite, carillon + shake sur coin |
| [hw_lab.h](firmware/hw_lab.h) / [hw_lab.c](firmware/hw_lab.c) | **Labo Matériel** interactif pour la soutenance : réglage en direct DAC / Écho / Pitch / Filtres OLED / Luminosité / Inversion / Tests Synthé stéréo & Explosion / Lecture live `*HWRNG` |
| [step_final.c](firmware/step_final.c) | Machine à états principale, menu dynamique piloté par `proj_config.h`, écran `Test Systeme` (SD, palette RGB, 6 boutons en direct, chenillard LEDs, sons) |

### Scripts PC compagnons
- [encode_music.sh](encode_music.sh) : convertit un fichier audio en PCM mono 8 bits non signé à 8 kHz :
  ```bash
  ./encode_music.sh chanson.mp3 chanson.raw [volume]
  ```
- [encode_image.py](encode_image.py) : recadre en carré 128×128 et encode en **RGB332 colonne-majeur** (`fb[y + (x << 7)]`) :
  ```bash
  ./encode_image.py pochette.jpg chanson.raw.img
  ```
- Fichier optionnel `/config.txt` à la racine de la carte SD :
  ```text
  VOL=7
  LOOP=0
  ```

---

## 4. Activer / Désactiver rapidement les fonctionnalités

Comme tout n'a pas encore été testé sur la carte, **chaque fonctionnalité matérielle et logicielle est indépendamment désactivable en 1 ligne**.

### 4.1 Interrupteurs matériels (en haut de `final.si`, lignes 8–13)
Mettre `1` (activé) ou `0` (repli sûr vers la version minimale) :

| Flag dans `final.si` | `1` (Actif) | `0` (Repli sûr) |
|---|---|---|
| `$$FEAT_RGB332` | Framebuffer 256 couleurs RGB332 | Niveaux de gris 6 bits d'origine |
| `$$FEAT_AUDIO_DSP` | DAC 4b/PWM/ΔΣ + Écho 64 ms + Pitch | PWM simple Step 6 à 8 kHz fixe |
| `$$FEAT_SYNTH` | Synthé NCO + LFSR Noise + Fade + Pan | Simple bip 3 modes `beep_cnt` |
| `$$FEAT_GFX_FX` | Filtres + Inversion + Lum + Screen-Shake | Sortie directe RGB332 sans FX |
| `$$FEAT_HW_RNG` | LFSR 32 bits matériel (`*HWRNG`) | Lecture renvoie `0` (fallback SW auto) |
| `$$FEAT_HW_DEBOUNCE` | Anti-rebond matériel 10,5 ms | Boutons bruts (`btns` direct) |

### 4.2 Interrupteurs logiciels (dans `firmware/proj_config.h`)
Chaque module peut être mis à `0` dans [firmware/proj_config.h](firmware/proj_config.h) **ou directement en ligne de commande** via `DEFINES` :

```bash
# Exemple : compiler uniquement le Labo Matériel + Test Système (sans FAT32 ni jeux)
make final FIRMWARE=step_final DEFINES="-DHWFBUFFER -DENABLE_AUDIO_PLAYER=0 -DENABLE_GAME_SNAKE=0 -DENABLE_GAME_MINES=0 -DENABLE_GAME_DVD=0"
```
*(Grâce à `--gc-sections`, désactiver `ENABLE_AUDIO_PLAYER` retire automatiquement `fat_io_lib` (~22 Ko) du binaire !)*

> **Compatibilité croisée** : désactiver un flag côté `final.si` sans toucher au code C ne provoque **aucun crash** (les écritures vers un registre désactivé sont ignorées et `rng_next()` bascule automatiquement en logiciel si `*HWRNG == 0`).

---

## 5. Guide de test progressif sur la carte ULX3S

### Rappel des commandes de build
```bash
cd Silice/learn-silice/classroom/soc_wave_player

# Si display.o a été compilé précédemment sans HWFBUFFER (steps 0..6) :
rm -f firmware/display.o

# Compiler le firmware + synthétiser le FPGA + lancer openFPGALoader-online :
make final FIRMWARE=step_final

# Vérifier le budget RAM (doit rester confortablement sous 65 536 octets) :
size firmware/code.elf
```

### Plan de validation recommandé (étape par étape)
1. **Test 1 — Build complet du premier coup** : lancer `make final FIRMWARE=step_final` avec tous les flags à `1` et vérifier `size firmware/code.elf`.
   - *Si la synthèse échoue ou si un bloc pose souci* : mettre les flags `$$FEAT_*` suspects à `0` dans `final.si` un par un pour isoler immédiatement le coupable.
2. **Test 2 — `Test Systeme` & `Labo Materiel`** :
   - Vérifier les 6 boutons (`UP/DN/LT/RT/F1/F2`), le dégradé RGB332, le chenillard LEDs.
   - Dans `Labo Materiel`, tester les 4 filtres couleur (`RGB332 / Gris / Sepia / GameBoy`), l'inversion, la luminosité, le **panoramique stéréo** (`LEFT` / `RIGHT` sur la ligne `Synth/Shk`), l'**explosion LFSR + Screen-Shake** (`FIRE1`), et le changement en temps réel de `HWRNG`.
3. **Test 3 — Mini-jeux** :
   - **DVD Bounce** : `UP`/`DOWN` vitesse, `FIRE1` pause, sons gauche/droite sur les murs, shake+carillon sur coin.
   - **Snake** : 4 flèches, accélération, sons stéréo, Game Over + replay (`FIRE1`).
   - **Démineur** : flèches (répétition fluide), `FIRE1` révéler + chord, `FIRE2` court = drapeau, `FIRE2` long = retour menu, explosion LFSR + shake sur mine.
4. **Test 4 — Lecteur Audio SD** :
   - Préparer 2–3 morceaux (`.raw`) + pochettes (`.raw.img`) sur la racine de la carte SD FAT32.
   - Lancer `Lecteur Audio`, tester `UP`/`DOWN` (volume), `LEFT`/`RIGHT` (piste préc./suiv.), `FIRE1` court (pause), et **`FIRE1` long (≥ 0,5 s)** pendant la lecture pour écouter en direct la différence entre **`4b` → `PW` (PWM) → `SD` (Sigma-Delta ΔΣ)** !
   - Activer **Écho 64 ms** et tester le **Pitch (0.75× / 1.25× / 1.50×)** depuis `Labo Materiel`, puis relancer une piste.

---

## 6. Ce qui reste à faire & Pistes d'extensions futures

### À valider sur matériel réel
- [ ] Première synthèse complète de `final.si` + `step_final.c` et relevé de `size firmware/code.elf` et utilisation LUT/BRAM (`nextpnr-ecp5`).
- [ ] Validation audio réelle au casque des 3 modes DAC (`4-bit / PWM / Sigma-Delta`), de l'écho 64 ms, du pitch et du synthétiseur stéréo.
- [ ] Validation de la carte SD de démo (pistes `.raw` + pochettes `.raw.img` générées par `encode_image.py`).
- [ ] Ajustement éventuel des niveaux d'amplitude du synthé (`amp` dans `hw_synth`, actuellement `0..63`) ou de l'intensité du screen-shake selon le ressenti réel.

### Extensions matérielles bonus envisageables (si temps disponible)
1. **Contrôleur SPI matériel 8 bits pour la carte SD (`unit sd_spi`)** : remplacer le *bit-banging* logiciel de `sdcard.c` par un registre à décalage matériel → chargement des pochettes et lectures FAT32 ~5–10× plus rapides.
2. **Interface UART USB série (`uart_tx` / `uart_rx` via `US1`)** : logs de télémétrie en direct vers un terminal PC à 115 200 bauds et/ou pilotage de la console au clavier depuis le PC.
3. **Écriture secteur SD (`CMD24` dans `sdcard_writesector`)** : activer la sauvegarde persistante des high scores dans `/save.dat` sur la carte SD (le hook `storage_write_save()` est déjà en place).
4. **Programmation non-volatile** : flasher le bitstream en mémoire Flash SPI de l'ULX3S (`openFPGALoader -f -b ulx3s BUILD_final/build.bit`) pour un démarrage autonome dès la mise sous tension.
