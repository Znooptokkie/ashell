import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland

import "../../config" as Config

PanelWindow {
    anchors {
        top: true
        right: true
    }

    aboveWindows: false
    focusable: false
    exclusionMode: ExclusionMode.Ignore

    implicitWidth: 250
    implicitHeight: 150

    margins {
        top: 161
        right: 10
    }

    color: "transparent"

    property string profile: "unknown"

    Process {
        id: getProfile

        command: ["cat", "/sys/firmware/acpi/platform_profile"]

        stdout: SplitParser {
            onRead: data => {
                profile = data.trim()
            }
        }

        running: true
    }

    Process {
        id: setProfile

        function setMode(mode) {
            command = [
                "sudo",
                "/home/znoop/.local/bin/set-profile",
                mode
            ]

            running = true
            profile = mode
        }
    }

    Rectangle {
    anchors.fill: parent

    color: Config.Theme.background
    opacity: Config.Theme.backgroundOpacity
    radius: Config.Theme.radius

    Text {
        id: title

        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: Config.Theme.padding

        text: "Cooling"

        color: Config.Theme.text
        font.family: Config.Theme.font
        font.pixelSize: Config.Theme.textSize
        font.bold: true
    }

    Grid {
        anchors {
            left: parent.left
            right: parent.right
            bottom: parent.bottom

            top: title.bottom
            margins: Config.Theme.padding
        }

        columns: 2
        rows: 2

        rowSpacing: 8
        columnSpacing: 8

        Repeater {
            model: [
                { name: "quiet", icon: "󰂛" },
                { name: "balanced", icon: "󰾆" },
                { name: "cool", icon: "󰔏" },
                { name: "performance", icon: "󰓅" }
            ]

            delegate: Item {
                width: (parent.width - 8) / 2
                height: (parent.height - 8) / 2

                property bool hovered: false

                Rectangle {
                    anchors.fill: parent

                    radius: Config.Theme.radius

                    color: profile === modelData.name
                        ? Config.Theme.primary
                        : "transparent"

                    Text {
                        anchors.centerIn: parent

                        text: modelData.icon

                        color: profile === modelData.name
                            ? Config.Theme.background
                            : Config.Theme.primary

                        font.family: Config.Theme.iconFont
                        font.pixelSize: 24
                    }

                    MouseArea {
                        anchors.fill: parent
                        hoverEnabled: true

                        onEntered: hovered = true
                        onExited: hovered = false

                        onClicked: {
                            setProfile.setMode(modelData.name)
                        }
                    }

                    Rectangle {
                        visible: hovered

                        anchors.bottom: parent.top
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.bottomMargin: 6

                        implicitWidth: tooltipText.implicitWidth + 16
                        implicitHeight: tooltipText.implicitHeight + 8

                        radius: Config.Theme.radius

                        color: Config.Theme.background

                        border.width: 1
                        border.color: Config.Theme.textMuted

                        Text {
                            id: tooltipText

                            anchors.centerIn: parent

                            text: modelData.name.charAt(0).toUpperCase()
                                  + modelData.name.slice(1)

                            color: Config.Theme.text
                            font.family: Config.Theme.font
                            font.pixelSize: Config.Theme.smallTextSize
                        }
                    }
                }
            }
        }
    }
}
}