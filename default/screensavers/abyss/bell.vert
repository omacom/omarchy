#version 440
layout(location = 0) in vec4 qt_Vertex;
layout(location = 1) in vec2 qt_MultiTexCoord0;
layout(location = 0) out vec2 at;
layout(location = 1) out vec3 normal;
layout(location = 2) out float stroke;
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

vec3 shell(float a, float v, float beat) {
  // The squeeze runs from the crown to the rim.
  float s = squeeze(beat - v * 1.1);
  float wide = sin(min(v * 1.75, 1.72)) * mix(1.0, 0.7, s * v);
  float frill = 0.045 * v * v * v * sin(a * 8.0) + 0.02 * v * v * sin(a * 3.0 + time * 0.7);
  float r = wide * (1.0 + frill);
  float y = -0.82 * cos(v * 1.62) * mix(1.0, 1.16, s) + 0.1 * v * v * s + 0.05 * v * v * v * cos(a * 8.0);
  return vec3(r * cos(a), y, r * sin(a));
}

vec3 turn(vec3 p, float tilt) {
  float c = cos(tilt), s = sin(tilt);
  p.xy = mat2(c, s, -s, c) * p.xy;
  // Seen from a little below.
  float k = 0.38 + 0.18 * sin(time * 0.11 + seed);
  float ck = cos(k), sk = sin(k);
  p.yz = mat2(ck, sk, -sk, ck) * p.yz;
  return p;
}

void main() {
  float tilt, beat;
  vec3 where = place(tilt, beat);
  float a = qt_MultiTexCoord0.x * TAU + time * 0.05, v = qt_MultiTexCoord0.y;
  vec3 p = shell(a, v, beat);
  vec3 da = shell(a + 0.03, v, beat) - p;
  vec3 dv = shell(a, v + 0.02, beat) - p;
  normal = v < 0.01 ? turn(vec3(0.0, -1.0, 0.0), tilt) : normalize(turn(cross(dv, da), tilt));
  p = turn(p, tilt);
  at = vec2(qt_MultiTexCoord0.x, v);
  stroke = squeeze(beat - v * 1.1);
  float away = 1.0 / (1.0 + p.z * 0.12);
  vec2 s = where.xy + p.xy * where.z * away;
  gl_Position = qt_Matrix * vec4(s * view.y, 0.0, 1.0);
}
