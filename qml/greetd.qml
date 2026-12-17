pragma ComponentBehavior: Bound

import Quickshell
import Quickshell.Services.Notifications 
import QtQuick

import QtQuick.Effects

import "./Theme"
import "./Greetd/LoginWindow/"
import "./ShellState/"
import Quickshell.Services.Greetd 
import "./MainMenu/PowerManager/"
import "./Theme/"

ShellRoot {



  Component.onCompleted: {

    if (Greetd.state == GreetdState.Inactive && ShellState.cache.lastGreeterUser && ShellState.cache.lastGreeterSession) {

      Greetd.createSession(ShellState.cache.lastGreeterUser)
    }
  }

  PanelWindow {

    focusable: true

    anchors {
      top: true
      bottom: true
      left: true
      right: true
    }

    color: "black"

    Behavior on color {
      ColorAnimation {
        from: "black"
        to: Theme.background
        duration: 350
      }
    }

    Component.onCompleted: {
      color = Theme.background
    }


    Row {
      id: timestamp
      spacing: 10

      anchors.horizontalCenter: parent.horizontalCenter
      anchors.top: parent.top
      anchors.margins: 15

      anchors.topMargin: -height




      Behavior on anchors.topMargin {
        NumberAnimation {
          duration: 350
          easing.type: Easing.InOutQuad
        }
      }

      Component.onCompleted: {
        anchors.topMargin = 15
      }

      SystemClock {
        id: clock
        precision: SystemClock.Seconds
      }

      Row {
        spacing: 4

        Item {
          width: 19
          height: 19
          anchors.verticalCenter: parent.verticalCenter

          Image {
            id: calendarIcon
            source: "./assets/icons/calendar.svg"
            anchors.fill: parent
          }

          MultiEffect {
            anchors.fill: calendarIcon
            source: calendarIcon
            brightness: 1.0
            colorization: 1.0
            colorizationColor: Theme.dim
          }
        }

        Text {
          text: Qt.formatDateTime(clock.date, "yyyy·MM·dd")

          color: Theme.dim
          font.pixelSize: 18
        }
      }

      Row {
        spacing: 4

        Item {
          width: 19
          height: 19
          anchors.verticalCenter: parent.verticalCenter

          Image {
            id: clockIcon
            source: "./assets/icons/clock.svg"
            anchors.fill: parent
          }

          MultiEffect {
            anchors.fill: clockIcon
            source: clockIcon
            brightness: 1.0
            colorization: 1.0
            colorizationColor: Theme.dim
          }
        }



        Text {
          text: Qt.formatDateTime(clock.date, "h'h'mm")

          color: Theme.dim
          font.pixelSize: 18
        }
      }
    }


    LoginWindow {
      id: loginWindow
      anchors.centerIn: parent
      width: 100

      opacity: 0

      onSubmit: {

        if (Greetd.state == GreetdState.Authenticating)  {

          parent.color = "black"
          timestamp.anchors.topMargin = -timestamp.anchors.height
          loginWindow.width = 100
          loginWindow.opacity = 0
          card.anchors.bottomMargin = -card.height
        }
      }

      Behavior on width {
        NumberAnimation {
          duration: 350
          easing.type: Easing.InOutQuad
        }
      }

      Behavior on height {
        NumberAnimation {
          duration: 35
          easing.type: Easing.InOutQuad
        }
      }


      Behavior on opacity {
        NumberAnimation {
          duration: 350
          easing.type: Easing.InOutQuad
        }
      }

      Component.onCompleted: {
        width = 450
        opacity = 1
      }

    }

    PowerManager {
      id: card


      anchors.bottom: parent.bottom
      anchors.horizontalCenter: parent.horizontalCenter

      anchors.bottomMargin: -height

      Behavior on anchors.bottomMargin {
        NumberAnimation {
          duration: 350
          easing.type: Easing.InOutQuad
        }
      }

      Component.onCompleted: {
        anchors.bottomMargin = 15
      }

      radius: 12
      color: Theme.foreground
      border.color: Theme.border

      simple: true
    }

    Connections {
      target: Greetd

      function onLaunched() {
      }
    }
  }

}
