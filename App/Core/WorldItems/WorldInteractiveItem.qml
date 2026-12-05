import QtQuick
import QtQuick.Effects

import "../../Controls"
import "../../Effects"

/*!
    WorldInteractiveItem

    Erweitert WorldItem um Lebenspunkte, einen Erfahrungswert und eine
    pixelgenaue Trefferprüfung. Zeigt Treffer visuell an und löst das
    Objekt auf, sobald seine Lebenspunkte auf 0 fallen.
*/
WorldItem {
    id: control

    padding: ControlStyle.spacing.smallest

    property bool defeated: false
    property real health: worldData.itemHealth
    property int exp: worldData.itemExp

    // Verwendet den gemeinsamen Zwischenspeicher für Bildmasken.
    readonly property ImageCache imageCache: worldData.imageCache
    property bool imageHovered: false
    property list<Sprite> sprites: []
    property SpriteSequence spriteSequence: null
    readonly property string maskSource: {
        if ( !spriteSequence )
            return String(backgroundSource);

        // Bei einer Sprite-Animation die Bildquelle des aktuellen Sprites verwenden.
        for ( const sprite of sprites ) {
            if ( sprite.name === spriteSequence.currentSprite )
                return sprite.source.toString();
        }

        return "";
    }
    enum MoveDirection {
        Backward = 1, Forward = -1
    }
    property int moveDirection: WorldInteractiveItem.Backward

    transform: Scale {
        origin.x: control.width / 2
        xScale: control.moveDirection === WorldInteractiveItem.Forward ? -1 : 1
    }

    Component.onCompleted: {
        if ( control.backgroundSource && control.spriteSequence === null )
            imageCache.request( control.backgroundSource );

        if ( control.spriteSequence ) {
            for ( const sprite of control.sprites )
                imageCache.request( sprite.source.toString() )
        }
    }

    onHealthChanged: {
        if (health <= 0 && !defeated ) {
            defeated = true;
            dissolve();
        }
    }

    background: Image {
        source: control.backgroundSource
        layer.enabled: true
        layer.effect: MultiEffect {
            brightness: control.dissolving ? 0 : control.hitValue
            // colorization: 0.5
            // colorizationColor: "red"
            shadowBlur: 0.1
            shadowScale: 1.1
            shadowColor: !control.dissolving && control.imageHovered ? "#f10dff" : Theme.transparent
            shadowEnabled: true
        }
    }

    BlinkAnimation {
        id: destroyBlink
        running: false
        target: control
        onFinished: {
            if ( canDestroy && !dissolving ) {
                control.destroy( )
            }

        }
    }

    property real hitValue: 0
    HitAnimation { id: hitAnimation; target: control }
    Component { id: damageLabel; CDamageLabel {} }


    /*!
        Prüft, ob der übergebene Punkt in Weltkoordinaten auf einem
        treffbaren Pixel des angezeigten Bildes liegt.
    */
    function hitsImage( point ) {

        const mask = imageCache.masks.get( maskSource );
        const imageItem = spriteSequence || background;

        if ( !mask || !imageItem ||imageItem.width <= 0 || imageItem.height <= 0 )
            return false;

        // Schusspunkt von Weltkoordinaten in Originalpixel umrechnen.
        const pos = imageItem.mapFromItem(world, point.x, point.y);
        const x = Math.floor(pos.x * mask.width / imageItem.width);
        const y = Math.floor(pos.y * mask.height / imageItem.height);

        if ( x < 0 || x >= mask.width || y < 0 || y >= mask.height )
            return false;

        // Die Maske speichert ihre Pixel zeilenweise in einer Liste.
        return mask.pixels[y * mask.width + x] === 1;
    }

    /*!
        Zieht bei einem Treffer Lebenspunkte ab, zeigt den zugefügten
        Schaden an und startet die Trefferanimation. Bereits besiegte
        Objekte werden übersprungen.
    */
    function reduceHealth( damage ) {
        if ( defeated )
            return;

        // Die Schadensanzeige auf die verbleibenden Lebenspunkte begrenzen.
        const out = health < damage.atk ? health : damage.atk;
        health = Math.max(0, Math.min(health, health - damage.atk) )

        const lbl = damageLabel.createObject( world.dissolves, { text: out, width: control.width, isCrit: damage.isCrit } );
        const pos = control.mapToItem(world.dissolves, 0, 0, control.width, control.height);
        lbl.x = pos.x + pos.width;
        lbl.y = pos.y + (pos.height - lbl.height) / 2;


        hitAnimation.restart();
    }

}
















