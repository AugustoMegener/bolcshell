import QtQuick
import "../../../Theme"
import QtQuick.Layouts
import "../../../SideBarPanel/SideBarToggle"
import "../../../Components/SectionBox/"
import "../../../Components/QuickSettings/"
import "../../../Components/BluetoothMenu/"
import "../../../Services/NotificationStatus/"
import "../../../Components/NotificationMenu/"

Rectangle {


  color: Theme.background




  /*Item {
    visible: false
    anchors.right: parent.right
    anchors.top: parent.top

    anchors.topMargin: 15
    anchors.bottomMargin: 10
    implicitWidth: 50
    implicitHeight: 30
    SideBarToggle {
      id: toggle
      anchors.centerIn: parent
      side: "right"
      visible: parent.width > 1
    }
  }*/

  ColumnLayout {

      visible: parent.width > 1
    anchors.top: parent.top
    anchors.bottom: parent.bottom
    anchors.left: parent.left

    anchors.topMargin: 15
    anchors.rightMargin: 10

    width: 292

    spacing: 8

    SectionBox {
      //visible: SideBarState.rightOpen

      tabBarSizeOffset: toggle.width 
      Layout.preferredHeight: parent.height / 3

      Layout.maximumHeight: parent.height / 3
      Layout.fillWidth: true

      sections: [
        QuickSettings {
          property string icon: "../../assets/icons/sliders-horizontal.svg"
          Layout.fillWidth: true
        },

        BluetoothMenu {

          property string icon: "../../assets/icons/bluetooth.svg"
          Layout.fillWidth: true
        }
      ]
    }

    Rectangle {
      implicitHeight: 1

      //visible: SideBarState.rightOpen

      Layout.fillWidth: true
      Layout.leftMargin: -10
      Layout.rightMargin: -10

      color: Theme.border
    }

    SectionBox {

      //visible: SideBarState.rightOpen
      Layout.fillWidth: true
      Layout.preferredHeight: parent.height / 3 * 2

      Layout.maximumHeight: parent.height / 3 * 2

      sections: [
        NotificationMenu {

          property string icon: "../../assets/icons/" + (NotificationStatus.trackedNotifications.values.length == 0? "bell" : "bell-dot") + ".svg"
          Layout.fillWidth: true

          Layout.fillHeight: true
        }
      ]
    }
  }
}
