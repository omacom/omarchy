#version 440

// Folders flapping their covers across an evening sky, shedding a page now and
// then. The sprites are strips of eight frames.
layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf {
  mat4 qt_Matrix;
  float qt_Opacity;
  vec2 size;
  float time;
};
layout(binding = 1) uniform sampler2D image1;
layout(binding = 2) uniform sampler2D image2;

float scatter(float index, float salt) {
  return fract(sin(index * 127.1 + salt * 311.7) * 43758.5453);
}

// One sprite laid over the color, if the pixel is within it.
vec3 over(vec3 color, sampler2D strip, vec2 at, float side, float frame, float opacity) {
  if (at.x < 0.0 || at.y < 0.0 || at.x >= side || at.y >= side) return color;
  vec4 texel = textureLod(strip, vec2((floor(at.x) + 0.5 + mod(floor(frame), 8.0) * side) / (side * 8.0), (floor(at.y) + 0.5) / side), 0.0);
  return color * (1.0 - texel.a * opacity) + texel.rgb * opacity;
}

void main() {
  vec2 p = floor(qt_TexCoord0 * size);
  vec3 color = mix(vec3(0.102, 0.102, 0.227), vec3(0.353, 0.353, 0.612), qt_TexCoord0.y);
  float lanes = max(6.0, round(12.0 * sqrt(size.y / size.x * 16.0 / 9.0)));

  // Three distances, the near ones larger, faster and in front.
  for (float near = 0.0; near < 3.0; near++) {
    float pixel = near + 3.0;
    float side = 60.0 * pixel;
    float crossing = size.x / size.y * (near < 0.5 ? 17.0 : near < 1.5 ? 12.5 : 9.0) + 4.0;
    float climb = size.y * 0.16;

    for (float i = 0.0; i < lanes; i++) {
      float n = mod(i, 6.0);
      if ((n == 3.0 ? 2.0 : n == 1.0 || n == 4.0 ? 1.0 : 0.0) != near) continue;

      float way = fract(scatter(i, 3.0) + time / crossing);
      vec2 folder = vec2(mix(-side, size.x, way), (i + 0.5) / lanes * size.y * 1.05 - side * 0.5 + climb * (0.5 - way));
      color = over(color, image1, (p - floor(folder)) / pixel, 60.0, time * (10.0 - near * 1.5 + scatter(i, 7.0) * 4.0), near < 0.5 ? 0.62 : near < 1.5 ? 0.85 : 1.0);

      if (mod(i, 2.0) == 0.0) {
        float fall = fract(scatter(i, 5.0) + time / (15.0 - near * 3.0));
        float sway = 0.5 - 0.5 * cos(time / 2.3 * 3.14159);
        vec2 page = vec2(size.x * (0.1 + 0.85 * scatter(i, 6.0)) - side * 0.8 * sway, mix(-side, size.y, fall));
        color = over(color, image2, (p - floor(page)) / pixel, 32.0, time * (5.0 + scatter(i, 8.0) * 4.0), near < 0.5 ? 0.62 : near < 1.5 ? 0.85 : 1.0);
      }
    }
  }

  fragColor = vec4(color, 1.0);
}
