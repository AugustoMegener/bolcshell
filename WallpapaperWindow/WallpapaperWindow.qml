import Quickshell
import QtQuick
import "../ShellState/"

PanelWindow {

  color: "transparent"

  anchors {
    top: true
    bottom: true
    right: true
    left: true
  }

  exclusionMode: ExclusionMode.Ignore
  aboveWindows: false

  Image {
    visible: ShellState.completed
    anchors.fill: parent
    source: "../assets/wallpapers/1.png"
  }
}
