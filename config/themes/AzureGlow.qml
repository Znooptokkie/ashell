
pragma Singleton

import QtQuick

QtObject {
    readonly property color background: "#0a0f14"
    readonly property color backgroundSecondary: "#101820"

    readonly property color primary: "#00aaff"
    readonly property color secondary: "#00e0ff"

    readonly property color text: "#a9dfff"
    readonly property color textMuted: "#668ba0"

    readonly property color success: "#2affd5"
    readonly property color warning: "#ffd43b"
    readonly property color error: "#ff4c4c"

    readonly property string font: "JetBrainsMono Nerd Font"
    readonly property string iconFont: "JetBrainsMono Nerd Font"
    readonly property real iconOpacity: 0.75

    readonly property int titleSize: 18
    readonly property int textSize: 14
    readonly property int smallTextSize: 12

    readonly property int radius: 6
    readonly property int padding: 18

    readonly property real backgroundOpacity: 0.6
}
