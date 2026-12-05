import QtQuick
import QtQuick.Controls
import QtQuick.Effects
Pane {
    id: control
    width: Theme.width
    height: Theme.height
    padding: ControlStyle.spacing.none

    readonly property real leftWidth: Math.max(350, Math.min(750, parent.width * 0.5))

    property real translateX: 0

    background: Rectangle {
        color: Qt.alpha(Theme.accent, 0.5)
        Rectangle {
            id: rectangle
            width: control.leftWidth
            height: parent.height

            color: Theme.accent
            border.color: Theme.border
            layer.enabled: true
            layer.effect: MultiEffect {
                shadowBlur: 0.5
                shadowHorizontalOffset: 20
                shadowEnabled: true
                shadowOpacity: 0.25
            }

            Image {
                anchors.fill: parent
                fillMode: Image.Tile
                opacity: 0.1
                horizontalAlignment: Image.AlignLeft
                verticalAlignment: Image.AlignTop
                source: SVG.tile()
            }

            transform: [
                Matrix4x4 {
                    matrix: Qt.matrix4x4(
                                1, -0.15, 0, -1,
                                0, 1.01, 0, -1,
                                0, 0, 1, 0,
                                0, 0, 0, 1,
                                )
                },
                Translate {
                    x: control.translateX
                }

            ]
        }
    }
}
