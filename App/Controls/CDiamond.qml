import QtQuick
import QtQuick.Controls
import QtQuick.Shapes
import "../Shapes"

Control {
    id: control
    implicitHeight: ControlStyle.tiled(1)
    implicitWidth: ControlStyle.tiled(1)
    padding: ControlStyle.spacing.medium
    property color color: Theme.foreground.primary
    property real colorOpacity: 0.25
    hoverEnabled: false
    Behavior on colorOpacity { NumberAnimation { duration: 200; easing.type: Easing.InOutQuad } }

    background: Rectangle {
        id: crect
        anchors.fill: parent

        color: Qt.alpha(control.color, 0.15)
        border.color: Qt.alpha(control.color, 0.4)

        transform: Matrix4x4 {
            matrix: {
                const w = crect.width
                return Qt.matrix4x4(
                    0.5, -0.5, 0, crect.width / 2,
                    0.5, 0.5, 0, 0,
                    0, 0, 1, 0,
                    0, 0, 0, 1
                )
            }
        }

        Rectangle {
            anchors.fill: parent
            anchors.margins: ControlStyle.spacing.smallest
            color: Qt.alpha(control.color, 0.25)
            border.color: Qt.alpha(control.color, 0.5)
        }
    }
}
