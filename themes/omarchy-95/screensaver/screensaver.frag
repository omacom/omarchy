#version 440

// Pipes growing through a room until it is full, then dissolved and begun again.
//
// Only the stretches being laid right now are drawn, over the last frame, whose
// alpha holds how near each pixel is, so what is already there stays and hides
// what grows behind it. The last frame also remembers where the pipes are, in
// its first pixels: three joints for each of four pipes, then the step.
layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf {
  mat4 qt_Matrix;
  float qt_Opacity;
  vec2 size;
  float time;
  float seed;
};
layout(binding = 1) uniform sampler2D last;

const float RADIUS = 0.21;
const float FAR = 40.0;
const float STEP = 0.32;
// Steps in a room, and in clearing it.
const float LAYING = 240.0;
const float CLEARING = 8.0;

float across;
float down;
const float DEEP = 9.0;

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

void pipe(vec4 from, vec4 at, vec4 to, float laid) {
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

// The four numbers kept in one of the first pixels, 0 to 255 each.
vec4 kept(float n) {
  return floor(texture(last, vec2(n + 0.5, 0.5) / size) * 255.0 + 0.5);
}

float dice(float a, float b) {
  return scatter(vec2(a + seed * 61.0, b + seed * 17.0));
}

// Joints are counted from a corner, and drawn around the middle of the room.
vec3 placed(vec3 joint) {
  return joint - vec3((across - 1.0) * 0.5, (down - 1.0) * 0.5, 0.0);
}

float back() {
  return 0.9 * max(down, across * 0.7) + 1.0;
}

// In the room, and with no pipe seen at that joint already.
bool open(vec3 joint) {
  if (any(lessThan(joint, vec3(0.0))) || joint.x >= across || joint.y >= down || joint.z >= DEEP) return false;
  vec3 to = placed(joint) + vec3(0.0, 0.0, back());
  vec2 cell = floor(to.xy / to.z * back() / (down + 0.6) * size.y + size * 0.5);
  float there = texture(last, (cell + 0.5) / size).a;
  return there == 0.0 || abs((1.0 - there) * FAR - length(to) + RADIUS) > 0.35;
}

vec3 way(float n) {
  float sign_ = mod(n, 2.0) < 0.5 ? 1.0 : -1.0;
  return n < 2.0 ? vec3(sign_, 0.0, 0.0) : n < 4.0 ? vec3(0.0, sign_, 0.0) : vec3(0.0, 0.0, sign_);
}

// Where a pipe is a step on: mostly straight, otherwise round a corner, and
// begun anew somewhere else when it is boxed in. The joints' last numbers are
// whether it has ended, the joint's shape and the color.
vec4 advanced(float n, float part, float step_, bool fresh) {
  vec4 from = kept(n * 3.0);
  vec4 at = kept(n * 3.0 + 1.0);
  vec4 to = kept(n * 3.0 + 2.0);
  float roll = step_ * 7.0 + n;

  if (fresh || from.a == 2.0) {
    vec3 start = floor(vec3(dice(roll, 1.0), dice(roll, 2.0), dice(roll, 3.0)) * vec3(across, down, DEEP));
    float color = fresh ? n : mod(to.a + 4.0, 7.0);
    return vec4(start, part == 0.0 ? 1.0 : part == 1.0 ? 2.0 : color);
  }

  vec3 along = to.xyz - at.xyz;
  bool begun = dot(along, along) == 0.0;
  vec3 next = to.xyz + along;
  bool found = !begun && dice(roll, 4.0) < 0.68 && open(next);
  float turn = floor(dice(roll, 5.0) * 6.0);
  for (float i = 0.0; i < 6.0 && !found; i++) {
    next = to.xyz + way(mod(turn + i, 6.0));
    found = next != at.xyz && open(next);
  }
  if (!found) next = to.xyz;

  if (part == 0.0) return vec4(at.xyz, found ? 1.0 : 2.0);
  if (part == 1.0) return vec4(to.xyz, begun || !found ? 2.0 : next - to.xyz == along ? 0.0 : dice(roll, 6.0) < 0.3 ? 2.0 : 1.0);
  return vec4(next, to.a);
}

void main() {
  across = floor(11.0 * size.x / min(size.x, size.y) + 0.5);
  down = floor(11.0 * size.y / min(size.x, size.y) + 0.5);

  vec2 cell = floor(qt_TexCoord0 * size);
  vec4 before = texture(last, (cell + 0.5) / size);
  vec4 clock = kept(12.0);
  bool blank = clock.a == 0.0;
  float now = floor(time / STEP);
  bool stepped = blank || clock.r != mod(now, 256.0);

  if (cell.y == 0.0 && cell.x < 13.0) {
    bool fresh = blank || clock.g >= LAYING + CLEARING;
    float n = floor(cell.x / 3.0);
    if (!stepped) fragColor = before;
    else if (cell.x == 12.0) fragColor = vec4(mod(now, 256.0), fresh ? 0.0 : clock.g + 1.0, 0.0, 255.0) / 255.0;
    else if (!fresh && clock.g >= LAYING) fragColor = before;
    else fragColor = advanced(n, cell.x - n * 3.0, now, fresh) / 255.0;
    return;
  }

  // The frame that steps still draws the step before to its end.
  float laid = stepped ? 1.0 : fract(time / STEP);

  // The eye stands far enough back that the front of the room fills the view.
  vec2 view = ((cell + 0.5) - size * 0.5) / size.y * (down + 0.6);
  origin = vec3(0.0, 0.0, -back());
  ray = normalize(vec3(view, back()));

  if (!blank && clock.g < LAYING) {
    for (float n = 0.0; n < 4.0; n++) {
      vec4 at = kept(n * 3.0 + 1.0);
      vec4 to = kept(n * 3.0 + 2.0);
      pipe(vec4(placed(kept(n * 3.0).xyz), 0.0), vec4(placed(at.xyz), at.a == 2.0 ? 0.34 : at.a == 1.0 ? 0.215 : 0.0), vec4(placed(to.xyz), to.a), laid);
    }
  }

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
  if (clock.g >= LAYING && scatter(floor(cell / 8.0)) < (clock.g - LAYING + laid) / CLEARING * 1.01) color = vec4(0.0);

  fragColor = color;
}
