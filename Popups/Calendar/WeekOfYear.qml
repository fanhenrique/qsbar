import QtQuick
import "../../Themes"
import "utils.js" as Utils


Column {
    id: root

    required property int year
    required property int month
    required property real cellSize

    width: root.cellSize
    spacing: Theme.calendar.cellSpacing

    Rectangle {
        width: root.cellSize
        height: root.cellSize
        radius: Theme.calendar.cellRadius
        color: Theme.calendar.weekOfYearCellColor

        Text {
            anchors.centerIn: parent
            
            text: "W"

            font.family: Theme.calendar.weekOfYearFontFamily
            font.pixelSize: Theme.calendar.weekOfYearFontSize
            font.bold: Theme.calendar.weekOfYearFontBold
            color: Theme.calendar.weekOfYearTextColor
        }
    }

    Repeater {
        model: Utils.weeksInMonth(root.year, root.month)

        delegate: Rectangle {
            required property int index

            width: root.cellSize
            height: root.cellSize
            radius: Theme.calendar.cellRadius
            color: Theme.calendar.weekOfYearCellColor

            Text {
                anchors.centerIn: parent

                text: Utils.weekNumber(
                    Utils.weekDate(root.year, root.month, index)
                )

                font.family: Theme.calendar.weekOfYearFontFamily
                font.pixelSize: Theme.calendar.weekOfYearFontSize
                font.bold: Theme.calendar.weekOfYearFontBold

                color: Theme.calendar.weekOfYearTextColor
            }
        }
    }
}