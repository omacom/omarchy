#version 440

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf {
  mat4 qt_Matrix;
  float qt_Opacity;
  vec2 grid;
  float time;
};

const vec3 BLUE = vec3(0.176, 0.129, 0.451);
const vec3 LIGHT = vec3(0.424, 0.369, 0.710);

float random(vec2 cell) {
  vec3 p = fract(vec3(cell.xyx) * vec3(0.1031, 0.1030, 0.0973));
  p += dot(p, p.yzx + 33.33);
  return fract((p.x + p.y) * p.z);
}

// A bar of five shades, brightest in the middle.
vec3 bar(vec3 color, float y, float center, vec3 tint) {
  float away = abs(floor(y - center));
  return away < 10.0 ? mix(tint, vec3(1.0), 0.5 - floor(away / 2.0) * 0.12) : color;
}

void main() {
  vec2 p = floor(qt_TexCoord0 * grid);
  vec2 cell = floor(p / 8.0);
  vec2 at = p - cell * 8.0;
  float columns = ceil(grid.x / 8.0);
  float rows = floor(grid.y / 8.0);

  // Printed from the top, and once the screen is full it moves up a line for
  // each new one.
  float printed = floor(time * 80.0);
  float last = floor(printed / columns);
  float column = printed - last * columns;
  float row = cell.y + max(0.0, last - rows + 1.0);

  vec3 color = BLUE;
  if (row == last && cell.x == column) {
    color = LIGHT;
  } else if (row < last || (row == last && cell.x < column)) {
    float across = random(vec2(cell.x, mod(row, 4096.0))) < 0.5 ? at.x : 7.0 - at.x;
    if (abs(across - at.y) < 1.5) {
      color = LIGHT;
      color = bar(color, p.y, grid.y * (0.5 + 0.42 * sin(time * 0.31)), vec3(0.60, 0.40, 0.35));
      color = bar(color, p.y, grid.y * (0.5 + 0.42 * sin(time * 0.31 + 0.5)), vec3(0.72, 0.78, 0.44));
      color = bar(color, p.y, grid.y * (0.5 + 0.42 * sin(time * 0.31 + 1.0)), vec3(0.44, 0.64, 0.70));
    }
  }

  fragColor = vec4(color, 1.0) * qt_Opacity;
}
