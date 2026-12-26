#version 440
layout(location = 0) in vec2 uv;
layout(location = 1) in vec4 dye;
layout(location = 0) out vec4 fragColor;
layout(std140, binding = 0) uniform buf {
  mat4 qt_Matrix;
  float qt_Opacity;
  vec4 ice, coral, pearl, sea;
  vec2 view;
  float clock, number, count;
};
layout(binding = 1) uniform sampler2D body;
layout(binding = 2) uniform sampler2D halo;
void main() {
  float a = texture(body, uv, 1.35*(1.-dye.a)).r;
  float b = texture(halo, uv).r;
  vec3 col = dye.rgb*(a*1.37+b*.56)+pearl.rgb*a*a*.59;
  fragColor = vec4(col, a*.74)*dye.a*qt_Opacity;
}
