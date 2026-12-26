#version 440

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

// Each pipe is three joints: the stretch between the first two is laid, the
// one to the third is being laid. The second's w is the radius of the joint
// there, the third's the pipe's color.
layout(std140, binding = 0) uniform buf {
  mat4 qt_Matrix;
  float qt_Opacity;
  vec4 fromA; vec4 atA; vec4 toA;
  vec4 fromB; vec4 atB; vec4 toB;
  vec4 fromC; vec4 atC; vec4 toC;
  vec4 fromD; vec4 atD; vec4 toD;
  vec2 grid;
  float across;
  float down;
  float laid;
  float wipe;
};
layout(binding = 1) uniform sampler2D last;

const float RADIUS = 0.21;
const float FAR = 40.0;

vec3 origin;
vec3 ray;
float nearest = FAR;
vec3 normal = vec3(0.0);
float hue = 0.0;

void ball(vec3 center, float radius, float color) {
  vec3 to = origin - center;
  float b = dot(to, ray);
  float h = b * b - dot(to, to) + radius * radius;
  if (h > 0.0 && radius > 0.0) {
    float t = -b - sqrt(h);
    if (t < nearest) {
      nearest = t;
      normal = (origin + ray * t - center) / radius;
      hue = color;
    }
  }
}

void tube(vec3 a, vec3 b, float color) {
  vec3 ba = b - a;
  vec3 oa = origin - a;
  float baba = dot(ba, ba);
  if (baba < 0.00001) return;
  float bard = dot(ba, ray);
  float baoa = dot(ba, oa);
  float k2 = baba - bard * bard;
  float k1 = baba * dot(oa, ray) - baoa * bard;
  float k0 = baba * dot(oa, oa) - baoa * baoa - RADIUS * RADIUS * baba;
  float h = k1 * k1 - k2 * k0;
  if (h < 0.0 || k2 < 0.00001) return;
  float t = (-k1 - sqrt(h)) / k2;
  float y = baoa + t * bard;
  if (y > 0.0 && y < baba && t < nearest) {
    nearest = t;
    normal = (oa + t * ray - ba * y / baba) / RADIUS;
    hue = color;
  }
}

void pipe(vec4 from, vec4 at, vec4 to) {
  vec3 head = mix(at.xyz, to.xyz, laid);
  tube(from.xyz, at.xyz, to.w);
  tube(at.xyz, head, to.w);
  ball(at.xyz, at.w, to.w);
  ball(head, RADIUS, to.w);
}

// Without the bitwise operators this is usually written with, which NVIDIA
// refuses in the older GLSL that Qt picks there.
float bayer2(vec2 p) {
  p = mod(floor(p), 2.0);
  return fract(p.x * 0.5 + p.y * 0.75);
}

float bayer(vec2 p) {
  return bayer2(p) + bayer2(p * 0.5) * 0.25 + 0.03125;
}

float scatter(vec2 p) {
  return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);
}

void main() {
  vec2 cell = floor(qt_TexCoord0 * grid);
  vec4 before = texture(last, (cell + 0.5) / grid);

  // The eye stands far enough back that the front of the room fills the view.
  float back = 0.9 * max(down, across * 0.7) + 1.0;
  vec2 view = ((cell + 0.5) - grid * 0.5) / grid.y * (down + 0.6);
  origin = vec3(0.0, 0.0, -back);
  ray = normalize(vec3(view, back));

  pipe(fromA, atA, toA);
  pipe(fromB, atB, toB);
  pipe(fromC, atC, toC);
  pipe(fromD, atD, toD);

  vec4 color = before;
  float depth = 1.0 - nearest / FAR;

  if (nearest < FAR && depth >= before.a - 0.002) {
    // Bright, dark, black and a white glint, dithered into each other.
    vec3 light = normalize(vec3(-0.5, -0.7, -0.75));
    float lit = max(0.0, dot(normal, light));
    float glint = pow(max(0.0, dot(reflect(ray, normal), light)), 22.0);
    float dither = bayer(cell);
    float n = mod(hue, 7.0);
    vec3 bright = n < 0.5 ? vec3(1.0, 0.0, 0.0) : n < 1.5 ? vec3(0.0, 1.0, 0.0) : n < 2.5 ? vec3(1.0, 1.0, 0.0)
      : n < 3.5 ? vec3(0.0, 0.0, 1.0) : n < 4.5 ? vec3(1.0, 0.0, 1.0) : n < 5.5 ? vec3(0.0, 1.0, 1.0) : vec3(0.753);

    float shade = 0.18 + lit * 1.05;
    vec3 dark = bright * 0.502 / max(bright.r, max(bright.g, bright.b));
    vec3 paint = shade < 0.5 ? (shade * 2.0 > dither ? dark : vec3(0.0)) : (shade * 2.0 - 1.0 > dither ? bright : dark);
    if (glint > dither * 0.9 + 0.08) paint = vec3(1.0);
    color = vec4(paint, depth);
  }

  // Cleared a block at a time.
  if (scatter(floor(cell / 8.0)) < wipe * 1.01) color = vec4(0.0);

  fragColor = color;
}
