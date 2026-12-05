pragma Singleton
import QtQuick

/*!
    SVG-Komponente

    Erzeugt Kachelmuster und Fadenkreuze als direkt verwendbare SVG-Bildquellen.
*/
QtObject {
    id: qtObject

    function tile( width = 64, height = 64, strokeWidth = 0.5, clr = Theme.border ) {
        // Die obere und linke Kante bilden beim Kacheln ein Raster.
        return "data:image/svg+xml," + encodeURIComponent(
                    `<svg>
                    <rect width='${width}' height='${strokeWidth}' fill='${clr}'/>
                    <rect width='${strokeWidth}' height='${height}' fill='${clr}' />
                    </svg>`
                    );
    }

    function crossImagePlus( width, height ) {
        const sw = 1.0
        const half = width / 2 - sw / 2
        // Die Linienarme lassen zwischen 35 und 65 Prozent Platz für den Mittelpunkt.
        const l1End = width * 0.35 - sw / 2
        const l2Start = width * 0.65 - sw / 2
        const l2End = l2Start + l1End
        const clr = Theme.foreground.primary
        return "data:image/svg+xml," + encodeURIComponent(
                    `<svg width='${width}' height='${height}'>
                    <line x1='0' y1='${half}' x2='${l1End}' y2='${half}' stroke='${clr}' stroke-width='${sw}'/>
                    <line x1='${l2Start}' y1='${half}' x2='${l2End}' y2='${half}' stroke='${clr}' stroke-width='${sw}'/>
                    <line x1='${half}' y1='0' x2='${half}' y2='${l1End}' stroke='${clr}' stroke-width='${sw}'/>
                    <line x1='${half}' y1='${l2Start}' x2='${half}' y2='${l2End}' stroke='${clr}' stroke-width='${sw}'/>
                    <circle cx='${half}' cy='${half}' r='2' fill='${clr}'/>
                    </svg>`
                    );
    }

}