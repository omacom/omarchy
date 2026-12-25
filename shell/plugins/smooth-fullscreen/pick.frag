#version 440
// Finds the video in a picture of the browser's window. The page marks the corner of its
// video with three small squares; there are only three places where it can be. In a picture
// that is none of them (the window is just changing) the one before stays.
// One film gets only every other frame, and it arrives just as the desktop draws: now in time,
// now a hair too late. So three take turns, and the one is shown that was asked two turns ago:
// that one is always there.
layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;
layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix; float qt_Opacity;
    float cell;     // one square of the marker, in the film's pixels
    float fallback; // place to use without a marker: 0, 1, 2; -1: none
    vec2 sizeA; vec2 sizeB; vec2 sizeC; // of the films
    vec2 homeSize; vec2 fullSize; // of the window, in the film's pixels
    vec4 r0; vec4 r1; vec4 r2;
    float turn;     // which film to show: 0, 1, 2
};
layout(binding = 1) uniform sampler2D filmA;
layout(binding = 3) uniform sampler2D filmB;
layout(binding = 4) uniform sampler2D filmC;
layout(binding = 2) uniform sampler2D before;
bool is(sampler2D film, vec2 size, vec2 p, vec3 c) { p /= size; if (p.x > 1. || p.y > 1.) return false; vec4 s = texture(film, p); return s.a > .9 && distance(s.rgb, c) < .35; }
bool at(sampler2D film, vec2 size, vec4 r, vec2 k) { vec2 o = r.xy + cell * .5 * k; float c = cell * k.x; return is(film, size, o, vec3(0,1,0)) && is(film, size, o + vec2(c, 0), vec3(0,0,1)) && is(film, size, o + vec2(c * 2., 0), vec3(1,0,0)); }
// Where the video is in this film; nowhere if it does not show it.
void find(sampler2D film, vec2 size, out vec4 r, out vec2 k) {
    r = vec4(0); k = vec2(1);
    if (size.x < 2.) return;
    // Hyprland stretches the old picture over a window that is already larger (or smaller).
    vec2 grown = fullSize / homeSize; vec4 g0 = r0 * grown.xyxy, g1 = r1 / grown.xyxy, g2 = r2 / grown.xyxy;
    if (at(film, size, r2, k)) r = r2; else if (at(film, size, r1, k)) r = r1; else if (at(film, size, r0, k)) r = r0;
    else if (at(film, size, g0, grown)) { r = g0; k = grown; } else if (at(film, size, g1, 1. / grown)) { r = g1; k = 1. / grown; } else if (at(film, size, g2, 1. / grown)) { r = g2; k = 1. / grown; }
    else if (fallback > 1.5) r = r2; else if (fallback > .5) r = r1; else if (fallback > -.5) r = r0;
    if (any(greaterThan(r.xy + r.zw, size + 2.)) || texture(film, (r.xy + r.zw * .5) / size).a < .9) r = vec4(0); // not all of it is there
}
vec4 cut(sampler2D film, vec2 size, vec4 r, vec2 k) {
    vec2 p = clamp(qt_TexCoord0 * r.zw, 1.2 * k, r.zw - 1.2 * k);
    if (p.x < (cell * 3. + 1.5) * k.x && p.y < (cell + 1.5) * k.y) p.y = (cell + 1.5) * k.y; // not the marker itself
    return vec4(texture(film, (r.xy + p) / size).rgb, 1);
}
void main() {
    vec4 r[3]; vec2 k[3];
    find(filmA, sizeA, r[0], k[0]); find(filmB, sizeB, r[1], k[1]); find(filmC, sizeC, r[2], k[2]);
    int one = int(turn + .5), next = one == 2 ? 0 : one + 1;
    if (r[one].z < 1.) one = r[next].z >= 1. ? next : 3 - one - next; // not to be seen in it: then the one after, or before
    if (r[one].z < 1.) fragColor = texture(before, qt_TexCoord0);
    else fragColor = one == 0 ? cut(filmA, sizeA, r[0], k[0]) : one == 1 ? cut(filmB, sizeB, r[1], k[1]) : cut(filmC, sizeC, r[2], k[2]);
}
