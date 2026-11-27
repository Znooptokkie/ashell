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

    // // Namen van de games: dit zijn de children van de gamecontroller.
    // // Let op: elke parent-hoek kan maar één child dragen (zie computeChildTargets()).
    // property var games: ["Game 1", "Game 2", "Game 3"]

    // // Grootte van de parent t.o.v. de basis (1 = 150px, 2 = 300px). Hier vergroot je de parent.
    property real rootScale: 2

    // // Grootte van de children t.o.v. de basis (150px). 0.6 = 90px.
    // property real childScale: 0.6

    // // Halve breedte van de basis-hexagon (150px / 2). Gebruikt in de berekeningen.
    // readonly property real hexHalf: 75

    // // Gewenste richting (cirkel) rond de parent, in pixels. Zo dicht mogelijk benaderd.
    // property real childRadius: 250

    // // Minimale ruimte tussen twee hexagons (in pixels)
    // property real childGap: 20

    // // Duur van de uitklap- en inklapanimatie (ms)
    // property int animationDuration: 300

    // // Berekende doelposities (linksboven) per game, zie computeChildTargets()
    // property var childTargets: []

    // // Hoekpunten van een hexagon met middelpunt (cx, cy) en schaal s, in schermcoördinaten
    // function cornersOf(cx, cy, s)
    // {
    //     var result = []

    //     for (var i = 0; i < gameRoot.cornerPoints.length; i++)
    //     {
    //         result.push({
    //             x: cx + (gameRoot.cornerPoints[i].x - hexHalf) * s,
    //             y: cy + (gameRoot.cornerPoints[i].y - hexHalf) * s
    //         })
    //     }

    //     return result
    // }

    // // Index van het hoekpunt dat het dichtst bij (px, py) ligt
    // function nearestIndex(corners, px, py)
    // {
    //     var best = 0
    //     var bestDist = Infinity

    //     for (var i = 0; i < corners.length; i++)
    //     {
    //         var dist = (corners[i].x - px) * (corners[i].x - px) + (corners[i].y - py) * (corners[i].y - py)

    //         if (dist < bestDist)
    //         {
    //             bestDist = dist
    //             best = i
    //         }
    //     }

    //     return best
    // }

    // // Past een hexagon met middelpunt (px, py) en straal r op het menugebied,
    // // zonder de al geplaatste hexagons te raken.
    // function fits(px, py, r, placed)
    // {
    //     if (px - r < 0 || py - r < 0 || px + r > menuArea.width || py + r > menuArea.height)
    //         return false

    //     for (var i = 0; i < placed.length; i++)
    //     {
    //         var dx = px - placed[i].x
    //         var dy = py - placed[i].y

    //         if (Math.sqrt(dx * dx + dy * dy) < placed[i].r + r + childGap)
    //             return false
    //     }

    //     return true
    // }

    // // Zoekt per game de plek die het dichtst bij de gewenste cirkel ligt, waarbij:
    // // - de child recht uit een hoek van de parent staat (radiaal vanaf het middelpunt),
    // //   de verbinding is dus een rechte lijn van die hoek naar de overeenkomstige hoek van de child,
    // // - de child binnen het menugebied past,
    // // - de child niet over de parent of een andere child heen komt.
    // // Een hexagon heeft zes hoeken, dus er zijn maximaal zes plekken voor children.
    // function computeChildTargets()
    // {
    //     var cx = gameRoot.x + gameRoot.width / 2
    //     var cy = gameRoot.y + gameRoot.height / 2
    //     var childS = childScale
    //     var childR = hexHalf * childS

    //     var parentCorners = cornersOf(cx, cy, rootScale)
    //     var placed = [{ x: cx, y: cy, r: hexHalf * rootScale }]
    //     var targets = []
    //     var n = games.length
    //     var usedCorners = []

    //     for (var i = 0; i < n; i++)
    //     {
    //         var ideal = -Math.PI / 2 + i * 2 * Math.PI / n
    //         var idealX = cx + Math.cos(ideal) * childRadius
    //         var idealY = cy + Math.sin(ideal) * childRadius

    //         var best = null
    //         var bestScore = Infinity
    //         var bestCorner = -1

    //         for (var pi = 0; pi < parentCorners.length; pi++)
    //         {
    //             // Elke hoek van de parent draagt maximaal één child (anders ligt de ene achter de andere)
    //             if (usedCorners.indexOf(pi) !== -1)
    //                 continue

    //             // Richting van het midden naar hoek pi
    //             var ox = (gameRoot.cornerPoints[pi].x - hexHalf) * rootScale
    //             var oy = (gameRoot.cornerPoints[pi].y - hexHalf) * rootScale
    //             var len = Math.sqrt(ox * ox + oy * oy)
    //             var ux = ox / len
    //             var uy = oy / len

    //             // De hoek van de child die terugwijst is de tegenovergestelde hoek (hexagon is puntsymmetrisch)
    //             var cj = (pi + 3) % parentCorners.length

    //             for (var L = childGap; L <= 600; L += 5)
    //             {
    //                 // Middelpunt van de child: hoek pi van de parent, dan L verder, dan de child-hoek erbij
    //                 var ccx = cx + ox * (1 + childS / rootScale) + ux * L
    //                 var ccy = cy + oy * (1 + childS / rootScale) + uy * L

    //                 if (!fits(ccx, ccy, childR, placed))
    //                     continue

    //                 // Controle: de dichtstbijzijnde hoeken zijn echt pi en cj
    //                 if (nearestIndex(parentCorners, ccx, ccy) !== pi)
    //                     continue

    //                 if (nearestIndex(cornersOf(ccx, ccy, childS), cx, cy) !== cj)
    //                     continue

    //                 var score = (ccx - idealX) * (ccx - idealX) + (ccy - idealY) * (ccy - idealY)

    //                 if (score < bestScore)
    //                 {
    //                     bestScore = score
    //                     best = { x: ccx, y: ccy }
    //                     bestCorner = pi
    //                 }
    //             }
    //         }

    //         // Fallback: zou niet voor moeten komen als er een vrije hoek is
    //         if (best === null)
    //             best = { x: cx, y: cy }
    //         else
    //             usedCorners.push(bestCorner)

    //         placed.push({ x: best.x, y: best.y, r: childR })
    //         targets.push({ x: best.x - childR, y: best.y - childR })
    //     }

    //     childTargets = targets
    // }

    // FIX: Is tijdelijke placeholder om border aan te geven.
    // Nodes kunnen niet buiten deze rand gesleept worden.
    Rectangle
    {
        width: parent.width
        height: parent.height
        color: "transparent"
        border.color: "white"
        border.width: 1
    }

    Item
    {
        id: menuArea

        width: parent.width
        height: parent.height

        // Games + lijnen. Staan vóór de parent, zodat de parent erboven ligt.
        Repeater
        {
            id: gamesRepeater
            model: panel.games

            Item
            {
                id: slot

                // Zodat de node van buitenaf bereikbaar is
                property alias node: gameNode

                readonly property real rootCX: gameRoot.x + gameRoot.width / 2
                readonly property real rootCY: gameRoot.y + gameRoot.height / 2

                anchors.fill: parent
                opacity: 0
                visible: gameRoot.expanded || opacity > 0

                // Begin in het midden van de parent
                Component.onCompleted:
                {
                    gameNode.x = rootCX - gameNode.width / 2
                    gameNode.y = rootCY - gameNode.height / 2
                }

                // Uitklappen: vanuit de parent naar de eigen plek. Inklappen: terug naar de parent.
                function expand()
                {
                    // Na volledig inklappen eerst terug naar de parent (die kan intussen verplaatst zijn)
                    if (slot.opacity === 0)
                    {
                        gameNode.x = rootCX - gameNode.width / 2
                        gameNode.y = rootCY - gameNode.height / 2
                    }

                    panel.computeChildTargets()
                    var target = panel.childTargets[index]

                    moveX.to = target.x
                    moveY.to = target.y
                    fade.to = 1
                    moveAnim.restart()
                }

                function collapse()
                {
                    moveX.to = rootCX - gameNode.width / 2
                    moveY.to = rootCY - gameNode.height / 2
                    fade.to = 0
                    moveAnim.restart()
                }

                Connections
                {
                    target: gameRoot

                    function onExpandedChanged()
                    {
                        if (gameRoot.expanded)
                            slot.expand()
                        else
                            slot.collapse()
                    }
                }

                ParallelAnimation
                {
                    id: moveAnim

                    NumberAnimation
                    {
                        id: moveX
                        target: gameNode
                        property: "x"
                        duration: panel.animationDuration
                        easing.type: Easing.OutCubic
                    }

                    NumberAnimation
                    {
                        id: moveY
                        target: gameNode
                        property: "y"
                        duration: panel.animationDuration
                        easing.type: Easing.OutCubic
                    }

                    NumberAnimation
                    {
                        id: fade
                        target: slot
                        property: "opacity"
                        duration: panel.animationDuration
                    }
                }

                // Lijn van de dichtstbijzijnde hoek van de parent naar de dichtstbijzijnde hoek van het kind
                MenuNodeConnection
                {
                    width: slot.width
                    height: slot.height

                    readonly property var parentCorner: gameRoot.nearestCornerTo(gameNode.x + gameNode.width / 2, gameNode.y + gameNode.height / 2)
                    readonly property var childCorner: gameNode.nearestCornerTo(gameRoot.x + gameRoot.width / 2, gameRoot.y + gameRoot.height / 2)

                    sX: parentCorner.x
                    sY: parentCorner.y
                    endX: childCorner.x
                    endY: childCorner.y
                }

                MenuNode
                {
                    id: gameNode

                    menuName: modelData
                    hexScale: panel.childScale
                }
            }
        }

        // Parent: gamecontroller
        MenuNode
        {
            id: gameRoot

            // Leeg: geen tekst of icoon, alleen de eigen tekening hieronder
            menuName: ""
            icon: ""
            hasChildren: true
            hexScale: panel.rootScale

            // Eigen tekening van de parent (bewerken in components/ParentArt.qml)
            art: Component { ParentArt {} }

            x: (menuArea.width - width) / 2
            y: (menuArea.height - height) / 2
        }
    }
}
