#version 440
layout(location = 0) in vec2 offset;
layout(location = 1) in vec3 glow;
layout(location = 0) out vec4 fragColor;
layout(std140, binding = 0) uniform buf {
  mat4 qt_Matrix;
  float qt_Opacity;
  vec4 deep, sky;
  vec2 view;
  float clock, cells, speed, bright, across;
};
void main() {
  // With no alpha it is added to the water behind it.
  fragColor = vec4(glow * exp(-length(offset) * 42.), 0.) * qt_Opacity;
}
