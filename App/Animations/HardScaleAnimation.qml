import QtQuick

/*!
    HardScaleAnimation

    Lässt das Zielelement dreimal kurz größer erscheinen.
    Pro Durchlauf springt der Skalierungsfaktor auf to und nach
    50 Millisekunden zurück auf 1.
*/
SequentialAnimation {
    id: animation
    loops: 3
    running: false
    required property Item target
    property real to: 1.1
    PropertyAction { target: animation.target; property: "scale"; value: animation.to }
    PauseAnimation { duration: 50 }
    PropertyAction { target: animation.target; property: "scale"; value: 1 }
    PauseAnimation { duration: 70 }
}
