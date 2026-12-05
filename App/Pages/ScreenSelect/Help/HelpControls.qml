import QtQuick
import "../../../Controls"

CCenteredVertical {
    contentItem: CBox {
        COutlineLabel {
            text: "Move your mouse to guide the crosshair across the playfield."
            horizontalAlignment: Text.AlignLeft
            wrapMode: Text.WordWrap
        }
        
        CImageRow {
            text: "Click to fire a shot."
            images: [ Icons.lbtn ]
        }
        
        CImageRow {
            text: "Hold to aim."
            images: [ Icons.rbtn ]
        }
        
        CImageRow {
            text: "Press to reload."
            images: [ Icons.rkey ]
        }
        
        CImageRow {
            text: "The crosshair stays visible during play. It shows where you’re aiming and indicates when you’re reloading."
            images: [ SVG.crossImagePlus(ControlStyle.tiled(1), ControlStyle.tiled(1)) ]
        }
    }
}
