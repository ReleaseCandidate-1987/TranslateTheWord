import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import App.Animations
import QtQuick.Effects
import "../../Controls"

Control {
    id: control
    required property int index
    required property var modelData
    property string title: modelData.title
    property real progress: modelData.progress
    property string progressText: modelData.progressText
    padding: ControlStyle.spacing.medium
    background: Rectangle {
        color: Theme.accent; border.color: Theme.border

        Image {
            anchors.fill: parent
            fillMode: Image.Tile
            opacity: 0.1
            horizontalAlignment: Image.AlignLeft
            verticalAlignment: Image.AlignTop
            source: {
                return "data:image/svg+xml," + encodeURIComponent(
                            `<svg>
                            <rect width='64' height='0.5' fill='${Theme.border}'/>
                            <rect width='0.5' height='64' fill='${Theme.border}' />
                            </svg>`
                            );
            }
        }

    }
    contentItem: GridLayout {
        columns: 2
        COutlineLabel {
            text: control.title
            horizontalAlignment: Text.AlignLeft
            verticalAlignment: Text.AlignBottom
Layout.fillHeight: true
            Layout.fillWidth: true
            Layout.columnSpan: 1
            color: Theme.background.primary
            font: Fonts.medium.bold
            elide: Text.ElideRight
        }
        
        COutlineLabel {
            text: control.progressText
            horizontalAlignment: Text.AlignRight
            Layout.fillHeight: true
            Layout.fillWidth: true
            Layout.rowSpan: 1
            color: Theme.background.primary
            font: Fonts.title.bold
            fontSizeMode: Text.HorizontalFit
            minimumPointSize: 16
        }
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 32
            Layout.columnSpan: 2
            border.color: Theme.border
            color: Qt.alpha(Theme.background.secondary, 0.25)
            Rectangle {
                x: parent.border.width
                y: parent.border.width
                color: Qt.alpha(Theme.background.primary, 0.75)
                height: parent.height - parent.border.width * 2
                width: parent.width * Math.max(0, Math.min(control.progress, 1.0)) - parent.border.width * 2
            }
        }
        layer.enabled: true
        layer.effect: MultiEffect {
            brightness: control.hitValue
        }
    }


    opacity: 0
    property real hitValue: 0
    SequentialAnimation on scale {
        PauseAnimation { duration: control.index * 200 }
        ParallelAnimation {
            NumberAnimation {
                target: control; property: "opacity"; duration: 250
                from: 0; to: 1; easing.type: Easing.InOutQuad
            }
            HitAnimation {
                target: control; loops: 3
            }
        }
    }
}
