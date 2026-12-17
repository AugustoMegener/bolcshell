import QtQuick
import "../../../Misc/Button/"
import "../../../Theme/"
import Quickshell

import QtQuick.Effects


Button {
  id: menuOption
  required property string label
  required property url iconPath
  required property color buttonLightColor
  required property int buttonRadius
  required property string command

  property bool hasRadiusLeft: false
  property bool hasRadiusRight: false

  buttonInsetShadowSize: 3
  radiusLeft: menuOption.hasRadiusLeft ? 20 : 0
  radiusRight: menuOption.hasRadiusRight ? 20 : 0

  onClicked: {
    Quickshell.execDetached(["sh", "-c", "sleep 0.75 &&" + menuOption.command])
  }


  Item {
    anchors.centerIn: parent
    width: 18
    height: 18
    opacity: 0.75

    Image {
      id: icon
      anchors.fill: parent
      visible: false
      fillMode: Image.PreserveAspectFit
      sourceSize.width: width
      sourceSize.height: height
      source: "../../../assets/icons/" + menuOption.iconPath
    }

    MultiEffect {
      anchors.fill: icon
      source: icon
      brightness: 1.0
      colorization: 1.0
      colorizationColor: Theme.text
    }
  }
}
