import QtQuick
import "../../../Controls"

/*!
    HelpSelection-Komponete

    Zeigt die Hilfethemen in einer horizontalen Liste. Merkt sich das zuletzt
    gewählte Thema und meldet, sobald alle Einblendanimationen fertig sind.
*/
ListView {
    id: listView
    width: parent.width
    height: 67
    orientation: Qt.Horizontal
    snapMode: ListView.SnapToItem

    property int lastIndex: 0
    property var finishedAnimationIndices: []
    readonly property bool animationsFinished: count > 0 && finishedAnimationIndices.length === count
    onModelChanged: finishedAnimationIndices = []
    /*!
        Erfasst den Index eines Eintrags nach seiner Einblendanimation.
        Jeder Index wird pro Modell nur einmal gezählt.
    */
    function markAnimationsFinished( index ) {
        if ( !finishedAnimationIndices.includes( index ) )
            finishedAnimationIndices = finishedAnimationIndices.concat(index)
    }

    currentIndex: 0

    model: {
        // Die Einträge erst erzeugen, wenn der Wechsel zur Hilfeseite abgeschlossen ist.
        if ( stack.currentIndex === 2 && stack.pageSwapFinished ) {
            return [
                        { name: "Preview Version" },
                        { name: "How To Play" },
                        { name: "World Items" },
                        { name: "Controls" },
                    ]
        }

        return []
    }

    delegate:  HelpSectionDelegate { }
}