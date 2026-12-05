import QtQuick
import "../WorldItems"
import "../Helpers/Utils.js" as Utils

/*!
    GameData

    Verwaltet den Spielzustand und die Wortauswahl. Erfasst Buchstabentreffer,
    vergibt Erfahrungspunkte für gelöste Wörter und räumt die Spielwelt auf.
*/
QtObject {
    id: gameData

    property bool running: false
    property bool started: false
    property var remainingTranslationIndices: new Map()
    property var currentWord: null
    property string remainingLetters: ""
    property var revealedLetters: []

    readonly property bool wordRevealed: {
        if ( !currentWord )
            return false;
        const revealedWord = revealedLetters.join("")
        return revealedWord === currentWord.word.toUpperCase();
    }

    onWordRevealedChanged: {
        if ( !wordRevealed )
            return;
        // Den laufenden Buchstabentreffer abschließen lassen, bevor das Wort wechselt.
        Qt.callLater(function() {
            player.progress.collectedWords.append( currentWord );
            gameData.nextWord()
            player.progress.increaseExp(500);
        });
    }

    readonly property TranslationModel translationModel: TranslationModel{}
    signal finished()

    /*!
        Deckt das erste noch leere Feld für den getroffenen Buchstaben auf
        und entfernt ein Vorkommen aus den fehlenden Buchstaben.
        Gibt bei einem gültigen Treffer true zurück.
    */
    function registerLetterHit( letter ) {
        const upperLetter = letter.toUpperCase();
        const index = gameData.remainingLetters.indexOf( upperLetter );
        if ( index === -1 )
            return ;

        const word = gameData.currentWord.word.toUpperCase();
        const slotIndex = word.split("").findIndex( (character, position) =>
                                                   character === upperLetter && gameData.revealedLetters[position] === ""
                                                   )

        const revealedLetters = gameData.revealedLetters.slice();
        revealedLetters[slotIndex] = upperLetter;
        gameData.revealedLetters = revealedLetters;

        // bsp: CONFETTI -> CONFE + TI -> T wird entfernt.
        gameData.remainingLetters = gameData.remainingLetters.slice(0, index )
                + gameData.remainingLetters.slice(index + 1 );
        return true;
    }

    /*!
        Zieht ein zufälliges Wort aus dem niedrigsten noch verfügbaren
        Schwierigkeitsgrad. Jedes Wort wird pro Durchlauf einmal gezogen.
        Sind alle Wörter verbraucht, beginnt ein neuer Durchlauf.
        Bei einem leeren Modell gibt die Funktion null zurück.
    */
    function getWord() {
        if ( gameData.translationModel.count === 0 )
            return null;


        if ( gameData.remainingTranslationIndices.size === 0 ) {
            const model = gameData.translationModel;
            const entries = new Map();

            for ( let difficulty = 1; difficulty <= 5; ++difficulty )
                entries.set( difficulty, [] );

            for ( let i = 0; i < model.count; ++i ) {
                const entry = model.get( i );
                entries.get( entry.difficulty ).push( i ) // ModelIndex speichern.
            }

            // Falls keine Wörter für den Schwierigkeitsgrad vorhanden sind, diesen Eintrag entfernen.
            for ( let difficulty = 1; difficulty <= 5; ++difficulty ) {
                if ( entries.get( difficulty ).length === 0 ) {
                    entries.delete( difficulty );
                }
            }

            gameData.remainingTranslationIndices = entries;
        }

        const difficulty = gameData.remainingTranslationIndices.keys().next().value;
        const entries = gameData.remainingTranslationIndices.get( difficulty );

        const lastIndex = entries.length - 1;
        const index = Math.floor(Math.random() * entries.length);

        const modelIndex = entries[index]; // Vor dem Tauschen merken
        // Eintrag unter index mit lastIndex ersetzen und letzten Eintrag entfernen.
        entries[index] = entries[lastIndex];

        entries.pop();

        if ( entries.length === 0 )
            gameData.remainingTranslationIndices.delete( difficulty );

        const entry = gameData.translationModel.get( modelIndex )
        return {
            difficulty: entry.difficulty,
            word: entry.word,
            source: Utils.resolveSource(entry.source) // Pfad beim Auslesen auflösen.
        }
    }

    /*!
        Lädt das nächste Wort und bereitet seine leeren Buchstabenfelder vor.
        Kann kein Wort geladen werden, wird das Spiel beendet.
    */
    function nextWord() {
        const word = gameData.getWord();

        if ( !word ) {
            stop();
            return;
        }

        gameData.remainingLetters = word.word.toUpperCase();
        gameData.revealedLetters = Array(gameData.remainingLetters.length).fill("");
        gameData.currentWord = word;
    }

    /*!
        Gibt dem Spieler den Eingabefokus, startet das Spiel mit dem
        nächsten Wort und leert die Liste der gesammelten Wörter.
    */
    function start( ) {
        player.forceActiveFocus();
        gameData.running = true;
        gameData.started = true
        gameData.nextWord();
        player.progress.collectedWords.clear();
    }

    /*!
        Hält das Spiel an, leert das aktuelle Wort und die Liste der
        gesammelten Wörter und löst die Weltobjekte einschließlich der Wolken auf.
    */
    function stop(  ) {
        gameData.running = false;
        gameData.remainingLetters = "";
        gameData.revealedLetters = [];
        gameData.currentWord = null;
        player.progress.collectedWords.clear();
        cleanUpWorldItems( true );
    }

    /*!
        Schaltet zwischen laufendem und pausiertem Spiel um.
        Beim Fortsetzen erhält der Spieler den Eingabefokus zurück.
    */
    function resume( ) {
        gameData.running = !gameData.running;
        if ( gameData.running )
            player.forceActiveFocus();
    }

    /*!
        Pausiert das Spiel, ohne das aktuelle Wort zurückzusetzen.
    */
    function pause( ) {
        gameData.running = false;
    }

    /*!
        Sendet das Signal finished und startet die Auflöseeffekte der
        Weltobjekte. Wolken werden nur bei aktiviertem cleanUpClouds aufgelöst.
    */
    function cleanUpWorldItems( cleanUpClouds = false ) {
        const worldItems = world.children.filter( c => c instanceof WorldItem );
        gameData.finished();
        if ( worldItems.length === 0 )
            return;

        for ( const worldItem of worldItems ) {
            if ( worldItem instanceof CloudItem && !cleanUpClouds )
                continue;
            worldItem.dissolve();
        }
    }
}













