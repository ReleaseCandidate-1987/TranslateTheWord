import QtQuick
import QtQuick.Controls

Control {
    id: control
    implicitHeight: ControlStyle.tiled(1)
    implicitWidth: ControlStyle.tiled(1)
    hoverEnabled: true
    padding: ControlStyle.spacing.smallest
    leftPadding: shearEnabled ?
                     padding - Math.min(0, shearX) * Math.max(0, height - bottomPadding)
                   : padding
    property bool shearEnabled: false
    readonly property real shearX: shearEnabled ? -0.15 : 0

    transform: Matrix4x4 {
        matrix: {
            return Qt.matrix4x4(
                        1, control.shearX, 0, 0,
                        0, 1, 0, 0,
                        0, 0, 1, 0,
                        0, 0, 0, 1,
                        )
        }
    }

}
