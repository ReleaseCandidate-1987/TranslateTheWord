import QtQuick
import "../../Controls"
import "../WorldItems"

/*!
    FadeCross

    Zeigt während des Spiels das Fadenkreuz am Zielpunkt und stellt das
    anvisierte Weltobjekt bereit. Bei leerem Magazin erscheint oberhalb
    des Fadenkreuzes ein animierter Hinweis zum Nachladen.
*/
Item {
    id: fadeCross
    width: 42
    height: 42
    visible: gameData.running
    x: player.lookAtPoint.x - width / 2
    y: player.lookAtPoint.y - height / 2
    z: 2

    property WorldInteractiveItem worldItem: player.hoveredWorldItem

    Image {
        id: crossImage
        anchors.fill: parent
        source: SVG.crossImagePlus(fadeCross.width ,fadeCross.height)
    }

    CShortcutLabel {
        x: (parent.width - width) / 2
        y: -height - 8
        text: "Reload"
        key: "R"
        visible: player.weapon.ammoEmpty
        animationRunning: visible

    }
}
