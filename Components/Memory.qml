import QtQuick
import Quickshell
import Quickshell.Io
import "../Themes"
import "../Popups" as Popups

Item {
    id: root

    property string memoryScript: Quickshell.shellDir + "/scripts/memory.sh"

    property string memoryPercent: ""
    property string memUsed: ""
    property string memTotal: ""
    property string swapPercent: ""
    property string swapUsed: ""
    property string swapTotal: ""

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

            text: root.memoryPercent ? root.memoryPercent + "%" : ""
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

        command: [root.memoryScript, "status"]

        stdout: StdioCollector {
            onStreamFinished: {
                const fields = this.text.trim().split("\t")

                if (fields.length < 6)
                    return

                root.memoryPercent = fields[0]
                root.memUsed = fields[1]
                root.memTotal = fields[2]
                root.swapPercent = fields[3]
                root.swapUsed = fields[4]
                root.swapTotal = fields[5]
            }
        }
    }

    Timer {
        interval: Theme.memory.interval
        repeat: true
        running: true

        onTriggered: root.updateMemory()
    }

    Popups.Memory {
        id: memoryPopup

        target: root
        memoryPercent: root.memoryPercent
        memUsed: root.memUsed
        memTotal: root.memTotal
        swapPercent: root.swapPercent
        swapUsed: root.swapUsed
        swapTotal: root.swapTotal
    }

    Component.onCompleted: root.updateMemory()
}
