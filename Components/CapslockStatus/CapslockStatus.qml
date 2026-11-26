import QtQuick
import Quickshell.Io
import "../../Theme"
import QtQuick.Effects

Item {
  id: root
  implicitWidth: 25
  implicitHeight: 25
  property bool capsLockOn: false
  visible: capsLockOn

Process {
  command: ["xkb-monitor", "-j"]
  running: true
  stdout: SplitParser {
    onRead: data => {
      const obj = JSON.parse(data)
      if (obj.caps !== undefined) root.capsLockOn = obj.caps
    }
  }
}

  Rectangle {
    anchors.fill: parent
    radius: 12
    color: Theme.colorRed
    Image {
      id: icon
      width: 16
      height: 16
      anchors.centerIn: parent
      source: "../../assets/icons/case-upper.svg"
      MultiEffect {
        anchors.fill: icon
        source: icon
        brightness: 1.0
        colorization: 1.0
        colorizationColor: Theme.background
      }
    }
  }
}
