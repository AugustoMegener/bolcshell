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


  property bool isOpen: side == "left"? SideBarState.leftOpen : SideBarState.rightOpen

  onIsOpenChanged: {
    enableHyprAnimation(true)
    openDelay.running = true
    closeDelay.running = true
  }

  property bool canOpen: false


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
    hl.animation({ leaf = "windows", enabled = true, speed = ${ShellState.animationSpeedSec}, bezier = "Linear" })
    hl.animation({ leaf = "windowsMove", enabled = true, speed = ${ShellState.animationSpeedSec}, bezier = "Linear" })
    `])
  }



  Timer {
    id: openDelay
    interval: 20
    onTriggered: root.canOpen = root.isOpen
  }

  Timer {
    id: closeDelay
    interval: ShellState.animationSpeedSec * 100 + 20;
    onTriggered: root.enableHyprAnimation(false)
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

