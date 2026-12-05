import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Effects
import "../Controls"
import "ScreenSelect"

/*!
    ScreenSelectPage-Komponente

    Zeigt das Start- und Pausenmenü mit einer Seitenleiste für Attribute,
    Fortschritt und Hilfe. Leitet die Menüauswahl weiter und animiert
    das Ein- und Ausblenden.
*/
CPane {
    id: screenSelectPage
    width: Theme.width
    height: Theme.height
    anchors.fill: parent
    visible: opacity > 0

    property bool isOpen: true
    property bool canClose: false

    signal started()
    signal aboutToShow()
    signal aboutToHide()

    onAboutToShow: { screenSelectPageSideBar.setStartModel(); }

    /*!
        Gibt dem geschlossenen Menü den Eingabefokus, startet die
        Einblendanimation und meldet das bevorstehende Öffnen.
    */
    function open( ) {
        if ( isOpen )
            return;
        screenSelectPage.forceActiveFocus();
        openAnimation.running = true;
        aboutToShow();
    }

    /*!
        Startet die Ausblendanimation des geöffneten Menüs und meldet
        das bevorstehende Schließen.
    */
    function close() {
        if ( !isOpen )
            return;
        closeAnimation.running = true
        aboutToHide();

    }

    /*!
        Öffnet das geschlossene Menü oder schließt das geöffnete Menü,
        sobald das Schließen freigegeben ist.
    */
    function toggleOpen() {
        if ( isOpen && canClose )
            close();
        else open();
    }

    /*!
        Startet die Ausblendanimation, sofern sie gerade nicht läuft.
        Dabei wird das Signal aboutToHide nicht ausgelöst.
    */
    function startCloseAnimation() {
        if ( closeAnimation.running )
            return;
        closeAnimation.running = true
    }

    /*!
        Verarbeitet die Auswahl in der Seitenleiste. Start und Resume
        blenden das Menü aus. Attribute, Fortschritt und Hilfe wechseln
        die Inhaltsseite.
    */
    function setMode( mode ) {
        switch ( mode ) {
        case ScreenSelectPageSideBar.Start:
            screenSelectPage.canClose = true;
            closeAnimation.running = true
            screenSelectPage.started()
            break;
        case ScreenSelectPageSideBar.Resume:
            screenSelectPage.close();
            break;
        case ScreenSelectPageSideBar.Attributes:
            screenSelectPageContent.setCurrentIndex(0);
            break;
        case ScreenSelectPageSideBar.Progress:
            screenSelectPageContent.setCurrentIndex(1);
            break;
        case ScreenSelectPageSideBar.Help:
            screenSelectPageContent.setCurrentIndex(2);
            break;
        case ScreenSelectPageSideBar.Exit:
            break;
        }
    }


    Shortcut { sequence: "ESC";  onActivated: { screenSelectPage.toggleOpen() } }

    contentItem: Item {
        id: item1

        layer.enabled: true
        layer.effect: MultiEffect {

            shadowEnabled: true
            shadowBlur: 0.25
        }

        ScreenSelectPageContent {
            id: screenSelectPageContent
        }

        ScreenSelectPageSideBar {
            id: screenSelectPageSideBar

            onModeSelected: function( mode ) {
                screenSelectPage.setMode( mode );
            }
        }
    }

    ParallelAnimation {
        id: closeAnimation

        NumberAnimation {
            target: screenSelectPage
            property: "translateX"
            duration: 200; from: 0; to: -screenSelectPageSideBar.width
            easing.type: Easing.InOutQuad
        }
        NumberAnimation {
            target: screenSelectPage
            property: "opacity"
            duration: 250; from: 1; to: 0
            easing.type: Easing.InOutQuad
        }
        onFinished: {
            screenSelectPage.isOpen = false
        }
    }

    ParallelAnimation {
        id: openAnimation

        NumberAnimation {
            target: screenSelectPage
            property: "translateX"
            duration: 400; from: -screenSelectPageSideBar.width; to: 0
            easing.type: Easing.InOutQuad
        }

        NumberAnimation {
            target: screenSelectPage
            property: "opacity"
            duration: 450; from: 0; to: 1
            easing.type: Easing.InOutQuad
        }

        onFinished: {
            screenSelectPage.isOpen = true
        }
    }
}