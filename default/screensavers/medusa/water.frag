#version 440
layout(location = 0) in vec3 water;
layout(location = 0) out vec4 fragColor;
layout(std140, binding = 0) uniform buf {
  mat4 qt_Matrix;
  float qt_Opacity;
  vec4 deep, sky;
  vec2 view;
  float clock;
};
void main() {
  // A little noise keeps the dark from showing in bands.
  float grain = fract(52.9829189 * fract(dot(gl_FragCoord.xy, vec2(.06711056, .00583715)))) - .5;
  fragColor = vec4(water + grain / 255., 1.) * qt_Opacity;
}
