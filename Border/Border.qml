import Quickshell
import Quickshell.Wayland
import QtQuick
import Quickshell.Hyprland
import "./../Misc/CRTFilter"
import "../Theme"
import "../ShellState"


Scope {
  required property ShellScreen screen



  PanelWindow {
    id: borderWindow

    Connections {
      target: Hyprland
      function onRawEvent(event) {
        if (event.name === "openwindow" || event.name === "closewindow"
        || event.name === "changefloatingmode" || event.name === "movewindow") {
          Hyprland.refreshToplevels()
        }
      }
    }


    WlrLayershell.namespace: "border"
    aboveWindows: false
    WlrLayershell.exclusionMode: ExclusionMode.Normal
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
    color: "transparent"
    surfaceFormat.opaque: false
    anchors { top: true; bottom: true; left: true; right: true }




   }

  }
