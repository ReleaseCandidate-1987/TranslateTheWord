import QtQuick
import QtQuick.Layouts

RowLayout {
    id: control
    spacing: ControlStyle.spacing.small
    property string text: "Lorem ipsum dolor sit amet, est Lorem ipsum dolor sit amet."
    property var images: [ ]
    Repeater {
        model: control.images
        Image {
            Layout.alignment: Qt.AlignTop
            Layout.preferredWidth: ControlStyle.tiled(1)
            Layout.preferredHeight: ControlStyle.tiled(1)
            source: modelData
            asynchronous: true
        }
    }
    
    COutlineLabel {
        text: control.text
        horizontalAlignment: Text.AlignLeft
        Layout.fillWidth: true
        wrapMode: Text.WordWrap
        font: Fonts.small.bold
    }
}
