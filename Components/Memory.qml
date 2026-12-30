import QtQuick
import Quickshell
import Quickshell.Io
import "../Themes"
import "../Popups" as Popups

Item {
    id: root

    property string memoryScript: Quickshell.shellDir + "/scripts/memory.sh"

    property string memory: ""
    property string swap: ""

    implicitWidth: labelText.implicitWidth + Theme.memory.spacing + memoryText.implicitWidth
    implicitHeight: Math.max(labelText.implicitHeight, memoryText.implicitHeight)

    function updateMemory() {
        if (!updateMemoryProcess.running)
            updateMemoryProcess.running = true
    }

    function updateSwap() {
        if (!updateSwapProcess.running)
            updateSwapProcess.running = true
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

    MouseArea {
        anchors.fill: parent

        onClicked: memoryPopup.toggle()
    }

    Process {
        id: updateMemoryProcess

        command: [root.memoryScript, "memory"]

        stdout: StdioCollector {
            onStreamFinished: root.memory = this.text.trim()
        }
    }

    Process {
        id: updateSwapProcess

        command: [root.memoryScript, "swap"]

        stdout: StdioCollector {
            onStreamFinished: root.swap = this.text.trim()
        }
    }

    Timer {
        interval: Theme.memory.interval
        repeat: true
        running: true

        onTriggered: {
            root.updateMemory()
            root.updateSwap()
        }
    }

    Popups.Memory {
        id: memoryPopup

        target: root
        memory: root.memory
        swap: root.swap
    }

    Component.onCompleted: {
        root.updateMemory()
        root.updateSwap()
    }
}
