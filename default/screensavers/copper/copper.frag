#version 440

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf {
  mat4 qt_Matrix;
  float qt_Opacity;
  vec4 first;
  vec4 second;
  vec4 third;
  float aspect;
  float time;
};

float hash(vec2 p) {
  return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

// One layer of stars drifting left: a grid of cells, a star in some of them.
float stars(vec2 uv, float density, float speed) {
  vec2 p = vec2(uv.x * aspect + time * speed, uv.y) * density;
  vec2 cell = floor(p);
  vec2 offset = vec2(hash(cell), hash(cell + 7.0)) * 0.8 + 0.1;
  float lit = step(0.82, hash(cell + 3.0));
  return lit * smoothstep(0.06, 0.0, length(fract(p) - offset));
}

// A copper bar: a band that is brightest along its middle.
vec3 bar(float y, float center, vec3 color) {
  float d = abs(y - center) / 0.035;
  return color * (1.0 - d * d) * step(d, 1.0);
}

void main() {
  vec2 uv = qt_TexCoord0;
  vec3 color = vec3(stars(uv, 26.0, 0.02) * 0.5 + stars(uv, 14.0, 0.05) * 0.8 + stars(uv, 8.0, 0.1));

  // The bars swing through the upper half, each a little behind the last.
  vec3 bars = vec3(0.0);
  bars = max(bars, bar(uv.y, 0.36 + 0.22 * sin(time * 0.9), first.rgb));
  bars = max(bars, bar(uv.y, 0.36 + 0.22 * sin(time * 0.9 - 0.5), second.rgb));
  bars = max(bars, bar(uv.y, 0.36 + 0.22 * sin(time * 0.9 - 1.0), third.rgb));

  fragColor = vec4(mix(color, bars, step(0.001, bars.r + bars.g + bars.b)), 1.0) * qt_Opacity;
}
