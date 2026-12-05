import QtQuick
import QtQuick.Effects
import QtQuick.Layouts
import App.Animations
import "../../Controls"

/*!
    PlayerBar

    Zeigt das Spielerlevel, den Fortschritt zum nächsten Level, die
    Magazinbelegung und den Munitionsvorrat. Ein Levelaufstieg wird
    durch kurzes Aufleuchten und Vergrößern der Spielerleiste hervorgehoben.
*/
Item {
    id: control
    width: 400
    height: 100
    x: ControlStyle.spacing.medium
    y: ControlStyle.spacing.medium

    layer.enabled: true
    layer.effect: MultiEffect { brightness: control.hitValue }
    property real hitValue: 0

    Connections {
        target: player.progress
        /*! Startet die Animation der Spielerleiste, sobald sich das Level ändert. */
        function onLevelChanged() {
            lvlUpAnimation.start();
        }
    }

    ParallelAnimation {
        id: lvlUpAnimation
        HardScaleAnimation { loops: 6; target: control }
        HitAnimation { loops: 6; target: control }
    }
    
    CDiamond {
        id: diamond
        width: height
        height: parent.height
        scale: 1
        COutlineLabel {
            text: `${player.progress.level}`
            font: Fonts.medium.bold
            anchors.fill: parent
        }
    }

    Item {
        id: topItem
        height: parent.height * 0.5
        anchors.left: diamond.right
        anchors.right: parent.right
        anchors.top: parent.top

        transform: Matrix4x4 {
            matrix: Qt.matrix4x4(
                        1, 1, 0, 0,
                        0, 1, 0, 0,
                        0, 0, 1, 0,
                        0, 0, 0, 1
                        )
        }
        Rectangle {
            x: -44
            y: 0
            width: 275
            height: 24
            color: Qt.alpha(Theme.foreground.primary, 0.15)
            border.color: Qt.alpha(Theme.foreground.primary, 0.5)
            Rectangle {
                id: inner
                x: 1
                y: 1
                width: {
                    // Am Maximallevel ist der Balken voll.
                    const nextLevelExp = player.progress.nextLevelExp;
                    if (nextLevelExp === 0)
                        return parent.width - 1;

                    // Die Breite bleibt zwischen leer und voll.
                    const progress = player.progress.currentExp / nextLevelExp;
                    if (!Number.isFinite(progress))
                        return 0;

                    return Math.max(0, parent.width * Math.min(progress, 1) - 1);
                }
                height: parent.height - 2
                anchors.margins: 1
                color: Theme.foreground.primary
                opacity: 0.75
                property real hitValue: 0

                layer.enabled: true
                layer.effect: MultiEffect { brightness: inner.hitValue }

                Behavior on width {
                    ParallelAnimation {
                        HitAnimation { target: inner; loops: 3 }
                        NumberAnimation { duration: 200; easing.type: Easing.InOutQuad }
                    }
                }
            }
        }

        RowLayout {
            id: rlayout
            x: -44; y: 30
            spacing: 1

            Repeater {
                model:  player.weapon.ammoCapacity

                Rectangle {
                    Layout.preferredWidth: 16
                    Layout.preferredHeight:  16
                    border.color: Qt.alpha(Theme.foreground.primary, 0.5)
                    color: Qt.alpha(Theme.foreground.primary, 0.15)
                    z: ammoFill.scale > 1 ? ammoFill.scale : 0

                    Rectangle {
                        id: ammoFill
                        anchors.fill: parent
                        anchors.margins: 1
                        color: Theme.accent
                        opacity: 1
                        scale: index < player.weapon.ammo ? 1 : 0

                        Behavior on scale {
                            id: ammoScaleBehavior

                            SequentialAnimation  {
                                PauseAnimation {
                                    duration: index >= player.weapon.ammo ? (index - player.weapon.ammo) * 25 : 0
                                }

                                NumberAnimation {
                                    target: ammoFill
                                    property: "scale"
                                    to: 3
                                    duration: 90
                                    easing.type: Easing.InOutQuad
                                }

                                NumberAnimation {
                                    target: ammoFill
                                    property: "scale"
                                    from: 3;
                                    duration: 140
                                    to: ammoScaleBehavior?.targetValue
                                    easing.type: Easing.InOutQuad
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    Item {
        id: bottomItem
        height: parent.height * 0.5
        anchors.left: diamond.right
        anchors.right: parent.right
        anchors.bottom: parent.bottom

        COutlineLabel {
            width: parent.width
            y: 2
            text: `AMMO ${player.inventory.ammoTotal}`
            horizontalAlignment: Text.AlignRight
            rightPadding: 26
            font: Fonts.smallest.bold
            opacity: 0.5
        }
    }
}
