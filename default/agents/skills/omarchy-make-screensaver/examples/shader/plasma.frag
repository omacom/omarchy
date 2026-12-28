#version 440

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf {
  mat4 qt_Matrix;
  float qt_Opacity;
  vec4 low;
  vec4 mid;
  vec4 high;
  float aspect;
  float time;
};

void main() {
  vec2 p = vec2(qt_TexCoord0.x * aspect, qt_TexCoord0.y) * 4.0;
  float t = time * 0.25;

  float v = sin(p.x + t) + sin(p.y * 1.3 - t * 0.7) + sin((p.x + p.y) * 0.7 + t * 1.3) + sin(length(p - vec2(2.0 * aspect, 2.0)) * 1.6 - t * 1.1);
  float wave = 0.5 + 0.5 * sin(v * 1.2);

  vec3 color = mix(low.rgb, mid.rgb, smoothstep(0.25, 0.75, wave));
  color = mix(color, high.rgb, smoothstep(0.8, 1.0, wave) * 0.7);
  fragColor = vec4(color, 1.0) * qt_Opacity;
}
