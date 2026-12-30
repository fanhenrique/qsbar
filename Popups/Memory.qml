import QtQuick
import "../Themes"

Popup {
    id: root

    property string memoryPercent: ""
    property string memUsed: ""
    property string memTotal: ""
    property string swapPercent: ""
    property string swapUsed: ""
    property string swapTotal: ""

    implicitWidth: Theme.memory.popupWidth
    padding: Theme.memory.popupPadding

    contentItem: Component {
        Column {
            width: root.implicitWidth - (root.padding + root.borderWidth) * 2
            spacing: Theme.memory.popupSpacing

            Row {
                width: parent.width
                spacing: Theme.memory.popupSpacing

                Text {
                    width: Theme.memory.popupLabelWidth
                    text: "Mem"
                    color: Theme.memory.textColor
                    font.pixelSize: Theme.memory.popupFontSize
                    font.bold: Theme.memory.fontBold
                    verticalAlignment: Text.AlignVCenter
                }

                Text {
                    width: Theme.memory.popupPercentWidth
                    text: root.memoryPercent ? root.memoryPercent + "%" : ""
                    color: Theme.memory.textColor
                    font.pixelSize: Theme.memory.popupFontSize
                    font.bold: Theme.memory.fontBold
                    horizontalAlignment: Text.AlignRight
                    verticalAlignment: Text.AlignVCenter
                }

                Text {
                    width: parent.width - Theme.memory.popupLabelWidth -
                           Theme.memory.popupPercentWidth - parent.spacing * 2
                    text: root.memTotal ? root.memUsed + " / " + root.memTotal : ""
                    color: Theme.memory.textColor
                    font.pixelSize: Theme.memory.popupFontSize
                    font.bold: Theme.memory.fontBold
                    horizontalAlignment: Text.AlignRight
                    verticalAlignment: Text.AlignVCenter
                    elide: Text.ElideRight
                }
            }

            Row {
                width: parent.width
                spacing: Theme.memory.popupSpacing

                Text {
                    width: Theme.memory.popupLabelWidth 
                    text: "Swap"
                    color: Theme.memory.textColor
                    font.pixelSize: Theme.memory.popupFontSize
                    font.bold: Theme.memory.fontBold
                    verticalAlignment: Text.AlignVCenter
                }

                Text {
                    width: Theme.memory.popupPercentWidth
                    text: root.swapPercent ? root.swapPercent + "%" : ""
                    color: Theme.memory.textColor
                    font.pixelSize: Theme.memory.popupFontSize
                    font.bold: Theme.memory.fontBold
                    horizontalAlignment: Text.AlignRight
                    verticalAlignment: Text.AlignVCenter
                }

                Text {
                    width: parent.width - Theme.memory.popupLabelWidth -
                           Theme.memory.popupPercentWidth - parent.spacing * 2
                    text: root.swapTotal ? root.swapUsed + " / " + root.swapTotal : ""
                    color: Theme.memory.textColor
                    font.pixelSize: Theme.memory.popupFontSize
                    font.bold: Theme.memory.fontBold
                    horizontalAlignment: Text.AlignRight
                    verticalAlignment: Text.AlignVCenter
                    elide: Text.ElideRight
                }
            }
        }
    }
}
