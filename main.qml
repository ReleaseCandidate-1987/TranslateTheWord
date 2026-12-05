import QtQuick
import QtQuick.Controls
import App

Window {
    id: window
    width: Theme.width
    height: Theme.height

    visible: true
    title: Theme.title
    color: Theme.background.primary

    App { id: app; anchors.fill: parent }
}

