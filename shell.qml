//@ pragma UseQApplication
pragma ComponentBehavior: Bound
import Quickshell
import QtQuick
import "./Panel/TopBarPanel"
import "./KeyboardRgb.qml"
import "./Panel/SideBarPanel/SideBarPanelLeft"
import "./Panel/SideBarPanel/SideBarPanelRight"
import "./MainMenu/"
import "./DynamicIsland/"
import "./ShellWindow/"
import "./GreetingsWindow"
import "./WallpapaperWindow/"

ShellRoot { 
  id: root 

  MainMenuShortcut {} 

  WallpapaperWindow {}

  SideBarPanelRight {

  }
  SideBarPanelLeft {

  }

  /*Variants {
    model: Quickshell.screens
    delegate: Component {
      Border {
        required property ShellScreen modelData
        screen: modelData
      }
    }
  }*/


  TopBarPanel {}

  ShellWindow {

  }

  MainMenu {} 

  GreetingsWindow {}

  DynamicIsland {  
    anchors { top: true } 
    margins.top: 5
  }

  KeyboardRgb {}
} 



