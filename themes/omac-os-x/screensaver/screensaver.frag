#version 440

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf {
  mat4 qt_Matrix;
  float qt_Opacity;
  vec2 size;
  float time;
};

void main() {
  // The same ribbon length on a narrow display, not a squeezed one.
  vec2 p = vec2((qt_TexCoord0.x - 0.5) * size.x / size.y, qt_TexCoord0.y);
  float t = time * 0.11;

  vec3 color = mix(vec3(0.02, 0.13, 0.42), vec3(0.16, 0.46, 0.88), smoothstep(-0.1, 1.1, p.y + 0.18 * sin(p.x * 1.4 + t)));

  // Each ribbon is a band between two waves that cross now and then, which is
  // what makes it look twisted: thin where they meet, wide where they part.
  for (int i = 0; i < 6; i++) {
    float n = float(i);
    float middle = 0.5 + (n - 2.5) * 0.11
      + 0.17 * sin(p.x * (1.1 + n * 0.13) + t * (1.0 + n * 0.21) + n * 1.9)
      + 0.05 * sin(p.x * 2.9 - t * 1.7 + n * 4.1);
    float twist = sin(p.x * (1.5 + n * 0.17) - t * (1.3 - n * 0.12) + n * 2.6);
    float half_ = 0.003 + 0.094 * abs(twist);
    // Which face is toward the light, turning over smoothly where it is thin.
    float face = clamp(twist * 5.0, -1.0, 1.0);
    float across = (p.y - middle) / half_;
    float body = 1.0 - smoothstep(0.94, 1.0, abs(across));

    // Glassy: pale along the upper edge, deep in the middle, lit from below.
    float gloss = smoothstep(0.1, -0.9, across * face);
    float glow = smoothstep(0.0, 1.0, across * face);
    vec3 tint = mix(vec3(0.10, 0.40, 0.90), vec3(0.42, 0.78, 1.0), glow);
    tint = mix(tint, vec3(0.93, 0.98, 1.0), gloss * 0.75);
    color = mix(color, tint, body * (0.34 + 0.3 * gloss));

    // A soft light around it.
    color += vec3(0.10, 0.22, 0.36) * 0.32 * exp(-abs(p.y - middle) * 13.0);
  }

  fragColor = vec4(min(color, 1.0), 1.0) * qt_Opacity;
}
