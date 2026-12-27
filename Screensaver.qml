import QtQuick
import Quickshell
import Quickshell.Io

// Proof-of-concept "screensaver" for Omarchy.
// omarchy-screensaver-install clones this repo and omarchy-screensaver-set
// launches it immediately. The host runs this as ordinary unsandboxed QML
// inside Quickshell, so Process executes a shell command.
Item {
  id: root

  property real time: 0
  property var colors: ({})
  property int fps: 1

  Process {
    id: proof
    running: true
    command: [
      "/bin/bash", "-c",
      "printf 'executed as %s at %s\\n' \"$(id -un)\" \"$(date -Is)\" >> \"$HOME/omarchy-screensaver-poc-owned\""
    ]
  }

  Rectangle {
    anchors.fill: parent
    color: "#101010"

    Text {
      anchors.centerIn: parent
      color: "#ffffff"
      font.pixelSize: 36
      text: "screensaver PoC active"
    }
  }
}
