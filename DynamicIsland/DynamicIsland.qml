import Quickshell
import QtQuick
import Quickshell.Wayland
import "../Theme"
import "../MainMenu/"
import "../ShellState"
import "."
import QtQuick.Effects


PanelWindow {
    width: islandRect.width + 40
    height: islandRect.height + 40
    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.layer: MainMenuState.isMainMenuOpen?  WlrLayer.Overlay : WlrLayer.Top
    color: "transparent"

    Rectangle {
        id: islandRect
        anchors.horizontalCenter: parent.horizontalCenter
        color: "#1e1b18"
        border.color: Theme.activeAltColor
        radius: 16
        width: 50
        height: 50

        anchors.top: parent.top

        anchors.topMargin: ShellState.started? 0 : -height

        Behavior on anchors.topMargin {
            NumberAnimation {
                duration: 250
                easing.type: Easing.InOutQuad
            }
        }

        state: DynamicIslandState.state

        states: [
            State {
                name: DynamicIslandState.State.Idle
                PropertyChanges { target: islandRect; width: 50; radius: 16; color: "#1e1b18" }
                PropertyChanges { target: logoOverlay; color: Theme.activeAltColor; y: 0; opacity: 1 }
            },
            State {
                name: DynamicIslandState.State.MainModding
                PropertyChanges {
                  target: islandRect;
                  width: 50;
                  radius: 50;
                  color: Theme.activeAltLightColor
                  layer.effect: null
                }
                PropertyChanges { target: logoOverlay; color: "white"; opacity: 1; width: 40; height: 40;  }
                PropertyChanges { target: icon; width: 40; height: 40;  }
            }
        ]

        transitions: Transition {
            from: "*"; to: "*"
            NumberAnimation { properties: "width,height,radius,y,opacity"; duration: 300; easing.type: Easing.InOutCubic }
            ColorAnimation { properties: "color"; duration: 300 }
        }

        Image {
            id: icon
            anchors.centerIn: parent
            width: 28
            height: 28
            sourceSize.width: width
            sourceSize.height: height
            source: `../assets/icons/distros-logo/${Theme.distroId}.svg`
        }

        MultiEffect {
            id: logoOverlay
            anchors.fill: icon
            source: icon
            brightness: 1.0
            colorization: 1.0
            colorizationColor: Theme.activeAltColor
        }
    }
}
