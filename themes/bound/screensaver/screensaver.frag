#version 440

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf {
  mat4 qt_Matrix;
  float qt_Opacity;
  vec2 size;
  float time;
  float seed;
};
layout(binding = 1) uniform sampler2D image1;

// The print's four inks.
const vec3 INK = vec3(0.0, 0.153, 0.192);
const vec3 CREAM = vec3(1.0, 0.965, 0.894);
const vec3 YELLOW = vec3(1.0, 0.808, 0.0);
const vec3 TEAL = vec3(0.0, 0.482, 0.439);

const float STRIDE = 0.88; // seconds for the hare's eight pictures
const float SPEED = 0.85;  // screens of ground a second, under the hare
const float HARE = 0.92;   // how wide its picture is
const float DAY = 48.0;    // seconds from one dawn to the next

float hash(vec2 p) {
  vec3 q = fract(vec3(p.xyx) * 0.1031);
  q += dot(q, q.yzx + 33.33);
  return fract((q.x + q.y) * q.z);
}

float noise(vec2 p) {
  vec2 i = floor(p), f = fract(p);
  f = f * f * (3.0 - 2.0 * f);
  return mix(mix(hash(i), hash(i + vec2(1, 0)), f.x), mix(hash(i + vec2(0, 1)), hash(i + vec2(1, 1)), f.x), f.y);
}

// How high a range of hills is, going by at its own speed.
float hills(float x, float bend, float n) {
  return sin(x * bend + n) * 0.6 + sin(x * bend * 0.43 + n * 2.7) * 0.8 + sin(x * bend * 2.3 + n * 5.1) * 0.12;
}

// Small slivers cut out of a hill, lying along its slope.
float cuts(vec2 p, vec2 cell, float amount) {
  p.y += hash(vec2(floor(p.x / cell.x), 3.0)) * cell.y;
  vec2 id = floor(p / cell), at = fract(p / cell) - 0.5;
  float pick = hash(id + 7.0);
  float half_ = 0.42 * (1.0 - 2.4 * abs(at.x)) * step(pick, amount);
  return step(abs(at.y + (pick - amount * 0.5) * 2.0 * at.x), half_ * 0.5) * step(0.02, half_);
}

// How much of a pixel lies inside an edge, `d` being the distance into it.
float inside(float d) {
  return clamp(d * min(size.x, size.y) + 0.5, 0.0, 1.0);
}

// Tufts of grass, one in some of the cells of ground, bending in the wind.
float grass(vec2 p, float cell, float tall) {
  if (p.y < -0.02 || p.y > tall) return 0.0;
  float found = 0.0;
  for (float c = floor(p.x / cell) - 1.0; c <= floor(p.x / cell); c += 1.0) {
    if (hash(vec2(c, 11.0)) > 0.45) continue;
    float root = 0.35 * hash(vec2(c, 23.0));
    float wind = 1.0 + 0.1 * sin(time * 2.1 + c);
    for (float b = 0.0; b < 5.0; b += 1.0) {
      float r = hash(vec2(c, b));
      float up = max(p.y, 0.0) / (tall * (0.45 + 0.55 * r));
      if (up > 1.0) continue;
      float blade = (c + root + b * 0.09 + (0.2 + 0.4 * hash(vec2(b, c))) * wind * up * up) * cell;
      found = max(found, inside((1.0 - up) * smoothstep(-0.02, tall * 0.2, p.y) * tall * 0.024 * (0.7 + r) - abs(p.x - blade)));
    }
  }
  return found;
}

