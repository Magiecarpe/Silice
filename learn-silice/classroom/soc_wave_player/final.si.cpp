// Interactive Verilator runner for ULX3S OLED + Keyboard -> ULX3S Buttons
// Automatically picked up by Silice's verilator.sh when named final.si.cpp
#include "Vtop.h"
#include "SPIScreen.h"

#include <atomic>
#include <cstdio>
#include <mutex>
#include <thread>

#ifdef __APPLE__
#include <OpenGL/gl.h>
#include <GLFW/glfw3.h>
#else
#include <GL/gl.h>
#include <GLFW/glfw3.h>
#endif

static Vtop             *g_Design    = nullptr;
static SPIScreen        *g_SPIScreen = nullptr;
static GLuint            g_FBtexture = 0;
static std::mutex        g_Mutex;
static std::atomic<int>  g_SimBtns(0);
static std::atomic<bool> g_Quit(false);

unsigned int g_MainTime = 0;
double sc_time_stamp() { return g_MainTime; }

void set_vga_resolution(int, int) {}

int sim_get_btns()
{
  return g_SimBtns.load(std::memory_order_relaxed);
}

static void simul_thread()
{
  while (!g_Quit.load(std::memory_order_relaxed)) {
    std::lock_guard<std::mutex> lock(g_Mutex);
    // Batch 4096 half-cycles per lock for smooth high-speed Verilator simulation
    for (int k = 0; k < 4096; ++k) {
      if (Verilated::gotFinish()) {
        g_Quit.store(true);
        return;
      }
      g_Design->clk = 1 - g_Design->clk;
      g_Design->eval();
      g_SPIScreen->eval(
        g_Design->spiscreen_clk,
        g_Design->spiscreen_mosi, g_Design->spiscreen_dc,
        g_Design->spiscreen_csn,  g_Design->spiscreen_resn);
      g_MainTime++;
    }
  }
}

static void render_frame()
{
  std::lock_guard<std::mutex> lock(g_Mutex);
  glTexSubImage2D(GL_TEXTURE_2D, 0, 0, 0,
                  g_SPIScreen->framebuffer().w(),
                  g_SPIScreen->framebuffer().h(),
                  GL_RGBA, GL_UNSIGNED_BYTE,
                  g_SPIScreen->framebuffer().pixels().raw());
  glBegin(GL_QUADS);
  glTexCoord2f(0.0f, 0.0f); glVertex2f(0.0f, 0.0f);
  glTexCoord2f(1.0f, 0.0f); glVertex2f(1.0f, 0.0f);
  glTexCoord2f(1.0f, 1.0f); glVertex2f(1.0f, 1.0f);
  glTexCoord2f(0.0f, 1.0f); glVertex2f(0.0f, 1.0f);
  glEnd();
}

