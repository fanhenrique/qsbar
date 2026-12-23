import QtQuick
import "../../Themes"

Row {

    id: root

    required property int cellSize

    readonly property var dayWeekNames: ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"]
      
    spacing: Theme.calendar.cellSpacing

    Repeater {
        model: root.dayWeekNames

        delegate: Rectangle {
            required property string modelData

            width: root.cellSize
            height: root.cellSize
            radius: Theme.calendar.cellRadius
            color: Theme.calendar.dayOfWeekCellColor

            Text {
                anchors.centerIn: parent
                text: modelData

                font.family: Theme.calendar.dayOfWeekFontFamily
                font.pixelSize: Theme.calendar.dayOfWeekFontSize
                font.bold: Theme.calendar.dayOfWeekFontBold
                color: Theme.calendar.dayOfWeekTextColor
            }
        }
    }
}
