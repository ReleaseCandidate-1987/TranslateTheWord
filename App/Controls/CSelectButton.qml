import QtQuick
import QtQuick.Controls.impl
import QtQuick.Templates as T
import "../Shapes"

T.Button {
    id: control

    implicitWidth: contentItem.implicitWidth + leftPadding + rightPadding
    implicitHeight: contentItem.implicitHeight + topPadding + bottomPadding
    font: Fonts.large.bold
    text: modelData.name

    palette.buttonText: Theme.background.primary
    rightPadding: ControlStyle.spacing.medium
    leftPadding: ControlStyle.spacing.medium
    padding: ControlStyle.spacing.small
    transformOrigin: Item.Right

    property real gradientPosition: control.highlighted || control.hovered ? 0.0 : 0.99999
    Behavior on gradientPosition {
        NumberAnimation { duration: 200; easing.type: Easing.InOutQuad }
    }

    background: Rectangle {
        gradient: Gradient {
            GradientStop { position: control.gradientPosition; color: "#00000000" }
            GradientStop { position: 1; color: Qt.alpha(control.palette.buttonText, 0.25) }
            orientation: Gradient.Horizontal
        }
    }

    contentItem: COutlineLabel {
        id: lbl
        text: control.text.toUpperCase()
        color: enabled && (control.highlighted || control.hovered)
               ? control.palette.buttonText : Qt.alpha(control.palette.buttonText, 0.5)
        font: control.font
        horizontalAlignment: Qt.AlignRight
        Behavior on color { ColorAnimation { duration: 200 } }
        minimumPointSize: 12
        minimumPixelSize: 12
        fontSizeMode: Text.Fit

        transform: Scale {
            origin.x: lbl.width
            xScale: control.down ? 1.25 : 1
            Behavior on xScale { NumberAnimation { duration: 200; easing.type: Easing.InOutQuad } }
        }
    }

    scale: 0
    SequentialAnimation on scale {
        PauseAnimation { duration: control.index * 200 }
        NumberAnimation {
            target: control; property: "scale"; duration: 150
            from: 0; to: 1.5; easing.type: Easing.InOutQuad
        }

        NumberAnimation {
            target: control; property: "scale"; duration: 400;
            from: 1.5; to: 1; easing.type: Easing.InOutQuad
        }
    }
}