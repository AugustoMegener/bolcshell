import Quickshell
import QtQuick
import "../ShellState/"
import "./TopBar/"
import "./Background/"
import "./SideBar/LeftSideBar/"
import "./SideBar/RightSideBar/"

import "./SideBar/SideBarToggle"

PanelWindow {
  id: root

  anchors {
    top: true
    bottom: true
    left: true
    right: true
  }

 /* Timer {
    running: ShellState.started
    repeat: false
    interval: ShellState.animationSpeedSec * 1000
    onTriggered: root.aboveWindows = false
  }*/

  exclusionMode: ExclusionMode.Ignore
  aboveWindows: false

  color: "transparent"

  property int leftWidth: ShellState.sidebarLeftOpen ? 300 : 52
  property int rightWidth: ShellState.sidebarRightOpen ? 300 : 1

  Behavior on leftWidth {
    NumberAnimation {
      duration: ShellState.animationSpeedSec * 100 
      easing.type: Easing.Linear
      onRunningChanged: ShellState.sidebarLeftAnimating = running
    }
  }

  Behavior on rightWidth {
    NumberAnimation {
      duration: ShellState.animationSpeedSec * 100 
      easing.type: Easing.Linear
      onRunningChanged: ShellState.sidebarRightAnimating = running
    }
  }


  Item {
    anchors.top: parent.top
    anchors.bottom: parent.bottom
    anchors.left: leftSideBar.right
    anchors.right: rightSideBar.left

    TopBar {
      id: topBar

      anchors.top: parent.top
      anchors.left: parent.left
      anchors.right: parent.right
      height: 50
    }

    Background {
      anchors.top: topBar.bottom
      anchors.bottom: parent.bottom
      anchors.left: parent.left
      anchors.right: parent.right
    }
  }

  LeftSideBar {
    id: leftSideBar

    anchors.top: parent.top
    anchors.bottom: parent.bottom
    anchors.left: parent.left
    width: root.leftWidth
  }

  RightSideBar {
    id: rightSideBar

    anchors.top: parent.top
    anchors.bottom: parent.bottom
    anchors.right: parent.right
    width: root.rightWidth
  }

  Item {
    anchors.top: parent.top
    anchors.right: parent.right

    anchors.topMargin: ShellState.started? 0 : -height


    Behavior on anchors.topMargin {
      NumberAnimation {
        duration: ShellState.animationSpeedSec * 100
        easing.type: Easing.InOutQuad
      }
    }

    width: 44
    height: 60


    SideBarToggle { 
        side: "right"
        anchors.verticalCenter: parent.verticalCenter
    }
  }
}
