#version 440
layout(location = 0) in vec2 at;
layout(location = 0) out vec4 fragColor;
layout(std140, binding = 0) uniform buf {
  mat4 qt_Matrix;
  float qt_Opacity;
  vec4 tint;
  vec4 rim;
  vec4 deep;
  vec2 view;
  float near;
  float seed;
  float time;
};

void main() {
  float fade = (1.0 - at.y) * (1.0 - at.y);
  float show = mix(0.28, 1.0, near) * smoothstep(0.0, 0.03, at.y);
  vec3 c;
  if (at.x < 0.5) {
    // Threads, a pixel or two wide however near they are, with beads of light.
    float u = at.x * 2.0 * 26.0;
    float d = abs(fract(u) - 0.5);
    float w = fwidth(u);
    float thread = smoothstep(w * 1.6, w * 0.4, d) * min(1.0, 0.5 / w * 0.6);
    float bead = 0.5 + 0.5 * sin(at.y * 60.0 - time * 2.4 + floor(u) * 2.0);
    c = mix(tint.rgb, rim.rgb, bead) * thread * fade * (0.35 + 0.9 * bead * bead);
  } else {
    float u = (at.x - 0.5) * 2.0 * 5.0;
    float ruffle = abs(fract(u + 0.12 * sin(at.y * 34.0 - time)) - 0.5) * 2.0;
    c = mix(tint.rgb, rim.rgb, ruffle * ruffle) * (0.08 + 0.34 * ruffle * ruffle * ruffle) * fade;
  }
  fragColor = vec4(c * show, 0.0);
}
