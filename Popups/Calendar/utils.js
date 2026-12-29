.pragma library

function firstDayOfMonth(year, month) {
    return new Date(year, month, 1).getDay()
}

function daysInMonth(year, month) {
    return new Date(year, month + 1, 0).getDate()
}

function weeksInMonth(year, month) {
    return Math.ceil((firstDayOfMonth(year, month) + daysInMonth(year, month)) / 7)
}

function weekNumber(date) {
    const value = new Date(Date.UTC(date.getFullYear(), date.getMonth(), date.getDate()))
    const day = value.getUTCDay() || 7

    value.setUTCDate(value.getUTCDate() + 4 - day)

    const yearStart = new Date(Date.UTC(value.getUTCFullYear(), 0, 1))

    return Math.ceil((((value - yearStart) / 86400000) + 1) / 7)
}

function weekDate(year, month, row) {
    return new Date(year, month, row * 7 - firstDayOfMonth(year, month) + 1)
}

function monthOfYear(year, month) {
    const text = new Date(year, month, 1).toLocaleDateString(Qt.locale(), "MMMM yyyy")
    return text.charAt(0).toUpperCase() + text.slice(1)
}