import QtQuick
import ".."
import "../../Themes"

Popup {
    id: root
    padding: Theme.calendar.padding

    implicitHeight: content.implicitHeight + contentMargin * 2
    implicitWidth: calendarWidth + contentMargin * 2

    property date currentDate: new Date()
    property int currentYear: currentDate.getFullYear()
    property int currentMonth: currentDate.getMonth()
    property date todayDate: new Date()
    property bool weekOfYearShow: Theme.calendar.weekOfYearShow

    readonly property int cellSpacing: Theme.calendar.cellSpacing
    readonly property int weekOfYearSpacing: Theme.calendar.weekOfYearSpacing
    readonly property int cellSize: Theme.calendar.cellSize

    readonly property real columnWidth: Math.max(dayOfWeekTextMetrics.width, daysTextMetrics.width, cellSize)
    readonly property real daysWidth: columnWidth * 7 + cellSpacing * 6
    readonly property real calendarWidth: weekOfYearShow ? columnWidth + weekOfYearSpacing + daysWidth : daysWidth

    TextMetrics {
        id: dayOfWeekTextMetrics
        text: "xxx"
        font.family: Theme.calendar.dayOfWeekFontFamily
        font.pixelSize: Theme.calendar.dayOfWeekFontSize
        font.bold: Theme.calendar.dayOfWeekFontBold
    }

    TextMetrics {
        id: daysTextMetrics
        text: "xx"
        font.family: Theme.calendar.dayFontFamily
        font.pixelSize: Theme.calendar.daysFontSize
        font.bold: Theme.calendar.daysFontBold
    }


    function resetDate() {
        const now = new Date()

        todayDate = now
        currentDate = now
    }

    onVisibleChanged: {
        if (visible)
            resetDate()
    }

    Column {
        id: content

        anchors.centerIn: parent
        spacing: Theme.calendar.monthSpacing

        Month {
            width: root.calendarWidth
            year: root.currentYear
            month: root.currentMonth
        }

        Row {
            width: root.calendarWidth
            spacing: weekOfYearSpacing

                WeekOfYear {
                    visible: root.weekOfYearShow
                    year: root.currentYear
                    month: root.currentMonth
                    cellSize: root.columnWidth
                }

            Column {
                width: root.daysWidth
                spacing: root.cellSpacing

                DayOfWeek {
                   cellSize: root.columnWidth
                }

                DaysGrid {
                    year: root.currentYear
                    month: root.currentMonth
                    today: root.todayDate
                    cellSize: root.columnWidth
                    gridWidth: root.daysWidth
                    
                }
            }
        }
    }
}