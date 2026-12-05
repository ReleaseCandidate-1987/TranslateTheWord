import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "../../../Controls"

/*!
    HelpContent-Komponente

    Verbindet die Auswahl der Hilfethemen mit den zugehörigen Inhalten.
    Zeigt das gewählte Thema in einem scrollbaren Bereich und animiert
    den Wechsel zwischen den Themen.
*/
Item {
    id: helpContent

    /*!
        Merkt sich den gewählten Themenindex und startet den Wechsel,
        wenn das Thema noch nicht angezeigt wird und keine Animation läuft.
    */
    function setCurrentIndex( index ) {
        if ( helpSection.lastIndex === index )
            return;
        helpSection.lastIndex = index
        if ( !swapPageAnimation.running && stackLayout.currentIndex !== index )
            swapPageAnimation.start()
    }

    HelpSelection { id: helpSection }

    ScrollView {
        id: scrollView
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: helpSection.bottom
        anchors.bottom: parent.bottom
        contentWidth: availableWidth
        // Der Scrollbereich richtet sich nach der natürlichen Höhe des aktuellen Themas.
        contentHeight: stackLayout.children[stackLayout.currentIndex]?.implicitHeight ?? 0

        StackLayout {
            id: stackLayout
            property bool pageSwapFinished: screenSelectPage.visible && !swapPageAnimation.running
            width: scrollView.contentWidth
            height: Math.max(scrollView.availableHeight, scrollView.contentHeight)
            Component.onCompleted: stackLayout.currentIndex = helpSection.lastIndex
            HelpPreviewVersion {  }

            HelpHowToPlay { }

            HelpWorldItems { }

            HelpControls { }

            property real translateY: 0
            transform: [
                Translate {
                    y: stackLayout.translateY
                }
            ]
        }
    }

    SequentialAnimation {
        id: swapPageAnimation

        onFinished: {
            // Eine Auswahl aus der Einblendphase nachholen.
            if (stackLayout.currentIndex !== helpSection.lastIndex)
                swapPageAnimation.start();
        }
        ParallelAnimation {

            NumberAnimation {
                target: stackLayout
                property: "opacity"
                duration: 300; from: 1; to: 0
                easing.type: Easing.InOutQuad
            }

            NumberAnimation {
                target: stackLayout
                property: "translateY"
                duration: 400; from: 0; to: -100
                easing.type: Easing.InOutBack
                easing.overshoot: 2.2
            }
        }

        ScriptAction {
            script: {
                // Im ausgeblendeten Zustand wechseln und das neue Thema unterhalb positionieren.
                stackLayout.currentIndex = helpSection.lastIndex;
                stackLayout.translateY = stackLayout.height;
                stackLayout.opacity = 1;
            }
        }

        NumberAnimation {
            target: stackLayout
            property: "translateY"
            duration: 300;  to: 0
            easing.type: Easing.InOutQuad
        }
    }
}