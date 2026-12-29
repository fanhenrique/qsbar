import QtQuick
import Quickshell
import Quickshell.Io
import "../Themes"

Item {
    id: root

    property string memoryScript: Quickshell.shellDir + "/scripts/memory.sh"

    property string memory: ""

    implicitWidth: labelText.implicitWidth + Theme.memory.spacing + memoryText.implicitWidth
    implicitHeight: Math.max(labelText.implicitHeight, memoryText.implicitHeight)

    function updateMemory() {
        if (!updateMemoryProcess.running)
            updateMemoryProcess.running = true
    }
    
    Row {
        spacing: Theme.memory.spacing

        Text {
            id: labelText

            text: "Mem"
            font.pixelSize: Theme.memory.fontSize
            font.bold: Theme.memory.fontBold
            color: Theme.memory.textColor

            verticalAlignment: Text.AlignVCenter
            elide: Text.ElideRight
        }

        Text {
            id: memoryText

            text: root.memory ? root.memory + "%" : ""
            font.pixelSize: Theme.memory.fontSize
            font.bold: Theme.memory.fontBold
            color: Theme.memory.textColor

            horizontalAlignment: Text.AlignRight
            verticalAlignment: Text.AlignVCenter
        }
    }

    Process {
        id: updateMemoryProcess

        command: [root.memoryScript, "memory"]

        stdout: StdioCollector {
            onStreamFinished: root.memory = this.text.trim()
        }
    }

    Timer {
        interval: Theme.memory.interval
        repeat: true
        running: true

        onTriggered: root.updateMemory()
    }

    Component.onCompleted: root.updateMemory()
}