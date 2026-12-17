import QtQuick
import "../../../Theme"
import QtQuick.Layouts
import "../SideBarToggle"
import "../../../Components/Ribbon/"
import "../../../Components/TmuxSessionManager/"
import "../../../ShellState"

Rectangle {

  id: root

  color: Theme.background

  Item {

    anchors.fill: parent

    anchors.topMargin: 5
    anchors.leftMargin: ShellState.started? 10 : -fixedPart.width
    anchors.bottomMargin: 10


    Behavior on anchors.leftMargin {
      NumberAnimation {
        duration: ShellState.animationSpeedSec * 100
        easing.type: Easing.InOutQuad
      }
    }

    ColumnLayout {
      id: fixedPart

      z: 1

      height: parent.height

      Item {
        Layout.preferredHeight: 50
        Layout.preferredWidth: 30
        SideBarToggle {
          anchors.centerIn: parent
          side: "left"
        }
      }
      Ribbon {
      }
    }

    ColumnLayout {

      z: 0

      anchors.right: parent.right
      anchors.top: parent.top
      anchors.bottom: parent.bottom

      visible: root.width > 52
      width: 300 - 62

      TmuxSessionManager {
        managerEnabled: ShellState.sidebarLeftOpen
      }
    }
  }
}
