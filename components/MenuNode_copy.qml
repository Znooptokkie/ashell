import QtQuick
import QtQuick.Shapes
import "../config" as Config

Item
{
    id: node

    property string menuName: "menu item"
    property string icon: ""

    // Eigen tekening voor deze node. Leeg (null) = standaard hexagon.
    // Een Component dat de hele node vult, bijvoorbeeld Component { ParentArt {} }.
    property Component art: null

    // Schaal van de hexagon (1 = 150px). Children zijn kleiner.
    property real hexScale: 1

    // Parent-node: klikken klapt de children uit/in
    property bool hasChildren: false
    property bool expanded: false

    property var cornerPoints: [
        { x: 37.5, y: 0 },
        { x: 112.5, y: 0 },
        { x: 150, y: 75 },
        { x: 112.5, y: 150 },
        { x: 37.5, y: 150 },
        { x: 0, y: 75 }
    ]

    property color lineColor: "white"
    property real lineWidth: 1

    width: 150 * hexScale
    height: 150 * hexScale

    // Positie van hoek i in de coördinaten van de ouder van deze node
    function cornerPos(i)
    {
        return {
            x: node.x + node.cornerPoints[i].x * node.hexScale,
            y: node.y + node.cornerPoints[i].y * node.hexScale
        }
    }

    // Dichtstbijzijnde hoek van deze node tot het punt (px, py)
    function nearestCornerTo(px, py)
    {
        var best = 0
        var bestDist = Infinity

        for (var i = 0; i < node.cornerPoints.length; i++)
        {
            var c = cornerPos(i)
            var dist = (c.x - px) * (c.x - px) + (c.y - py) * (c.y - py)

            if (dist < bestDist)
            {
                bestDist = dist
                best = i
            }
        }

        return cornerPos(best)
    }

    // Eigen tekening (alleen als art is ingevuld)
    Loader
    {
        anchors.fill: parent
        sourceComponent: node.art
    }

    // Standaard hexagon (alleen als er geen eigen tekening is)
    Shape
    {
        visible: node.art === null
        width: 150
        height: 150
        scale: node.hexScale
        transformOrigin: Item.TopLeft

        ShapePath
        {
            fillColor: "transparent"
            strokeWidth: node.lineWidth
            strokeColor: node.lineColor
            strokeStyle: ShapePath.SolidLine

            startX: node.cornerPoints[0].x
            startY: node.cornerPoints[0].y

            PathLine { x: node.cornerPoints[1].x; y: node.cornerPoints[1].y }
            PathLine { x: node.cornerPoints[2].x; y: node.cornerPoints[2].y }
            PathLine { x: node.cornerPoints[3].x; y: node.cornerPoints[3].y }
            PathLine { x: node.cornerPoints[4].x; y: node.cornerPoints[4].y }
            PathLine { x: node.cornerPoints[5].x; y: node.cornerPoints[5].y }
            PathLine { x: node.cornerPoints[0].x; y: node.cornerPoints[0].y }
        }
    }

    Text
    {
        anchors.centerIn: parent

        // Met icoon: gebruik het icoon-font in de themakleur, anders de naam
        text: node.icon !== "" ? node.icon : node.menuName
        font.family: node.icon !== "" ? Config.Theme.iconFont : Config.Theme.font
        font.pixelSize: node.icon !== "" ? Config.Theme.titleSize * 2 : Config.Theme.textSize
        color: node.icon !== "" ? Config.Theme.primary : Config.Theme.text
    }

    MouseArea
    {
        id: mouse
        anchors.fill: parent

        // Slepen: de node blijft binnen zijn ouder (de witte rand)
        drag.target: node
        drag.minimumX: 0
        drag.maximumX: node.parent ? node.parent.width - node.width : 0
        drag.minimumY: 0
        drag.maximumY: node.parent ? node.parent.height - node.height : 0

        // Voorkomt dat een sleep ook als klik telt
        property bool moved: false

        onPressed: moved = false
        onPositionChanged: if (drag.active) moved = true
        onClicked: if (!moved && node.hasChildren) node.expanded = !node.expanded
    }
}
