import QtQuick
import QtQuick.Controls.Basic

import "Core"
import "Controls"
import "Pages"

/*!
    App-Komponente

    Verbindet das Spielfeld mit dem Auswahlmenü von Translate the Word.
    Über das Menü wird das Spiel gestartet. Beim Öffnen des Menüs pausiert
    es, beim Schließen läuft es weiter.
*/
Item {
    id: app
    width: Theme.width
    height: Theme.height

    PlayField { id: playField }

    ScreenSelectPage {
        id: screenSelectPage
        onStarted: {
            playField.gameData.start();
        }
        onAboutToShow: {
            playField.gameData.pause();
        }
        onAboutToHide: {
            playField.gameData.resume();
        }
    }
    onWidthChanged: {
        // Unter 900 Pixeln auf kompaktere Bedienelemente umschalten.
        ControlStyle.controlSize = width < 900 ? 42 : 64
    }


}