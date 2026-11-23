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
        top: 320
        right: 10
    }

    color: "transparent"

    property string cpuTemp: "--"
    property string cpuUsage: "--"
    property string cpuFreq: "--"

    property string gpuUsage: "--"
    property string gpuFreq: "--"
    property string gpuPower: "--"

    // property string nvmeTemp: "--"

    // CPU temperature
    Process {
        id: cpuTempProcess

        command: [
            "bash",
            "-c",
            "sensors | awk '/Package id 0:/ {print $4; exit}' | tr -d '+' | tr -d '°C'"
        ]

        stdout: SplitParser {
            onRead: data => {
                cpuTemp = data.trim() + "°C"
            }
        }

        running: true
    }

    // CPU usage
    Process {
        id: cpuUsageProcess

        property string previousIdle: ""
        property string previousTotal: ""

        command: [
            "bash",
            "-c",
            "awk '/^cpu / {idle=$5; total=0; for(i=2;i<=NF;i++) total+=$i; print idle, total}' /proc/stat"
        ]

        stdout: SplitParser {
            onRead: data => {
                let parts = data.trim().split(/\s+/)

                if (parts.length >= 2) {
                    let idle = Number(parts[0])
                    let total = Number(parts[1])

                    if (cpuUsageProcess.previousTotal !== "") {
                        let idleDiff = idle - Number(cpuUsageProcess.previousIdle)
                        let totalDiff = total - Number(cpuUsageProcess.previousTotal)

                        if (totalDiff > 0) {
                            cpuUsage = Math.round(
                                100 * (1 - idleDiff / totalDiff)
                            ) + "%"
                        }
                    }

                    cpuUsageProcess.previousIdle = idle
                    cpuUsageProcess.previousTotal = total
                }
            }
        }
    }   

        // CPU frequency
    Process {
        id: cpuFreqProcess

        command: [
            "bash",
            "-c",
            "awk '{sum+=$1; count++} END {if(count) printf \"%.1f\", sum/count/1000000}' /sys/devices/system/cpu/cpu*/cpufreq/scaling_cur_freq"
        ]

        stdout: SplitParser {
            onRead: data => {
                cpuFreq = data.trim() + " GHz"
            }
        }

        running: true
    }

    // GPU statistics
  
    Process {
        id: gpuProcess

        command: [
            "bash",
            "-c",
            "intel_gpu_top -J -s 1000 -o - 2>/dev/null | " +
            "awk ' " +
            "/\"frequency\"/ { freq=1; next } " +
            "freq && /\"actual\"/ { actual=$2; gsub(\",\", \"\", actual); freq=0 } " +

            "/\"power\"/ { power=1; next } " +
            "power && /\"GPU\"/ { gpuPower=$2; gsub(\",\", \"\", gpuPower); power=0 } " +

            "/\"engines\"/ { engines=1; next } " +
            "engines && /\"Render\\/3D\"/ { render=1; next } " +
            "render && /\"busy\"/ { busy=$2; gsub(\",\", \"\", busy); render=0 } " +

            "/\"VideoEnhance\"/ && actual != \"\" && busy != \"\" && gpuPower != \"\" { " +
            "printf \"%s\\t%s\\t%s\\n\", busy, actual, gpuPower; " +
            "fflush(); " +
            "actual=\"\"; busy=\"\"; gpuPower=\"\" " +
            "}" +
            "'"
        ]

        stdout: SplitParser {
            onRead: data => {
                let parts = data.trim().split("\t")

                if (parts.length === 3) {
                    gpuPower = Number(parts[2]).toFixed(1) + " W"
                    gpuUsage = Number(parts[0]).toFixed(0) + "%"
                    gpuFreq = (Number(parts[1]) / 1000).toFixed(1) + " GHz"
                }
            }
        }

        running: true
    }


    // NVMe temperature
    // Process {
    //     id: nvmeTempProcess

    //     command: [
    //         "bash",
    //         "-c",
    //         "sensors | awk '/nvme-pci/{found=1} found && /Composite:/ {print $2; exit}' | tr -d '+' | tr -d '°C'"
    //     ]

    //     stdout: SplitParser {
    //         onRead: data => {
    //             nvmeTemp = data.trim() + "°C"
    //         }
    //     }

    //     running: true
    // }

    // Update values
    Timer {
        interval: 1000
        running: true
        repeat: true

        onTriggered: {
            cpuTempProcess.running = true
            cpuUsageProcess.running = true
            cpuFreqProcess.running = true
            gpuProcess.running = true
            // nvmeTempProcess.running = true
        }
    }

    Rectangle {
        anchors.fill: parent

        color: Config.Theme.background
        opacity: Config.Theme.backgroundOpacity
        radius: Config.Theme.radius

        Column {
            anchors.fill: parent
            anchors.margins: Config.Theme.padding

            spacing: 8

            // Title
            Text {
                width: parent.width

                text: "System"

                horizontalAlignment: Text.AlignHCenter

                color: Config.Theme.text
                font.family: Config.Theme.font
                font.pixelSize: Config.Theme.textSize
                font.bold: true
            }

            // CPU
            Column {
                width: parent.width
                spacing: 3

                Text {
                    text: "CPU"

                    color: Config.Theme.primary
                    font.family: Config.Theme.font
                    font.pixelSize: Config.Theme.smallTextSize
                    font.bold: true
                }

                Row {
                    width: parent.width

                    spacing: 20

                    Text {
                        text: cpuTemp

                        color: Config.Theme.text
                        font.family: Config.Theme.font
                        font.pixelSize: Config.Theme.textSize
                    }

                    Text {
                        text: cpuUsage

                        color: Config.Theme.text
                        font.family: Config.Theme.font
                        font.pixelSize: Config.Theme.textSize
                    }

                    Text {
                        text: cpuFreq

                        color: Config.Theme.text
                        font.family: Config.Theme.font
                        font.pixelSize: Config.Theme.textSize
                    }
                }
            }

            // GPU
            Column {
                width: parent.width
                spacing: 3

                Text {
                    text: "GPU"

                    color: Config.Theme.primary
                    font.family: Config.Theme.font
                    font.pixelSize: Config.Theme.smallTextSize
                    font.bold: true
                }

                Row {
                    width: parent.width

                    spacing: 20
                    Text {
                        text: gpuPower

                        color: Config.Theme.text
                        font.family: Config.Theme.font
                        font.pixelSize: Config.Theme.textSize
                    }

                    Text {
                        text: gpuUsage

                        color: Config.Theme.text
                        font.family: Config.Theme.font
                        font.pixelSize: Config.Theme.textSize
                    }

                    Text {
                        text: gpuFreq

                        color: Config.Theme.text
                        font.family: Config.Theme.font
                        font.pixelSize: Config.Theme.textSize
                    }
                }
            }

            // NVMe
            // Column {
            //     width: parent.width
            //     spacing: 3

            //     Text {
            //         text: "NVMe"

            //         color: Config.Theme.primary
            //         font.family: Config.Theme.font
            //         font.pixelSize: Config.Theme.smallTextSize
            //         font.bold: true
            //     }

            //     Text {
            //         text: nvmeTemp

            //         color: Config.Theme.text
            //         font.family: Config.Theme.font
            //         font.pixelSize: Config.Theme.textSize
            //     }
            // }
        }
    }
}