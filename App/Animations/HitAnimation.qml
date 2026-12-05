import QtQuick

/*!
    HitAnimation

    Steuert den Treffereffekt über hitValue. Die Animation setzt den Wert
    dreimal für 50 Millisekunden auf 1 und danach für 70 Millisekunden auf 0.
*/
SequentialAnimation {
    id: hitAnimation
    loops: 3
    running: false
    required property Item target
    PropertyAction { target: hitAnimation.target; property: "hitValue"; value: 1 }
    PauseAnimation { duration: 50 }
    PropertyAction { target: hitAnimation.target; property: "hitValue"; value: 0 }
    PauseAnimation { duration: 70 }
}