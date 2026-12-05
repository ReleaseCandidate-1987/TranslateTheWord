import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Effects
import QtQuick.Layouts

import "../../Controls"


Rectangle {
    id: control
    width: 800
    implicitHeight: clayout.implicitHeight + clayout.anchors.topMargin + clayout.anchors.bottomMargin
    color: Theme.background.primary
    border.color: Theme.border

    property url source
    signal clicked()
    transform: Matrix4x4 {
        matrix: {
            return Qt.matrix4x4(
                        1, -0.15, 0, 0,
                        0, 1, 0, 0,
                        0, 0, 1, 0,
                        0, 0, 0, 1,
                        )
        }
    }
    layer.enabled: true
    layer.effect: MultiEffect {
        shadowHorizontalOffset: 10
        shadowVerticalOffset: 10
        shadowBlur: 0.5
        shadowScale: 1.01
        shadowEnabled: true
        shadowOpacity: 0.25
    }

    Image {
        anchors.fill: parent
        fillMode: Image.Tile
        horizontalAlignment: Image.AlignTop
        verticalAlignment: Image.AlignLeft
        opacity: 0.5
        source: SVG.tile()
        asynchronous: true
    }
    
    ColumnLayout {
        id: clayout
        anchors {
            fill: parent
            leftMargin: ControlStyle.tiled(1)
            rightMargin: ControlStyle.tiled(1)
            topMargin: ControlStyle.tiled(1)
            bottomMargin: ControlStyle.tiled(1)
        }
        
        spacing: ControlStyle.spacing.large
        COutlineLabel {
            text: "TRANSLATE THE WORD"
            horizontalAlignment: Text.AlignLeft
            wrapMode: Text.WordWrap
            Layout.fillWidth: true
            font: Fonts.medium.bold
            
        }
        
        RowLayout {
            spacing: ControlStyle.spacing.medium
            Image {
                Layout.preferredHeight: 156
                Layout.preferredWidth: 156
                source: control.source
                fillMode: Image.Stretch
                asynchronous: true
            }
            COutlineLabel {
                x: 75
                y: 59
                text: "Shoot at letters on the playing field to spell out the word corresponding to the image shown."
                horizontalAlignment: Text.AlignLeft
                wrapMode: Text.WordWrap
                Layout.fillWidth: true
                font: Fonts.small.bold
                opacity: 0.75
            }
        }
        
        
        RowLayout {
            spacing: ControlStyle.spacing.medium
            
            Layout.alignment: Qt.AlignRight
            COutlineLabel {

                opacity: 0.5
                text: "Once the dialog is closed, the round begins."
                horizontalAlignment: Text.AlignLeft
                verticalAlignment: Text.AlignBottom
                wrapMode: Text.WordWrap
                Layout.fillHeight: true
                Layout.rightMargin: 16
                font: Fonts.smallest.bold

            }
            Control {
                Layout.preferredWidth: 200
                Layout.preferredHeight: 80
                padding: ControlStyle.spacing.none
                leftPadding: ControlStyle.spacing.none
                contentItem: CButton {
                    text: "Got it"
                    font: Fonts.small.bold
                    palette.buttonText: Theme.background.primary
                    background: Rectangle {
                        color: Theme.accent
                    }
                    onClicked: control.clicked()
                }
            }
        }
        
    }
    
    
}
