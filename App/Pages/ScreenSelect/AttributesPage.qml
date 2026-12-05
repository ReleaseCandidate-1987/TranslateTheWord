import QtQuick
import "../../Controls"

/*!
    AttributesPage-Komponente

    Zeigt Angriffsstärke, kritische Trefferchance, kritischen Schaden
    und Zielvergrößerung des Spielers als Balken mit Zahlenwerten.
*/
CPage {
    id: attributesPage
    title: "Attributes"

    ListView {
        id: listView
        implicitHeight: contentHeight
        spacing: 4
        model: {
            // Die Einträge erst nach dem Wechsel zur Attributseite bereitstellen.
            if ( stack.currentIndex === 0 && stack.pageSwapFinished ) {
                const atk = playField.player.attributes.attackPower;
                const critChance = playField.player.attributes.critChance;
                const critDamage = playField.player.attributes.critDamage;
                const aiming = playField.player.attributes.aimMagnification;
                return [
                            { title: "Attack", progress: atk, progressText:`${atk}`},
                            { title: "Crit Chance", progress: critChance, progressText:`${parseInt(critChance * 100)}%`},
                            { title: "Crit Damage", progress: critDamage * 0.1, progressText:`${parseInt(critDamage * 100)}%`},
                            { title: "Aiming", progress: aiming / 3.0, progressText:`${parseInt(aiming * 100)}%`},
                        ];
            }
            return []
        }

        delegate: Attribute {
            width: ListView.view.width
        }
    }


}
