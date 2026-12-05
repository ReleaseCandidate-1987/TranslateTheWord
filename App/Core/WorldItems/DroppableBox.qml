import QtQuick
import "../../Controls"

/*!
    Stellt eine zerstörbare Kiste dar, die höchstens eine Belohnung
    aus ihrer gewichteten Tabelle ausgibt. Zeigt die Auswahl als
    animierten Text in der Spielwelt an.
*/
WorldInteractiveItem {
    id: droppableBox

    // startScale: 0.75 + Math.random() * 0.25
    lifetime: 1 + Math.random() * 2

    enum DropType {
        AmmoDrop, ExpDrop, BombDrop, CleeDrop
    }

    backgroundSource: ItemImages.droppables[0]
    property int dropType: DroppableBox.AmmoDrop
    property var dropTable: []
    property bool hasDropped: false

    /*!
        Wählt beim ersten Aufruf einen Eintrag entsprechend seinem Gewicht,
        startet dessen Anzeige und gibt die Belohnungsdaten zurück.
        Gibt null zurück, wenn kein Eintrag ausgewählt wird oder die Box
        bereits eine Auswahl versucht hat.
    */
    function dropItem(  ) {
        if ( hasDropped )
            return null;

        hasDropped = true;

        let totalWeight = 0;

        for ( const entry of dropTable )
            totalWeight += entry.weight;

        // Jeder Eintrag belegt einen Abschnitt, dessen Länge seinem Gewicht entspricht.
        let roll = Math.random() * totalWeight;

        for ( const entry of dropTable ) {

            if ( roll < entry.weight ) {
                const droppedItem = { dropType: entry.dropType, dropName: entry.dropName, amount: entry.amount };
                spawnDrop(droppedItem)
                return droppedItem;
            }
            // Den bereits geprüften Abschnitt vom Zufallswert abziehen.
            roll -= entry.weight;
        }
        return null;
    }

    /*!
        Rechnet die Mitte der Kiste in Weltkoordinaten um und verwendet
        sie als Bezugspunkt für den animierten Belohnungstext.
    */
    function spawnDrop( droppedItem ) {
        const position = droppableBox.mapToItem(world, droppableBox.width / 2, droppableBox.height / 2);

        dropLabel.createObject( world.dissolves, {
                                   dropName: droppedItem.dropName,
                                   dropPosition: position,
                                   z: 100
                               })
    }

    Component {
        id: dropLabel

        COutlineLabel {
            id: label

            required property string dropName
            required property point dropPosition

            text: dropName
            x: dropPosition.x + width / 2

            readonly property real groundY: worldData.groundY - height
            readonly property real startY: dropPosition.y - height / 2
            property real fallProgress: 0
            property real bounceHeight: 0

            // Zwischen Start und Boden interpolieren und den Text beim Hüpfen nach oben versetzen.
            y: startY + ( groundY - startY ) * fallProgress - bounceHeight

            DropAnimation { target: label }
        }
    }
}