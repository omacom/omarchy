#version 440

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf {
  mat4 qt_Matrix;
  float qt_Opacity;
  vec4 sky;
  vec4 haze;
  vec4 sunTop;
  vec4 sunBottom;
  vec4 grid;
  float aspect;
  float time;
};

float hash(vec2 p) {
  return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

void main() {
  // The horizon sits a little below the middle; p.y counts up from it.
  vec2 p = vec2((qt_TexCoord0.x - 0.5) * aspect, 0.56 - qt_TexCoord0.y);
  vec3 color;

  // The ground is a flat plane seen in perspective. Its lines are measured
  // here, outside the branch, where a pixel can be compared with its neighbors.
  float depth = 0.25 / max(-p.y, 0.0001);
  vec2 plane = vec2(p.x * depth * 2.4, depth + time * 0.9);
  vec2 width = fwidth(plane) * 2.0;

  if (p.y > 0.0) {
    // Sky: dark above, glowing toward the horizon, with a few stars.
    color = mix(haze.rgb * 0.55, sky.rgb, smoothstep(0.0, 0.42, p.y));

    vec2 cell = floor(p * 45.0);
    vec2 spot = vec2(hash(cell + 1.0), hash(cell + 2.0)) * 0.6 + 0.2;
    float star = step(0.9, hash(cell)) * smoothstep(0.09, 0.0, length(fract(p * 45.0) - spot)) * smoothstep(0.05, 0.35, p.y);
    color += star * (0.55 + 0.45 * sin(time * 2.0 + hash(cell + 3.0) * 6.28));

    // The sun: a gradient disc, cut by bands that widen toward the horizon
    // and drift down it.
    vec2 center = vec2(0.0, 0.2);
    float radius = 0.24;
    float d = length(p - center);
    float height = (p.y - center.y) / radius;
    float band = fract(height * 5.0 + time * 0.25);
    float cut = step(height, 0.25) * step(band, 0.12 + 0.3 * clamp(0.25 - height, 0.0, 1.0));
    float disc = smoothstep(radius, radius - 0.004, d) * (1.0 - cut);

    color += haze.rgb * 0.5 * exp(-max(d - radius, 0.0) * 9.0);
    color = mix(color, mix(sunBottom.rgb, sunTop.rgb, clamp(height * 0.5 + 0.5, 0.0, 1.0)), disc);
  } else {
    // Ground: lines one unit apart, kept a pixel or two wide however far away.
    vec2 across = abs(fract(plane) - 0.5);
    float line = max(smoothstep(0.5 - width.x, 0.5, across.x), smoothstep(0.5 - width.y, 0.5, across.y));
    float glow = max(smoothstep(0.38, 0.5, across.x), smoothstep(0.38, 0.5, across.y));

    float fade = exp(-depth * 0.13);
    color = mix(haze.rgb * 0.55, sky.rgb * 0.5, fade);
    color += grid.rgb * (line * 1.6 + glow * 0.28) * fade;
    color += haze.rgb * line * (1.0 - fade) * 0.6;
    color += sunBottom.rgb * 0.35 * exp(-abs(p.x) * 2.5) * (1.0 - fade);
  }

  fragColor = vec4(color, 1.0) * qt_Opacity;
}
