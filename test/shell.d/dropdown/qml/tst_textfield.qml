import QtQuick
import QtTest
import qs.Commons
import "qs/Ui"

Item {
  id: scene
  width: 320
  height: 120
  property int dynamicPixelSize: 16

  Component {
    id: fieldComponent
    TextField { width: 240 }
  }

  Component {
    id: passwordComponent
    TextField { width: 240; password: true }
  }

  Component {
    id: fixedSizePasswordComponent
    TextField { width: 240; password: true; font.pixelSize: 24 }
  }

  Component {
    id: dynamicSizePasswordComponent
    TextField { width: 240; password: true; font.pixelSize: scene.dynamicPixelSize }
  }

  Component {
    id: prefilledPasswordComponent
    TextField { width: 240; password: true; text: "secret"; font.pixelSize: 20 }
  }

  Component {
    id: pinnedDefaultSizePasswordComponent
    TextField { width: 240; password: true; text: "secret"; font.pixelSize: 12 }
  }

  Component {
    id: callerHandlerPasswordComponent
    TextField {
      width: 240
      password: true
      text: "secret"
      property int fontChanges: 0
      onFontChanged: fontChanges++
    }
  }

  TestCase {
    name: "TextFieldTrailingPadding"
    when: windowShown

    function test_trailing_padding_ltr_and_rtl() {
      var field = createTemporaryObject(fieldComponent, scene)
      verify(field !== null)
      var baseLeft = field.leftPadding
      var baseRight = field.rightPadding

      field.trailingPadding = 34
      compare(field.leftPadding, baseLeft, "LTR keeps normal leftPadding")
      compare(field.rightPadding, baseRight - field.horizontalPadding + 34, "LTR applies trailingPadding to rightPadding")

      field.trailingPadding = 2
      compare(field.leftPadding, baseLeft, "trailingPadding below horizontalPadding keeps leftPadding")
      compare(field.rightPadding, baseRight, "trailingPadding below horizontalPadding never shrinks rightPadding")

      field.trailingPadding = 34
      field.LayoutMirroring.enabled = true
      compare(field.leftPadding, baseLeft - field.horizontalPadding + 34, "RTL mirrors trailingPadding onto leftPadding")
      compare(field.rightPadding, baseRight, "RTL keeps normal rightPadding")
    }
  }

  TestCase {
    name: "TextFieldPasswordLetterSpacing"
    when: windowShown

    function test_masked_letter_spacing_avoids_binding_loop_and_scales_with_pixel_size() {
      failOnWarning(/Binding loop/)

      var field = createTemporaryObject(passwordComponent, scene)
      verify(field !== null)
      compare(field.font.letterSpacing, 0, "empty masked field keeps normal placeholder letterSpacing")

      field.forceActiveFocus()
      verify(field.activeFocus, "password field accepts focus for typing")
      keyClick(Qt.Key_A)
      keyClick(Qt.Key_B)
      compare(field.text, "ab")
      compare(field.font.letterSpacing, Math.round(Style.font.body * 0.25), "typing into masked field spaces dots")

      field.revealed = true
      compare(field.font.letterSpacing, 0, "revealed password field restores zero letterSpacing")

      field.revealed = false
      compare(field.font.letterSpacing, Math.round(Style.font.body * 0.25), "re-masking restores dot letterSpacing")

      field.text = ""
      compare(field.font.letterSpacing, 0, "clearing text restores zero letterSpacing")

      field.password = false
      field.text = "plain"
      compare(field.font.letterSpacing, 0, "unmasked field keeps zero letterSpacing")

      var fixedField = createTemporaryObject(fixedSizePasswordComponent, scene)
      verify(fixedField !== null)
      fixedField.text = "secret"
      compare(fixedField.font.letterSpacing, 6, "static font.pixelSize override scales masked dot spacing")

      scene.dynamicPixelSize = 16
      var dynamicField = createTemporaryObject(dynamicSizePasswordComponent, scene)
      verify(dynamicField !== null)
      dynamicField.text = "secret"
      compare(dynamicField.font.letterSpacing, 4, "dynamic font.pixelSize binding scales initial dot spacing")
      scene.dynamicPixelSize = 32
      compare(dynamicField.font.letterSpacing, 8, "growing dynamic font.pixelSize updates dot spacing")
      scene.dynamicPixelSize = 12
      compare(dynamicField.font.letterSpacing, 3, "shrinking dynamic font.pixelSize updates dot spacing")

      var prefilledField = createTemporaryObject(prefilledPasswordComponent, scene)
      verify(prefilledField !== null)
      compare(prefilledField.font.letterSpacing, 5, "prefilled masked field scales dot spacing on creation")

      var pinnedField = createTemporaryObject(pinnedDefaultSizePasswordComponent, scene)
      verify(pinnedField !== null)
      field.password = true
      compare(field.font.letterSpacing, 3, "masked field starts at default dot spacing before Style.font.body changes")
      var prevBody = Style.font.body
      try {
        Style.font.body = 24
        compare(field.font.pixelSize, 24, "default field follows Style.font.body updates")
        compare(field.font.letterSpacing, 6, "actively masked default field scales with Style.font.body updates")
        compare(pinnedField.font.pixelSize, 12, "caller-pinned font.pixelSize stays at 12 when Style.font.body changes")
        compare(pinnedField.font.letterSpacing, 3, "caller-pinned dot spacing stays scaled to 12 when Style.font.body changes")
      } finally {
        Style.font.body = prevBody
      }

      var callerHandlerField = createTemporaryObject(callerHandlerPasswordComponent, scene)
      verify(callerHandlerField !== null)
      var beforeChanges = callerHandlerField.fontChanges
      callerHandlerField.font.pixelSize = 36
      compare(callerHandlerField.font.letterSpacing, 9, "imperative font.pixelSize update scales dot spacing")
      verify(callerHandlerField.fontChanges > beforeChanges, "caller onFontChanged handler still runs")
    }
  }
}
