import QtQuick
import QtQuick.Layouts
import App.Animations

Item {
    id: control
    implicitHeight: rlayout.implicitHeight
    width: rlayout.implicitWidth
    property int keyWidth: 32
    property string text: "Shortcut"
    property string key: "R"
    property real pulse: 0
    property bool animationRunning: true
    property font font: Fonts.smallest.bold

    opacity: anim.restingOpacity

    PulseAnimation {
        id: anim
        target: control
        running: control.animationRunning
    }

    RowLayout {
        id: rlayout
        anchors.fill: parent
        spacing: ControlStyle.spacing.smallest
        COutlineLabel {
            id: lbl
            text: control.text
            Layout.fillWidth: true
            font: control.font

        }
        COutlineLabel {

            Layout.preferredWidth: Math.max(height, implicitWidth)
            height: 32
            text: control.key
            font: control.font
            background:     Rectangle {
                radius: 4
                border.color: "#9b666666"

                gradient: Gradient {
                    GradientStop {
                        position: 0
                        color: "#a7a7a7"
                    }

                    GradientStop {
                        position: 0.20176
                        color: "#888888"
                    }

                    GradientStop {
                        position: 1
                        color: Theme.foreground.secondary
                    }

                    orientation: Gradient.Vertical
                }
            }
        }
    }

    

}
