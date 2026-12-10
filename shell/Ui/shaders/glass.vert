#version 440

layout(location = 0) in vec4 qt_Vertex;
layout(location = 1) in vec2 qt_MultiTexCoord0;
layout(location = 0) out vec2 qt_TexCoord0;

// Must match glass.frag's uniform buffer exactly (std140 layout is mandatory)
layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    vec4 tintColor;
    vec2 resolution;
    float cornerRadius;
    float rimStrength;
    float sheenStrength;
    float grainStrength;
    vec2 pointerPos;
    float pointerActive;
};

void main() {
    qt_TexCoord0 = qt_MultiTexCoord0;
    gl_Position = qt_Matrix * qt_Vertex;
}
