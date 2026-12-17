import Quickshell

import QtQuick

import "../MainMenu"
import "../Theme"
import "./PowerManager/"
import "../ShellState/"
import "../Misc/Border/"

PanelWindow {
  id: modal

  anchors {
    top: true
    bottom: true
    left: true
    right: true
  }

  property int animationSpeed: ShellState.animationSpeedSec * 300
  property bool isMainMenuOpen: MainMenuState.isMainMenuOpen
  property bool isOpen: false

  onIsMainMenuOpenChanged: {
    if (isMainMenuOpen)
      isOpen = true
    else
      closeDelay.start()
  }

  Timer {
    id: closeDelay
    repeat: false
    interval: modal.animationSpeed
    onTriggered: modal.isOpen = false
  }

  property bool started: ShellState.testing

  Timer {
    running: !modal.started
    interval: ShellState.animationSpeedSec * 1000 + modal.animationSpeed
    repeat: false
    onTriggered: modal.started = true
  }

  color: "transparent"
  visible: isOpen || !modal.started

  onVisibleChanged: MainMenuState.isMainMenuActive = visible

  focusable: true

  Border {
    anchors.fill: parent
    refWidth: modal.screen.width
    refHeight: modal.screen.height
    state: modal.isMainMenuOpen || !ShellState.started ? "" : "open"
    thicknessAnimSpeed: modal.animationSpeed / 2
    radiusAnimSpeed: modal.animationSpeed

    //openThickness: 0
  }


  PowerManager {
    id: card

    anchors.bottom: parent.bottom
    anchors.horizontalCenter: parent.horizontalCenter
    anchors.bottomMargin: !modal.isMainMenuOpen ? -height : 10

    opacity: modal.isMainMenuOpen ? 1 : 0

    radius: 12
    color: Theme.foreground
    border.color: Theme.border

    Behavior on anchors.bottomMargin {
      NumberAnimation {
        duration: modal.animationSpeed
        easing.type: Easing.InOutQuad
      }
    }

    Behavior on opacity {
      NumberAnimation {
        duration: modal.animationSpeed
        easing.type: Easing.InOutQuad
      }
    }
  }
}
