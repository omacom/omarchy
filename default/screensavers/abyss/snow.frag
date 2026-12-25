#version 440
layout(location = 0) in vec2 at;
layout(location = 1) in vec3 color;
layout(location = 0) out vec4 fragColor;

void main() {
  fragColor = vec4(color * smoothstep(1.0, 0.0, length(at)), 0.0);
}
