// The monk mode background: the theme's background color over every output,
// with one small image (the Omarchy logo and "MONK") in the middle.
//
// Usage: omarchy-monk-mode-background <rrggbb> <image.bgra> <width> <height>
//
// The image is raw, opaque BGRA pixels already drawn on the background color
// (omarchy-monk-mode renders it with ImageMagick), at twice the size it shows
// at, so it stays sharp on a 2x display. Nothing here decodes images or draws
// text, and the color fill is a single pixel the compositor stretches to the
// output (wp_viewporter), so the whole thing costs a few hundred kilobytes
// beyond the image itself.
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>
#include <wayland-client.h>

#include "viewporter-client-protocol.h"
#include "wlr-layer-shell-unstable-v1-client-protocol.h"

static struct wl_compositor *compositor;
static struct wl_subcompositor *subcompositor;
static struct wl_shm *shm;
static struct zwlr_layer_shell_v1 *layer_shell;
static struct wp_viewporter *viewporter;
static struct wl_buffer *color_buffer, *image_buffer;
static int image_width, image_height;
static int ready;  // set once the buffers exist; outputs announced before wait for it

struct output {
  struct output *next;
  uint32_t name;  // the registry global, to find it again when it goes away
  struct wl_output *wl_output;
  struct wl_surface *surface, *image_surface;
  struct wl_subsurface *subsurface;
  struct zwlr_layer_surface_v1 *layer_surface;
  struct wp_viewport *viewport, *image_viewport;
};

