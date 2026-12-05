import QtQuick
import QtQuick.Effects
import "../Controls"
import "PlayFieldUIItems"
import "Helpers/Utils.js" as Utils

/*!
    Zeigt das Hinweisbild, die Spielerleiste, das Fadenkreuz und die
    aufgedeckten Buchstaben. Beim Wortwechsel öffnet die Oberfläche
    einen Dialog, bevor das Spiel mit dem neuen Wort weiterläuft.
*/
Item {
    id: playFieldUI
    anchors.fill: parent
    width: Theme.width
    height: Theme.height

    property TranslationBox translationBox: null

    layer.enabled: true
    layer.effect: MultiEffect {
        shadowEnabled: true
        shadowBlur: 0.5
    }

    Connections {
        target: gameData

        function onCurrentWordChanged() {
            if ( playFieldUI.translationBox ) {
                playFieldUI.translationBox.destroy();
                playFieldUI.translationBox = null;
            }
            if ( !gameData.currentWord )
                return;
            Utils.bench(function() {
                gameData.pause();
                gameData.cleanUpWorldItems();
                openNextWordDialog( gameData.currentWord.source )
            }, "openNextWordDialog", "measure the time taken to create the NextWordDialog." )
        }
    }

    CDiamond {
        id: control
        width: ControlStyle.tiled(2.25)
        height: ControlStyle.tiled(2.25)
        x: parent.width - width - ControlStyle.spacing.medium
        y: ControlStyle.spacing.medium
        property url source: gameData.currentWord
                             && gameData.currentWord.source.toString().length > 0
                             ? gameData.currentWord.source : ""

        contentItem: Image {
            source: control.source
            asynchronous: true
            rotation: 45
        }
    }

    PlayerBar { id: playerBar }
    FadeCross { id: fadeCross }

    Component {
        id: translationBoxComponent
        TranslationBox {
            z: fadeCross.z - 0.1
            revealedLetters: gameData.revealedLetters
            x: (parent.width - width)  / 2
            y: parent.height - height - ControlStyle.spacing.small
        }
    }

    function openNextWordDialog( wordSource ) {
        if ( playFieldUI.nextWordDialogRef )
            return;

        nextWordDialog.source = wordSource;
        nextWordDialog.open();
    }

    NextWordDialog {
        id: nextWordDialog
        onClosed: {
            gameData.resume()
            Utils.bench(function() {
                playFieldUI.translationBox = translationBoxComponent.createObject( playFieldUI );
            }, "translationBoxComponent.createObject", "measure the time taken to create the translation box.");
        }
    }
}



























