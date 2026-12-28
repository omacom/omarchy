// /usr/lib/qt6/bin/qsb --qt6 -o glass.frag.qsb glass.frag
#version 440
layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;
layout(std140, binding = 0) uniform buf {
  mat4 qt_Matrix;
  float qt_Opacity;
  vec4 accent;
  vec4 cyan;
  vec4 magenta;
  float dark;
  float t;
  vec4 near;
  vec4 mid;
  vec4 far;
  vec4 edge;
  float swell;
  float flutes;
  float live;
  float release;
};

// The voice as it was a moment ago, longer ago further from the middle.
float heard(float d) {
  float past[17] = float[17](near.x, near.y, near.z, near.w, mid.x, mid.y, mid.z, mid.w, far.x, far.y, far.z, far.w, edge.x, edge.y, edge.z, edge.w, edge.w);
  float i = clamp(d, 0.0, 1.0) * 15.0;
  return mix(past[int(i)], past[int(i) + 1], smoothstep(0.0, 1.0, fract(i)));
}

void main() {
  // y is measured up from the bottom border. The width trails the voice.
  float x = qt_TexCoord0.x * 2.0 - 1.0;
  float y = (1.0 - qt_TexCoord0.y) * 96.0 - 8.0;
  float open = sqrt(1.0 - release);
  float u = x / mix(1.0, 0.48 + 0.52 * swell, open);
  float taper = max(0.0, 1.0 - u * u);
  float voice = heard(abs(x));
  float height = 9.0 + 74.0 * voice + 2.0 * sin(3.0 * t);
  float z = y / (height * taper * open * live + 2.0);

  // Each flute bends the colour and catches a narrow reflection.
  float v = fract(x * flutes + 0.5) - 0.5;
  float phase = x * (10.0 - 3.0 * swell) - t * 1.55 + 0.84 * sin(x * 7.0 + t * 1.5);
  float hue = sin(phase + v * 0.8 + clamp(z, -0.4, 1.0) * 1.35);
  vec3 color = mix(accent.rgb, hue < 0.0 ? magenta.rgb : cyan.rgb, abs(hue));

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
  color = mix(color, mix(magenta.rgb, vec3(1.0), dark), gleam);
  alpha = min(1.0, alpha + gleam) * min(1.0, open * 4.0);

  // Keep the brightest part below the last line of text.
  alpha *= 1.0 - (0.69 - 0.4 * voice) * smoothstep(3.0, 22.0 + 20.0 * voice, y);
  alpha *= smoothstep(-7.0, -3.0, y) * (1.0 - smoothstep(56.0, 87.0, y));
  fragColor = vec4(color, 1.0) * alpha * qt_Opacity * live;
}
