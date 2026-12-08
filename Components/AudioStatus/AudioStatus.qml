import QtQuick
import QtQuick.VectorImage
import QtQuick.Shapes
import "../AudioStatus/AudioState"
import "../../Theme"

Item {
  id: root
  width: 20
  height: 20

  readonly property color tint: mouse.containsMouse ? Theme.dimHighlight : Theme.dim

  function recolor(item) {
    if (!item) return

    const entries = item.data
    if (entries) {
      for (let i = 0; i < entries.length; i++) {
        const entry = entries[i]
        if (entry && entry.strokeColor !== undefined && entry.fillColor !== undefined) {
          if (entry.strokeColor.a > 0) entry.strokeColor = root.tint
          if (entry.fillColor.a > 0) entry.fillColor = root.tint
        }
      }
    }

    const kids = item.children
    if (kids) {
      for (let j = 0; j < kids.length; j++) recolor(kids[j])
    }
  }

  onTintChanged: recolor(icon)

  VectorImage {
    id: icon
    anchors.fill: parent
    source: "../../assets/icons/" + (AudioState.muted ? "volume-off" : "volume-2") + ".svg"
    fillMode: VectorImage.PreserveAspectFit
    preferredRendererType: VectorImage.CurveRenderer

    onStatusChanged: {
      if (status === VectorImage.Ready) root.recolor(icon)
    }
  }

  MouseArea {
    id: mouse
    anchors.fill: parent
    cursorShape: Qt.PointingHandCursor
    hoverEnabled: true
    onClicked: {
      if (AudioState.sink && AudioState.sink.audio) {
        AudioState.sink.audio.muted = !AudioState.sink.audio.muted
      }
    }
    onWheel: (wheel) => {
      if (AudioState.sink && AudioState.sink.audio) {
        AudioState.sink.audio.volume = Math.min(1, Math.max(0, AudioState.sink.audio.volume + (wheel.angleDelta.y > 0 ? 0.01 : -0.01)))
      }
    }
  }
}
