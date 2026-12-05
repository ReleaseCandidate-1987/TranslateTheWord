import QtQuick
import "../WorldItems"

/*!
    Berechnet die Zielvergrößerung, die kritische Trefferchance, den
    kritischen Schaden und die Angriffsstärke anhand des Spielerlevels.
    Steuert außerdem die Atembewegung beim Zielen.
*/
QtObject {
    id: playerAttributes

    property int concentration: 1

    readonly property real aimMagnification: {
        const fraction = Math.pow(Math.max(0, player.progress.level - 1) / 99, 1.1);
        return Math.max(0, Math.min(3.0, 1.25 + 1.7697 * fraction));
    }


    readonly property real critChance: {
        const fraction = Math.pow(Math.max(0, player.progress.level - 1) / 99, 0.7);
        return Math.max(0, Math.min(0.5, 0.05 + 0.4532 * fraction));
    }

    readonly property real critDamage: {
        const fraction = Math.pow(Math.max(0, player.progress.level - 1) / 99, 1.1);
        return Math.max(0, Math.min(10, 1.05 + 9.0505 * fraction));
    }

    property int attackPower: 20 + 10 * Math.pow( player.progress.level - 1, 1.48 )

    // BREATH ------------------------------------------------------------
    property real breathZoom: Math.sin(breathPhase) * breathAmplitude * breathWeight
    property real breathPhase: 0

    // Konzentration 1 ergibt ±5, Konzentration 10 ergibt ±0,5.
    readonly property real breathAmplitude: 42 - (Math.max(1, Math.min(10, concentration)) - 1) * 0.5
    property real breathWeight: player.aiming ? 1 : 0
    Behavior on breathWeight { NumberAnimation { duration: 350; easing.type: Easing.InOutSine } }
    property NumberAnimation breathAnimation: NumberAnimation {
        id: breathAnimation
        target: playerAttributes
        property: "breathPhase"
        from: 0
        to: 2 * Math.PI
        duration: 3800
        loops: Animation.Infinite
        running: player.aiming || playerAttributes.breathWeight > 0
    }
}
