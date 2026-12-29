#version 440
layout(location = 0) in vec4 qt_Vertex;
layout(location = 1) in vec2 qt_MultiTexCoord0;
layout(location = 0) out vec2 offset;
layout(location = 1) out vec3 glow;
layout(std140, binding = 0) uniform buf {
  mat4 qt_Matrix;
  float qt_Opacity;
  vec4 deep, sky;
  vec2 view;
  float clock, cells, speed, bright, across;
};
void main() {
  // Four columns of the mesh make a small square, and close to a point at both
  // ends, so the mesh between two specks has no area.
  float column = floor(qt_MultiTexCoord0.x * (across * (cells + 2.) * 4. - 1.) + .5);
  float n = floor(column / 4.), part = column - n * 4.;
  vec2 corner = vec2(part < 1.5 ? -1. : 1., part < .5 || part > 2.5 ? 0. : qt_MultiTexCoord0.y * 2. - 1.);

  vec2 drift = vec2(cells < 5. ? .25 * sin(clock * 6.2831853 / 60.) : 0., clock * speed);
  vec2 cell = floor(vec2(-.5 * cells * view.x / view.y, -.5 * cells) + drift) + vec2(mod(n, across), floor(n / across));
  vec2 id = mod(cell, 36.);
  vec2 r = fract(sin(vec2(dot(id, vec2(83.3, 15.1)), dot(id, vec2(63.1, 79.)))) * 345.5);

  offset = corner * .13;
  glow = (cells < 5. ? sky.rgb * sky.rgb : sky.rgb) * bright * r.y;
  vec2 p = (cell + .16 + r * .68 + offset - drift) / cells;
  gl_Position = qt_Matrix * vec4(p * view.y + .5 * view, 0., 1.);
}
