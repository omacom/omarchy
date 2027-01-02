#version 440
layout(location = 0) in vec4 qt_Vertex;
layout(location = 1) in vec2 qt_MultiTexCoord0;
layout(location = 0) out vec3 water;
layout(std140, binding = 0) uniform buf {
  mat4 qt_Matrix;
  float qt_Opacity;
  vec4 deep, sky;
  vec2 view;
  float clock;
};
void main() {
  float t = clock * 6.2831853 / 240.;
  float aspect = view.x / view.y;
  float sway = .48 * sin(t * 3.);
  float y = qt_MultiTexCoord0.y - .5;
  // The columns of the mesh fan out along the rays, so few of them draw the
  // rays smoothly, and reach far enough to cover the screen at every height.
  float left = sway - .5 * aspect, right = sway + .5 * aspect;
  float x = mix(min(left / .765, left / 1.235), max(right / .765, right / 1.235), qt_MultiTexCoord0.x);
  gl_Position = qt_Matrix * vec4(((x * (1. + y * .47) - sway) / aspect + .5) * view.x, qt_MultiTexCoord0.y * view.y, 0., 1.);

  float sun = .5 + .5 * cos(2.4 * x);
  float rays = .32 * sin(x * 16. + t * 6.) + .23 * sin(41. * x - t * 8.) + .17 * cos(77. * x + t * 11.);
  vec3 dark = deep.rgb * deep.rgb;
  water = dark * .074 + mix(dark, sky.rgb * sky.rgb, sun * .62) * (.145 + sun * .156) * (.62 - y) * (.62 - y) * (1. + rays * .61);
}
