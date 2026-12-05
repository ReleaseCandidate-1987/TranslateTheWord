import QtQuick

/*!
    BlinkAnimation

    Lässt das Zielelement fünfmal blinken. Pro Durchlauf wird es für
    70 Millisekunden fast unsichtbar und für 90 Millisekunden voll sichtbar.
*/
SequentialAnimation {
    id: blinkAnimation
    running: false; loops: 5
    required property Item target
    PropertyAction { target: blinkAnimation.target; property: "opacity"; value: 0.01 }
    PauseAnimation { duration: 70 }
    PropertyAction { target: blinkAnimation.target; property: "opacity"; value: 1.0  }
    PauseAnimation { duration: 90 }
}