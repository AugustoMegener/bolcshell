pragma ComponentBehavior: Bound

import Quickshell.Hyprland
import QtQuick

import QtQuick.Effects
import "../../Theme"
import "../../ShellState/"

Item { 
  id: option

  anchors.verticalCenter: parent.verticalCenter

  required property int count 
  readonly property int index: count + 1

  readonly property bool isFocused: ShellState.systemSectionIndex == count
  required property bool isUrgent

  property bool blink: false

  required property color highlightColor
  required property string icon


  signal clicked()

  width: 33
  height: 33

  Rectangle { 
    id: wsContent

    anchors.fill: parent


    anchors.topMargin: !option.isFocused? (mouse.pressed ? 2 : mouse.containsMouse ? -3 : 0) : 0
    anchors.bottomMargin: !option.isFocused? (mouse.pressed ? -2 : mouse.containsMouse ? 3 : 0) : 0

    Behavior on anchors.topMargin {
      NumberAnimation {
        duration: 200
        easing.type: Easing.InOutQuad
      }
    }

    Behavior on anchors.bottomMargin {
      NumberAnimation {
        duration: 200
        easing.type: Easing.InOutQuad
      }
    }

    radius: 8
    border.width: 1
    border.color: option.isFocused ? option.highlightColor : Theme.transparent


    color: option.isFocused ? Theme.foreground : Theme.background

    layer.enabled: true
    layer.effect: ShaderEffect {
      property real w: wsContent.width - 2.0
      property real h: wsContent.height - 2.0
      property real offsetX: 1.0
      property real offsetY: 1.0
      property real radius: 8.0

      fragmentShader: option.isFocused ? "../../" + Theme.innershadowShader : ""
    }

    Image {
      id: icon
      source: option.icon
      width: 11;
      height: 11;

      anchors.centerIn: parent
    }

    Timer {
      interval: 450; 
      running: option.isUrgent; 
      repeat: true
      onTriggered: option.blink = !option.blink      
    }

    MultiEffect { 
      anchors.fill: icon
      source: icon
      brightness: 1.0
      colorization: 1.0
      colorizationColor: option.isFocused || (option.isUrgent && option.blink)? option.highlightColor : mouse.containsMouse? Theme.dimHighlight : Theme.dim
    }

    MouseArea {
      id: mouse
      anchors.fill: parent
      cursorShape: if (!option.isFocused) Qt.PointingHandCursor
      hoverEnabled: true
      onClicked: {

        ShellState.systemSectionIndex = option.count
        option.clicked()
      }

      z: 2
    }
  }
}
