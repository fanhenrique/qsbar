import QtQuick
import "../Themes"

Popup {
    id: root

    property string memory: ""
    property string swap: ""

    padding: Theme.memory.popupPadding

    contentItem: Component {
        Column {
            spacing: Theme.memory.spacing

            Row {
                spacing: Theme.memory.spacing

                Text {
                    width: 48
                    text: "Mem"
                    color: Theme.memory.textColor
                    font.pixelSize: Theme.memory.fontSize
                    font.bold: Theme.memory.fontBold
                    verticalAlignment: Text.AlignVCenter
                }

                Text {
                    text: root.memory ? root.memory + "%" : ""
                    color: Theme.memory.textColor
                    font.pixelSize: Theme.memory.fontSize
                    font.bold: Theme.memory.fontBold
                    verticalAlignment: Text.AlignVCenter
                }
            }

            Row {
                spacing: Theme.memory.spacing

                Text {
                    width: 48
                    text: "Swap"
                    color: Theme.memory.textColor
                    font.pixelSize: Theme.memory.fontSize
                    font.bold: Theme.memory.fontBold
                    verticalAlignment: Text.AlignVCenter
                }

                Text {
                    text: root.swap ? root.swap + "%" : ""
                    color: Theme.memory.textColor
                    font.pixelSize: Theme.memory.fontSize
                    font.bold: Theme.memory.fontBold
                    verticalAlignment: Text.AlignVCenter
                }
            }
        }
    }
}