void main() {
  // Measured in the short side of the display, up from its bottom.
  float unit = min(size.x, size.y);
  vec2 full = size / unit;
  vec2 p = vec2(qt_TexCoord0.x - 0.5, 1.0 - qt_TexCoord0.y) * full;
  // Edges are cut by hand, never quite straight.
  vec2 e = p + (vec2(noise(p * 90.0), noise(p * 90.0 + 40.0)) - 0.5) * 0.003;
  float middle = 0.5 * full.y;
  // Started over at a dawn now and then, before the numbers grow too coarse to draw with.
  float run = mod(time, DAY * 64.0) * SPEED + seed * 100.0;

  // Night comes in from the right on a slanted edge, and leaves the moon uncut.
  float hour = fract(time / DAY);
  float reach = full.x * 0.5 + 0.2 * full.y + 0.1;
  float slant = e.x - (e.y - middle) * 0.35 + (noise(vec2(e.y * 14.0, 2.0)) - 0.5) * 0.09;
  float night = inside(slant - mix(reach, -reach, smoothstep(0.40, 0.50, hour)))
    * inside(mix(reach, -reach, smoothstep(0.90, 1.0, hour)) - slant);
  bool dark = night > 0.5;

  float farTop = middle - 0.235 + 0.045 * hills(e.x + run * 0.27, 2.6, 1.0);
  float nearTop = middle - 0.30 + 0.022 * hills(e.x + run, 2.1, 4.0);
  float closeTop = middle - 0.425 + 0.03 * hills(e.x + run * 1.5, 1.3, 9.0);

  float moon = inside(0.36 - length(e - vec2(0.03, middle + 0.06)));
  vec3 color = mix(YELLOW, INK, night * (1.0 - moon));
  if (dark && moon == 0.0 && p.y > farTop) {
    // Stars, a nick of the blade each.
    vec2 at = (p + vec2(run * 0.004, 0.0)) / 0.11, id = floor(at);
    vec2 star = abs(fract(at) - 0.2 - 0.6 * vec2(hash(id), hash(id + 9.0))) * 0.11;
    float r = hash(id + 5.0);
    float big = step(0.8, r);
    if (r > 0.45) color = mix(color, r > 0.7 ? CREAM : YELLOW, inside(0.0025 + 0.005 * big - star.x - star.y - 6.0 * big * sqrt(star.x * star.y)));
  }

  // The far range, then the nearer one the hare runs along.
  if (e.y < farTop + 0.01) {
    float down = farTop - e.y;
    vec3 hill = mix(TEAL, mix(TEAL, INK, 0.45), night);
    if (cuts(vec2(p.x + run * 0.27, down), vec2(0.13, 0.016), 0.16 * exp(-down * 14.0)) > 0.5) hill = dark ? TEAL : CREAM;
    color = mix(color, hill, inside(down));
  }
  bool ink = !dark && e.y < nearTop;
  color = mix(color, dark ? TEAL : INK, grass(vec2(p.x + run, p.y - nearTop), 0.17, 0.11));
  if (e.y < nearTop + 0.01) {
    float down = nearTop - e.y;
    vec3 hill = mix(INK, TEAL, night);
    if (cuts(vec2(p.x + run, down), vec2(0.17, 0.013), 0.22 * exp(-down * 9.0)) > 0.5) hill = dark ? CREAM : TEAL;
    color = mix(color, hill, inside(down));
  }

  // The hare, one of eight pictures at a time, up and down with its ground.
  vec2 at = vec2(p.x + 0.02, p.y + 0.024 - (middle - 0.30 + 0.022 * hills(run - 0.02, 2.1, 4.0)));
  at = vec2(at.x / HARE + 0.5, 1.0 - at.y / (HARE * 0.625));
  if (at == clamp(at, 0.0, 1.0)) {
    float n = mod(floor(time / STRIDE * 8.0), 8.0);
    vec4 hare = texture(image1, (vec2(mod(n, 4.0), floor(n / 4.0)) + at) / vec2(4.0, 2.0));
    color = hare.rgb + color * (1.0 - hare.a);
  }

  // Closest of all, dark ground and tall grass going by.
  if (e.y < closeTop) {
    color = INK;
    if (cuts(vec2(p.x + run * 1.5, closeTop - e.y), vec2(0.2, 0.014), 0.12) > 0.5) color = dark ? TEAL : YELLOW;
  }
  color = mix(color, dark || ink || e.y < closeTop ? YELLOW : INK, grass(vec2(p.x + run * 1.5, p.y - closeTop + 0.03), 0.34, 0.27));

  // The paper's grain.
  color += (noise(p * vec2(160.0, 420.0)) - 0.5) * 0.05;
  fragColor = vec4(color, 1.0) * qt_Opacity;
}
