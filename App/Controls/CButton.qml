
import QtQuick
import QtQuick.Controls.impl
import QtQuick.Templates as T

T.Button {
    id: control
    text: "Button"
    implicitWidth: contentItem.implicitWidth + leftPadding + rightPadding
    implicitHeight: contentItem.implicitHeight + topPadding + bottomPadding

    palette.buttonText: Theme.foreground.primary
    // palette.accent: Theme.foreground.primary
    padding: ControlStyle.spacing.small
    font:  Fonts.label.bold
    property int horizontalAlignment: Qt.AlignHCenter

    HoverHandler { cursorShape: Qt.PointingHandCursor }

    contentItem: COutlineLabel {
        //width: parent.width
        text: control.text.toUpperCase()
        color: enabled && (control.highlighted || control.hovered || control.checked )
               ? control.palette.buttonText :  Qt.alpha(control.palette.buttonText, 0.25)
        font: control.font
        horizontalAlignment: control.horizontalAlignment
        Behavior on color { ColorAnimation { duration: 200 } }
        minimumPointSize: 12
        minimumPixelSize: 12
        fontSizeMode: Text.Fit

    }
}
