import QtQuick

/*!
    BombBox

    Stellt eine Bombenkiste dar, deren Belohnung Erfahrungspunkte abzieht.
    Kleinere Abzüge sind in der Auswahltabelle stärker gewichtet.
*/
DroppableBox {
    id: bomBox
    health: 1

    backgroundSource: ItemImages.droppables[1]

    dropType: DroppableBox.BombDrop

    dropTable: [
        { dropType: dropType, dropName: "Exp -50", amount: 50, weight: 64 },
        { dropType: dropType, dropName: "Exp -200", amount: 200, weight: 8 },
        { dropType: dropType, dropName: "Exp -500", amount: 500, weight: 4 },
        { dropType: dropType, dropName: "Exp -1000", amount: 1000, weight: 1 },
    ]
}