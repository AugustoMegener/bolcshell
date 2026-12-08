import QtQuick
import Quickshell.Io
import "../../Theme"
import QtQuick.Effects
import QtQuick.VectorImage

Item {
  id: root
  implicitWidth: 25
  implicitHeight: 25
  property bool capsLockOn: false
  opacity: capsLockOn ? 1 : 0

  readonly property real dpr: Screen.devicePixelRatio
  readonly property int texSize: Math.ceil(20 * dpr)

  Behavior on opacity {
    NumberAnimation {
      duration: 150
      easing.type: Easing.InOutQuad
    }
  }

  Process {
    command: ["sh", "-c", "while :; do cat /sys/class/leds/*::capslock/brightness 2>/dev/null | grep -q 1 && echo 1 || echo 0; sleep 0.25; done"]
    running: true
    stdout: SplitParser {
      onRead: data => root.capsLockOn = data.trim() === "1"
    }
  }

  VectorImage {
    id: icon
    x: Math.round((root.width - width) / 2)
    y: Math.round((root.height - height) / 2)
    width: 20
    height: 20
    source: "../../assets/icons/arrow-big-up-dash.svg"

    visible: false
    preferredRendererType: VectorImage.CurveRenderer

    layer.enabled: true
    layer.smooth: true
    layer.mipmap: false
    layer.textureSize: Qt.size(root.texSize, root.texSize)
  }

  MultiEffect {
    x: icon.x
    y: icon.y
    width: icon.width
    height: icon.height
    source: icon
    brightness: 1.0
    colorization: 1.0
    colorizationColor: Theme.dim
  }
}
