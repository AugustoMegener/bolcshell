import Quickshell
import QtQuick

PanelWindow {

  anchors {
    top: true
    bottom: true
    right: true
    left: true
  }

  exclusionMode: ExclusionMode.Ignore
  aboveWindows: false

  Image {
    anchors.fill: parent
    source: "../assets/wallpapers/1.png"
  }
}
