pragma Singleton
import QtQuick

/*!
    Theme-Komponente

    Definiert den Anwendungstitel, die Standardabmessungen und die gemeinsame
    Farbpalette für Translate the Word.
*/
QtObject {
    id: qtObject
    property string title: "TranslateTheWord"
    property int width: 1920
    property int height: 1080


    readonly property QtObject background: QtObject {
        readonly property color primary: "#101317"
        readonly property color secondary: Qt.lighter(primary, 1.5)
    }

    readonly property QtObject foreground: QtObject {
        readonly property color primary: "#cfdee6"
        readonly property color secondary: Qt.darker(primary, 2.0)
    }

    readonly property color green: "#56e97b"
    readonly property color yellow: "#e9bf56"
    readonly property color red: "#e95656"
    readonly property color border: Qt.lighter(background.primary, 1.75)
    readonly property color transparent: "transparent"
    readonly property color accent: "#ff8e51"
}
