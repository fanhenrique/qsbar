import QtQuick
import "../../Themes"
import "utils.js" as Utils

Grid {

    id: root

    required property int year
    required property int month
    required property date today
    required property real cellSize
    required property real gridWidth

    readonly property int firstDay: Utils.firstDayOfMonth(root.year, root.month)
    readonly property int dayCount: Utils.daysInMonth(root.year, root.month)
    readonly property int cellCount: Math.ceil((root.firstDay + root.dayCount) / 7) * 7

    columns: 7
    width: root.gridWidth
    columnSpacing: Theme.calendar.cellSpacing
    rowSpacing: Theme.calendar.cellSpacing

    Repeater {
        model: root.cellCount


        delegate: Item {
            required property int index

            readonly property int day: index - root.firstDay + 1
            readonly property bool validDay: day >= 1 && day <= root.dayCount
            readonly property bool isToday: validDay
                && day === root.today.getDate()
                && root.month === root.today.getMonth()
                && root.year === root.today.getFullYear()

            width: root.cellSize
            height: root.cellSize
            
            // Cell day
            Rectangle {
                visible: parent.validDay
                anchors.centerIn: parent

                width: root.cellSize
                height: root.cellSize
                radius: Theme.calendar.cellRadius

                color: parent.isToday
                    ? Theme.calendar.todayCellColor
                    : Theme.calendar.daysCellColor

                Text {
                    anchors.centerIn: parent
                    text: parent.parent.day

                    font.family: Theme.calendar.dayFontFamily
                    font.pixelSize: Theme.calendar.daysFontSize
                    font.bold: parent.parent.isToday
                        ? Theme.calendar.todayFontBold
                        : Theme.calendar.daysFontBold
                    color: parent.parent.isToday
                        ? Theme.calendar.todayTextColor
                        : Theme.calendar.daysTextColor
                }

            }
        }
    }
}