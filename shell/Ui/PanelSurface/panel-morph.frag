// /usr/lib/qt6/bin/qsb --qt6 -o panel-morph.frag.qsb panel-morph.frag
#version 440

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf {
  mat4 qt_Matrix;
  float qt_Opacity;
  float progress;
  vec2 extent;
  vec4 fromRect;
  vec4 toRect;
  vec4 fillColor;
  vec4 borderWidths;      // (top, right, bottom, left)
  vec4 borderC0;
  vec4 borderC1;
  float borderGradAngle;
  float borderGradEnabled;
  float radius;
  float roundingPower;
  float gradAngle;
  float gradCount;
  vec4 gradC0;
  vec4 gradC1;
  vec4 gradC2;
  vec4 gradC3;
  vec4 stripeC0;
  vec4 stripeC1;
  float stripeSize;
  float bevelRings;
  vec4 bevelOuterLight;
  vec4 bevelOuterDark;
  vec4 bevelInnerLight;
  vec4 bevelInnerDark;
  vec4 shadowColor;
  vec2 shadowOffset;
  float shadowBlur;
  float shadowSpread;
};

// Signed distance to a rounded/superellipse rectangle matching BorderGeometry.js:
// effectiveRadius = radius * clamp(power, 1, 10) / 2, boundary |x/r|^p + |y/r|^p = 1.
float sdSuperBox(vec2 p, vec2 halfSize, float rad, float power) {
  float pwr = clamp(power, 1.0, 10.0);
  float r = min(max(0.0, rad) * pwr * 0.5, min(halfSize.x, halfSize.y));
  vec2 q = abs(p) - (halfSize - vec2(r));
  if (q.x <= 0.0 || q.y <= 0.0 || r <= 0.001) {
    return max(q.x, q.y) - r;
  }
  if (abs(pwr - 2.0) < 0.01) {
    return length(q) - r;
  }
  if (pwr <= 1.01) {
    return (q.x + q.y - r) * 0.70710678;
  }
  vec2 u = max(q / r, vec2(1e-6));
  float ux = pow(u.x, pwr);
  float uy = pow(u.y, pwr);
  float s = ux + uy;
  float invP = 1.0 / pwr;
  float f = pow(s, invP) - 1.0;
  vec2 g = pow(s, invP - 1.0) * vec2(pow(u.x, pwr - 1.0), pow(u.y, pwr - 1.0));
  return r * f / max(length(g), 1e-4);
}

float linearGradT(vec2 rel, vec2 size, float angleDeg) {
  float rad = radians(angleDeg);
  vec2 dir = vec2(cos(rad), sin(rad));
  float len = (abs(size.x * dir.x) + abs(size.y * dir.y)) * 0.5;
  return clamp(dot(rel, dir) / max(2.0 * len, 1.0) + 0.5, 0.0, 1.0);
}

vec4 evalFill(vec2 p, vec4 rect, vec2 rel) {
  if (stripeSize > 0.01) {
    float sy = floor(max(0.0, (p.y - rect.y - borderWidths.x)) / stripeSize);
    return mod(sy, 2.0) < 1.0 ? stripeC0 : stripeC1;
  }
  if (gradCount < 1.5) return fillColor;
  float t = linearGradT(rel, rect.zw, gradAngle);
  if (gradCount < 2.5) {
    return mix(gradC0, gradC1, t);
  }
  if (gradCount < 3.5) {
    return t < 0.5 ? mix(gradC0, gradC1, t * 2.0) : mix(gradC1, gradC2, (t - 0.5) * 2.0);
  }
  float s = t * 3.0;
  if (s < 1.0) return mix(gradC0, gradC1, s);
  if (s < 2.0) return mix(gradC1, gradC2, s - 1.0);
  return mix(gradC2, gradC3, s - 2.0);
}

