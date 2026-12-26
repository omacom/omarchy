#version 440
// Finds the video in a picture of the browser's window. The page marks the corner of its
// video with three small squares; there are only three places where it can be. In a picture
// that is none of them (the window is just changing) the one before stays.
// One film gets only every other frame, and it arrives just as the desktop draws: now in time,
// now a hair too late. So three take turns, and the one is shown that was asked two turns ago:
// that one is always there.
// The answer is the same for the whole picture, so it is looked for here, at the four corners,
// and not for every pixel.
layout(location = 0) in vec4 qt_Vertex;
layout(location = 1) in vec2 qt_MultiTexCoord0;
layout(location = 0) out vec2 at_;
layout(location = 1) flat out vec4 place; // of the video in the film, in its pixels
layout(location = 2) flat out vec2 grown; // how much that film is stretched
layout(location = 3) flat out float film; // which: 0, 1, 2; -1: the picture before
layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix; float qt_Opacity;
    float cell;     // one square of the marker, in the film's pixels
    float fallback; // place to use without a marker: 0, 1, 2; -1: none
    vec2 sizeA; vec2 sizeB; vec2 sizeC; // of the films
    vec2 homeSize; vec2 fullSize; // of the window, in the film's pixels
    vec4 r0; vec4 r1; vec4 r2;
    float turn;     // which film to show: 0, 1, 2
    vec2 size; float radius; // of what is drawn
};
layout(binding = 1) uniform sampler2D filmA;
layout(binding = 3) uniform sampler2D filmB;
layout(binding = 4) uniform sampler2D filmC;
bool is(sampler2D film, vec2 size, vec2 p, vec3 c) { if (p.x > size.x || p.y > size.y) return false; vec4 s = textureLod(film, p / fullSize, 0.); return s.a > .9 && distance(s.rgb, c) < .35; }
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
    if (any(greaterThan(r.xy + r.zw, size + 2.)) || textureLod(film, (r.xy + r.zw * .5) / fullSize, 0.).a < .9) r = vec4(0); // not all of it is there
}
void main() {
    gl_Position = qt_Matrix * qt_Vertex; at_ = qt_MultiTexCoord0;
    int one = int(turn + .5); film = -1.; place = vec4(0); grown = vec2(1);
    for (int n = 0; n < 3; n++) { // not to be seen in it: then the one after, or before
        int i = (one + n) % 3; vec4 r; vec2 k;
        if (i == 0) find(filmA, sizeA, r, k); else if (i == 1) find(filmB, sizeB, r, k); else find(filmC, sizeC, r, k);
        if (r.z >= 1.) { place = r; grown = k; film = float(i); break; }
    }
}
