import QtQuick
import "../../Theme"
import "./TopBarLeft"
import "./TopBarRight"
import QtQuick.Layouts
import "../../ShellState/"


Rectangle {


  color: Theme.background

  Item {
    x: 10
    y: ShellState.started? 10 : -height
    width: parent.width - 20
    height: parent.height - 10



    Behavior on y {
      NumberAnimation {
        duration: ShellState.animationSpeedSec * 100
        easing.type: Easing.InOutQuad
      }
    }

    TopBarLeft {
      anchors.left: parent.left
      anchors.verticalCenter: parent.verticalCenter
      leftPadding: ShellState.sidebarLeftOpen? 15 : 0
    }

    TopBarRight {
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter
      rightPadding: ShellState.sidebarRightOpen? 15 : 0
    }
  }
}
