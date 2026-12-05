import QtQuick

/*!
    Verwaltet die Erfahrungspunkte und das Level des Spielers.
    Berechnet den Fortschritt im aktuellen Level und hält die
    gesammelten Wörter fest.
*/
QtObject {
    id: playerProgress

    property real exp: 0
    readonly property int maxExp: 100000
    readonly property real expProgress: Math.max(0, Math.min(1, Math.floor(exp) / maxExp ))
    readonly property int level: {
        // Die Quadratwurzel kehrt die quadratische Erfahrungskurve um.
        return 1 + Math.floor(Math.sqrt(expProgress) * (maxLevel - 1) )
    }
    readonly property int levelAtStartExp: expAtLevel(level)
    // Differenz zwischen zwei Levelschwellen. Auf dem Maximallevel ist sie 0.
    readonly property int nextLevelExp: expAtLevel(Math.min( level + 1, maxLevel )) - levelAtStartExp
    readonly property real currentExp: exp - levelAtStartExp
    readonly property int maxLevel: 99
    readonly property ListModel collectedWords: ListModel{}

    signal letterHit(letter: string)

    property var translatedWords: []

    /*!
        Berechnet die insgesamt nötigen Erfahrungspunkte für das
        angegebene Level und rundet auf den nächsten ganzen Punkt auf.
    */
    function expAtLevel( number ) {
        // Level 1 entspricht der Stufe 0 und erfordert keine Erfahrungspunkte.
        const step = number - 1;
        const steps = maxLevel - 1;
        return Math.ceil( maxExp * step * step / ( steps * steps) );
    }

    /*!
        Fügt Erfahrungspunkte hinzu, sofern der aktuelle Gesamtwert
        unter maxExp liegt. Ohne Angabe werden 50 Punkte hinzugefügt.
    */
    function increaseExp( value = 50 ) {
        if ( player.progress.exp >= player.progress.maxExp )
            return;
        player.progress.exp += value
    }

    /*!
        Zieht zehn Prozent der Erfahrungsspanne bis zum nächsten Level ab
        und begrenzt den Abzug auf die im aktuellen Level erspielten Punkte.
    */
    function decreaseExp() {
        player.progress.exp = Math.max(levelAtStartExp, exp - nextLevelExp * 0.10)
    }

    /*!
        Zieht die angegebene Punktzahl von der Gesamterfahrung ab.
        Die Untergrenze ist 0.
    */
    function reduceExp( value ) {
        player.progress.exp = Math.max(0, player.progress.exp - value)
    }
}