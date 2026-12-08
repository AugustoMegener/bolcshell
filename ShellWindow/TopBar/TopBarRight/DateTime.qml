import Quickshell
import QtQuick
import "../../../Theme"
import QtQuick.Effects

Row {

  spacing: 8;

   

  SystemClock {
    id: clock
    precision: SystemClock.Seconds
  }

  Row {
    spacing: 4

    Item {
      width: 15
      height: 15
      anchors.verticalCenter: parent.verticalCenter

      Image {
        id: calendarIcon
        source: "../../../assets/icons/calendar.svg"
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
      font.pixelSize: 14
    }
  }

  Row {
    spacing: 4

    Item {
      width: 15
      height: 15
      anchors.verticalCenter: parent.verticalCenter

      Image {
        id: clockIcon
        source: "../../../assets/icons/clock.svg"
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
      font.pixelSize: 14
    }
  }
}
