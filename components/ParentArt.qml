import QtQuick
import QtQuick.Shapes
import "../config" as Config
import "../js/Geometry.js" as Geometry

Item
{
    id: art
 
    anchors.fill: parent

    readonly property color accent: Config.Theme.primary
    readonly property color secondary: Config.Theme.secondary
    readonly property real cx: width / 2
    readonly property real cy: height / 2
    readonly property real radius: Math.min(width, height) / 2

    //---------------------------
    //                          |
    //       JAVASCRIPT         |
    //                          |
    //---------------------------

    // First Arc
    readonly property var firstLineFirstArc: Geometry.createLinesFromRadius(
        art.cx, // midpunt X: 150 
        art.cy, // midpunt Y: 150
        art.radius - 42.5, // straal: 150 - 45.5 - 3  = 104.5
        100, // Lengte van de lijn
        50, // 1e punt van de arc
        6 - 0.5 // strokeWidth (- 0.5 om de strokewidth zElf te corrigeren)
    )
    readonly property var secondLineFirstArc: Geometry.createLinesFromRadius(
        art.cx, // midpunt X: 150 
        art.cy, // midpunt Y: 150
        art.radius - 42.5, // straal: 150 - 45.5 - 3  = 104.5
        100, // Lengte van de lijn
        90, // 2e punt van de arc
        -6 + 1 // strokeWidth (- zodat hij plus wordt) (+1 om de strokeWidth zelf te corrigeren)
    )

    // Second Arc
    readonly property var firstLineSecArc: Geometry.createLinesFromRadius(
        art.cx, 
        art.cy,
        art.radius - 42.5,
        100,
        200,
        6 - 0.5
    )
    readonly property var secondLineSecArc: Geometry.createLinesFromRadius(
        art.cx,
        art.cy,
        art.radius - 42.5,
        100,
        240,
        -6 + 1
    )


    Item
    {
        id: outerCircle 
        anchors.fill: parent
        opacity: 0.6

        NumberAnimation on rotation
        {
            from: 360
            to: 0
            duration: 100000
            loops: Animation.Infinite
            running: true
        }
        
        // Uitsparringen
        Shape
        {
            anchors.fill: parent
            
            ShapePath
            {
                fillColor: "transparent"
                strokeColor: art.secondary
                strokeWidth: 3

                PathAngleArc
                {
                    centerX: art.cx
                    centerY: art.cy
                    radiusX: art.radius - 50
                    radiusY: art.radius - 50
                    startAngle: 0
                    sweepAngle: 360
                }
            }

            ShapePath
            {
                fillColor: "transparent"
                strokeColor: art.secondary
                strokeWidth: 6

                PathAngleArc 
                {
                    centerX: art.cx
                    centerY: art.cy
                    radiusX: art.radius - 45.5
                    radiusY: art.radius - 45.5
                    startAngle: 50
                    sweepAngle: 40
                }

                PathAngleArc
                {
                    centerX: art.cx
                    centerY: art.cy
                    radiusX: art.radius - 45.5
                    radiusY: art.radius - 45.5
                    startAngle: 200
                    sweepAngle: 40
                }
            }
        }

        // First Arc
        Shape
        {
            anchors.fill: parent

            ShapePath
            {
                fillColor: "transparent"
                strokeWidth: 1
                strokeColor: art.secondary
                startX: firstLineFirstArc.startX
                startY: firstLineFirstArc.startY
                PathLine { 
                    x: firstLineFirstArc.endX; 
                    y: firstLineFirstArc.endY 
                }
            }

            ShapePath
            {
                fillColor: "transparent"
                strokeWidth: 1
                strokeColor: art.secondary
                startX: secondLineFirstArc.startX
                startY: secondLineFirstArc.startY
                PathLine { 
                    x: secondLineFirstArc.endX; 
                    y: secondLineFirstArc.endY 
                }
            }

            ShapePath
            {
                fillColor: "transparent"
                strokeWidth: 1
                strokeColor: art.secondary

                PathAngleArc
                {
                    centerX: art.cx
                    centerY: art.cy
                    radiusX: art.radius - 42.5 + 100
                    radiusY: art.radius - 42.5 + 100
                    startAngle: 50 - 1.25
                    sweepAngle: 40 + 2.25
                }
            }
        }

        // Sec Arc
        Shape
        {
            anchors.fill: parent

            ShapePath
            {
                fillColor: "transparent"
                strokeWidth: 1
                strokeColor: art.secondary
                startX: firstLineSecArc.startX
                startY: firstLineSecArc.startY
                PathLine { 
                    x: firstLineSecArc.endX; 
                    y: firstLineSecArc.endY 
                }
            }

            ShapePath
            {
                fillColor: "transparent"
                strokeWidth: 1
                strokeColor: art.secondary
                startX: secondLineSecArc.startX
                startY: secondLineSecArc.startY
                PathLine { 
                    x: secondLineSecArc.endX; 
                    y: secondLineSecArc.endY 
                }
            }

            ShapePath
            {
                fillColor: "transparent"
                strokeWidth: 1
                strokeColor: art.secondary

                PathAngleArc
                {
                    centerX: art.cx
                    centerY: art.cy
                    radiusX: art.radius - 42.5 + 100
                    radiusY: art.radius - 42.5 + 100
                    startAngle: 200 - 1.25
                    sweepAngle: 40 + 2.25
                }
            }
        }
    }

    Item
    {
        id: spinner
        anchors.fill: parent
        opacity: 0.8

        NumberAnimation on rotation
        {
            from: 0
            to: 360
            duration: 60000
            loops: Animation.Infinite
            running: true
        }
        
        Shape
        {
            anchors.fill: parent

            ShapePath
            {
                fillColor: "transparent"
                strokeColor: art.accent
                strokeWidth: 10

                PathAngleArc
                {
                    centerX: art.cx
                    centerY: art.cy
                    radiusX: art.radius - 75
                    radiusY: art.radius - 75
                    startAngle: 0
                    sweepAngle: 360
                }
            }

            ShapePath
            {
                fillColor: "transparent"
                strokeColor: art.accent
                strokeWidth: 10

                PathAngleArc 
                {
                    centerX: art.cx
                    centerY: art.cy
                    radiusX: art.radius - 85
                    radiusY: art.radius - 85
                    startAngle: 0
                    sweepAngle: 90
                }

                PathAngleArc 
                {
                    centerX: art.cx
                    centerY: art.cy
                    radiusX: art.radius - 85
                    radiusY: art.radius - 85
                    startAngle: 120
                    sweepAngle: 90
                }

                PathAngleArc 
                {
                    centerX: art.cx
                    centerY: art.cy
                    radiusX: art.radius - 85
                    radiusY: art.radius - 85
                    startAngle: 240
                    sweepAngle: 90
                }
            }
        }
}   
}