static struct wl_buffer *shm_buffer(int width, int height, void **pixels) {
  size_t size = (size_t)width * height * 4;
  int fd = memfd_create("omarchy-monk-mode-background", MFD_CLOEXEC);
  if (fd < 0 || ftruncate(fd, size) < 0)
    return NULL;
  *pixels = mmap(NULL, size, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
  if (*pixels == MAP_FAILED)
    return NULL;
  struct wl_shm_pool *pool = wl_shm_create_pool(shm, fd, size);
  struct wl_buffer *buffer = wl_shm_pool_create_buffer(pool, 0, width, height, width * 4, WL_SHM_FORMAT_XRGB8888);
  wl_shm_pool_destroy(pool);
  close(fd);
  return buffer;
}

static void layer_configure(void *data, struct zwlr_layer_surface_v1 *layer_surface, uint32_t serial, uint32_t width, uint32_t height) {
  struct output *o = data;
  zwlr_layer_surface_v1_ack_configure(layer_surface, serial);
  wl_surface_attach(o->surface, color_buffer, 0, 0);
  wp_viewport_set_destination(o->viewport, width, height);
  if (o->image_surface) {
    int w = image_width / 2, h = image_height / 2;
    wl_subsurface_set_position(o->subsurface, ((int)width - w) / 2, ((int)height - h) / 2);
    wl_surface_attach(o->image_surface, image_buffer, 0, 0);
    wp_viewport_set_destination(o->image_viewport, w, h);
    wl_surface_commit(o->image_surface);
  }
  wl_surface_commit(o->surface);
}

static struct output *outputs;

// Everything shown on an output, released when its monitor goes away (or the
// compositor closes the surface), so plugging monitors in and out for days
// leaves nothing behind.
static void hide_on(struct output *o) {
  if (o->layer_surface)
    zwlr_layer_surface_v1_destroy(o->layer_surface);
  if (o->subsurface)
    wl_subsurface_destroy(o->subsurface);
  if (o->image_viewport)
    wp_viewport_destroy(o->image_viewport);
  if (o->image_surface)
    wl_surface_destroy(o->image_surface);
  if (o->viewport)
    wp_viewport_destroy(o->viewport);
  if (o->surface)
    wl_surface_destroy(o->surface);
  o->layer_surface = NULL;
  o->subsurface = NULL;
  o->image_viewport = o->viewport = NULL;
  o->image_surface = o->surface = NULL;
}

static void layer_closed(void *data, struct zwlr_layer_surface_v1 *layer_surface) {
  (void)layer_surface;
  hide_on(data);
}

static const struct zwlr_layer_surface_v1_listener layer_listener = {layer_configure, layer_closed};

static void show_on(struct output *o) {
  struct wl_region *empty = wl_compositor_create_region(compositor);
  o->surface = wl_compositor_create_surface(compositor);
  o->viewport = wp_viewporter_get_viewport(viewporter, o->surface);
  wl_surface_set_input_region(o->surface, empty);
  if (image_buffer) {
    o->image_surface = wl_compositor_create_surface(compositor);
    o->image_viewport = wp_viewporter_get_viewport(viewporter, o->image_surface);
    o->subsurface = wl_subcompositor_get_subsurface(subcompositor, o->image_surface, o->surface);
    wl_surface_set_input_region(o->image_surface, empty);
  }
  wl_region_destroy(empty);
  o->layer_surface = zwlr_layer_shell_v1_get_layer_surface(layer_shell, o->surface, o->wl_output,
                                                           ZWLR_LAYER_SHELL_V1_LAYER_BACKGROUND, "omarchy-monk-mode");
  zwlr_layer_surface_v1_set_anchor(o->layer_surface, ZWLR_LAYER_SURFACE_V1_ANCHOR_TOP | ZWLR_LAYER_SURFACE_V1_ANCHOR_BOTTOM |
                                                         ZWLR_LAYER_SURFACE_V1_ANCHOR_LEFT | ZWLR_LAYER_SURFACE_V1_ANCHOR_RIGHT);
  zwlr_layer_surface_v1_set_exclusive_zone(o->layer_surface, -1);
  zwlr_layer_surface_v1_add_listener(o->layer_surface, &layer_listener, o);
  wl_surface_commit(o->surface);
}

static void registry_global(void *data, struct wl_registry *registry, uint32_t name, const char *interface, uint32_t version) {
  if (strcmp(interface, wl_compositor_interface.name) == 0) {
    compositor = wl_registry_bind(registry, name, &wl_compositor_interface, 4);
  } else if (strcmp(interface, wl_subcompositor_interface.name) == 0) {
    subcompositor = wl_registry_bind(registry, name, &wl_subcompositor_interface, 1);
  } else if (strcmp(interface, wl_shm_interface.name) == 0) {
    shm = wl_registry_bind(registry, name, &wl_shm_interface, 1);
  } else if (strcmp(interface, zwlr_layer_shell_v1_interface.name) == 0) {
    layer_shell = wl_registry_bind(registry, name, &zwlr_layer_shell_v1_interface, 1);
  } else if (strcmp(interface, wp_viewporter_interface.name) == 0) {
    viewporter = wl_registry_bind(registry, name, &wp_viewporter_interface, 1);
  } else if (strcmp(interface, wl_output_interface.name) == 0) {
    struct output *o = calloc(1, sizeof *o);
    o->name = name;
    o->wl_output = wl_registry_bind(registry, name, &wl_output_interface, 1);
    o->next = outputs;
    outputs = o;
    // A monitor plugged in later is shown at once; the ones there at start
    // wait until the buffers exist.
    if (ready)
      show_on(o);
  }
}

static void registry_global_remove(void *data, struct wl_registry *registry, uint32_t name) {
  (void)data;
  (void)registry;
  for (struct output **link = &outputs; *link; link = &(*link)->next) {
    struct output *o = *link;
    if (o->name == name) {
      hide_on(o);
      wl_output_destroy(o->wl_output);
      *link = o->next;
      free(o);
      return;
    }
  }
}

static const struct wl_registry_listener registry_listener = {registry_global, registry_global_remove};

int main(int argc, char **argv) {
  if (argc != 5) {
    fprintf(stderr, "Usage: %s <rrggbb> <image.bgra> <width> <height>\n", argv[0]);
    return 2;
  }
  uint32_t color = 0xff000000 | (uint32_t)strtoul(argv[1][0] == '#' ? argv[1] + 1 : argv[1], NULL, 16);
  image_width = atoi(argv[3]);
  image_height = atoi(argv[4]);

  struct wl_display *display = wl_display_connect(NULL);
  if (!display) {
    fprintf(stderr, "No Wayland display\n");
    return 1;
  }
  struct wl_registry *registry = wl_display_get_registry(display);
  wl_registry_add_listener(registry, &registry_listener, NULL);
  wl_display_roundtrip(display);
  if (!compositor || !subcompositor || !shm || !layer_shell || !viewporter) {
    fprintf(stderr, "The compositor lacks layer shell or viewporter\n");
    return 1;
  }

  void *pixels;
  color_buffer = shm_buffer(1, 1, &pixels);
  *(uint32_t *)pixels = color;

  // The image is optional: without it, the color alone.
  FILE *f = fopen(argv[2], "rb");
  if (f && image_width > 0 && image_height > 0) {
    image_buffer = shm_buffer(image_width, image_height, &pixels);
    size_t want = (size_t)image_width * image_height * 4;
    if (!image_buffer || fread(pixels, 1, want, f) != want)
      image_buffer = NULL;
  }
  if (f)
    fclose(f);

  ready = 1;
  for (struct output *o = outputs; o; o = o->next)
    show_on(o);
  while (wl_display_dispatch(display) != -1) {
  }
  return 0;
}
