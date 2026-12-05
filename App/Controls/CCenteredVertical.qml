import QtQuick
import App.Animations
import QtQuick.Layouts

import QtQuick.Effects
Item {
    id: control
    width: parent.width
    implicitHeight:   contentHost.implicitHeight

    property Item contentItem: null
    property bool animationRunning: helpSection.animationsFinished && screenSelectPageContent.stack.pageSwapFinished
    opacity: helpSection.animationsFinished  && screenSelectPageContent.stack.pageSwapFinished ? 1 : 0
    Behavior on opacity {
        NumberAnimation {
            duration: 200
            easing.type: Easing.InOutQuad
        }
    }

    onContentItemChanged: {
        if ( contentItem ) {
            contentItem.parent = contentHost
        }
    }

    Item {
        id: contentHost
        width: parent.width
        implicitHeight: control.contentItem ? control.contentItem.implicitHeight : 0

        layer.enabled: true
        layer.effect: MultiEffect {
            brightness: control.hitValue
        }
    }
    property real hitValue: 0
    SequentialAnimation {
        alwaysRunToEnd: true
        running: control.animationRunning;

        HitAnimation {
            target: control
        }
    }
    // opacity: 0
    // ParallelAnimation {
    //     alwaysRunToEnd: true
    //     running: control.animationRunning;

    //     SequentialAnimation {

    //         PauseAnimation {
    //             duration: Math.max(0, stackLayout.currentIndex ) * 100
    //         }
    //         NumberAnimation {
    //             target: control
    //             property: "opacity"
    //             duration: 350; from: 0; to: 1
    //             easing.type: Easing.InOutQuad
    //         }
    //     }

    // }
}






















