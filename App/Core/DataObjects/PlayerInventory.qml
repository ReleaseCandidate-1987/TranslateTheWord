import QtQuick
import "../WorldItems"

/*!
    Verwaltet den Munitionsvorrat des Spielers und wendet die Effekte
    aufgesammelter Gegenstände an.
*/
QtObject {
    id: inventory

    property int ammoTotal: 500
    readonly property int maxAmmo: 2000

    /*!
        Erhöht den Munitionsvorrat um amount und begrenzt ihn auf maxAmmo.
    */
    function addAmmo( amount ) {
        player.inventory.ammoTotal = Math.min(player.inventory.maxAmmo, player.inventory.ammoTotal + amount)
    }

    /*!
        Verarbeitet den aufgesammelten Gegenstand anhand seines Typs.
        Ergänzt Munition, ändert die Erfahrungspunkte oder deckt einen
        Buchstaben des aktuellen Worts auf.
    */
    function collectItem( droppedItem ) {
        if ( !droppedItem )
            return;

        switch( droppedItem.dropType ) {
        case DroppableBox.AmmoDrop:
            player.inventory.addAmmo(droppedItem.amount);
            player.weapon.reload();
            break;
        case DroppableBox.ExpDrop:
            player.progress.increaseExp(droppedItem.amount);
            break;
        case DroppableBox.BombDrop:
            player.progress.reduceExp(droppedItem.amount);
            break;
        case DroppableBox.CleeDrop:
            if ( gameData.registerLetterHit( droppedItem.amount ) ) {
                player.progress.increaseExp();
                player.progress.letterHit( droppedItem.amount )
            }
            break;
        }
    }
}
