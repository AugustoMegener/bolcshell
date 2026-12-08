import QtQuick
import Quickshell.Networking 
import "../../Theme"
import QtQuick.Effects

Item {
  implicitWidth: 25
  implicitHeight: 25
  visible: Networking.connectivity == NetworkConnectivity.None


  Image {
    id: icon
    width: 16
    height: 16
    anchors.centerIn: parent
    source: "../../assets/icons/globe-off.svg"

    MultiEffect {
      anchors.fill: icon
      source: icon
      brightness: 1.0
      colorization: 1.0
      colorizationColor: Theme.dim //Theme.colorRed
    }
  }
}
