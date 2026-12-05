import QtQuick
import QtQuick.Controls.Basic

import "../../Controls"

/*!
    WorldBackground

    Zeichnet den Hintergrund der Spielwelt mit Parallaxenversatz,
    animiert die Wasserreflexion und lässt die Sterne funkeln.
    Schüsse auf die Wasserfläche lösen ausklingende Wellen aus.
*/
Item {
    id: worldBackground
    width: world.width
    height: world.height

    // Der Gegenversatz dämpft die Kamerabewegung horizontal stärker als vertikal.
    x: -player.gazeX * 0.75
    y: -player.gazeY * 0.25

    Image {
        id: backgroundImage
        anchors.fill: parent
        source: Images.backgroundImage
        fillMode: Image.PreserveAspectCrop
        verticalAlignment: Image.AlignBottom

        layer.enabled: true
        layer.smooth: true
        layer.effect: ShaderEffect {
            id: waterEffect
            property var source

            property real horizon: 0.555
            property real reflectionStrength: 0.75
            property real waveStrength: 1.0
            property real waveCount: 22.0
            property real cycleProgress: 0.0

            // Höhe des vollständig skalierten Bildes vor dem Zuschnitt.
            readonly property real scaledImageHeight: Math.max(
                backgroundImage.height,
                backgroundImage.width * backgroundImage.sourceSize.height / Math.max(1, backgroundImage.sourceSize.width)
            )

            // Da der obere Überstand abgeschnitten wird, die Wasserlinie vom unteren Bildrand aus umrechnen.
            readonly property real waterLine: 1.0 - (1.0 - horizon) * scaledImageHeight / Math.max(1, backgroundImage.height)

            readonly property size waterSize: Qt.size(backgroundImage.width, backgroundImage.height)
            // x und y speichern die normierte Trefferposition. z läuft beim Ausklingen von 0 bis 1.
            property vector3d impactA: Qt.vector3d(0, 0, 1)
            property vector3d impactB: Qt.vector3d(0, 0, 1)
            property vector3d impactC: Qt.vector3d(0, 0, 1)
            property vector3d impactD: Qt.vector3d(0, 0, 1)

            fragmentShader: "../../Effects/WaterReflection.frag.qsb"

            NumberAnimation on cycleProgress {
                from: 0
                to: 1
                duration: 3000
                loops: Animation.Infinite
                running: backgroundImage.status === Image.Ready
            }

            // Vier Einschläge können unabhängig voneinander auslaufen.
            Vector3dAnimation { id: firstImpact;  target: waterEffect; property: "impactA"; duration: 650 }
            Vector3dAnimation { id: secondImpact; target: waterEffect; property: "impactB"; duration: 650 }
            Vector3dAnimation { id: thirdImpact;  target: waterEffect; property: "impactC"; duration: 650 }
            Vector3dAnimation { id: fourthImpact; target: waterEffect; property: "impactD"; duration: 650 }

            readonly property var impacts: [firstImpact, secondImpact, thirdImpact, fourthImpact]
            property int nextImpact: 0

            Connections {
                target: player.weapon

                /*!
                    Prüft beim Schuss, ob das Fadenkreuz über der sichtbaren
                    Wasserfläche liegt, und startet dort eine Einschlagwelle.
                */
                function onShotFired() {
                    if (backgroundImage.status !== Image.Ready || backgroundImage.width <= 0 || backgroundImage.height <= 0)
                        return

                    // Den Zielpunkt in Bildkoordinaten umrechnen und auf den Bereich von 0 bis 1 normieren.
                    const point = backgroundImage.mapFromItem(player, player.lookAtPoint.x, player.lookAtPoint.y)
                    const x = point.x / backgroundImage.width
                    const y = point.y / backgroundImage.height

                    // Nur Treffer im sichtbaren Bild unterhalb der Wasserlinie übernehmen.
                    if (x < 0 || x > 1 || y < 0 || y > 1 || waterEffect.waterLine <= 0 || y <= waterEffect.waterLine)
                        return

                    const impact = waterEffect.impacts[waterEffect.nextImpact]
                    impact.stop()
                    impact.from = Qt.vector3d(x, y, 0)
                    impact.to = Qt.vector3d(x, y, 1)
                    impact.start()

                    // Nach dem letzten Eintrag wieder beim ersten beginnen.
                    waterEffect.nextImpact = (waterEffect.nextImpact + 1) % waterEffect.impacts.length
                }
            }
        }
    }

    Image {
        id: starMask
        anchors.fill: parent
        source: Images.backgroundImageStarsMask
        fillMode: Image.PreserveAspectCrop
        verticalAlignment: Image.AlignBottom
        layer.enabled: true
        layer.smooth: true
        layer.effect: ShaderEffect {
            property var source
            property real cycleProgress: 0
            property real strength: 1.0

            fragmentShader: "../../Effects/StarTwinkle.frag.qsb"

            // Einen gemeinsamen Animationswert an den Shader geben.
            NumberAnimation on cycleProgress {
                from: 0
                to: 1
                duration: 24000
                loops: Animation.Infinite
                running: starMask.status === Image.Ready
            }
        }
    }
}