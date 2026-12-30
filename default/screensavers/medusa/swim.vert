#version 440
layout(location = 0) in vec4 qt_Vertex;
layout(location = 1) in vec2 qt_MultiTexCoord0;
layout(location = 0) out vec2 uv;
layout(location = 1) out vec4 dye;
layout(std140, binding = 0) uniform buf {
  mat4 qt_Matrix;
  float qt_Opacity;
  vec4 ice, coral, pearl, sea;
  vec2 view;
  float clock, number, count;
};
void main() {
  uv = qt_MultiTexCoord0;
  float i = count-number-1.;
  float depth = 1.-i/count;
  float seed = fract(.617*i+.31);
  float t = clock*6.2831853/240.;
  float size = .029+.19*pow(depth, 4.);
  // Each animal completes a whole number of contractions per cycle.
  float pulse = t*(64.+round(36.*seed))+i*15.;
  vec2 q = (uv-vec2(.5, .184))*vec2(2.48, 6.19);
  float v = q.y;
  float skirt = smoothstep(-.68, .32, v);
  float tail = smoothstep(.0, 3.4, v);
  float beat = sin(pulse-.68*v);
  q.x *= 1.+.21*beat*skirt;
  q.y += .040*sin(pulse)+.077*beat*(1.-skirt);
  // Two travelling waves run down the trailing filaments.
  q.x += tail*(.45*sin(t*28.+i-v*1.65)+.23*cos(t*34.+i+v*3.+q.x*2.));
  float angle = .306*sin(t*7.+i*7.)+.18*cos(18.*t+i);
  q = mat2(cos(angle), sin(angle), -sin(angle), cos(angle))*q;
  float lane = fract(.381966*i+.358);
  float x = (lane-.5)*view.x/view.y+.125*sin(7.*t+i*13.)+.057*sin(3.*t+i)+.056*cos(i*3.+t*4.);
  // Leave room above the surface for the full train of tentacles.
  float rise = fract(.31+.291*i+(2.+round(2.*seed))*clock/240.);
  float y = mix(1.08+size*1.28, -.1-size*5.23, rise);
  vec2 p = (vec2(x, y)+size*q)*view.y+vec2(.5*view.x, 0.);
  gl_Position = qt_Matrix*vec4(p, 0., 1.);
  vec3 gem = mix(ice.rgb, coral.rgb, .5+.5*cos(i*8.+t*4.+v));
  dye = vec4(mix(sea.rgb*sea.rgb, mix(gem, gem*gem, .64), depth)*(.88+.13*beat), .19+.79*depth);
  float spark = pow(.5+.5*sin(47.*t-2.6*v+i), 8.);
  dye.rgb += .62*spark*mix(ice.rgb, pearl.rgb, seed);
}
