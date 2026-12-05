import QtQuick


Item {
    id: effect

    required property var snapshot
    readonly property int columns: 8
    readonly property int rows: 8
    readonly property real tileWidth: width / columns
    readonly property real tileHeight: height / rows
    // Farbe und Breite des Kachelrahmens.
    property color borderColor: "#b8a5dc"
    property real borderWidth: 0.75

    property real progress: 0

    signal finished()
    signal started()

    ShaderEffect {
        anchors.fill: parent
        anchors.margins: -480   // Platz für die auseinanderfliegenden Kacheln.
        opacity: 1 - effect.progress
        scale: 2 - effect.progress * 0.5
        // Ein gemeinsamer Snapshot für alle Kacheln.
        property var source: Image {
            source: effect.snapshot.url
            visible: false
        }

        property real progress: effect.progress
        property size gridSize: Qt.size(effect.columns, effect.rows)
        property size tileSize: Qt.size(effect.tileWidth, effect.tileHeight)
        property real seed: Math.random() * 1000
        property real margin: -anchors.margins
        property color borderColor: effect.borderColor
        property real borderWidth: effect.borderWidth

        mesh: GridMesh {
            resolution: Qt.size(4 * effect.columns * effect.rows - 1, 1)
        }

        vertexShader: "PixelDissolve.vert.qsb"
        fragmentShader: "PixelDissolve.frag.qsb"
    }

    NumberAnimation {
        target: effect
        property: "progress"
        duration: 3000
        from: 0; to: 1;
        easing.type: Easing.OutCubic
        running: true
        onStarted: effect. started()
        onFinished: effect.finished()
    }
}
