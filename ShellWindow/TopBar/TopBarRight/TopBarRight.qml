import QtQuick

import "../../../ShellState"
import "../../../Components/NetworkStatus/"
import "../../../Components/CapslockStatus/"
import "../../../Components/BatterySatus/"
import "../../../Components/AudioStatus/"
import "../../../Components/AudioStatus/AudioState/"
import "../../../Components/TrayList/"

Row {
  id: topBarLeft
  spacing: 8

  CapslockStatus {
    anchors.verticalCenter: parent.verticalCenter
  }

  NetworkStatus {

    anchors.verticalCenter: parent.verticalCenter
  }

  TrayList {
    panelWindow: Window.window
  }


  Rectangle {
    width: 2
    height: 20
    anchors.verticalCenter: parent.verticalCenter
    color: "transparent"
  }

  BatteryStatus {
    anchors.verticalCenter: parent.verticalCenter
  }

  AudioStatus {

    visible: AudioState.playing || AudioState.muted

    anchors.verticalCenter: parent.verticalCenter
  }

  DateTime {
    anchors.verticalCenter: parent.verticalCenter
  }

  /*SideBarToggle { 
    side: "right"
    anchors.verticalCenter: parent.verticalCenter
    visible: false // !ShellState.sidebarRightOpen && !SideBarState.rightAnimating
  }*/

  Item {
    height: parent.height
    width: ShellState.sidebarRightOpen? 0 : 36

    Behavior on width {
      NumberAnimation {
        duration: ShellState.animationSpeedSec * 100
        easing.type: Easing.Linear
      }
    }
  }
}
