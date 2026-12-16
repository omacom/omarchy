#version 440

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

// Qt6 ShaderEffect uniform buffer (std140 layout is mandatory)
layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    vec4 tintColor;       // Base theme color + alpha (e.g. #1e1e2e at 0.55 or 0.76)
    vec2 resolution;      // Item width, height in pixels
    float cornerRadius;   // Corner radius in pixels (mirrors Hyprland rounding)
    float rimStrength;    // 0.0 to 1.0 (default ~0.22)
    float sheenStrength;  // 0.0 to 1.0 (default ~0.06)
    float grainStrength;  // 0.0 to 0.05 (default ~0.012)
    vec2 pointerPos;      // Pointer position in pixels (relative to item)
    float pointerActive;  // 0.0 (hidden) to 1.0 (visible)
};

// Signed Distance Function (SDF) for a rounded rectangle
float sdRoundedBox(vec2 p, vec2 b, float r) {
    vec2 q = abs(p) - b + r;
    return min(max(q.x, q.y), 0.0) + length(max(q, 0.0)) - r;
}

// Fast, artifact-free high-frequency hash for micro-grain
float hash12(vec2 p) {
    vec3 p3 = fract(vec3(p.xyx) * 0.1031);
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.x + p3.y) * p3.z);
}

void main() {
    vec2 uv = qt_TexCoord0;
    vec2 px = uv * resolution;
    vec2 halfSize = resolution * 0.5;
    vec2 centered = px - halfSize;

    // Clamp radius so it never exceeds half the shortest side
    float r = min(cornerRadius, min(halfSize.x, halfSize.y));
    if (r < 0.0) r = 0.0;

    // Distance from rounded-rect edge (negative = inside, positive = outside)
    float dist = sdRoundedBox(centered, halfSize, r);

    // Anti-aliased outer mask (1.0 inside, 0.0 outside)
    float mask = 1.0 - smoothstep(-0.75, 0.75, dist);
    if (mask <= 0.001) {
        discard;
    }

    // 1. Base tinted glass color
    vec3 color = tintColor.rgb;
    float alpha = tintColor.a;

    // 2. Subtle overhead inner luminance sheen (strongest at top 25%)
    float topSheen = pow(1.0 - clamp(uv.y, 0.0, 1.0), 2.4) * sheenStrength;
    color += vec3(topSheen);

    // 3. Directional 1px specular rim lighting (top-left bright, bottom-right soft)
    // Rim band sits right inside the edge: dist between -1.5px and 0.0px
    float rimBand = smoothstep(-1.75, -0.5, dist) * (1.0 - smoothstep(-0.25, 0.5, dist));
    vec2 dir = normalize(centered + vec2(0.0001));
    // Light coming from top-left (-0.6, -0.8)
    float lightAlign = clamp(dot(dir, normalize(vec2(-0.6, -0.8))) * 0.5 + 0.5, 0.0, 1.0);
    float rimIntensity = mix(0.18, 1.0, lightAlign) * rimStrength * rimBand;

    // Cool-white specular highlight
    color += vec3(0.88, 0.92, 1.0) * rimIntensity;
    // Slightly boost alpha on the rim so the glass edge stays crisp even at 0.55 tint
    alpha = clamp(alpha + rimIntensity * 0.45, 0.0, 1.0);

    // 4. Optional cursor-reactive radial sheen
    if (pointerActive > 0.001) {
        float dPtr = length(px - pointerPos);
        float glow = exp(-dPtr / 90.0) * 0.07 * pointerActive;
        color += vec3(0.90, 0.94, 1.0) * glow;
    }

    // 5. High-frequency micro-grain
    float grain = (hash12(px) - 0.5) * grainStrength;
    color += vec3(grain);

    // Qt6 ShaderEffect expects premultiplied alpha output
    float finalAlpha = alpha * mask * qt_Opacity;
    fragColor = vec4(color * finalAlpha, finalAlpha);
}
