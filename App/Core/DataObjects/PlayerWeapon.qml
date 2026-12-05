import QtQuick
import "../WorldItems"

/*!
    Verwaltet das Magazin und verarbeitet Schüsse im Spielfeld.
    Berechnet den Trefferschaden und löst je nach Ziel Erfahrungspunkte,
    Buchstabenfortschritt oder das Einsammeln eines Gegenstands aus.
*/
QtObject {
    id: playerWeapon

    property int ammo: Math.min(ammoCapacity, player.inventory.ammoTotal)
    property int ammoCapacity: 16

    readonly property bool ammoEmpty: ammo === 0 || player.inventory.ammoTotal === 0
    signal shotFired()

    /*!
        Verarbeitet einen Schuss an der aktuellen Mausposition. Prüft die
        Bildmaske des Ziels, wendet den Schaden an und verarbeitet die Folgen,
        wenn das Ziel besiegt ist.
    !*/
    function shoot( ) {
        player.weapon.reduceAmmo();
        const point = world.mapFromItem(aimArea, aimArea.mouseX, aimArea.mouseY );
        const worldItem = world.childAt(point.x, point.y);

        if ( !worldItem || !(worldItem instanceof WorldInteractiveItem) ) {
            shotFired();
            return;
        }

        if ( !worldItem.hitsImage( point ) )
            return;

        worldItem.reduceHealth( player.weapon.getDamage() );

        if ( worldItem instanceof Enemy ) {
            if (worldItem.defeated)
                player.progress.increaseExp( worldItem.exp );
        }

        if ( !worldItem.defeated )
            return;

        // Buchstaben prüfen.
        if ( worldItem instanceof Letter ) {
            if ( gameData.registerLetterHit( worldItem.letter ) ) {
                player.progress.increaseExp( worldItem.exp );
                player.progress.letterHit( worldItem.letter )
            } else {
                player.progress.decreaseExp();
            }
        } 

        else if (  worldItem instanceof DroppableBox ) {
            player.inventory.collectItem( worldItem.dropItem() );
        }
    }

    /*!
        Zieht bei verfügbarer Munition eine Patrone vom Magazin und
        zugleich vom Gesamtvorrat ab.
    */
    function reduceAmmo( ) {
        if ( player.weapon.ammoEmpty )
            return;
        --player.weapon.ammo;
        --player.inventory.ammoTotal;
    }

    /*!
        Füllt das Magazin bis zu seiner Kapazität oder bis zur Anzahl
        der verfügbaren Patronen auf.
    */
    function reload() {
        player.weapon.ammo = Math.min( player.weapon.ammoCapacity, player.inventory.ammoTotal )
    }

    /*!
         Bestimmt anhand der kritischen Trefferchance, ob der Treffer
         kritisch ist, und gibt den ganzzahligen Schaden zurück.
     */
    function getDamage() {
        const rnd = Math.random()
        const isCrit = player.attributes.critChance > rnd;
        const atk = parseInt(isCrit ? player.attributes.attackPower * player.attributes.critDamage : player.attributes.attackPower)
        return { isCrit, atk }
    }


}
