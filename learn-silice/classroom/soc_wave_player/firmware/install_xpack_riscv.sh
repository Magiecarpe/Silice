#!/usr/bin/env bash
# Installs the xPack GNU RISC-V Embedded GCC for Silice (Linux / macOS).
#
#  1) finds the xpack-riscv-none-elf-gcc-<ver>-<platform>-<arch>.tar.gz next to
#     this script and unpacks it into ~/.local/share/silice/xpack/
#  2) removes -I/usr/include from the Makefile next to this script
#  3) adds the toolchain's bin/ folder to PATH in ~/.bashrc
#
# Safe to run more than once. Compatible with macOS's bash 3.2.

# If started with "sh script.sh" (dash on Debian/Ubuntu/Mint), restart in bash.
if [ -z "${BASH_VERSION:-}" ]; then
  exec bash "$0" "$@"
fi

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSTALL_ROOT="$HOME/.local/share/silice/xpack"
MARKER="# silice-xpack-riscv"

die()  { echo "ERROR: $*" >&2; exit 1; }
info() { echo "==> $*"; }

# ---------------------------------------------------------------- platform ---
case "$(uname -s)" in
  Linux)  PLATFORM="linux"  ;;
  Darwin) PLATFORM="darwin" ;;
  *)      die "unsupported OS '$(uname -s)' (only Linux and macOS)" ;;
esac

case "$(uname -m)" in
  x86_64|amd64)  ARCH="x64"   ;;
  aarch64|arm64) ARCH="arm64" ;;
  armv7l|armv7*) ARCH="arm"   ;;
  *)             die "unsupported CPU '$(uname -m)'" ;;
esac

SUFFIX="-${PLATFORM}-${ARCH}.tar.gz"
info "Platform: ${PLATFORM}-${ARCH}"

# ----------------------------------------------------------- 1) the tarball ---
shopt -s nullglob
CANDIDATES=( "$SCRIPT_DIR"/xpack-riscv-none-elf-gcc-*"$SUFFIX" )
shopt -u nullglob

if [ "${#CANDIDATES[@]}" -eq 0 ]; then
  echo "ERROR: expected a file named like" >&2
  echo "         xpack-riscv-none-elf-gcc-15.2.0-1${SUFFIX}" >&2
  echo "       in $SCRIPT_DIR" >&2
  shopt -s nullglob
  OTHERS=( "$SCRIPT_DIR"/*.tar.gz "$SCRIPT_DIR"/*.tgz )
  shopt -u nullglob
  if [ "${#OTHERS[@]}" -gt 0 ]; then
    echo "       Archives found there instead:" >&2
    for f in "${OTHERS[@]}"; do echo "         $(basename "$f")" >&2; done
  else
    echo "       No .tar.gz files there at all." >&2
  fi
  echo "       Download: https://github.com/xpack-dev-tools/riscv-none-elf-gcc-xpack/releases" >&2
  exit 1
fi

# If several versions are present, take the highest one.
TARBALL="$(printf '%s\n' "${CANDIDATES[@]}" | sort -V 2>/dev/null | tail -n 1)"
[ -n "$TARBALL" ] || TARBALL="$(printf '%s\n' "${CANDIDATES[@]}" | sort | tail -n 1)"

TARNAME="$(basename "$TARBALL")"
PKGDIR="${TARNAME%"$SUFFIX"}"            # e.g. xpack-riscv-none-elf-gcc-15.2.0-1
BIN_DIR="$INSTALL_ROOT/$PKGDIR/bin"

info "Package:  $TARNAME"

if [ -x "$BIN_DIR/riscv-none-elf-gcc" ]; then
  info "Already installed in $INSTALL_ROOT/$PKGDIR, skipping unpack"
else
  mkdir -p "$INSTALL_ROOT"
  info "Unpacking into $INSTALL_ROOT ..."
  tar -xzf "$TARBALL" -C "$INSTALL_ROOT"
  [ -x "$BIN_DIR/riscv-none-elf-gcc" ] \
    || die "unpacked, but $BIN_DIR/riscv-none-elf-gcc is missing (unexpected archive layout?)"
fi

# macOS: clear the quarantine flag set on browser downloads, otherwise
# Gatekeeper blocks every binary in the toolchain.
if [ "$PLATFORM" = "darwin" ]; then
  xattr -cr "$INSTALL_ROOT/$PKGDIR" 2>/dev/null || true
fi

"$BIN_DIR/riscv-none-elf-gcc" --version | head -n 1

# ---------------------------------------------------------- 2) the Makefile ---
MAKEFILE="$SCRIPT_DIR/Makefile"
if [ ! -f "$MAKEFILE" ]; then
  echo "WARNING: no Makefile in $SCRIPT_DIR, skipping the Makefile fix" >&2
elif grep -Eq -- '-I/usr/include/?([[:space:]]|$)' "$MAKEFILE"; then
  # -i.bak works with both GNU sed (Linux) and BSD sed (macOS)
  sed -E -i.bak 's#[[:space:]]*-I/usr/include/?([[:space:]]|$)#\1#g' "$MAKEFILE"
  info "Removed -I/usr/include from Makefile (backup: Makefile.bak)"
else
  info "Makefile has no -I/usr/include, nothing to fix"
fi

# ------------------------------------------------------------- 3) the PATH ---
# Written with a literal $HOME so the line stays valid if the home folder moves.
PATH_LINE="export PATH=\"\$HOME/.local/share/silice/xpack/$PKGDIR/bin:\$PATH\" $MARKER"

add_to_rc() {
  local rc="$1"
  touch "$rc"
  # Drop a line left by an earlier run (maybe another version), then append.
  # Rewrite in place with cat so a symlinked rc file stays a symlink.
  local tmp
  tmp="$(mktemp)"
  grep -vF -- "$MARKER" "$rc" > "$tmp" || true
  echo "$PATH_LINE" >> "$tmp"
  cat "$tmp" > "$rc"
  rm -f "$tmp"
  info "PATH set in $rc"
}

add_to_rc "$HOME/.bashrc"

# macOS uses zsh by default, which never reads ~/.bashrc.
if [ "$PLATFORM" = "darwin" ] && [ "$(basename "${SHELL:-}")" = "zsh" ]; then
  add_to_rc "$HOME/.zshrc"
fi

echo
echo "Done. Open a new terminal then build with:"
echo "    make step0 ARCH=riscv-none-elf"
