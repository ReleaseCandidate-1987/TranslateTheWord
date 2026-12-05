import QtQuick

/*!
    PulseAnimation

Lässt das Zielelement pulsieren, indem seine Deckkraft zwischen
    100 und 10 Prozent wechselt. Beim Anhalten wird die in restingOpacity
    festgelegte Deckkraft wiederhergestellt.
*/
SequentialAnimation {
    id: pulseAnimation
    required property Item target

    property real restingOpacity: 0.7

    loops: Animation.Infinite
    running: false

    onStopped: pulseAnimation.target.opacity = pulseAnimation.restingOpacity

    // Von voller Deckkraft auf 10 % abklingen.
    NumberAnimation {
        target: pulseAnimation.target
        property: "opacity"

        from: 1
        to: 0.1
        duration: 450
        easing.type: Easing.InOutSine
    }

    // Mit derselben Kurve wieder aufleuchten.
    NumberAnimation {
        target: pulseAnimation.target
        property: "opacity"

        from: 0.1
        to: 1
        duration: 450
        easing.type: Easing.InOutSine
    }

    PauseAnimation { duration: 120 }
}