int main(int argc, char **argv)
{
  Verilated::commandArgs(argc, argv);
  setbuf(stdout, NULL);
  setbuf(stderr, NULL);

  g_Design = new Vtop();
  g_Design->clk = 0;

  int iter = 0;
  do {
    g_Design->clk = 1 - g_Design->clk;
    g_Design->eval();
  } while (((int)g_Design->spiscreen_driver == 0) && (++iter < 1024));

  fprintf(stdout, "\n=== ULX3S Verilator Interactive Simulator ===\n");
  fprintf(stdout, "OLED SSD1351 %dx%d\n",
          g_Design->spiscreen_width, g_Design->spiscreen_height);
  fprintf(stdout, "Clavier (cliquez dans la fenetre OLED) :\n");
  fprintf(stdout, "  Fleches / ZQSD / WASD : UP / DOWN / LEFT / RIGHT\n");
  fprintf(stdout, "  Espace ou Entree      : FIRE1 (Valider / Ouvrir / Pause)\n");
  fprintf(stdout, "  X ou Retour arriere   : FIRE2 (Retour / Drapeau / Quitter)\n");
  fprintf(stdout, "  Echap                 : Fermer le simulateur\n");
  fprintf(stdout, "=============================================\n\n");

  g_SPIScreen = new SPIScreen(
    (SPIScreen::e_Driver)g_Design->spiscreen_driver,
    g_Design->spiscreen_width,
    g_Design->spiscreen_height);

  if (!glfwInit()) {
    fprintf(stderr, "ERROR: cannot initialize glfw.\n");
    return -1;
  }

  // 4x scaled window (512x512) for comfortable interactive testing
  GLFWwindow *window = glfwCreateWindow(
    4 * g_SPIScreen->framebuffer().w(),
    4 * g_SPIScreen->framebuffer().h(),
    "ULX3S OLED Sim | Fleches + Espace(F1) + X(F2)", NULL, NULL);
  if (!window) {
    glfwTerminate();
    return -1;
  }

  glfwMakeContextCurrent(window);
  glfwSwapInterval(1);

  glGenTextures(1, &g_FBtexture);
  glBindTexture(GL_TEXTURE_2D, g_FBtexture);
  glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA,
               g_SPIScreen->framebuffer().w(),
               g_SPIScreen->framebuffer().h(), 0,
               GL_RGBA, GL_UNSIGNED_BYTE, NULL);
  glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_NEAREST);
  glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_NEAREST);

  glDisable(GL_DEPTH_TEST);
  glDisable(GL_LIGHTING);
  glDisable(GL_CULL_FACE);
  glEnable(GL_TEXTURE_2D);
  glColor3f(1.0f, 1.0f, 1.0f);

  glMatrixMode(GL_PROJECTION);
  glLoadIdentity();
  glOrtho(0.0f, 1.0f, 1.0f, 0.0f, -1.0f, 1.0f);
  glMatrixMode(GL_MODELVIEW);
  glLoadIdentity();

  std::thread th(simul_thread);

  while (!glfwWindowShouldClose(window) && !g_Quit.load()) {
    int width, height;
    glfwGetFramebufferSize(window, &width, &height);
    glViewport(0, 0, width, height);
    render_frame();
    glfwSwapBuffers(window);
    glfwPollEvents();

    // Poll keyboard -> ULX3S button bitmask
    int b = 0;
    if (glfwGetKey(window, GLFW_KEY_SPACE) == GLFW_PRESS ||
        glfwGetKey(window, GLFW_KEY_ENTER) == GLFW_PRESS) {
      b |= (1 << 1); // FIRE1
    }
    if (glfwGetKey(window, GLFW_KEY_X) == GLFW_PRESS ||
        glfwGetKey(window, GLFW_KEY_BACKSPACE) == GLFW_PRESS ||
        glfwGetKey(window, GLFW_KEY_LEFT_SHIFT) == GLFW_PRESS) {
      b |= (1 << 2); // FIRE2
    }
    if (glfwGetKey(window, GLFW_KEY_UP) == GLFW_PRESS ||
        glfwGetKey(window, GLFW_KEY_W) == GLFW_PRESS ||
        glfwGetKey(window, GLFW_KEY_Z) == GLFW_PRESS) {
      b |= (1 << 3); // UP
    }
    if (glfwGetKey(window, GLFW_KEY_DOWN) == GLFW_PRESS ||
        glfwGetKey(window, GLFW_KEY_S) == GLFW_PRESS) {
      b |= (1 << 4); // DOWN
    }
    if (glfwGetKey(window, GLFW_KEY_LEFT) == GLFW_PRESS ||
        glfwGetKey(window, GLFW_KEY_A) == GLFW_PRESS ||
        glfwGetKey(window, GLFW_KEY_Q) == GLFW_PRESS) {
      b |= (1 << 5); // LEFT
    }
    if (glfwGetKey(window, GLFW_KEY_RIGHT) == GLFW_PRESS ||
        glfwGetKey(window, GLFW_KEY_D) == GLFW_PRESS) {
      b |= (1 << 6); // RIGHT
    }
    g_SimBtns.store(b, std::memory_order_relaxed);

    if (glfwGetKey(window, GLFW_KEY_ESCAPE) == GLFW_PRESS) {
      glfwSetWindowShouldClose(window, GLFW_TRUE);
    }
  }

  g_Quit.store(true);
  th.join();
  glfwDestroyWindow(window);
  glfwTerminate();
  return 0;
}
