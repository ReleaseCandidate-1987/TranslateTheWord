import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import "../../Controls"

/*!
    ScreenSelectPageSideBar-Komponente

    Zeigt den Spieltitel und die Navigation des Start- und Pausenmenüs.
    Hebt den gewählten Seitenbereich hervor und meldet jede Menüauswahl
    über modeSelected.
*/
CControl {
    id: screenSelectPageSideBar
    width: screenSelectPage.leftWidth
    height: parent.height
    shearEnabled: true
    padding: ControlStyle.spacing.medium

    transform: Translate { x: screenSelectPage.translateX }

    signal modeSelected( mode: int )
    enum SelectedMode {
        Start, Resume, Attributes, Progress, Help, Exit
    }

    /*!
        Baut die Menüliste für den aktuellen Spielzustand auf.
        Nach dem Spielstart ersetzt Resume den Eintrag Start.
        Attributes und Progress werden vor Help eingefügt.
    */
    function setStartModel() {
        listView.model = [];
        const model = [
                    { name: "Start", mode: ScreenSelectPageSideBar.Start , canHighlight: false },
                    { name: "Help", mode: ScreenSelectPageSideBar.Help, canHighlight: true },
                ]
        if ( playField.gameData.started ) {
            model.splice(0, 1)
            model.splice(0, 0,{ name: "Resume", mode: ScreenSelectPageSideBar.Resume, canHighlight: false })
            model.splice(1, 0,{ name: "Attributes", mode: ScreenSelectPageSideBar.Attributes, canHighlight: true })
            model.splice(2, 0,{ name: "Progress", mode: ScreenSelectPageSideBar.Progress, canHighlight: true })
        }

        listView.model = model;
    }

    Component.onCompleted: setStartModel();

    contentItem: Item {
        id: screenSelect

        COutlineLabel {
            id: titleLabel
            width: parent.width
            minimumPointSize: 24
            fontSizeMode: Text.Fit
            text: "Translate \nThe Word"
            horizontalAlignment: Text.AlignRight
            verticalAlignment: Text.AlignTop
            Layout.fillWidth: true
            font: Fonts.title.bold
            color: Theme.background.primary
            rightPadding: ControlStyle.spacing.medium
        }

        ListView {
            id: listView
            interactive: false
            width: parent.width
            height: contentHeight
            property string selectedName: "Help"

            // Die Liste vertikal zentrieren, frühestens unterhalb des Titels beginnen.
            y: Math.max( titleLabel.implicitHeight , Math.min( parent.height, ( parent.height - height ) / 2 ) )

            delegate: CSelectButton {
                required property var modelData
                required property int index
                property bool canHighlight: modelData.canHighlight
                highlighted: canHighlight && ListView.view.selectedName === modelData.name

                width: ListView.view.width
                onClicked: {
                    ListView.view.currentIndex = index;
                    screenSelectPageSideBar.modeSelected( modelData.mode )
                    if ( modelData.canHighlight ) {
                        ListView.view.selectedName = modelData.name
                    }
                }
            }
        }

        CSelectButton {
            property int index: Math.max(0, listView.count)
            width: parent.width
            text: "Exit"
            onClicked: screenSelectPageSideBar.modeSelected(ScreenSelectPageSideBar.Exit)
            // Exit sitzt am unteren Rand oder direkt hinter dem letzten Listeneintrag.
            y: Math.max(parent.height - height, listView.y + listView.height)
        }

    }
}
