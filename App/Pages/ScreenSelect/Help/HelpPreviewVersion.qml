import QtQuick

import "../../../Controls"

CCenteredVertical {
    id: helpPreviewVersion
    
    contentItem: CBox {
        COutlineLabel {
            text: "This preview lets you try the game in your browser. Player saves are disabled, so your progress lasts for the current session. Once you finish all the words, the word list starts over and you keep your level."
            horizontalAlignment: Text.AlignLeft
            wrapMode: Text.WordWrap
        }
    }
    
}
