import QtQuick
import QtQuick.Shapes

// The two panels share a baseline with the native password field. The owner
// supplies the account name and handles all input, masking and authentication.
Rectangle {
  id: welcome

  property string userName
  property bool greeter: false
  property bool canSubmit: true
  property url picturePath: greeter ? "file:///var/lib/omarchy/login/unlock-picture.png" : ""
  property string artwork: greeter ? "file:///usr/share/omarchy/shell/plugins/bar/widgets/xpstart/art/" : ""
  signal submit()

  readonly property int band: Math.round(Math.min(110, height * 0.118))
  readonly property int middle: Math.round(width / 2)
  readonly property bool stacked: width < 730
  readonly property int fieldWidth: Math.max(100, Math.min(196, width - 162))
  readonly property int fieldHeight: 28
  readonly property int fieldX: account.x + 82
  readonly property int fieldY: account.y + 52

  color: "#5a7edc"

  component Label: Text {
    textFormat: Text.PlainText
    color: "white"
    font.family: "Liberation Sans"
    font.pixelSize: 14
  }

  Shape {
    id: glow
    // The exported login picture is opaque. End the glow before its left edge.
    width: Math.max(1, Math.min(560, welcome.middle - (welcome.stacked ? 96 : 265)))
    height: width
    y: welcome.band
    ShapePath {
      strokeWidth: -1
      fillGradient: RadialGradient {
        centerX: 0; centerY: 0
        focalX: 0; focalY: 0
        centerRadius: glow.width
        GradientStop { position: 0; color: "#adc9fd" }
        GradientStop { position: 0.5; color: "#789cec" }
        GradientStop { position: 1; color: "#5a7edc" }
      }
      PathRectangle { width: welcome.width; height: welcome.height - 2 * welcome.band }
    }
  }

  Rectangle {
    width: parent.width
    height: welcome.band
    color: "#00309c"
    Rectangle {
      anchors.bottom: parent.bottom
      width: parent.width
      height: 2
      gradient: Gradient {
        orientation: Gradient.Horizontal
        GradientStop { position: 0; color: "#6691e9" }
        GradientStop { position: 0.45; color: "#ffffff" }
        GradientStop { position: 1; color: "#2252b0" }
      }
    }
  }

  Rectangle {
    visible: !welcome.stacked
    x: welcome.middle
    y: welcome.band + 14
    width: 1
    height: Math.max(0, welcome.height - 2 * y)
    gradient: Gradient {
      GradientStop { position: 0; color: "#00ffffff" }
      GradientStop { position: 0.5; color: "#f0ffffff" }
      GradientStop { position: 1; color: "#00ffffff" }
    }
  }

  Column {
    anchors.right: parent.horizontalCenter
    anchors.rightMargin: welcome.stacked ? -width / 2 : 43
    anchors.verticalCenter: parent.verticalCenter
    anchors.verticalCenterOffset: welcome.stacked ? -73 : -8
    spacing: 22
    Image {
      x: welcome.stacked ? (parent.width - width) / 2 : parent.width - width
      source: welcome.picturePath
      width: welcome.stacked ? Math.min(190, welcome.height * 0.38) : 222
      height: width * 0.625
      fillMode: Image.PreserveAspectFit
      sourceSize: Qt.size(512, 320)
      mipmap: true
    }
    Label {
      x: welcome.stacked ? (parent.width - width) / 2 : parent.width - width
      visible: !welcome.stacked || welcome.height >= 440
      text: welcome.greeter ? qsTr("Welcome to Omarchy") : qsTr("Welcome back")
      font.pixelSize: welcome.stacked ? 18 : 21
      style: Text.Raised
      styleColor: "#3d5eb5"
    }
  }

  Rectangle {
    id: account
    width: welcome.fieldWidth + 148
    height: 91
    x: welcome.stacked ? Math.round((parent.width - width) / 2) : welcome.middle + 23
    y: Math.round((parent.height - height) / 2) + (welcome.stacked ? 65 : 0)
    radius: 8
    gradient: Gradient {
      orientation: Gradient.Horizontal
      GradientStop { position: 0; color: "#a6c1fc" }
      GradientStop { position: 0.88; color: "#005a7edc" }
    }
    Rectangle {
      anchors.fill: parent
      anchors.margins: 1
      radius: 7
      gradient: Gradient {
        orientation: Gradient.Horizontal
        GradientStop { position: 0; color: "#00309c" }
        GradientStop { position: 0.34; color: "#1c49b4" }
        GradientStop { position: 1; color: "#005a7edc" }
      }
    }
    Rectangle {
      x: 10; y: 12
      width: 61; height: 61
      radius: 7
      gradient: Gradient {
        GradientStop { position: 0; color: "#fffec2" }
        GradientStop { position: 0.6; color: "#ffcd41" }
        GradientStop { position: 1; color: "#ff9d05" }
      }
      Image {
        anchors.fill: parent
        anchors.margins: 3
        source: welcome.artwork ? welcome.artwork + "user.png" : ""
        mipmap: true
      }
    }
    Label {
      x: 82; y: 5
      width: parent.width - x - 10
      text: welcome.userName
      elide: Text.ElideRight
      font.pixelSize: 22
      style: Text.Raised
      styleColor: "#14388e"
    }
    Label {
      x: 82; y: 32
      text: qsTr("Type your password")
      font.pixelSize: 13
    }
  }

  Rectangle {
    x: welcome.fieldX + welcome.fieldWidth + 6
    y: welcome.fieldY
    width: welcome.fieldHeight; height: width
    radius: 6
    border.color: "white"
    border.width: 2
    gradient: Gradient {
      GradientStop { position: 0; color: arrow.pressed ? "#267e1e" : "#b7ed9f" }
      GradientStop { position: 0.34; color: arrow.containsMouse ? "#70d751" : "#62bd41" }
      GradientStop { position: 1; color: "#238015" }
    }
    Shape {
      anchors.centerIn: parent
      width: 16; height: 16
      ShapePath {
        strokeWidth: -1
        fillColor: "white"
        PathSvg { path: "M0 6.5 H10 L5.5 2 L8 0 L16 8 L8 16 L5.5 14 L10 9.5 H0 Z" }
      }
    }
    MouseArea {
      id: arrow
      anchors.fill: parent
      enabled: welcome.canSubmit
      hoverEnabled: true
      cursorShape: Qt.PointingHandCursor
      Accessible.name: welcome.greeter ? qsTr("Log on") : qsTr("Unlock")
      Accessible.role: Accessible.Button
      Accessible.onPressAction: welcome.submit()
      onClicked: welcome.submit()
    }
  }

  Rectangle {
    anchors.bottom: parent.bottom
    width: parent.width
    height: welcome.band
    gradient: Gradient {
      orientation: Gradient.Horizontal
      GradientStop { position: 0; color: "#00309c" }
      GradientStop { position: 1; color: "#355fbe" }
    }
    Rectangle {
      width: parent.width; height: 3
      gradient: Gradient {
        orientation: Gradient.Horizontal
        GradientStop { position: 0; color: "#355fae" }
        GradientStop { position: 0.36; color: "#f79938" }
        GradientStop { position: 0.55; color: "#ffbf62" }
        GradientStop { position: 1; color: "#5a7edc" }
      }
    }
    Row {
      x: 30
      anchors.verticalCenter: parent.verticalCenter
      spacing: 10
      Image {
        width: 30; height: 30
        source: welcome.artwork ? welcome.artwork + "lock.png" : ""
        mipmap: true
      }
      Label {
        anchors.verticalCenter: parent.verticalCenter
        font.pixelSize: 17
        text: welcome.greeter ? qsTr("Log on to Omarchy") : qsTr("Computer locked")
      }
    }
    Label {
      visible: !welcome.stacked
      x: welcome.middle + 42
      width: Math.max(0, welcome.middle - 190)
      anchors.verticalCenter: parent.verticalCenter
      wrapMode: Text.Wrap
      text: qsTr("Press Enter or click the arrow to continue.")
    }
  }
}
