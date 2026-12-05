import QtQuick

/*!
    DropAnimation

    Animiert den Fall des Zielelements und lässt es nach der Landung
    dreimal mit abnehmender Höhe aufprallen. Nach einer kurzen Pause
    blinkt das Element und wird anschließend zerstört.
*/
SequentialAnimation {
    id: dropAnimation
    required property Item target
    running: true

    NumberAnimation {
        target: dropAnimation.target
        property: "fallProgress"
        from: 0
        to: 1
        duration: 650
        easing.type: Easing.InQuad
    }

    // Nach der Landung klingen die Hüpfer aus.
    NumberAnimation {
        target: dropAnimation.target
        property: "bounceHeight"
        to: 18
        duration: 100
        easing.type: Easing.OutQuad
    }

    NumberAnimation {
        target: dropAnimation.target
        property: "bounceHeight"
        to: 0
        duration: 100
        easing.type: Easing.InQuad
    }

    NumberAnimation {
        target: dropAnimation.target
        property: "bounceHeight"
        to: 8
        duration: 70
        easing.type: Easing.OutQuad
    }

    NumberAnimation {
        target: dropAnimation.target
        property: "bounceHeight"
        to: 0
        duration: 70
        easing.type: Easing.InQuad
    }

    NumberAnimation {
        target: dropAnimation.target
        property: "bounceHeight"
        to: 3
        duration: 45
        easing.type: Easing.OutQuad
    }

    NumberAnimation {
        target: dropAnimation.target
        property: "bounceHeight"
        to: 0
        duration: 45
        easing.type: Easing.InQuad
    }


    PauseAnimation {
        duration: 200
    }

    BlinkAnimation {
        target: dropAnimation.target
        loops: 3
    }
    onFinished: dropAnimation.target.destroy()
}
