import QtQuick
import QtQuick.Shapes


Item {
    id: control
    height: 32
    width: 300
    
    property color progressColor: Theme.foreground.primary
    Behavior on progressColor { ColorAnimation { duration: 200; easing.type: Easing.InOutQuad } }
    property real progress: 0.5
    property real animatedProgress: progress
    Behavior on animatedProgress { enabled: animateProgress; NumberAnimation { duration: 200; easing.type: Easing.InOutQuad } }
    property int tiles: 10

    property bool animateProgress: true

    Rectangle {
        anchors.fill: parent
        // opacity: 0.25
        // gradient: Gradient {
        //     GradientStop { position: 0; color: control.progressColor }
        //     GradientStop { position: 1; color: "#00000000"; }
        //     orientation: Gradient.Horizontal
        // }
        border.color: Theme.border
        color: Qt.alpha(Theme.background.primary, 0.25)
    }
    
    // Fortschrittsbalken.
    Rectangle {
        opacity: 0.5
        color: control.progressColor
        height: control.height
        width: Math.max(0, Math.min(control.width * control.animatedProgress, control.width))
    }
    
    onWidthChanged: canvas.requestPaint()
    onHeightChanged: canvas.requestPaint()

    // Zeichnet die einzelnen Kacheln als overlay.
    Canvas {
        id: canvas
        anchors.fill: parent
        onPaint: {
            const ctx = getContext("2d");
            ctx.clearRect(0,0,width,height);

            const count = control.tiles;
            let tileWidth = width / count;
            ctx.strokeStyle = Theme.border
            ctx.beginPath();
            for ( let x = tileWidth; x < width; x+=tileWidth ) {
                ctx.moveTo(x, 0.5);
                ctx.lineTo(x, height-1)
            }
            ctx.stroke();
            ctx.strokeRect(0,0,width,height)
        }
    }
}




















