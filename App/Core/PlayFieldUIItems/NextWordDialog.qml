import QtQuick
import "../../Controls"

/*!
    Zeigt beim Wortwechsel das Hinweisbild für die nächste Runde.
    Der Dialog schließt sich, sobald der Spieler den Hinweis bestätigt.
*/
CDialog {
    id: nextWordDialog

    property url source: ""
    contentItem: NextWordDialogContent {
        source: nextWordDialog.source
        onClicked: nextWordDialog.close()
    }
}
