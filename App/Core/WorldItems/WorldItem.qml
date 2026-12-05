import QtQuick
import QtQuick.Controls
import QtQuick.Effects

import "../../Controls"
import "../../Effects"

/*!
    WorldItem

    Dient als Basis für Objekte in der Spielwelt. Legt deren Größe und
    Darstellung fest und stellt Fallbewegung, Lebensdauer und Auflöseeffekt bereit.
*/
Control {
    id: control
    width: scaledWidth
    height: scaledHeight
    padding: ControlStyle.spacing.smallest
    z: startScale

    property real baseWidth: worldData.worldItemSize
    property real baseHeight: worldData.worldItemSize
    property real scaledWidth: baseWidth * startScale
    property real scaledHeight: baseHeight * startScale
    property real startScale: 0.5 + Math.random() * 1.0

    property size sourceSice: img.sourceSize
    property url backgroundSource: Images.isometric
    property int fillMode: Image.Stretch

    property real velocity: 0
    property bool landed: false
    property real lifetime: 5 + Math.random() * 5

    property real elapsedLifetime: 0

    property bool dissolving: false
    property bool canDestroy: false
    property real centerX: x + width / 2
    property real centerY: y + height / 2

    background: Image {
        id: img
        source: control.backgroundSource
        fillMode: control.fillMode
    }

    SequentialAnimation on scale {
        NumberAnimation {
            target: control
            property: "scale"
            duration: 200; from: 0; to: 2
            easing.type: Easing.InOutQuad
        }
        NumberAnimation {
            target: control
            property: "scale"
            duration: 200; from: 2; to: control.startScale
            easing.type: Easing.InOutQuad
        }
    }

    Component {
        id: dissolveComponent
        PixelDissolve {
            x: control.x
            y: control.y
            z: control.z
            width: control.width
            height: control.height
        }
    }

    /*!
        Nimmt das Objekt als Bild auf und übergibt die Aufnahme an den
        PixelDissolve-Effekt. Sobald der Effekt endet, werden das Objekt
        und der Effekt zerstört.
    */
    function dissolve() {
        if ( dissolving )
            return;

        dissolving = true;
        const started = control.grabToImage(function(snapshot) {
            const effect = dissolveComponent.createObject( world.dissolves, { snapshot: snapshot, });
            if ( !effect ) {
                dissolving = false;
                return;
            }

            // Das Original erst ausblenden, wenn der Effekt erzeugt wurde.
            control.visible = false;

            effect.finished.connect( function() {
                control.destroy();
                effect.destroy();
            } );
        } );

        if ( !started )
            dissolving = false;
    }

    /*!
        Aktualisiert die Fallbewegung und prüft, ob das Objekt auf dem
        Boden oder einem anderen Objekt landet. Nach Ablauf der Lebensdauer
        startet die Blinkanimation, auch wenn das Objekt noch fällt.
    */
    function fall( deltaTime, interactiveItemsByColumn ) {
        if ( dissolving )
            return;

        elapsedLifetime += deltaTime;

        if ( elapsedLifetime >= lifetime && !canDestroy ) {
            destroyBlink.start();
            canDestroy = true;
        }

        // Auflagepunkt an der Unterseite des Würfels.
        const currentBottom = y + height * 0.75;
        let landigY = worldData.groundY;

        // Nur die eigene und die beiden benachbarten Pixelspalten prüfen.
        const column = Math.floor(centerX);

        for ( let nearbyColumn = column - 1; nearbyColumn <= column + 1; ++nearbyColumn ) {
            const others = interactiveItemsByColumn.get(nearbyColumn);

            if ( !others )
                continue;

            for ( const other of others ) {
                if ( other === this || !other.visible || Math.abs(centerX - other.centerX) > 1 )
                    continue;

                const otherTop = other.y + other.height * 0.25;

                if ( otherTop >= currentBottom - 0.01 ) {
                    z = other.z + 0.001
                    landigY = Math.min(landigY, otherTop);
                }
            }
        }

        if ( landed ) {
            // Stehen bleiben, solange die Auflage noch da ist.
            if ( Math.abs(currentBottom - landigY) <= 0.01 )
                return;
            landed = false;
        }

        // Größere Objekte fallen mit stärkerer Beschleunigung.
        const gravity = worldData.gravity * (0.5 + 0.5 * startScale);

        // Der Fallweg berücksichtigt die bisherige Geschwindigkeit und die Beschleunigung im Zeitschritt.
        const distance = velocity * deltaTime + 0.5 * gravity * deltaTime * deltaTime;
        velocity += gravity * deltaTime;
        const bottom = currentBottom + distance;

        if ( bottom >= landigY ) {
            y = landigY - height * 0.75;
            landed = true;
            velocity = 0;
        } else
            y += distance;
    }
}
