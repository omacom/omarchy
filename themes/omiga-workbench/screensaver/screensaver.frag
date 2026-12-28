#version 440

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf {
  mat4 qt_Matrix;
  float qt_Opacity;
  vec2 size;
  float time;
};

const vec3 WALL = vec3(0.667);
const vec3 LINE = vec3(0.667, 0.0, 0.667);
const vec3 ORANGE = vec3(1.0, 0.533, 0.0);
const vec3 WHITE = vec3(1.0);

// Back and forth between 0 and 1.
float sway(float t) {
  return abs(fract(t * 0.5) * 2.0 - 1.0);
}

void main() {
  // Everything is measured in big pixels.
  vec2 p = floor(qt_TexCoord0 * size) + 0.5;
  float unit = min(size.x, size.y);

  float cell = floor(unit / 14.0);
  float rows = floor(size.y * 0.84 / cell);
  float columns = floor((size.x - cell * 2.0) / cell);
  vec2 corner = floor(vec2((size.x - columns * cell) * 0.5, cell * 0.7));
  vec2 court = vec2(columns, rows) * cell;
  float floorTop = corner.y + court.y;

  float radius = floor(unit * 0.2);
  float x = sway(time / 4.6);
  float hop = fract(time / 1.9) * 2.0 - 1.0;
  float ground = floorTop + cell * 0.7;
  float top = corner.y + radius + cell * 0.6;
  // On a tall display the hop is held to what looks like a ball's.
  float height = min(ground - radius - top, unit * 0.62);
  vec2 center = floor(vec2(mix(corner.x + radius, corner.x + court.x - radius, x), ground - radius - height * (1.0 - hop * hop))) + 0.5;

  // The back wall, and a floor of the same lines running toward you.
  bool line = false;
  vec2 wall = p - 0.5 - corner;
  if (wall.x >= 0.0 && wall.y >= 0.0 && wall.x <= court.x && wall.y <= court.y) {
    line = mod(wall.x, cell) < 1.0 || mod(wall.y, cell) < 1.0;
  } else if (wall.y > court.y) {
    float down = wall.y - court.y;
    float spread = 1.0 + down / court.y * 0.9;
    float across = (p.x - size.x * 0.5) / spread + court.x * 0.5;
    bool within = across >= -0.5 && across <= court.x + 0.5;
    float ruled = mod(across + 0.5 / spread, cell);
    float step1 = floor(cell * 0.35), step2 = floor(cell * 0.85), step3 = floor(cell * 1.5);
    line = within && down <= step3 && (ruled < 1.0 / spread || down == step1 || down == step2 || down == step3);
  }
  vec3 color = line ? LINE : WALL;

  // The shadow falls on the wall, down and to the right.
  vec2 shade = p - center - vec2(radius * 0.42, radius * 0.1);
  if (dot(shade, shade) < radius * radius) color *= 0.6;

  vec2 at = (p - center) / radius;
  float inside = 1.0 - dot(at, at);
  if (inside > 0.0) {
    // Leaning a little, and turning the other way after each wall.
    float lean = 0.3;
    vec3 n = vec3(at, sqrt(inside));
    n.xy = mat2(cos(lean), sin(lean), -sin(lean), cos(lean)) * n.xy;
    float around = atan(n.x, n.z) / 6.2831853 + sway(time / 4.6) * 1.6;
    float up = acos(clamp(n.y, -1.0, 1.0)) / 3.1415927;
    float check = mod(floor(around * 16.0) + floor(up * 8.0), 2.0);
    color = check < 0.5 ? ORANGE : WHITE;
  }

  fragColor = vec4(color, 1.0) * qt_Opacity;
}
