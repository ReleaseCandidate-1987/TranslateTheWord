import QtQuick
import QtQuick.Effects

/*!
    Enemy

    Stellt einen Raben dar, der das nächstgelegene freie Weltobjekt
    anfliegt und es bei einem Treffer mit dem Schnabel auflöst.
*/
WorldInteractiveItem {
    id: enemy
    baseHeight: 150
    baseWidth: 150
    startScale: 1
    backgroundSource: ""
    health: worldData.enemyHealth
    exp: worldData.enemyExp
    z: 3

    sprites: Sprites.bird;
    moveDirection: Enemy.Forward
    property WorldInteractiveItem target: null

    background: null
    spriteSequence: SpriteSequence {
        sprites: enemy.sprites
        running: gameData.running

        layer.enabled: true
        layer.effect: MultiEffect {
            brightness: enemy.dissolving ? 0 : enemy.hitValue
            shadowBlur: 0.1
            shadowScale: 1.1
            shadowColor: !enemy.dissolving && enemy.imageHovered ? "magenta" : Theme.transparent
            shadowEnabled: true
        }
    }

    contentItem: spriteSequence

    // Der Schnabel liegt je nach Blickrichtung auf der linken oder rechten Seite.
    readonly property point hitPoint: Qt.point(
                                          enemy.width * (enemy.moveDirection < 0 ? 0.85 : 0.15),
                                          enemy.height * 0.5
                                          )

    // Horizontaler Abstand in Pixeln, ab dem sich das Sprite umdreht.
    property real turnThreshold: 12

    /*!
        Wählt bei Bedarf ein neues Ziel und bewegt den Raben im aktuellen
        Zeitschritt darauf zu. Sobald der Schnabel das Ziel erreicht,
        wird dessen Auflöseeffekt gestartet.
    */
    function move( deltaTime ) {
        if ( enemy.defeated )
            return;

        const speed = 150 * startScale;
        const distance = speed * deltaTime;
        //otherEnemyHasSameTarget();

        if ( y > worldData.groundY )
            y = worldData.groundY;

        if ( !enemy.target || enemy.target.dissolving || enemy.target.defeated ) {
            enemy.target = findNearestTargest();
        }

        if ( !enemy.target ) {
            enemy.rotation = 0;
            return;
        }

        const directionX = enemy.target.centerX - enemy.centerX;
        if ( Math.abs( directionX ) > turnThreshold )
            moveDirection = Math.sign( -directionX );

        // Die Reststrecke vom Schnabel aus berechnen und den Zielpunkt nach unten begrenzen.
        const targetY = Math.min( enemy.target.centerY, worldData.groundY + hitPoint.y );
        const remainingX = enemy.target.centerX - (x + hitPoint.x);
        const remainingY = targetY - (y + hitPoint.y);
        const remainingDistance = Math.hypot( remainingX, remainingY );

        // Die Neigung unabhängig von der Links-rechts-Richtung berechnen und auf 15 Grad begrenzen.
        const angle = Math.atan2( remainingY, Math.abs( remainingX ) ) * 180 / Math.PI;
        enemy.rotation = -Math.max( -15, Math.min( 15, angle ) );

        if ( distance >= remainingDistance ) {
            // enemy.startScale = enemy.target.startScale;
            x = enemy.target.centerX - hitPoint.x;
            y = Math.min( enemy.target.centerY - hitPoint.y, worldData.groundY );

            if ( y + hitPoint.y >= enemy.target.y ) {
                enemy.target.dissolve();
                enemy.target = null;
            }
            return;
        }

        // Beide Achsen um denselben Anteil der Reststrecke bewegen.
        const fraction = distance / remainingDistance;
        x += remainingX * fraction;
        y += remainingY * fraction;

        //enemy.startScale += (enemy.target.startScale - enemy.startScale) * fraction;
    }

    /*!
        Prüft, ob ein anderer Rabe currentTarget bereits als Ziel verfolgt.
    */
    function otherEnemyHasSameTarget( currentTarget ) {
        // Den Zielkandidaten gegen die Ziele aller anderen Raben prüfen.
        const others = world.children.filter( c => c instanceof Enemy && c !== enemy );

        // for ( const other of others )
        //     return enemy.target === other.target

        for ( const other of others ) {
            if ( other.target === currentTarget )
                return true;
        }

        return false;
    }

    /*!
        Sucht das nächstgelegene verfügbare Ziel unter den interaktiven
        Weltobjekten. Gibt null zurück, wenn kein freies Ziel vorhanden ist.
    */
    function findNearestTargest( ) {
        const maxY = worldData.groundY - enemy.height;
        let minDistance = Infinity;
        let lastItem = null;

        for ( const item of world.children ) {
            if ( !(item instanceof WorldInteractiveItem) || item instanceof Enemy
                    || item.defeated || item.dissolving )
                continue;

            // Belegte Ziele bei der Distanzsuche überspringen.
            if ( otherEnemyHasSameTarget( item ) )
                continue;

            const targetY = Math.min( item.centerY, maxY );
            const distance = Math.hypot( item.centerX - x, targetY - y );

            if ( distance < minDistance ) {
                minDistance = distance;
                lastItem = item;
            }
        }

        return lastItem;
    }

    x: 1300
    y: 800
    property real finalPointX: 200
    property real finalPointY: 500
}