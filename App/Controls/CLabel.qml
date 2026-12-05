import QtQuick
import QtQuick.Controls

Label {
    id: control
    color: Theme.foreground.primary
    horizontalAlignment: Text.AlignHCenter
    verticalAlignment: Text.AlignVCenter
    font: Fonts.label.regular
    text: "Label"
    opacity: enabled ? 1 : 0.25
}