vec4 evalBorder(vec2 p, vec4 rect, vec2 rel) {
  if (radius <= 0.01 && bevelRings > 0.5) {
    float dt = p.y - rect.y;
    float dl = p.x - rect.x;
    float db = (rect.y + rect.w) - p.y;
    float dr = (rect.x + rect.z) - p.x;
    float bt = borderWidths.x;
    float br = borderWidths.y;
    float bb = borderWidths.z;
    float bl = borderWidths.w;
    if (bevelRings > 1.5) {
      float ot = floor(bt * 0.5 + 0.5);
      float or_ = floor(br * 0.5 + 0.5);
      float ob = floor(bb * 0.5 + 0.5);
      float ol = floor(bl * 0.5 + 0.5);
      if (dt < ot || dl < ol || db < ob || dr < or_) {
        bool outerDark = (ob > 0.0 && db < ob) || (or_ > 0.0 && dr < or_);
        return outerDark ? bevelOuterDark : bevelOuterLight;
      }
      bool innerDark = (bb > 0.01 && db < bb) || (br > 0.01 && dr < br);
      return innerDark ? bevelInnerDark : bevelInnerLight;
    }
    bool isDark = (bb > 0.01 && db < bb) || (br > 0.01 && dr < br);
    return isDark ? bevelOuterDark : bevelOuterLight;
  }
  if (borderGradEnabled > 0.5) {
    return mix(borderC0, borderC1, linearGradT(rel, rect.zw, borderGradAngle));
  }
  return borderC0;
}

void main() {
  vec2 p = qt_TexCoord0 * extent;
  float px = max(min(fwidth(p.x), fwidth(p.y)), 0.125);
  float aa = 0.5 * px;

  vec4 rect = mix(fromRect, toRect, clamp(progress, 0.0, 1.0));
  vec2 halfSize = max(rect.zw * 0.5, vec2(0.5));
  vec2 center = rect.xy + halfSize;
  vec2 rel = p - center;

  float d = sdSuperBox(rel, halfSize, radius, roundingPower);
  float outerAlpha = 1.0 - smoothstep(-aa, aa, d);

  float bt = borderWidths.x;
  float br = borderWidths.y;
  float bb = borderWidths.z;
  float bl = borderWidths.w;
  float maxBw = max(max(bt, br), max(bb, bl));
  bool hasBorder = maxBw > 0.01 && (
    (radius <= 0.01 && bevelRings > 0.5) ||
    borderC0.a > 0.001 ||
    (borderGradEnabled > 0.5 && borderC1.a > 0.001)
  );

  float innerMask = 1.0;
  if (hasBorder) {
    bool uniformBw = abs(bt - br) < 0.01 && abs(bt - bb) < 0.01 && abs(bt - bl) < 0.01;
    if (uniformBw) {
      innerMask = 1.0 - smoothstep(-bt - aa, -bt + aa, d);
    } else {
      float mt = bt > 0.01 ? bt : -2.0 * aa;
      float mr = br > 0.01 ? br : -2.0 * aa;
      float mb = bb > 0.01 ? bb : -2.0 * aa;
      float ml = bl > 0.01 ? bl : -2.0 * aa;
      vec2 innerHalf = max(halfSize - 0.5 * vec2(ml + mr, mt + mb), vec2(0.0));
      vec2 innerCenter = center + 0.5 * vec2(ml - mr, mt - mb);
      float minSide = min(min(bt, br), min(bb, bl));
      float innerRad = max(0.0, radius - minSide);
      float dInner = sdSuperBox(p - innerCenter, innerHalf, innerRad, roundingPower);
      innerMask = (innerHalf.x > 0.0 && innerHalf.y > 0.0) ? (1.0 - smoothstep(-aa, aa, dInner)) : 0.0;
    }
  }

  // Qt Quick ShaderEffect uploads QML color uniforms already premultiplied by alpha.
  vec4 fill = evalFill(p, rect, rel);
  vec4 bCol = evalBorder(p, rect, rel);
  vec4 card = mix(bCol, fill, innerMask) * outerAlpha;

  vec4 outColor = card;
  if (shadowColor.a > 0.001) {
    vec2 shHalf = max(halfSize + vec2(shadowSpread), vec2(0.5));
    float shRad = min(max(0.0, radius + shadowSpread), min(shHalf.x, shHalf.y));
    float sd = sdSuperBox(rel - shadowOffset, shHalf, shRad, 2.0);
    float blur = max(shadowBlur, 1.0);
    float st = clamp((sd + blur * 0.5) / (blur * 1.5), 0.0, 1.0);
    float sh = 1.0 - st * st * (3.0 - 2.0 * st);
    vec4 shPremul = shadowColor * (sh * sh * (1.0 - outerAlpha));
    outColor = card + shPremul * (1.0 - card.a);
  }

  fragColor = outColor * qt_Opacity;
}
