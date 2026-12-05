import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts
import QtQuick.Effects
import App.Animations
import "../../Controls"

/*!
    TranslationBox

    Zeigt für jede Buchstabenposition des gesuchten Worts eine Raute.
    Die Rauten erscheinen nacheinander. Aufgedeckte Buchstaben werden
    in ihren Feldern angezeigt und bei einem passenden Treffer hervorgehoben.
*/
Control {
    id: control

    property var revealedLetters: ["a", "b", "", "s"] // Aufgedeckte Felder aus gameData.

    hoverEnabled: false
    contentItem: RowLayout {
        spacing: 1
        Repeater {
            id: repeater
            model: control.revealedLetters.length

            CDiamond {
                id: poly
                Layout.preferredWidth: ControlStyle.tiled(1)
                Layout.preferredHeight:  ControlStyle.tiled(1)
                scale: 0

                SequentialAnimation on scale {
                    PauseAnimation {
                        // Die Felder von rechts nach links im Abstand von 100 Millisekunden einblenden.
                        duration: (control.revealedLetters.length - index) * 100
                    }
                    NumberAnimation {
                        target: poly
                        property: "scale"
                        duration: 400
                        from: 0
                        to: 1.5
                        easing.type: Easing.InOutQuad
                    }
                    NumberAnimation {
                        target: poly
                        property: "scale"
                        duration: 200
                        from: 1.5
                        to: 1
                        easing.type: Easing.InOutQuad
                    }
                }

                property real hitValue: 0
                layer.enabled: true
                layer.effect: MultiEffect { brightness: poly.hitValue }

                Connections {
                    target: player.progress
                    /*!
                        Startet den Treffereffekt für dieses Feld, wenn sein
                        aufgedeckter Buchstabe dem gemeldeten Treffer entspricht.
                    */
                    function onLetterHit( letter ) {
                        if ( letter.toUpperCase() === control.revealedLetters[index] )
                            hitAnimation.start();
                    }
                }

                ParallelAnimation {
                    id: hitAnimation
                    HardScaleAnimation { loops: 6; target: poly; to: 1.5 }
                    HitAnimation { loops: 6; target: poly }
                }

                COutlineLabel {
                    anchors.fill: parent
                    text: control.revealedLetters[index] ??  ""
                    rightPadding: 8
                    leftPadding: 8
                    font: Fonts.label.bold
                }
            }
        }
    }
}