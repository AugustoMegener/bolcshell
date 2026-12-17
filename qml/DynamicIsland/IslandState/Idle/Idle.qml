import Quickshell
import QtQuick
import Quickshell.Wayland
import "../../../Theme"
import "../../IslandState"
import QtQuick.Effects

Item {
  implicitWidth: 50
  implicitHeight: 50

  Image {
    id: icon
    anchors.centerIn: parent
    sourceSize.width: width
    sourceSize.height: height
    width: 28
    height: 28
    source: `../../../assets/icons/distros-logo/${Theme.distroId}.svg`
  }

  MultiEffect {
    anchors.fill: icon
    source: icon
    brightness: 1.0
    colorization: 1.0
    colorizationColor:  Theme.activeAltColor
  }
}
