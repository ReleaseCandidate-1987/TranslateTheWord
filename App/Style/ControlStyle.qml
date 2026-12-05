pragma Singleton
import QtQuick

/*!
    ControlStyle-Komponente

    Definiert gemeinsame Größen und Abstände für Bedienelemente und berechnet
    deren Position und Breite anhand des verfügbaren Platzes.
*/
QtObject {
    id: qtObject
    readonly property int baseSize: 64
    property int controlSize: 64

    function tiled( steps = 1 ) { return controlSize * steps }

    readonly property QtObject spacing: QtObject {
        readonly property int none: 0
        readonly property int smallest: controlSize * 0.125
        readonly property int small: controlSize * 0.25
        readonly property int medium: controlSize * 0.5
        readonly property int large: controlSize * 0.75
    }

    function centeredX( control, min = spacing.medium ) {
        // Liegt das Element im Inhaltsbereich eines Flickable, zählt dessen sichtbare Breite.
        const parent = control.parent.parent instanceof Flickable ? control.parent.parent : control.parent;
        return Math.max( min, Math.min( parent.width, ( parent.width - control.width ) / 2 ) )
    }

    function centeredY( control, min = spacing.small ) {
        const parent = control.parent.parent instanceof Flickable ? control.parent.parent : control.parent;
        return Math.max( min, Math.min( parent.height, ( parent.height - control.height ) / 2 ) )
    }

    function dynamicWidth( control, min = 300, max = 600 ) {
        const parent = control.parent.parent instanceof Flickable ? control.parent.parent : control.parent;
        // Auf beiden Seiten einen mittleren Abstand abziehen und die Breite begrenzen.
        return Math.max( min, Math.min( parent.width - spacing.medium * 2, max ) );
    }
}