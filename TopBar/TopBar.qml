import Quickshell
import Quickshell.Wayland
import QtQuick
import "../Theme"
import "./TopBarLeft"
import "./TopBarRight"
import "../SideBar"
import "../Components/TrayList"
import "../ShellState"

import "../SideBar/"

Variants {
  model: Quickshell.screens;

  PanelWindow { 
    id: topbar
    WlrLayershell.namespace: "topbar"
    anchors { top: true; left: true; right: true }

    required property var modelData;
    property int animationSpeedSec: 5

    aboveWindows: false
    implicitHeight: 50
    color: "transparent"
    screen: modelData




    width: modelData.width


    Rectangle {

      anchors.fill: parent
      /*anchors.top: parent.top
       anchors.bottom: parent.bottom
       anchors.left: parent.left


       width: parent.width */

       //anchors.leftMargin: SideBarState.leftOpen? SideBarState.leftWidth : 0


       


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


   }
 }
