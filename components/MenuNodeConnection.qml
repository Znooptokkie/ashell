import QtQuick
import QtQuick.Shapes

// Rechte lijn tussen twee punten (de hoeken van parent en child)
Item
{
    property real sX: 0
    property real sY: 0
    property real endX: 0
    property real endY: 0

    property color lineColor: "red"
    property real lineWidth: 2

    Shape
    {
        anchors.fill: parent

        ShapePath
        {
            fillColor: "transparent"
            strokeWidth: lineWidth
            strokeColor: lineColor

            startX: sX
            startY: sY

            PathLine
            {
                x: endX
                y: endY
            }
        }
    }
}
