import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.VectorImage
import QtQuick.Effects
import "../../Theme"
import "../../Misc/Button/"
import "../../ShellState/"
import "./LoginUserPage/"
import "./LoginAuthPage/"

import Quickshell.Services.Greetd 


Column {
  id: root


  signal submit() 

  property bool autoLoginTried: false

  function tryAutoLogin() {
    if (autoLoginTried)
      return
    if (Greetd.state != GreetdState.Inactive)
      return

    const user = ShellState.cache.lastGreeterUser
    const session = ShellState.cache.lastGreeterSession

    if (!user || !session)
      return

    autoLoginTried = true
    Greetd.createSession(user)
  }

  Component.onCompleted: tryAutoLogin()

  Connections {
    target: ShellState.cache

    function onLastGreeterUserChanged() {
      root.tryAutoLogin()
    }

    function onLastGreeterSessionChanged() {
      root.tryAutoLogin()
    }
  }

  Rectangle {
    width: parent.width
    height: content.implicitHeight

    radius: 12

    color: Theme.foreground
    border.color: Theme.border
    border.width: 1

    Column {
      id: content

      width: parent.width

      Item {
        width: parent.width
        height: 35

        Row {

          anchors.fill: parent
          anchors.leftMargin: 12

          spacing: 8

          Row {

            leftPadding: 6
            rightPadding: 6

            spacing: 12

            anchors.verticalCenter: parent.verticalCenter

            Item {
              width: 15
              height: 15

              anchors.verticalCenter: parent.verticalCenter

              VectorImage {
                id: backIcon
                source: "../../assets/icons/arrow-left.svg"
                preferredRendererType: VectorImage.CurveRenderer
                anchors.fill: parent
              }

              MultiEffect {
                anchors.fill: backIcon
                source: backIcon
                brightness: 1.0
                colorization: 1.0
                colorizationColor: Greetd.state == GreetdState.Authenticating? "#483D2E" : "#866F51"
              }

              MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                enabled: visible
                onPressed: {
                  Greetd.cancelSession()
                }
              }
            }

            Item {
              width: 15
              height: 15

              anchors.verticalCenter: parent.verticalCenter

              VectorImage {
                id: fowardIcon
                source: "../../assets/icons/arrow-right.svg"
                preferredRendererType: VectorImage.CurveRenderer
                anchors.fill: parent
              }

              MultiEffect {
                anchors.fill: fowardIcon
                source: fowardIcon
                brightness: 1.0
                colorization: 1.0
                colorizationColor: "#483D2E"
              }
            }
          }

          Text {
            anchors.verticalCenter: parent.verticalCenter

            text: qsTr("User")
            color:  Greetd.state == GreetdState.Inactive? Theme.fileHeaderTitleColor : Theme.breadcumbColor

            font.weight: Font.Medium

            leftPadding: 1
            rightPadding: 1
          }


          Text {
            anchors.verticalCenter: parent.verticalCenter

            text: qsTr("/")
            visible: Greetd.state == GreetdState.Authenticating

            font.weight: Font.Light
            color: Theme.breadcrumbSeparatorColor

            leftPadding: 1
            rightPadding: 1
          }

          Text {
            anchors.verticalCenter: parent.verticalCenter

            text: qsTr(Greetd.user || "kito" )
            visible: Greetd.state == GreetdState.Authenticating

            color: Theme.fileHeaderTitleColor

            leftPadding: 1
            rightPadding: 1
          }
        }

        Rectangle {
          anchors.verticalCenter: parent.bottom
          height: 1
          width: parent.width
          color: Theme.border
        }
      }

      LoginUserPage {
        id: loginUserPage

        visible: Greetd.state == GreetdState.Inactive
      }


      LoginAuthPage {
        id: loginAuthPage
        visible: Greetd.state == GreetdState.Authenticating || Greetd.state == GreetdState.ReadyToLaunch
      }

      Column {


        width: parent.width

        padding: 10
        topPadding: 0
        spacing: 10

        leftPadding: 30
        rightPadding: 30

        Rectangle { 
          anchors.left: parent.left
          anchors.right: parent.right

          anchors.leftMargin: 15
          anchors.rightMargin: 15



          height: 1
          color: Theme.border
        }

        Button {

          shadowMargin: 0
          backgroundColor: Theme.mainButtonColor
          anchors.right: parent.right
          anchors.margins: 30

          onClicked: {
            root.autoLoginTried = true
            root.submit()
            if (Greetd.state == GreetdState.Inactive) loginUserPage.submit()
            if (Greetd.state == GreetdState.Authenticating) loginAuthPage.submit()
          }

          Text {
            anchors.centerIn: parent
            text: qsTr("Login")
            color: Theme.text
          }
        }
      }
    }
  }

  Connections {
    target: Greetd

    function onReadyToLaunch() {
      launch.running = true
    }
  }


  Timer {
    id: launch
    interval: 400
    running: false
    onTriggered: Greetd.launch(["systemd-cat", "-t", "session", ShellState.selectedSessionExec])
  }
}
