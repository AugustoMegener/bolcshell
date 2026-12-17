import QtQuick
import "../../Theme"
import "../../ShellState"
import "../../Misc/Border/"
import "../../MainMenu/"
import QtQuick.Layouts
import Quickshell.Hyprland

Item {
  id: borderWindow




  property bool hasTiledWindow: {
    const ws = Hyprland.focusedMonitor?.activeWorkspace
    if (!ws) return false
    return ws.toplevels.values.some(w => w.lastIpcObject?.floating === false)
  }

  Connections {
    target: Hyprland

    function onRawEvent(event) {
      const refreshOn = [
        "openwindow",         "closewindow",  "movewindow",   "movewindowv2",
        "changefloatingmode", "workspace",    "workspacev2",  "focusedmon"
      ]

      if (refreshOn.includes(event.name)) 
        Hyprland.refreshToplevels()
    }
  }

  Border {
    anchors.fill: parent
    animClose: false

    state: !borderWindow.hasTiledWindow && ShellState.started? "open" : ""

  visible: !(MainMenuState.isMainMenuActive && state == "open")

  }


}
