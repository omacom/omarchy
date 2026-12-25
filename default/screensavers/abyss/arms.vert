#version 440
layout(location = 0) in vec4 qt_Vertex;
layout(location = 1) in vec2 qt_MultiTexCoord0;
layout(location = 0) out vec2 at;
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

const float TAU = 6.2831853;

// Where this jellyfish is: rising, wandering, and round again from below.
vec3 place(out float tilt, out float beat) {
  float pace = 0.012 + 0.016 * near;
  float up = fract(seed * 0.37 + time * pace);
  float x = 0.5 + 0.36 * sin(seed * 4.1 + floor(seed * 0.37 + time * pace) * 2.4) + 0.05 * sin(time * 0.17 + seed * 3.0);
  tilt = 0.32 * sin(time * 0.13 + seed * 5.0);
  beat = time * (1.5 - 0.6 * near) + seed * 7.0;
  // It surges on every stroke and coasts between.
  float surge = 0.018 * sin(beat - 1.2) * near;
  return vec3(x * view.x / view.y, 1.45 - up * 2.05 - surge, 0.21 * near + 0.015);
}

// A stroke: a quick squeeze and a slow opening.
float squeeze(float beat) {
  float s = 0.5 + 0.5 * sin(beat);
  return s * s;
}

void main() {
  float tilt, beat;
  vec3 where = place(tilt, beat);
  float v = qt_MultiTexCoord0.y;
  // The first three quarters of the mesh are the ring of fine tentacles, the
  // rest are the frilled arms in the middle.
  float u = qt_MultiTexCoord0.x;
  float a = u * TAU * 2.0 + time * 0.05;
  float inner = step(0.5, u);
  float s = squeeze(beat - 1.1 - v * 3.0);
  float r = mix(0.86, 0.3, inner) * mix(1.0, 0.72, s * (1.0 - v)) * mix(1.0, mix(0.55, 0.3, inner), v);
  float longer = mix(3.1 + 0.9 * sin(a * 2.0 + seed), 2.1 + 0.4 * sin(a * 3.0), inner);
  float y = v * longer - mix(-0.02, 0.35, inner);
  // Drift that grows toward the ends and lags behind the bell.
  float lag = beat * 0.5 - v * 4.5;
  float sway = v * v;
  float x = r * cos(a) + sway * (0.42 * sin(lag + seed) + 0.2 * sin(lag * 1.7 + a)) + 0.1 * v * sin(v * 14.0 - time * 1.4 + a * 3.0) * mix(0.6, 1.3, inner);
  float z = r * sin(a);
  float c = cos(tilt), t = sin(tilt);
  vec2 p = mat2(c, t, -t, c) * vec2(x, y);
  float k = 0.38 + 0.18 * sin(time * 0.11 + seed);
  p.y = p.y * cos(k) - z * sin(k);
  at = vec2(u, v);
  vec2 screen = where.xy + p * where.z;
  gl_Position = qt_Matrix * vec4(screen * view.y, 0.0, 1.0);
}
