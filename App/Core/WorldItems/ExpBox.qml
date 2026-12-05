import QtQuick

/*!
    ExpBox

    Lässt beim Zerstören eine zufällige Menge Erfahrungspunkte fallen.
    Kleine Mengen sind in der Auswahltabelle stärker gewichtet.
*/
DroppableBox {
    id: expBox
    health: 1
    backgroundSource: ItemImages.droppables[3]
    dropType: DroppableBox.ExpDrop

    dropTable: [
        { dropType: dropType, dropName: "Exp +50", amount: 50, weight: 32 },
        { dropType: dropType, dropName: "Exp +100", amount: 100, weight: 16 },
        { dropType: dropType, dropName: "Exp +200", amount: 200, weight: 8 },
        { dropType: dropType, dropName: "Exp +500", amount: 500, weight: 4 },
        { dropType: dropType, dropName: "Exp +1000", amount: 1000, weight: 2 },
        { dropType: dropType, dropName: "Exp +2000", amount: 2000, weight: 1 },
    ]
}