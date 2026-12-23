import QtQuick
import "../../Themes"
import "utils.js" as Utils

Text {
    id: root

    required property int year
    required property int month

    text: Utils.monthOfYear(year, month)

    height: Theme.calendar.monthFontSize

    font.family: Theme.calendar.monthFontFamily
    font.pixelSize: Theme.calendar.monthFontSize
    font.bold: Theme.calendar.monthFontBold

    color: Theme.calendar.monthTextColor

    horizontalAlignment: Text.AlignHCenter
    verticalAlignment: Text.AlignVCenter
}