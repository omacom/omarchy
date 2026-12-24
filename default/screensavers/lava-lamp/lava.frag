#version 440

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf {
  mat4 qt_Matrix;
  float qt_Opacity;
  vec4 glass;
  vec4 first;
  vec4 second;
  vec4 third;
  vec4 fourth;
  float aspect;
  float time;
};

void main() {
  vec2 p = vec2(qt_TexCoord0.x * aspect, qt_TexCoord0.y);

  // Every blob pulls on the pixel by its size over its distance. Where the
  // pulls add up past one, the pixel is inside the lava, and it takes its
  // color from the blobs in proportion to their pull, so merging blobs blend.
  // On a narrow screen the blobs are nearer each other, so they are smaller.
  float crowd = sqrt(min(aspect, 1.78) / 1.78);
  float field = 0.0;
  vec3 tint = vec3(0.0);
  for (int i = 0; i < 8; i++) {
    float n = float(i);
    vec2 center = vec2(
      aspect * (0.5 + 0.4 * sin(time * (0.09 + 0.017 * n) + n * 2.4)),
      0.5 + 0.44 * sin(time * (0.13 + 0.021 * n) + n * 1.7));
    float radius = (0.13 + 0.045 * sin(n * 3.1 + time * 0.2)) * crowd;
    vec2 away = p - center;
    float pull = radius * radius / (dot(away, away) + 0.0001);

    field += pull;
    float turn = mod(n, 4.0);
    tint += pull * (turn < 0.5 ? first.rgb : turn < 1.5 ? second.rgb : turn < 2.5 ? third.rgb : fourth.rgb);
  }
  tint /= field;

  // Lit from below, as a lamp is: warm at the bottom, dim at the top.
  vec3 color = glass.rgb * (0.6 + 0.6 * qt_TexCoord0.y);
  color += tint * 0.35 * smoothstep(0.25, 1.0, field);

  // Brighter toward the middle of a blob, where the lava is thickest.
  float inside = smoothstep(0.97, 1.03, field);
  float thickness = smoothstep(1.0, 3.5, field);
  vec3 lava = tint * (0.78 + 0.34 * thickness);

  fragColor = vec4(mix(color, lava, inside), 1.0) * qt_Opacity;
}
