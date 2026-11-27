import QtQuick

Item
{
    id: node

    // Eigen tekening voor deze node, bijvoorbeeld Component { ParentArt {} }.
    // Leeg (null) = niets tekenen.
    property Component art: null

    // Schaal van de node (1 = 150px)
    property real hexScale: 1

    width: 150 * hexScale
    height: 150 * hexScale

    // Eigen tekening (alleen als art is ingevuld)
    Loader
    {
        anchors.fill: parent
        sourceComponent: node.art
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
    }
}
