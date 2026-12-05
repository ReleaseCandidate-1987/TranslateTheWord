import QtQuick
import "../../../Controls"

CButton {
    id: control
    required property int index
    required property var modelData
    font: Fonts.small.bold
    highlighted: ListView.view.lastIndex === index
    text: modelData.name
    height: 67
    scale: 1
    
    background: Rectangle {
        color: control.highlighted ? Theme.background.primary : Theme.accent
        border.color: Theme.border
        Behavior on color { ColorAnimation { duration: 200 } }
    }
    
    onClicked: { helpContent.setCurrentIndex( index ) }
    
    transform: Scale {
        origin.y: control.height
        yScale: control.yScale
    }
    property real yScale: 0
    
    SequentialAnimation on yScale {
        PauseAnimation { duration: control.index * 100 }
        NumberAnimation {
            target: control; property: "yScale"; duration: 150
            from: 0; to: 1.5; easing.type: Easing.InOutQuad
        }
        NumberAnimation {
            target: control; property: "yScale"; duration: 200
            from: 1.5; to: 1; easing.type: Easing.InOutQuad
        }
        onFinished: {
            const view = control.ListView.view;
            if ( view )
                view.markAnimationsFinished( index )
        }
    }
}
