import QtQuick

import "../Controls"
import "WorldItems"

/*!
    Player

    Verarbeitet die Eingaben zum Zielen, Schießen und Nachladen.
    Verwaltet die Spielerdaten und ermittelt, welches Weltobjekt
    unter dem Fadenkreuz liegt.
*/
Item {
    id: player
    enabled: gameData.running
    anchors.fill: parent

    property point gazeBeforeMenu: Qt.point(0, 0)
    property real gazeReturnProgress: 1

    onEnabledChanged: {
        if (!enabled) {
            // Die angezeigte Kameraposition beim Pausieren festhalten.
            gazeBeforeMenu = Qt.point(gazeX, gazeY);
            gazeReturnBehavior.enabled = false;
            gazeReturnProgress = 0;
        }
    }

    Behavior on gazeReturnProgress {
        id: gazeReturnBehavior
        NumberAnimation { duration: 220; easing.type: Easing.OutCubic }
    }

    readonly property PlayerAttributes attributes: PlayerAttributes {}
    readonly property PlayerInventory inventory: PlayerInventory {}
    readonly property PlayerProgress progress: PlayerProgress { }
    readonly property PlayerWeapon weapon: PlayerWeapon { }

    readonly property bool shooting: ( aimArea.pressedButtons & Qt.LeftButton ) != 0
    readonly property bool aiming: ( aimArea.pressedButtons & Qt.RightButton ) != 0

    property real aimZoom: aiming ? player.attributes.aimMagnification : 1.0
    readonly property point lookAtPoint: Qt.point( aimArea.mouseX, aimArea.mouseY )

    // Auf beiden Achsen zehn Prozent des Abstands zur Spielfeldmitte als Kameraversatz nutzen.
    property real gazeX: {
        const offsetX = (width / 2  - aimArea.mouseX) * 0.1;
        // return worldData.x + Math.max(worldData.x, Math.min(-worldData.x, offsetX));
        const targetX = worldData.x + Math.max(worldData.x, Math.min(-worldData.x, offsetX));
        // Während des Übergangs von der gespeicherten Position zum aktuellen Ziel überblenden.
        return gazeBeforeMenu.x + (targetX - gazeBeforeMenu.x) * gazeReturnProgress;
    }

    property real gazeY: {
        const offsetY = (height / 2 - aimArea.mouseY) * 0.1;
        // return worldData.y + Math.max(worldData.y, Math.min(-worldData.y, offsetY));
        const targetY = worldData.y + Math.max(worldData.y, Math.min(-worldData.y, offsetY));
        return gazeBeforeMenu.y + (targetY - gazeBeforeMenu.y) * gazeReturnProgress;
    }

    property real recoilOffsetY: 0
    RecoilAnimation {
        running: player.shooting // && !player.weapon.ammoEmpty
        loops: player.weapon.ammo
        callback: function() {  player.weapon.shoot(); } // <- SHOOT
    }
    Shortcut { sequence: "R"; autoRepeat: false; onActivated: player.weapon.reload() }

    Behavior on aimZoom { SmoothedAnimation { velocity: -1; duration: 160 } }
    //Behavior on gazeX   { SmoothedAnimation { velocity: -1; duration: 60 } }
    //Behavior on gazeY   { SmoothedAnimation { velocity: -1; duration: 60 } }

    property Item hoveredWorldItem: null

    /*!
        Ermittelt das interaktive Weltobjekt unter dem Fadenkreuz und
        aktualisiert seine Hervorhebung. Die Bildmaske entscheidet,
        ob der Zielpunkt auf einem treffbaren Bildpixel liegt.
    */
    function findWorldItem() {
        if ( player.hoveredWorldItem )
            player.hoveredWorldItem.imageHovered = false;

        const pos = player.mapToItem(world,player.lookAtPoint.x, player.lookAtPoint.y )
        const worldItem = world.childAt(pos.x, pos.y)
        player.hoveredWorldItem = worldItem instanceof WorldInteractiveItem && worldItem.hitsImage( pos )
                ? worldItem : null

        if ( player.hoveredWorldItem )
            player.hoveredWorldItem.imageHovered = true;
    }

    MouseArea {
        id: aimArea
        enabled: gameData.running
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        cursorShape: Qt.BlankCursor
        onPositionChanged: {
            if (gameData.running && !gazeReturnBehavior.enabled) {
                gazeReturnBehavior.enabled = true;
                player.gazeReturnProgress = 1;
            }
        }
    }
    
    // Bei leerem Munitionsvorrat nach zwei Sekunden eine Patrone ergänzen und nachladen.
    Timer {
        running: player.inventory.ammoTotal === 0
        repeat: true
        interval: 2000
        onTriggered: {
            player.inventory.addAmmo(1)
            player.weapon.reload();
        }
    }
}
