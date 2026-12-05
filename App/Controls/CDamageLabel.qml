import QtQuick

COutlineLabel {
    id: control
    z: 100
    parent: world
    property bool isCrit: false

    color: isCrit ? Theme.yellow : Theme.foreground.primary
    scale: isCrit ? 2 : 1

    // Die Aufwärtsbewegung relativ zur Startposition anwenden.
    transform: Translate {
        id: rise
    }

    ParallelAnimation {
        running: true

        NumberAnimation {
            target: rise
            property: "y"
            from: 0
            to: -100
            duration: 650
            easing.type: Easing.OutQuad
        }

        NumberAnimation {
            target: control
            property: "scale"
            from: control.isCrit ? 2.28 : 1.18
            to: control.isCrit ? 2 : 1
            duration: 160
            easing.type: Easing.OutCubic
        }

        SequentialAnimation {
            PauseAnimation { duration: 410 }

            NumberAnimation {
                target: control
                property: "opacity"
                from: 1
                to: 0
                duration: 240
                easing.type: Easing.InOutQuad
            }
        }

        // Das mit damageLabel.createObject(...) erzeugte Label entfernen.
        onFinished: control.destroy()
    }
}
