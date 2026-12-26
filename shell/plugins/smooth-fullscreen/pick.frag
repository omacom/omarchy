#version 440
// Cuts the video out of the film that pick.vert chose, with round corners.
layout(location = 0) in vec2 at_;
layout(location = 1) flat in vec4 place;
layout(location = 2) flat in vec2 grown;
layout(location = 3) flat in float film;
layout(location = 0) out vec4 fragColor;
layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix; float qt_Opacity;
    float cell; float fallback;
    vec2 sizeA; vec2 sizeB; vec2 sizeC;
    vec2 homeSize; vec2 fullSize;
    vec4 r0; vec4 r1; vec4 r2;
    float turn;
    vec2 size; float radius;
};
layout(binding = 1) uniform sampler2D filmA;
layout(binding = 3) uniform sampler2D filmB;
layout(binding = 4) uniform sampler2D filmC;
layout(binding = 2) uniform sampler2D before;
void main() {
    vec4 c;
    if (film < -.5) c = vec4(texture(before, at_).rgb, 1);
    else {
        vec2 p = clamp(at_ * place.zw, 1.2 * grown, place.zw - 1.2 * grown);
        if (p.x < (cell * 3. + 1.5) * grown.x && p.y < (cell + 1.5) * grown.y) p.y = (cell + 1.5) * grown.y; // not the marker itself
        p = (p + place.xy) / fullSize; // each film lies in a picture as large as the screen
        c = vec4(film < .5 ? texture(filmA, p).rgb : film < 1.5 ? texture(filmB, p).rgb : texture(filmC, p).rgb, 1);
    }
    if (radius > 0.) {
        vec2 q = abs(at_ - .5) * size - size * .5 + radius;
        c *= clamp(.5 + radius - length(max(q, 0.)) - min(max(q.x, q.y), 0.), 0., 1.);
    }
    fragColor = c * qt_Opacity;
}
