import QtQuick
import qs.Commons
import "../../Commons/BorderGeometry.js" as Geometry

// Single-pass GPU SDF morph card covering union(sourceRect, targetRect) plus
// shadow padding, driven on QSGRenderThread by a UniformAnimator on `progress`.
// Matches CornerRectangle superellipse/chamfer corners, linear fillGradient,
// pinstripe textures, uniform/asymmetric/gradient/bevel borders, glassy
// translucency, and outer-only shadow without reallocating SurfaceShadow FBOs
// or retessellating CurveRenderer shapes.
ShaderEffect {
  id: root

  required property rect sourceRect
  required property rect targetRect
  required property real stageX
  required property real stageY
  required property color fillColor
  property var fillGradient: null
  property var borderSpec: Border.none()
  property var texture: null
  property var shadowSpec: null
  property real radius: 0
  property real roundingPower: 2
  property real progress: 0

  readonly property bool supported: !borderSpec || !borderSpec.image

  readonly property real _shL: shadowSpec && shadowSpec.enabled ? shadowSpec.left : 0
  readonly property real _shT: shadowSpec && shadowSpec.enabled ? shadowSpec.top : 0
  readonly property real _shR: shadowSpec && shadowSpec.enabled ? shadowSpec.right : 0
  readonly property real _shB: shadowSpec && shadowSpec.enabled ? shadowSpec.bottom : 0
  readonly property real _boxX: Math.min(sourceRect.x, targetRect.x) - _shL
  readonly property real _boxY: Math.min(sourceRect.y, targetRect.y) - _shT
  readonly property real _boxW: Math.max(1, Math.max(sourceRect.x + sourceRect.width, targetRect.x + targetRect.width) + _shR - _boxX)
  readonly property real _boxH: Math.max(1, Math.max(sourceRect.y + sourceRect.height, targetRect.y + targetRect.height) + _shB - _boxY)

  x: _boxX - stageX
  y: _boxY - stageY
  width: _boxW
  height: _boxH

  readonly property vector2d extent: Qt.vector2d(width, height)
  readonly property vector4d fromRect: Qt.vector4d(sourceRect.x - _boxX, sourceRect.y - _boxY, sourceRect.width, sourceRect.height)
  readonly property vector4d toRect: Qt.vector4d(targetRect.x - _boxX, targetRect.y - _boxY, targetRect.width, targetRect.height)

  readonly property vector4d borderWidths: Qt.vector4d(
    Border.top(borderSpec), Border.right(borderSpec),
    Border.bottom(borderSpec), Border.left(borderSpec)
  )
  readonly property var _bg: borderSpec && borderSpec.gradient && borderSpec.gradient.enabled ? borderSpec.gradient : null
  readonly property color borderC0: _bg && _bg.colors && _bg.colors.length > 0 ? _bg.colors[0] : Border.color(borderSpec)
  readonly property color borderC1: _bg && _bg.colors && _bg.colors.length > 1 ? _bg.colors[_bg.colors.length - 1] : borderC0
  readonly property real borderGradAngle: _bg && _bg.angle !== undefined ? _bg.angle : 0
  readonly property real borderGradEnabled: _bg ? 1 : 0

  readonly property var _fgColors: fillGradient && fillGradient.colors && fillGradient.colors.length > 1 ? fillGradient.colors : []
  readonly property real gradAngle: fillGradient && fillGradient.angle !== undefined ? fillGradient.angle : 0
  readonly property real gradCount: Math.min(4, _fgColors.length)
  readonly property color gradC0: _fgColors.length > 0 ? _fgColors[0] : fillColor
  readonly property color gradC1: _fgColors.length > 1 ? _fgColors[1] : gradC0
  readonly property color gradC2: _fgColors.length > 2 ? _fgColors[2] : gradC1
  readonly property color gradC3: _fgColors.length > 3 ? _fgColors[3] : gradC2

  readonly property color stripeC0: texture && texture.colors && texture.colors.length > 0 ? texture.colors[0] : fillColor
  readonly property color stripeC1: texture && texture.colors && texture.colors.length > 1 ? texture.colors[1] : stripeC0
  readonly property real stripeSize: texture && texture.size > 0 ? texture.size : 0

  readonly property var _bevel: radius <= 0 && borderSpec && borderSpec.bevel ? Geometry.bevelRings(borderSpec.bevel) : []
  readonly property real bevelRings: _bevel.length
  readonly property color bevelOuterLight: _bevel.length > 0 ? _bevel[0].light : borderC0
  readonly property color bevelOuterDark: _bevel.length > 0 ? _bevel[0].dark : borderC0
  readonly property color bevelInnerLight: _bevel.length > 1 ? _bevel[1].light : bevelOuterLight
  readonly property color bevelInnerDark: _bevel.length > 1 ? _bevel[1].dark : bevelOuterDark

  readonly property color shadowColor: shadowSpec && shadowSpec.enabled ? shadowSpec.color : "transparent"
  readonly property vector2d shadowOffset: shadowSpec && shadowSpec.enabled ? Qt.vector2d(shadowSpec.offsetX, shadowSpec.offsetY) : Qt.vector2d(0, 0)
  readonly property real shadowBlur: shadowSpec && shadowSpec.enabled ? shadowSpec.blur : 0
  readonly property real shadowSpread: shadowSpec && shadowSpec.enabled ? shadowSpec.spread : 0

  fragmentShader: Qt.resolvedUrl("panel-morph.frag.qsb")
}
