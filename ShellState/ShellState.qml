pragma Singleton
pragma ComponentBehavior: Bound

import Quickshell
import Quickshell.Io
import QtQuick
import Quickshell.Wayland
import Quickshell.Hyprland
import "../MainMenu/"
import Qt.labs.folderlistmodel

Singleton {
  id: root 

  property bool testing: Quickshell.env("TESTING") == 1


  property int sidebarLeftWidth: 300
  property int sidebarRightWidth: 300
  
  PersistentProperties {
    id: sidebarLeftOpenProp
    reloadableId: "value"

    property bool value: false
  }

  property alias sidebarLeftOpen: sidebarLeftOpenProp.value


  PersistentProperties {
    id: sidebarRightOpenProp
    reloadableId: "value"

    property bool value: false
  }

  property alias sidebarRightOpen: sidebarRightOpenProp.value


  property bool sidebarClickLock: false

  property bool sidebarLeftAnimating: false
  property bool sidebarRightAnimating: false

  property int animationSpeedSec: 5

  property bool completed: testing

  Timer {
    interval: 1
    running: !root.completed
    repeat: false
    onTriggered: root.completed = true
  }

  Component.onCompleted: {
    systemSectionIndex = Hyprland.focusedWorkspace ? Hyprland.focusedWorkspace.id : 0

  }

  property bool started: testing

  Timer {
    interval: root.animationSpeedSec * 1000
    running: !root.started
    repeat: false

    onTriggered: root.started = true
  }
  
  property bool sidebarsEnabled: true

  onSidebarsEnabledChanged: {
    ShellState.sidebarLeftOpen = false
    ShellState.sidebarRightOpen = false
  }

  property int systemSectionIndex

  property int visibleWorkspacesAmount: Math.max(4, ...Hyprland.workspaces.values.map((it) => { return it.id }))

  property int mainMenuIndex: visibleWorkspacesAmount

  onSystemSectionIndexChanged: {
    MainMenuState.isMainMenuOpen = systemSectionIndex == mainMenuIndex
  }

  property var cache: cacheFile.adapter

  FileView {
    id: cacheFile
    path: Quickshell.statePath("bolcshell.json")
    onAdapterUpdated: writeAdapter()
    onLoadFailed: error => {
      if (error == FileViewError.FileNotFound)
      writeAdapter()
    }
    adapter: JsonAdapter {
      property string lastGreeterUser: ""
      property string lastGreeterSession: ""
    }
  }

  property int selectedSessionIndex

  readonly property string selectedSessionPath: sessionFile.path

  readonly property string selectedSessionExec: {
    const match = /^Exec=(.*)$/m.exec(sessionFile.text())
    return match ? match[1].trim() : ""
  }

  readonly property var sessionDirs: (Quickshell.env("XDG_DATA_DIRS") || "/usr/local/share:/usr/share")
    .split(":")
    .filter(dir => dir.length > 0)
    .map(dir => dir + "/wayland-sessions")

  function collectSessions() {
    foundSessions.clear()
    const seen = new Set()
    for (let i = 0; i < scanners.count; i++) {
      const scanner = scanners.objectAt(i)
      for (let j = 0; j < scanner.count; j++) {
        const fileName = scanner.get(j, "fileName")
        if (seen.has(fileName))
        continue
        seen.add(fileName)
        foundSessions.append({ sessionPath: scanner.get(j, "filePath") })
      }
    }
  }

  property alias sessions: foundSessions

  ListModel {
    id: foundSessions
  }

  Instantiator {
    id: scanners
    model: root.sessionDirs

    delegate: FolderListModel {
      required property string modelData
      folder: "file://" + modelData
      nameFilters: ["*.desktop"]
      showDirs: false
      onCountChanged: root.collectSessions()
    }
  }


  FileView {
    id: sessionFile
    path: root.selectedSessionIndex >= 0 && root.selectedSessionIndex < foundSessions.count ? foundSessions.get(root.selectedSessionIndex).sessionPath : ""
  }

}
