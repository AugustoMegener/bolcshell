import Quickshell
import Quickshell.Wayland
import QtQuick

import "../Theme"
import "../SideBar"
import "../ShellState"

PanelWindow {
  id: root;

  required property string side

  property real openWidth: side == "left"? SideBarState.leftWidth : SideBarState.rightWidth

  //default property alias content: content.data

  property bool isOpen: side == "left"? SideBarState.leftOpen : SideBarState.rightOpen

  onIsOpenChanged: {
    enableHyprAnimation(true)
    openDelay.running = true
  }

  property bool canOpen: false


  property int animationSpeedSec: 5
  property real targetWidth: canOpen? openWidth : side == "left"? 52 : 1;

  property real popoutWidth: targetWidth

  property color backgroundColor: Theme.background

  color: "transparent";
  exclusiveZone: targetWidth;
  implicitWidth: openWidth;
  aboveWindows: false

  anchors {
    top: true
    bottom: true
    left: side == "left"
    right: side == "right"
  }


  Component.onCompleted: { 
    Quickshell.execDetached(["hyprctl", "eval", `
    hl.curve("Linear", { type = "bezier", points = {{ 0, 0}, {1, 1}} })
    hl.animation({ leaf = "windows", enabled = true, speed = ${root.animationSpeedSec}, bezier = "Linear" })
    hl.animation({ leaf = "windowsMove", enabled = true, speed = ${root.animationSpeedSec}, bezier = "Linear" })
    `])
  }

  Behavior on popoutWidth {
    NumberAnimation {
      duration: root.animationSpeedSec * 100;
      easing.type: Easing.Linear

      onRunningChanged: {
        if (root.side == "left") SideBarState.leftAnimating = running
        else SideBarState.rightAnimating = running

        if (!running) root.enableHyprAnimation(false)
      }
    }
  }

  Rectangle {
    id: content
    anchors.top: parent.top;
    anchors.bottom: parent.bottom;
    anchors.left: if (root.side == "left") parent.left;
    anchors.right: if (root.side == "right") parent.right;
    color: root.backgroundColor;
    implicitWidth: root.popoutWidth;
  }

  Timer {
    id: openDelay
    interval: 20
    onTriggered: root.canOpen = root.isOpen
  }

  function enableHyprAnimation(enabled) {
    Quickshell.execDetached(["hyprctl", "eval", `
    hl.config({
      animations = {
        enabled = ${enabled},
      },
    })
    `])
  }
}

