import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import "../../Controls"

/*!
    ScreenSelectPageContent-Komponente

    Zeigt neben der Menüleiste die ausgewählte Seite für Attribute,
    Fortschritt oder Hilfe und animiert den Wechsel zwischen diesen Seiten.
*/
CControl {
    id: screenSelectPageContent
    anchors.left: screenSelectPageSideBar.right
    anchors.right: parent.right
    anchors.top: parent.top
    anchors.bottom: parent.bottom
    leftPadding: ControlStyle.spacing.medium
    rightPadding: ControlStyle.spacing.none

    property alias attributesPage: attributesPage
    property alias progressPage: progressPage
    property alias helpPage: helpPage
    property alias stack: stack
    property alias currentIndex: stack.currentIndex

    shearEnabled: true
    padding: ControlStyle.spacing.medium
    
    transform: Translate {
        // Der Inhalt bewegt sich entgegen der Menüleiste mit dem 1,5-Fachen ihres Versatzes.
        x: -screenSelectPage.translateX * 1.5
    }

    /*!
       Merkt sich den zuletzt angeforderten Seitenindex. Ist der gewünschte
       Bereich noch nicht sichtbar und läuft kein Wechsel, startet die Animation.
    */
    function setCurrentIndex( index ) {
        stack.previousIndex = index;
        if (!swapPageAnimation.running && stack.currentIndex !== index)
            swapPageAnimation.start();
    }
    
    contentItem: StackLayout {
        id: stack
        currentIndex: 2
        property real translateY: 0
        property int previousIndex: -1
        readonly property bool pageSwapFinished: screenSelectPage.visible && !swapPageAnimation.running
        transform: Translate {
            y: stack.translateY
        }

        // visible: playField.gameData.started
        AttributesPage {
            id: attributesPage
        }

        ProgressPage {
            id: progressPage
        }

        HelpPage {
            id: helpPage
        }
    }

    SequentialAnimation {
        id: swapPageAnimation

        NumberAnimation {
            target: stack
            property: "translateY"
            duration: 300
            from: 0; to: -stack.height
            easing.type: Easing.InOutQuad
        }
        ScriptAction {
            script: {
                stack.currentIndex = stack.previousIndex;
                stack.translateY = stack.height
            }
        }
        NumberAnimation {
            target: stack
            property: "translateY"
            duration: 400
            to: 0
            easing.type: Easing.InOutQuad
        }
        onFinished: {
            // Eine Auswahl aus der Einblendphase nachholen.
            if ( stack.currentIndex !== stack.previousIndex )
                swapPageAnimation.start();
        }

    }
}

























