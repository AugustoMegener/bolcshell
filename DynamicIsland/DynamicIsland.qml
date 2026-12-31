import Quickshell
import QtQuick
import Quickshell.Wayland
import "../Theme"
import "../MainMenu/"
import "../ShellState"
import "."
import QtQuick.Effects


PanelWindow {
    implicitWidth: islandRect.width + 40
    implicitHeight: islandRect.height + 40
    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.layer: MainMenuState.isMainMenuActive?  WlrLayer.Overlay : WlrLayer.Top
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

                PropertyChanges {
                    islandRect.width: 50
                    islandRect.radius: 16
                    islandRect.color: "#1e1b18"
                }
                PropertyChanges {
                    logoOverlay.colorizationColor: Theme.activeAltColor
                    logoOverlay.y: 0
                    logoOverlay.opacity: 1
                }
            },
            State {
                name: DynamicIslandState.State.MainModding
                PropertyChanges {
                    islandRect.width: 50
                    islandRect.radius: 50
                    islandRect.color: Theme.activeAltLightColor
                    islandRect.layer.effect: null
                }
                PropertyChanges {
                    logoOverlay.colorizationColor: "white"
                    logoOverlay.opacity: 1
                    logoOverlay.width: 40
                    logoOverlay.height: 40
                }
                PropertyChanges {
                    image.width: 40
                    imageimage.height: 40
                }
            }
        ]

        transitions: Transition {
            from: "*"; to: "*"
            NumberAnimation { properties: "width,height,radius,y,opacity"; duration: 300; easing.type: Easing.InOutCubic }
            ColorAnimation { properties: "color,colorizationColor"; duration: 300 }
        }

        Image {
            id: image
            anchors.centerIn: parent
            width: 28
            height: 28
            sourceSize.width: width
            sourceSize.height: height
            source: `../assets/icons/distros-logo/${Theme.distroId}.svg`
        }

        MultiEffect {
            id: logoOverlay
            anchors.fill: image
            source: image
            brightness: 1.0
            colorization: 1.0
            colorizationColor: Theme.activeAltColor
        }
    }
}
