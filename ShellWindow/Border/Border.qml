import QtQuick
import "../../Theme"
import "../../ShellState"
import QtQuick.Layouts
import Quickshell.Hyprland

Item {
  id: borderWindow

  property bool hasTiledWindow: {
    const ws = Hyprland.focusedMonitor?.activeWorkspace
    if (!ws) return false
    return ws.toplevels.values.some(w => w.lastIpcObject?.floating === false)
  }

  Connections {
    target: Hyprland

    function onRawEvent(event) {
      const refreshOn = [
        "openwindow",         "closewindow",  "movewindow",   "movewindowv2",
        "changefloatingmode", "workspace",    "workspacev2",  "focusedmon"
      ]

      if (refreshOn.includes(event.name)) 
        Hyprland.refreshToplevels()
    }
  }

  ShaderEffect {
    id: shader
    anchors.fill: parent
    fragmentShader: Qt.resolvedUrl("../../assets/shaders/border.frag.qsb")

    visible: !borderWindow.hasTiledWindow

    property real thickness: borderWindow.height / 2 + 100 
    property real innerRadius: borderWindow.height / 2
    property real w: width
    property real h: height
    property color borderColor: Theme.background
    property real innerThickness: 1
    property color innerColor: Theme.border
    property real shadowSize: 25
    property color shadowColor: "transparent" // "#000000"

    states: State {
      name: "open"
      when: !borderWindow.hasTiledWindow && ShellState.started

      PropertyChanges {
        shader.thickness: 10.5
        shader.innerRadius: 12
      }
    }

    transitions: Transition {
      from: ""
      to: "open"

      NumberAnimation {
        property: "thickness"
      
        duration: ShellState.animationSpeedSec * 250
        easing.type: Easing.InOutCubic
      }

      NumberAnimation {
        property: "innerRadius"
        duration: ShellState.animationSpeedSec * 500
        easing.type: Easing.InOutCubic
      }
    }
  }

  Rectangle {
    anchors.fill: parent
    color: Theme.background

    visible: borderWindow.hasTiledWindow
  }
}
