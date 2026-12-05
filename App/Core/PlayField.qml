import QtQuick
import "../Controls"
import "WorldItems"

/*!
    PlayField

    Verbindet die Spielwelt, die Spielersteuerung und die Spieloberfläche
    mit den zugehörigen Zustandsdaten. Stellt gameData und player auch
    außerhalb des Spielfelds bereit.
*/
Item {
    id: playField
    anchors.fill: parent
    width: Theme.width
    height: Theme.height

    property alias gameData: gameData
    property alias player: player

    WorldData { id: worldData }
    GameData { id: gameData }

    World { id: world }
    Player { id: player }
    PlayFieldUI { id: playFieldUI }
}
























































