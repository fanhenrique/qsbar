import QtQuick
import "../Themes"

Popup {
    id: calendar

    implicitHeight: content.implicitHeight + contentMargin * 2
    implicitWidth: calendarWidth + contentMargin * 2

    property date currentDate: new Date()
    property int currentYear: currentDate.getFullYear()
    property int currentMonth: currentDate.getMonth()
    property date todayDate: new Date()
    property bool showWeekOfYear: Theme.calendar.showWeekOfYear

    readonly property var weekDays: ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"]
    readonly property int cellSpacing: Theme.calendar.cellSpacing
    readonly property int weekOfYearSpacing: Theme.calendar.weekOfYearSpacing
    readonly property int cellSize: Theme.calendar.cellSize

    readonly property real columnWidth: Math.max(weekTextMetrics.width, dayTextMetrics.width, cellSize)
    readonly property real dayColumnWidth: columnWidth
    readonly property real weekColumnWidth: columnWidth

    readonly property real daysWidth: dayColumnWidth * 7 + cellSpacing * 6

    readonly property real calendarWidth: showWeekOfYear ? weekColumnWidth + weekOfYearSpacing + daysWidth : daysWidth

    TextMetrics {
        id: weekTextMetrics
        text: "xxx"
        font.family: Theme.calendar.fontFamily
        font.pixelSize: Theme.calendar.weekDayFontSize
        font.bold: Theme.calendar.weekDayFontBold
    }

    TextMetrics {
        id: dayTextMetrics
        text: "xx"
        font.family: Theme.calendar.fontFamily
        font.pixelSize: Theme.calendar.dayFontSize
        font.bold: Theme.calendar.dayFontBold
    }

    function monthName() {
        const date = new Date(currentYear, currentMonth, 1)
        return date.toLocaleDateString(Qt.locale(), "MMMM yyyy")
    }

    function daysInMonth() {
        return new Date(currentYear, currentMonth + 1, 0).getDate()
    }

    function firstDayOfMonth() {
        return new Date(currentYear, currentMonth, 1).getDay()
    }

    function weekNumber(date) {
        const value = new Date(Date.UTC(date.getFullYear(), date.getMonth(), date.getDate()))
        const day = value.getUTCDay() || 7
        value.setUTCDate(value.getUTCDate() + 4 - day)
        const yearStart = new Date(Date.UTC(value.getUTCFullYear(), 0, 1))
        return Math.ceil((((value - yearStart) / 86400000) + 1) / 7)
    }

    function weekDate(row) {
        return new Date(currentYear, currentMonth, row * 7 - firstDayOfMonth() + 1)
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

        Text {
            id: month

            width: calendar.calendarWidth
            height: Theme.calendar.monthFontSize
            text: calendar.monthName()
            font.family: Theme.calendar.fontFamily
            font.pixelSize: Theme.calendar.monthFontSize
            font.bold: Theme.calendar.monthFontBold
            color: Theme.calendar.monthTextColor
            verticalAlignment: Text.AlignVCenter
            horizontalAlignment: Text.AlignHCenter
        }

        Row {
            width: calendar.calendarWidth
            spacing: weekOfYearSpacing

            Column {
                visible: calendar.showWeekOfYear
                width: calendar.weekColumnWidth
                spacing: calendar.cellSpacing

                Rectangle {
                    id: weekHeader

                    width: calendar.weekColumnWidth
                    height: calendar.columnWidth
                    radius: Theme.calendar.todayRadius
                    color: Theme.calendar.weekOfYearCellColor

                    Text {
                        anchors.centerIn: parent
                        text: "W"
                        color: Theme.calendar.weekOfYearTextColor
                        font.family: Theme.calendar.fontFamily
                        font.pixelSize: Theme.calendar.weekDayFontSize
                        font.bold: Theme.calendar.weekDayFontBold
                    }
                }

                Repeater {
                    model: Math.ceil((calendar.firstDayOfMonth() + calendar.daysInMonth()) / 7)

                    delegate: Rectangle {
                        required property int index

                        width: calendar.weekColumnWidth
                        height: calendar.columnWidth
                        radius: Theme.calendar.todayRadius
                        color: Theme.calendar.weekOfYearCellColor

                        Text {
                            anchors.centerIn: parent
                            text: calendar.weekNumber(calendar.weekDate(index))
                            color: Theme.calendar.weekOfYearTextColor
                            font.family: Theme.calendar.fontFamily
                            font.pixelSize: Theme.calendar.weekDayFontSize
                            font.bold: Theme.calendar.weekDayFontBold
                        }
                    }
                }
            }

            Column {
                width: calendar.daysWidth
                spacing: calendar.cellSpacing

                Row {
                    spacing: calendar.cellSpacing

                    Repeater {
                        model: calendar.weekDays

                        delegate: Rectangle {
                            required property string modelData

                            width: calendar.dayColumnWidth
                            height: calendar.columnWidth
                            radius: Theme.calendar.todayRadius
                            color: Theme.calendar.weekDayCellColor

                            Text {
                                anchors.centerIn: parent
                                text: modelData
                                color: Theme.calendar.weekDayTextColor
                                font.family: Theme.calendar.fontFamily
                                font.pixelSize: Theme.calendar.weekDayFontSize
                                font.bold: Theme.calendar.weekDayFontBold
                            }
                        }
                    }
                }

                Grid {
                    columns: 7
                    width: calendar.daysWidth
                    columnSpacing: calendar.cellSpacing
                    rowSpacing: calendar.cellSpacing

                    Repeater {
                        model: Math.ceil((calendar.firstDayOfMonth() + calendar.daysInMonth()) / 7) * 7

                        delegate: Item {
                            required property int index

                            readonly property int day: index - calendar.firstDayOfMonth() + 1
                            readonly property bool validDay: day >= 1 && day <= calendar.daysInMonth()
                            readonly property bool today: validDay && day === calendar.todayDate.getDate() && calendar.currentMonth === calendar.todayDate.getMonth() && calendar.currentYear === calendar.todayDate.getFullYear()

                            width: calendar.dayColumnWidth
                            height: calendar.columnWidth

                            Rectangle {
                                visible: parent.validDay
                                anchors.centerIn: parent
                                width: calendar.columnWidth
                                height: calendar.columnWidth
                                radius: Theme.calendar.todayRadius
                                color: parent.today ? Theme.calendar.todayColor : Theme.calendar.dayCellColor

                                Text {
                                    anchors.centerIn: parent
                                    text: parent.parent.day
                                    color: parent.parent.today ? Theme.calendar.todayTextColor : Theme.calendar.dayTextColor
                                    font.family: Theme.calendar.fontFamily
                                    font.pixelSize: Theme.calendar.dayFontSize
                                    font.bold: parent.parent.today ? Theme.calendar.todayFontBold : Theme.calendar.dayFontBold
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}