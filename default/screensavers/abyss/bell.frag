#version 440
layout(location = 0) in vec2 at;
layout(location = 1) in vec3 normal;
layout(location = 2) in float stroke;
layout(location = 0) out vec4 fragColor;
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

void main() {
  vec3 n = normalize(normal);
  float edge = 1.0 - abs(n.z);
  float film = edge * edge;
  film = film * 0.75 + 0.1;

  // Canals from the crown to the rim, and a ring of nerve light at the edge.
  float ray = abs(fract(at.x * 16.0) - 0.5) * 2.0;
  float canal = smoothstep(0.16, 0.0, 1.0 - ray) * smoothstep(0.1, 0.35, at.y) * smoothstep(1.0, 0.7, at.y);
  float dots = smoothstep(0.32, 0.05, length(vec2(fract(at.x * 48.0) - 0.5, (at.y - 0.955) * 22.0)));
  float lip = smoothstep(0.9, 1.0, at.y);

  // The heart of it: four soft lobes under the crown.
  float lobes = smoothstep(0.24, 0.0, abs(at.y - 0.3)) * (0.35 + 0.65 * pow(abs(sin(at.x * 12.566)), 2.0));

  vec3 c = mix(tint.rgb, rim.rgb, edge) * film * (0.55 + 0.5 * stroke);
  c += rim.rgb * (canal * 0.28 + lip * 0.22) * (0.5 + 0.7 * stroke);
  c += mix(rim.rgb, vec3(1.0), 0.45) * dots * (0.45 + 0.9 * stroke);
  c += tint.rgb * lobes * 0.5;
  float show = mix(0.34, 1.0, near);
  float body = (film * 0.35 + lobes * 0.25) * show;
  fragColor = vec4(mix(deep.rgb, c, show) * show, body);
}
