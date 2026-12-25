#version 440
layout(location = 0) in vec4 qt_Vertex;
layout(location = 1) in vec2 qt_MultiTexCoord0;
layout(location = 0) out vec3 color;
layout(std140, binding = 0) uniform buf {
  mat4 qt_Matrix;
  float qt_Opacity;
  vec4 deep;
  vec4 shaft;
  vec4 far;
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

// Soft enough to work out at the corners of a mesh, whose columns fan out along
// the shafts so their edges stay straight.
void main() {
  float a = (qt_MultiTexCoord0.x - 0.62) * aspect / 0.35;
  vec2 at = vec2(0.62 + a * (qt_MultiTexCoord0.y + 0.35) / aspect, qt_MultiTexCoord0.y);
  color = water(at);
  gl_Position = qt_Matrix * vec4(at * vec2(aspect, 1.0) * tall, 0.0, 1.0);
}
