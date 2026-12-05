import QtQuick

Rectangle {

    border.color: Theme.border
    gradient: Gradient {
        GradientStop { position: 0; color: Qt.alpha(Theme.background.primary, 0.8) }
        GradientStop { position: 0.7; color: Qt.alpha(Theme.background.primary, 0.8) }
        GradientStop { position: 1; color: Qt.alpha(Theme.background.secondary, 0.5) }
        orientation: Gradient.Horizontal
    }
}
