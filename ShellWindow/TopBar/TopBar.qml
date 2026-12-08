import QtQuick
import "../../Theme"
import "./TopBarLeft"
import "./TopBarRight"
import QtQuick.Layouts
import "../../SideBarPanel/"


Rectangle {


  color: Theme.background

  Item {
    x: 10
    y: 10
    width: parent.width - 20
    height: parent.height - 10

    TopBarLeft {
      anchors.left: parent.left
      anchors.verticalCenter: parent.verticalCenter
      leftPadding: SideBarState.leftOpen? 15 : 0
    }

    TopBarRight {
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter
      rightPadding: SideBarState.rightOpen? 15 : 0
    }
  }
}
