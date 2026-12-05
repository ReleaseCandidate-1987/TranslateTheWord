import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import App.Core.DataObjects
import "../../../Controls"

CCenteredVertical {
    contentItem:  CBox {
        COutlineLabel {
            text: "Meet the letters, supplies, and hazards you’ll encounter on the playfield."
            horizontalAlignment: Text.AlignLeft
            wrapMode: Text.WordWrap
        }
        
        CImageRow {
            images: [ Letters.letterA ]
            text: "Shoot the letters you need to reveal the full word."
        }
        
        CImageRow {
            images: [ ItemImages.droppables[0] ]
            text: "Shoot it to make it drop ammunition."
        }
        CImageRow {
            images: [ ItemImages.droppables[1] ]
            text: "Reduces your experience points within your current level."
        }
        CImageRow {
            images: [ ItemImages.droppables[2] ]
            text: "Reveals a missing letter in the current word."
        }
        CImageRow {
            images: [ ItemImages.droppables[3] ]
            text: "Grants extra experience points."
        }
        CImageRow {
            images: [ "../../assets/images/sprites/bird/bird_img.png" ]
            text: "Hit your targets before the raven destroys them."
        }
    }
    
}
