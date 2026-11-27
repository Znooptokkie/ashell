import QtQuick
import Quickshell
import "../../components"

PanelWindow
{
    id: panel

    aboveWindows: false
    color: "transparent"

    anchors
    {
        top: true
        right: true
        bottom: true
        left: true
    }

    margins
    {
        top: 100
        right: 300
        bottom: 100
        left: 300
    }

    // Grootte van de parent t.o.v. de basis (1 = 150px, 2 = 300px).
    property real rootScale: 2

    Item
    {
        id: menuArea

        width: parent.width
        height: parent.height

        // Parent: gamecontroller, met de tekening uit ParentArt.qml
        MenuNode
        {
            id: gameRoot

            hexScale: panel.rootScale

            art: Component { ParentArt {} }

            x: (menuArea.width - width) / 2
            y: (menuArea.height - height) / 2
        }
    }
}
