import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Control {
    id: control
    width: parent.width
    implicitHeight: implicitContentHeight + topPadding + bottomPadding
    padding: ControlStyle.spacing.medium
    font: Fonts.label.bold
    
    default property alias contentItems: clayout.children
    
    background: Rectangle { color: Theme.background.primary }
    spacing: ControlStyle.spacing.medium
    contentItem: ColumnLayout {
        id: clayout
        spacing: control.spacing
        Component.onCompleted: {
            for ( const child of children ) {

                child.Layout.fillWidth = true;
            }
        }
    }
    
}
