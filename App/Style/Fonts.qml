pragma Singleton
import QtQuick

/*!
    Fonts - Komponente

    Definiert die gemeinsame Schriftfamilie und Schriftvarianten für Beschriftungen
    und Titel. Die Schriftgrößen richten sich nach der Größe der Bedienelemente.
*/
QtObject {
    id: qtObject
    property string family: "Montserrat"

    readonly property QtObject fontSize: QtObject {
        readonly property int smallest: ControlStyle.controlSize * 0.175
        readonly property int small: ControlStyle.controlSize * 0.35
        readonly property int label: ControlStyle.controlSize * 0.45
        readonly property int medium: ControlStyle.controlSize * 0.5
        readonly property int large: ControlStyle.controlSize * 0.6
        readonly property int title: ControlStyle.controlSize * 0.8
    }

    readonly property QtObject smallest: QtObject {
        readonly property font bold: Qt.font( { family: family, pointSize: fontSize.smallest, bold: true, capitalization: Font.AllUppercase } )
    }

    readonly property QtObject small: QtObject {
        readonly property font bold: Qt.font( { family: family, pointSize: fontSize.small, bold: true, capitalization: Font.SmallCaps } )
    }

    readonly property QtObject label: QtObject {
        readonly property font regular: Qt.font( { family: family, pointSize: fontSize.label, capitalization: Font.SmallCaps } )
        readonly property font bold: Qt.font( { family: family, pointSize: fontSize.label, bold: true, capitalization: Font.SmallCaps } )
    }

    readonly property QtObject medium: QtObject {
        readonly property font regular: Qt.font( { family: family, pointSize: fontSize.medium, capitalization: Font.SmallCaps } )
        readonly property font bold: Qt.font( { family: family, pointSize: fontSize.medium, bold: true, capitalization: Font.SmallCaps } )
    }

    readonly property QtObject large: QtObject {
        readonly property font regular: Qt.font( { family: family, pointSize: fontSize.large, capitalization: Font.SmallCaps } )
        readonly property font bold: Qt.font( { family: family, pointSize: fontSize.large, bold: true, capitalization: Font.SmallCaps } )
    }

    readonly property QtObject title: QtObject {
        readonly property font bold: Qt.font( { family: family, pointSize: fontSize.title, bold: true, capitalization: Font.AllUppercase } )
    }
}
