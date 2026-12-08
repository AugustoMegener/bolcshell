    pragma Singleton
import Quickshell
import QtQuick

Singleton {
  property int leftWidth: 300
  property int rightWidth: 300
  property bool leftOpen: false
  property bool rightOpen: false
  property bool clickLock: false

  property bool leftAnimating: false
  property bool rightAnimating: false
}  
