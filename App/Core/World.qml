import QtQuick
import "../Controls"
import "WorldItems"

/*!
    World

    Enthält die Spielwelt mit Hintergrund, Boden und Auflöseeffekten.
    Richtet die Ansicht nach der Spielersteuerung aus und aktualisiert
    die Weltobjekte sowie das anvisierte Objekt in jedem laufenden Bild.
*/
Item {
    id: world
    enabled: gameData.running
    width: worldData.width
    height: worldData.height
    x: player.gazeX
    y: player.gazeY + player.recoilOffsetY
    
    transform: Scale {
        // Den Zielpunkt in Weltkoordinaten umrechnen und den Zoomursprung vertikal anpassen.
        origin.x: player.lookAtPoint.x - world.x
        origin.y: player.lookAtPoint.y - world.y + player.recoilOffsetY + player.attributes.breathZoom
        xScale: player.aimZoom
        yScale: player.aimZoom
    }

    property Item dissolves: Item { parent: world; width: 0; height: 0; clip: false; z: 1 }

    WorldBackground { id: worldBackground }
    WorldGround { id: worldGround }
        
    FrameAnimation {
        id: worldAnimation
        running: gameData.running

        onTriggered: {
            const deltaTime = worldAnimation.frameTime;

            worldData.spawnClouds(deltaTime);
            worldData.spawnDropItems(deltaTime);
            worldData.spawnLetter( deltaTime );
            worldData.spawnEnemy( deltaTime );
            worldData.animate( deltaTime );

            // Mit den aktualisierten Positionen prüfen, welches Objekt im Fadenkreuz liegt.
            player.findWorldItem();
        }
    }
}






































