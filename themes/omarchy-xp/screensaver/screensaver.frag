#version 440

// The logo on a black screen, fading out and in again somewhere else.
layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf {
  mat4 qt_Matrix;
  float qt_Opacity;
  vec2 size;
  float time;
  float seed;
};
layout(binding = 1) uniform sampler2D image1;

// The size of image1, as it shows on a 1080 pixel high screen.
const vec2 LOGO = vec2(688.0, 180.0);

// Seconds in one place, and in each fade.
const float STAY = 9.0;
const float FADE = 1.2;

float dice(float a, float b) {
  return fract(sin(dot(vec2(a + seed * 61.0, b), vec2(12.9898, 78.233))) * 43758.5453);
}

void main() {
  float turn = floor(time / STAY);
  float since = time - turn * STAY;
  float shown = smoothstep(0.0, FADE, since) * (1.0 - smoothstep(STAY - FADE, STAY, since));

  vec2 logo = LOGO * min(size.x, size.y) / 1080.0;
  vec2 corner = (size - logo) * vec2(dice(turn, 1.0), dice(turn, 2.0));
  vec2 at = (qt_TexCoord0 * size - corner) / logo;

  vec3 color = vec3(0.0);
  if (all(greaterThan(at, vec2(0.0))) && all(lessThan(at, vec2(1.0)))) color = texture(image1, at).rgb * shown;
  fragColor = vec4(color, 1.0);
}
