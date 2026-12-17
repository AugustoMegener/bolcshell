pragma ComponentBehavior: Bound
import Quickshell
import QtQuick
import "../ShellState/"
import "../Theme/"

PanelWindow {
  id: root
  anchors {
    top: true
    bottom: true
    left: true
    right: true
  }
  exclusionMode: ExclusionMode.Ignore
  color: "transparent"

  property int animationSpeed: ShellState.animationSpeedSec * 300


  visible: text.opacity > 0

  Item {
    anchors.fill: parent


    Text {
      id: text
      anchors.centerIn: parent
      text: qsTr("Welcome, " + Quickshell.env("USER") + "!")
      font.pointSize: 40
      color: ShellState.completed? Theme.text : "white"
      opacity: ShellState.completed && !ShellState.started? 1 : 0

      Behavior on color {
        ColorAnimation {
          duration: root.animationSpeed
        }
      }

      Behavior on opacity {
        NumberAnimation {
          duration: root.animationSpeed
          easing.type: Easing.InOutQuad
        }
      }
    }

  }
}
