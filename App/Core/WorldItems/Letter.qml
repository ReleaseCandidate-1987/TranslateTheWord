import QtQuick

/*!
    Letter

    Stellt einen Buchstaben als treffbares Objekt in der Spielwelt dar.
    Standardmäßig zeigt das Objekt den Buchstaben A.
*/
WorldInteractiveItem {
    id: control

    backgroundSource: Letters.letterA
    property string letter: "A"
    padding: 0

}