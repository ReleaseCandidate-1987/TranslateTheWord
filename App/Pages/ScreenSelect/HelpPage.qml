import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import "../../Controls"
import "Help"

/*!
    HelpPage-Komponente

    Zeigt die Hilfeseite des Spiels. Die Auswahl der Hilfethemen und deren
    Inhalte werden von HelpContent bereitgestellt.
*/
CPage {
    id: helpPage
    title: "Help"

    contentItem: HelpContent {
        id: helpContent
    }
}