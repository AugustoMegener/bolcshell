import QtQuick
import QtQuick.Layouts
import "../../SideBarPanel"
import "../../../ShellWindow/SideBar/SideBarToggle"
import "../../../Components/Ribbon/"
import "../../../Components/TmuxSessionManager/"
import "../../../MainMenu/"

SideBarPanel {
  id: sideBarRoot
  side: "left"


/* RowLayout {
    anchors.fill: parent
    anchors.topMargin: 5
    anchors.leftMargin: 10
    anchors.bottomMargin: 10
    spacing: 10

    ColumnLayout {
      Layout.fillHeight: true
      Item {
        Layout.preferredHeight: 50
        Layout.preferredWidth: 30
        SideBarToggle {
          anchors.centerIn: parent
          side: "left"
        }
      }
      Ribbon { }
    }

    ColumnLayout {
      visible: SideBarState.leftOpen
      Layout.fillWidth: true


      TmuxSessionManager {
        window: sideBarRoot
        managerEnabled: SideBarState.leftOpen
        Layout.fillWidth: true   
      }

    }
  }*/

}
