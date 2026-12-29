// /usr/lib/qt6/bin/qsb --qt6 -o effect.frag.qsb effect.frag
#version 440
layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;
layout(std140, binding = 0) uniform buf {
  mat4 qt_Matrix;
  float qt_Opacity;
  vec4 color1;
  vec4 color2;
  vec4 color3;
  float dark;
  float t;
  vec4 near;
  vec4 mid;
  vec4 far;
  vec4 edge;
  float swell;
  vec2 extent;
  float part;
  float shape;
  float live;
  float release;
};

// The voice as it was a moment ago, longer ago further from the middle.
float heard(float d) {
  float past[17] = float[17](near.x, near.y, near.z, near.w, mid.x, mid.y, mid.z, mid.w, far.x, far.y, far.z, far.w, edge.x, edge.y, edge.z, edge.w, edge.w);
  float i = clamp(d, 0.0, 1.0) * 15.0;
  return mix(past[int(i)], past[int(i) + 1], smoothstep(0.0, 1.0, fract(i)));
}

// The fluted glass, drawn 96 high. Returns premultiplied color.
vec4 glass(float x, float y) {
  // The width trails the voice.
  float open = sqrt(1.0 - release);
  float u = x / mix(1.0, 0.48 + 0.52 * swell, open);
  float taper = max(0.0, 1.0 - u * u);
  float voice = heard(abs(x));
  float height = 9.0 + 74.0 * voice + 2.0 * sin(3.0 * t);
  float z = y / (height * taper * open * live + 2.0);

  // Each flute bends the colour and catches a narrow reflection.
  float v = fract(x * extent.x * 0.5 / part + 0.5) - 0.5;
  float phase = x * (10.0 - 3.0 * swell) - t * 1.55 + 0.84 * sin(x * 7.0 + t * 1.5);
  float hue = sin(phase + v * 0.8 + clamp(z, -0.4, 1.0) * 1.35);
  vec3 color = mix(color1.rgb, hue < 0.0 ? color2.rgb : color3.rgb, abs(hue));

  float lens = taper * (0.46 + 0.54 * sqrt(1.0 - 4.0 * v * v));
  float ridge = 0.12 + 0.16 * cos(phase + v * 0.4) + 0.23 * v;
  float offset = abs(z - ridge);
  float band = exp(-offset * 2.4) * lens;
  float halo = exp(-abs(y) / (height * open * 0.76 + 1.0) - 5.0 * x * x);
  float foot = exp(-abs(y) * 0.41) * taper;
  float alpha = 1.6 * band + 0.64 * halo + 0.72 * foot;
  float shine = (0.5 + 0.42 * voice) * exp(-offset * 11.0) * lens + 0.14 * foot;
  color = mix(color, vec3(1.0), 0.42 * shine);

  // On release the glass flattens into one last glint across the border.
  float gleam = release * exp(-abs(y) * 0.15) * (1.0 - x * x);
  color = mix(color, mix(color2.rgb, vec3(1.0), dark), gleam);
  alpha = min(1.0, alpha + gleam) * min(1.0, open * 4.0);

  // Keep the brightest part below the last line of text.
  alpha *= 1.0 - (0.69 - 0.4 * voice) * smoothstep(3.0, 22.0 + 20.0 * voice, y);
  alpha *= smoothstep(-7.0, -3.0, y) * (1.0 - smoothstep(56.0, 87.0, y));
  return vec4(color, 1.0) * alpha;
}

// The three colors from 0 to 1.
vec3 blend(float at) {
  return at < 0.5 ? mix(color1.rgb, color2.rgb, at * 2.0) : mix(color2.rgb, color3.rgb, at * 2.0 - 1.0);
}

// One bar per part, solid or in blocks. Neighbours differ a little, as in speech.
// Text shows through them above the window's padding.
vec4 bars(float px, float y, float high, bool blocks) {
  float i = floor(px / part + 0.5);
  float d = abs(i * part * 2.0 / extent.x);
  float reach = high * heard(d) * max(0.0, 1.0 - d * d) * (0.8 + 0.2 * sin(i * 2.4 + t * 5.0));
  float gap = max(1.0, floor(part * 0.2));
  float inside = step(abs(px - i * part), (part - gap) * 0.5) * step(0.0, y) * step(d, 0.98)
    * mix(1.0, 0.45, smoothstep(6.0, 18.0, y));
  if (!blocks) return vec4(blend(d), 1.0) * inside * clamp(max(2.0, reach) - y, 0.0, 1.0);
  float row = floor(y / part);
  inside *= step(y - row * part, part - gap) * step(row, floor(reach / part));
  return vec4(blend(clamp((row + 0.5) * part / high, 0.0, 1.0)), 1.0) * inside;
}

// Three lines, one in each color, part wide from crest to crest.
vec4 wave(float px, float y, float high) {
  float x = px * 2.0 / extent.x;
  float swing = high * 0.46 * heard(abs(x)) * max(0.0, 1.0 - x * x);
  vec4 sum = vec4(0.0);
  for (int i = 2; i >= 0; i--) {
    float turn = px * 6.2832 / part * (1.0 - 0.17 * float(i)) - t * (5.0 - float(i)) + float(i) * 2.1;
    float slope = swing * 6.2832 / part * cos(turn);
    float off = abs(y - high * 0.48 - swing * sin(turn)) / sqrt(1.0 + slope * slope);
    float a = (clamp(2.0 - off, 0.0, 1.0) + 0.35 * exp(-off * 0.35)) * smoothstep(1.0, 0.8, abs(x));
    vec3 color = i == 0 ? color1.rgb : i == 1 ? color2.rgb : color3.rgb;
    a = min(1.0, a);
    sum = vec4(color, 1.0) * a + sum * (1.0 - a);
  }
  // Keep text visible even where all three waves overlap.
  return sum * 0.45;
}

// A soft light that rises off the border, its colors drifting along it.
vec4 glow(float px, float y, float high) {
  float x = px * 2.0 / extent.x;
  float taper = max(0.0, 1.0 - x * x);
  float reach = high * (0.08 + 0.4 * heard(abs(x))) * taper + 1.0;
  float a = 0.9 * exp(-max(y, 0.0) / reach) * taper * smoothstep(-3.0, 0.0, y) * smoothstep(high, high * 0.7, y);
  return vec4(blend(0.5 + 0.5 * sin(px * 6.2832 / part - t)), 1.0) * a;
}

void main() {
  // y is measured in pixels up from the bottom border.
  float x = qt_TexCoord0.x * 2.0 - 1.0;
  float y = (1.0 - qt_TexCoord0.y) * extent.y - 8.0;
  float px = x * extent.x * 0.5;
  float high = extent.y - 8.0;
  vec4 color = shape < 0.5 ? glass(x, y > 0.0 ? y * 88.0 / high : y)
    : (shape < 2.5 ? bars(px, y, high, shape > 1.5) : shape < 3.5 ? wave(px, y, high) : glow(px, y, high)) * (1.0 - release);
  fragColor = color * qt_Opacity * live;
}
