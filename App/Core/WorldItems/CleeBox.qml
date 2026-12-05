import QtQuick

/*!
    CleeBox

    Stellt eine Kiste dar, deren Buchstabenbelohnung aus den noch fehlenden
    Buchstaben des aktuellen Worts ausgewählt wird.
*/
DroppableBox {
    id: cleeBox
    health: 1

    backgroundSource: ItemImages.droppables[2]

    dropType: DroppableBox.CleeDrop

    dropTable: {
        const remainingLetters = gameData.remainingLetters.split("");
        // Sind keine Buchstaben mehr offen, dient A als Ersatzeintrag.
        if ( remainingLetters.length === 0 )
            return [{ dropType: dropType, dropName: "Letter - A", amount: "A", weight: 12 }];

        const table = [];
        // Spätere Einträge in der Liste der fehlenden Buchstaben erhalten ein höheres Gewicht.
        for ( let i = 0; i < remainingLetters.length; ++i ) {
            const letter = remainingLetters[i].toUpperCase();
            table.push({ dropType: dropType, dropName: `Letter - ${letter}`, amount: letter, weight: i + 1 })
        }

        return table;
    }
}