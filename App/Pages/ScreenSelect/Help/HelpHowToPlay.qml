import QtQuick
import "../../../Controls"

CCenteredVertical {
    
    contentItem: CBox {
        COutlineLabel {
            text: "The picture on the playfield is your clue. Think of the word it represents, then look for the letters you need among the falling targets. Shoot the matching letters in any order; each correct hit fills a slot, and if a letter appears twice, hit it again to fill the next matching slot. Complete the word to earn experience points and move on to the next picture."
            horizontalAlignment: Text.AlignLeft
            wrapMode: Text.WordWrap
        }
        
        CImageRow {
            text: "What word does this picture suggest? Which letters would you shoot to spell it?"
            images: [ "../../assets/images/words/bowling-128x128.png" ]
        }
    }
}
