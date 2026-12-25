#version 440
layout(location = 0) in vec4 qt_Vertex;
layout(location = 1) in vec2 qt_MultiTexCoord0;
layout(location = 0) out vec2 at;
layout(location = 1) out vec3 color;
layout(std140, binding = 0) uniform buf {
  mat4 qt_Matrix;
  float qt_Opacity;
  vec4 deep;
  vec4 shaft;
  vec4 far;
  vec4 fleck;
  float flecks;
  float tall;
  float aspect;
  float time;
};

float hash(float n) { return fract(sin(n * 91.7) * 43758.5); }
float noise(float x) { float i = floor(x), f = fract(x); return mix(hash(i), hash(i + 1.0), f * f * (3.0 - 2.0 * f)); }

// The water and its light from above, broken into shafts by the surface.
vec3 water(vec2 at) {
  vec2 p = vec2((at.x - 0.62) * aspect, at.y + 0.35);
  float a = p.x / p.y;
  float rays = noise(a * 7.0 + time * 0.11) * noise(a * 13.0 - time * 0.17 + 9.0) * 1.6 + 0.25 * noise(a * 31.0 + time * 0.2);
  float down = exp(-(p.y - 0.35) * 2.1);
  vec3 c = deep.rgb * (0.5 + 0.5 * down);
  c += mix(shaft.rgb, far.rgb, down) * down * exp(-a * a * 1.6) * (0.13 + 0.42 * rays);
  return c + shaft.rgb * 0.03 * (1.0 - at.y);
}

// Marine snow: a small square for each speck, sinking slowly. Its four columns
// close to a point at both ends, so the mesh between two specks has no area.
void main() {
  float column = floor(qt_MultiTexCoord0.x * (flecks * 4.0 - 1.0) + 0.5);
  float n = floor(column / 4.0), part = column - n * 4.0;
  float close = mod(n, 3.0) < 0.5 ? 1.0 : 0.0;
  float big = hash(n + 0.3);

  vec2 p = vec2(hash(n + 0.1), hash(n + 0.2));
  p.x = fract(p.x + 0.05 * sin(time * 0.1 + n) / aspect) * 1.04 - 0.02;
  p.y = fract(p.y + time * mix(0.0065, 0.0092, close)) * 1.04 - 0.02;
  float radius = (0.025 + 0.09 * big) / mix(26.0, 13.0, close);

  at = vec2(part < 1.5 ? -1.0 : 1.0, part < 0.5 || part > 2.5 ? 0.0 : qt_MultiTexCoord0.y * 2.0 - 1.0);
  color = (water(p) * 3.0 + fleck.rgb * 0.12) * mix(0.4, 0.55, close) * (0.3 + 0.7 * hash(n + 0.4));
  gl_Position = qt_Matrix * vec4((p * vec2(aspect, 1.0) + at * radius) * tall, 0.0, 1.0);
}
