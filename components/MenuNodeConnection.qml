import QtQuick
import QtQuick.Shapes

Item
{
    property real sX: 0
    property real sY: 0
    property real endX: 0
    property real endY: 0

    property real startSlope: 0
    property real endSlope: 2

    property real breakPointX: 0
    property real breakPointY: 0

    property color lineColor: "red"
    property real lineWidth: 2

    function calcBreakPoint()
    {
        var startB = sY - startSlope * sX
        var endB = endY - endSlope * endX
    
        breakPointX = (endB - startB) / (startSlope - endSlope)
    
        breakPointY = startSlope * breakPointX + startB
    }

    onSXChanged: calcBreakPoint()
    onSYChanged: calcBreakPoint()
    onEndXChanged: calcBreakPoint()
    onEndYChanged: calcBreakPoint()
    onStartSlopeChanged: calcBreakPoint()
    onEndSlopeChanged: calcBreakPoint()

    Component.onCompleted: calcBreakPoint()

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
                x: breakPointX
                y: breakPointY
            }

            PathLine
            {
                x: endX
                y: endY
            }
        }
    }
}