import QtQuick
import "../../Theme"
import "../../ShellState"

ShaderEffect {
  id: shader
  fragmentShader: Qt.resolvedUrl("../../assets/shaders/border.frag.qsb")

  property int openThickness: 10
  property int openRadius: 10

  property bool animOpen: true
  property bool animClose: true

  property int thicknessAnimSpeed: ShellState.animationSpeedSec * 250
  property int radiusAnimSpeed: ShellState.animationSpeedSec * 500

  property real refWidth: parent.width
  property real refHeight: parent.height

  property real verticalThickness: refWidth / 2 * 1.2
  property real horizontalThickness: refHeight / 2 * 1.2
  property real innerRadius: refHeight / 2
  property real w: width
  property real h: height
  property color borderColor: Theme.background
  property real innerThickness: 1
  property color innerColor: Theme.border
  property real shadowSize: 24
  property color shadowColor: "#000000"

  states: State {
    name: "open"

    PropertyChanges {
      shader.verticalThickness: shader.openThickness
      shader.horizontalThickness: shader.openThickness
      shader.innerRadius: shader.openRadius
    }
  }

  transitions: [
    Transition {
      enabled: shader.animOpen

      from: ""
      to: "open"

      NumberAnimation {
        property: "verticalThickness"

        duration: shader.thicknessAnimSpeed
        easing.type: Easing.InOutCubic
      }

      NumberAnimation {
        property: "horizontalThickness"

        duration: shader.thicknessAnimSpeed
        easing.type: Easing.InOutCubic
      }

      NumberAnimation {
        property: "innerRadius"
        duration: shader.radiusAnimSpeed
        easing.type: Easing.InOutCubic
      }
    },

    Transition {
      enabled: shader.animClose

      from: "open"
      to: ""

      NumberAnimation {
        property: "verticalThickness"

        duration: shader.thicknessAnimSpeed
        easing.type: Easing.InOutCubic
      }

      NumberAnimation {
        property: "horizontalThickness"

        duration: shader.thicknessAnimSpeed
        easing.type: Easing.InOutCubic
      }

      NumberAnimation {
        property: "innerRadius"
        duration: shader.radiusAnimSpeed
        easing.type: Easing.InOutCubic
      }
    }
  ]
}
