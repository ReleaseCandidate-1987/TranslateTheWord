import QtQuick

/*!
    RecoilAnimation

    Ruft zu Beginn jedes Durchlaufs callback auf und animiert anschließend
    den vertikalen Rückstoß. Beim Anhalten wird der Versatz auf 0 gesetzt.
*/
SequentialAnimation {
    id: recoilAnimation

    property var callback

    onStopped: player.recoilOffsetY = 0;
    
    ScriptAction {
        script: recoilAnimation.callback()
    }
    
    NumberAnimation {
        target: player
        property: "recoilOffsetY"
        to: 12
        duration: 75
        easing.type: Easing.OutQuad
    }
    
    NumberAnimation {
        target: player
        property: "recoilOffsetY"
        to: 0
        duration: 75
        easing.type: Easing.OutCubic
    }
}
