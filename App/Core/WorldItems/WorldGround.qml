import QtQuick
import QtQuick.Controls.Basic

/*!
    WorldGround

    Zeichnet den Boden auf der Höhe von worldData.groundY und kachelt
    die Bodengrafik horizontal bis zum rechten Rand der Spielwelt.
*/
Image {
    id: worldGround
    // Ein horizontaler Versatz ändert die Breite so, dass die rechte Kante am Weltrand bleibt.
    width: parent.width * 1.25 - x
    height: worldData.groundHeight
    source: Images.groundImage
    fillMode: Image.TileHorizontally
    verticalAlignment: Image.AlignBottom
    y: worldData.groundY
    //x: -Math.max(0, Math.min(player.width, player.lookAtPoint.x)) * 0.75
}