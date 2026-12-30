pragma Singleton

import QtQuick

QtObject {
    id: root

    // Global colors
    readonly property color background: '#111111'
    readonly property color foreground: "#eceff4"
    readonly property color primary: "#0079b1"
    readonly property color urgent: "#bf616a"
    readonly property color warning: "#ebcb8b"
    readonly property color success: "#a3be8c"
    readonly property color borderColor: "#eceff4"

    // Default font
    readonly property color textColor: "#e4e4e4"
    readonly property int fontSizeSmall: 12
    readonly property int fontSize: 14
    readonly property int fontSizeLarge: 16
    
    // ############################
    // Components
    // ############################

    // Bar
    readonly property QtObject bar: QtObject {
        // Size
        readonly property int height: 36

        // Position (default = "top") -> "top" or "bottom"
        readonly property string position: "top"

        // Color
        readonly property color background: root.background
    }

    // Workspaces
    readonly property QtObject workspaces: QtObject {
        // Position
        readonly property int spacing: 0

        // Focused
        readonly property int widthFocused: 28
        readonly property int heightFocused: 28
        readonly property int radiusFocused: 8

        // Text
        readonly property color textColor: root.textColor
        readonly property int fontSize: root.fontSizeLarge
        readonly property bool fontBold: true

        // Colors
        readonly property color focused: root.primary
        readonly property color urgent: root.urgent
        readonly property color unfocused: "transparent"
    }

    // Component FocusedWindow
    readonly property QtObject focusedWindow: QtObject {

        // Size
        readonly property int width: 400
        
        // Text
        readonly property color textColor: root.textColor
        readonly property int fontSize: root.fontSize
        readonly property bool fontBold: true

        // Alignment
        readonly property int horizontalAlignment: Text.AlignLeft
        readonly property int verticalAlignment: Text.AlignVCenter
        
        // Text overflow
        readonly property int elide: Text.ElideMiddle
    }

    // Component Clock
    readonly property QtObject clock: QtObject {
        // Format
        readonly property string format: "dd/MM HH:mm"
        
        // Text
        readonly property color textColor: root.textColor
        readonly property int fontSize: root.fontSize
        readonly property bool fontBold: true

        // Interval (milliseconds)
        readonly property int interval: 1000
    }

    // Component Tray
    readonly property QtObject tray: QtObject {
        readonly property int iconWidth: 20
        readonly property int iconHeight: 20
        readonly property int spacing: 8
    }

      
    // ############################
    // Popups
    // ############################

    // Popup
    readonly property QtObject popup: QtObject {
        // Gap 
        readonly property int gap: 16
        
        // Color
        readonly property color color: root.background

        // Padding
        readonly property int padding: 2

        // Border
        readonly property int radius: 4
        readonly property int borderWidth: 2
        readonly property color borderColor: root.borderColor
        
        // Close the popup when clicking outside it
        readonly property bool grabFocus: true
    }

    // Menu
    readonly property QtObject menu: QtObject{
        // Colors
        readonly property color selectedColor: Theme.primary
        readonly property color hoverColor: "#434c5e"

        // Font
        readonly property int fontSize: Theme.fontSize
        readonly property color textColor: Theme.textColor
        readonly property bool fontBold: true

        // Positions
        readonly property int horizontalPadding: 24
        readonly property int spacing: 0

        // Sizes
        readonly property int height: 32
        readonly property int radius: 4
    }

    // Calendar
    readonly property QtObject calendar: QtObject {
        
        // Positions
        readonly property int padding: 4
        readonly property int monthSpacing: 8
        readonly property int weekOfYearSpacing: 4
        readonly property int cellSpacing: 2
        readonly property int cellSize: 32
        readonly property int cellRadius: 4

        // Font
        readonly property string fontFamily: "monospace"

        // Month
        readonly property string monthFontFamily: fontFamily
        readonly property int monthFontSize: 24
        readonly property bool monthFontBold: true
        readonly property color monthTextColor: root.textColor

        // Days of the week
        readonly property string dayOfWeekFontFamily: fontFamily
        readonly property int dayOfWeekFontSize: 14
        readonly property bool dayOfWeekFontBold: true
        readonly property color dayOfWeekTextColor: '#ecdb7c'
        readonly property color dayOfWeekCellColor: "#3b3b3b"

        // Week of the year
        readonly property bool weekOfYearShow: true
        readonly property string weekOfYearFontFamily: fontFamily
        readonly property int  weekOfYearFontSize: 14
        readonly property bool weekOfYearFontBold: true
        readonly property color weekOfYearTextColor: "#7cc7ec"
        readonly property color weekOfYearCellColor: "#17394a"
        
        // Days
        readonly property string dayFontFamily: fontFamily
        readonly property int daysFontSize: 14
        readonly property bool daysFontBold: false
        readonly property color daysTextColor: root.textColor
        readonly property color daysCellColor: "#2e2e2e"

        // Today (inherits dayFontSize from Days)
        readonly property bool todayFontBold: true
        readonly property color todayTextColor: "#000000"
        readonly property color todayCellColor: root.primary
    }

    //Memory
    readonly property QtObject memory: QtObject {

        // Font
        readonly property color textColor: root.textColor
        readonly property int fontSize: root.fontSize
        readonly property bool fontBold: true

        // Positions
        readonly property int spacing: 4

        // Popup
        readonly property int popupPadding: 10
        readonly property int popupWidth: 320
        readonly property int popupSpacing: 8
        readonly property int popupLabelWidth: 56
        readonly property int popupPercentWidth: 64
        readonly property int popupFontSize: Theme.fontSizeLarge

        // Interval (milliseconds)
        readonly property int interval: 5000
    }


    // Volume
    readonly property QtObject volume: QtObject {
        
        // Positions
        readonly property int widthVolumeText: 45

        // Muted
        readonly property color mutedColor: root.urgent

        // Font
        readonly property color textColor: root.textColor
        readonly property int fontSize: root.fontSize
        readonly property bool fontBold: true
    }

    // Microphone
    readonly property QtObject microphone: QtObject {
        
        // Positions
        readonly property int widthVolumeText: 45

        // Muted
        readonly property color mutedColor: Theme.urgent

        // Font
        readonly property color textColor: root.textColor
        readonly property int fontSize: root.fontSize
        readonly property bool fontBold: true
    }

}
