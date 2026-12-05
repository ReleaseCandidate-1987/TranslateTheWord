import QtQuick

/*!
    AmmoBox

    Gibt beim Zerstören eine zufällige Menge Munition aus.
    Kleinere Mengen sind in der Auswahltabelle stärker gewichtet.
*/
DroppableBox {
    id: ammoBox
    health: 1

    backgroundSource: ItemImages.droppables[0]
    dropType: DroppableBox.AmmoDrop

    dropTable: [
        { dropType: dropType, dropName: "Ammo +5", amount: 5, weight: 32 },
        { dropType: dropType, dropName: "Ammo +10", amount: 10, weight: 16 },
        { dropType: dropType, dropName: "Ammo +20", amount: 20, weight: 8 },
        { dropType: dropType, dropName: "Ammo +50", amount: 50, weight: 2 },
        { dropType: dropType, dropName: "Ammo +100", amount: 100, weight: 1 },
    ]

}