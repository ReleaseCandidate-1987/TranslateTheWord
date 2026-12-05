import QtQuick
import "../Helpers/Utils.js" as Utils

/*!
    CloudItem

    Zeigt eine Wolke, die von rechts nach links durch die Spielwelt zieht.
    Ihr vertikaler Abstand zum Boden bleibt bei einer Größenänderung
    des Spielfelds erhalten.
*/
WorldItem {
    id: cloudItem
    x: worldData.width + scaledWidth

    property real groundOffset: 0
    y: worldData.groundY - groundOffset
    // Die zufällige Starthöhe als Abstand zum Boden speichern.
    Component.onCompleted: { groundOffset = worldData.groundY - Utils.randomY(cloudItem, 0, 500); }

    z: 2 + startScale
    baseWidth: sourceSice.width
    baseHeight: sourceSice.height
    startScale: 0.5 + Math.random() * 0.5
    parent: world
    backgroundSource: ItemImages.clouds[Math.floor( Math.random() * ItemImages.clouds.length)]

    /*!
        Bewegt die Wolke im aktuellen Zeitschritt nach links. Sobald sie
        vollständig aus der Spielwelt verschwunden ist, startet sie rechts
        erneut mit zufälliger Höhe, Größe und Grafik.
    */
    function flyAndReturn( deltaTime ) {
        // Größere Wolken ziehen schneller vorbei.
        const speed = 60 * startScale;
        const distance = speed * deltaTime;

        x -= distance;

        if ( x + width <= 0 ) {
            groundOffset = worldData.groundY - Utils.randomY(cloudItem, 0, 500);
            x = worldData.width + width;
            startScale = 0.5 + Math.random() * 0.5;
            backgroundSource = ItemImages.clouds[Math.floor( Math.random() * ItemImages.clouds.length )];
        }
    }
}