#version 440
layout(location = 0) in vec3 color;
layout(location = 0) out vec4 fragColor;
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

float hash(vec2 p) { p = fract(p * vec2(0.1031, 0.1030)); p += dot(p, p.yx + 33.33); return fract((p.x + p.y) * p.x); }

void main() {
  // Break up the banding of a dark gradient.
  fragColor = vec4(color + (hash(gl_FragCoord.xy + fract(time) * 61.0) - 0.5) / 200.0, 1.0);
}
