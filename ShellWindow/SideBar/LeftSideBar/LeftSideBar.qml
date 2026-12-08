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
    anchors.leftMargin: 10
    anchors.bottomMargin: 10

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
