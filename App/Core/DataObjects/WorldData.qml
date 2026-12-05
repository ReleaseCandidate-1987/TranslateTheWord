import QtQuick
import "../WorldItems"
import "../Helpers/Utils.js" as Utils

/*!
    WorldData

    Definiert die Abmessungen und Grundwerte der Spielwelt.
    Steuert, wann Weltobjekte erscheinen und wie sie sich pro Bild bewegen.
*/
QtObject {
    id: worldData

    readonly property real width: playField.width * 1.125
    readonly property real height: playField.height * 1.125
    readonly property real x: (playField.width - width) / 2
    readonly property real y: (playField.height - height) / 2
    readonly property real centerX: x + width / 2
    readonly property real centerY: y + height / 2
    readonly property real groundY: height - groundHeight
    readonly property real groundHeight: 150

    readonly property real gravity: 10

    readonly property real worldItemSize: 100

    readonly property int itemHealth: 40 + 18 * Math.pow( player.progress.level - 1, 1.657545179 )
    readonly property int itemExp: 20 + 20 * Math.pow( player.progress.level - 1, 0.5 )

    readonly property int enemyHealth: 200 + 25 * Math.pow( player.progress.level - 1, 1.6968244925 )
    readonly property int enemyExp: 50 + 50 * Math.pow( player.progress.level - 1, 0.8 )

    readonly property ImageCache imageCache: ImageCache {
        parent: playField
        visible: false
    }

    property var letterStack: []
    property var letters: [
        { letter: "A", img: Letters.letterA }, { letter: "B", img: Letters.letterB }, { letter: "C", img: Letters.letterC },
        { letter: "D", img: Letters.letterD }, { letter: "E", img: Letters.letterE }, { letter: "F", img: Letters.letterF },
        { letter: "G", img: Letters.letterG }, { letter: "H", img: Letters.letterH }, { letter: "I", img: Letters.letterI },
        { letter: "J", img: Letters.letterJ }, { letter: "K", img: Letters.letterK }, { letter: "L", img: Letters.letterL },
        { letter: "M", img: Letters.letterM }, { letter: "N", img: Letters.letterN }, { letter: "O", img: Letters.letterO },
        { letter: "P", img: Letters.letterP }, { letter: "Q", img: Letters.letterQ }, { letter: "R", img: Letters.letterR },
        { letter: "S", img: Letters.letterS }, { letter: "T", img: Letters.letterT }, { letter: "U", img: Letters.letterU },
        { letter: "V", img: Letters.letterV }, { letter: "W", img: Letters.letterW }, { letter: "X", img: Letters.letterX },
        { letter: "Y", img: Letters.letterY }, { letter: "Z", img: Letters.letterZ },
    ]

    /*!
        Aktualisiert die Fallbewegung von Buchstaben und Kisten sowie
        die Flugbewegung von Wolken und Gegnern für den aktuellen Zeitschritt.
    */
    function animate( deltaTime ) {
        // Die Spaltenzuordnung einmal pro Bild erstellen und für alle Fallprüfungen verwenden.
        const interactiveItemsByColumn = Utils.getInteractiveItemsByColumn();

        for ( let i = world.children.length - 1; i >= 0; --i ) {
            const control = world.children[i];

            if ( control instanceof Letter || control instanceof DroppableBox ) {
                control.fall(deltaTime, interactiveItemsByColumn);
            } else if ( control instanceof CloudItem ) {
                control.flyAndReturn(deltaTime);
            } else if ( control instanceof Enemy ) {
                control.move( deltaTime );
            }
        }
    }

    //                                                                          # CLOUDS
    readonly property Component cloudItemComponent: Component { CloudItem { } }
    property int cloudCount: 0
    readonly property int maxCloudsCount: 6
    property real timeUntilSpawnCloud: 10.0

    /*!
        Erzeugt nach Ablauf der Wartezeit eine Wolke, bis der Zähler
        maxCloudsCount erreicht. Danach zieht die Wolke selbstständig weiter.
    */
    function spawnClouds( deltaTime ) {
        timeUntilSpawnCloud -= deltaTime;
        if ( timeUntilSpawnCloud <= 0 && cloudCount < maxCloudsCount ) {
            cloudItemComponent.createObject( world );
            timeUntilSpawnCloud = 10.0 + Math.random() * 5.0;
            ++cloudCount;
        }
    } //                                                                        # !CLOUDS


    // DROPITEMS
    //                                                                          # DROPITEMS
    readonly property Component ammoBoxComponent: Component { AmmoBox { } }
    readonly property Component expBoxComponent: Component {  ExpBox { } }
    readonly property Component bombBoxComponent: Component { BombBox { } }
    readonly property Component cleeBoxComponent: Component { CleeBox { } }
    property real timeUntilSpawnDropItem: 5.0

    readonly property var boxes: [
        { component: ammoBoxComponent, weight: 32 },
        { component: bombBoxComponent, weight: 16 },
        { component: expBoxComponent, weight: 8 },
        { component: cleeBoxComponent, weight: 1 },
    ]

    /*!
        Wählt nach Ablauf der Wartezeit einen Kistentyp anhand der
        Gewichte aus und platziert die Kiste zufällig in der Welt.
        Ab 25 vorhandenen Kisten wartet die Funktion auf einen freien Platz.
    */
    function spawnDropItems( deltaTime ) {
        timeUntilSpawnDropItem -= deltaTime;

        if ( timeUntilSpawnDropItem <= 0 ) {
            const existingsItems = world.children.filter( child => child instanceof DroppableBox );
            if ( existingsItems.length >= 25 )
                return;

            let totalWeight = 0;
            for ( const entry of boxes )
                totalWeight += entry.weight;

            let roll = Math.random() * totalWeight;

            for ( const entry of boxes ) {
                if ( roll < entry.weight ) {
                    const droppable = entry.component;
                    const control = droppable.createObject( world );
                    if ( control ) {
                        const pos = Utils.randomPosition( control );
                        control.x = pos.x;
                        control.y = pos.y;
                        break;
                    }
                }

                roll -= entry.weight;
            }
            timeUntilSpawnDropItem = 5.0 + Math.random() * 5.0;
        }
    } //                                                                        # !DROPITEMS

    // LETTERS
    //                                                                          # LETTERS
    readonly property Component letterComponent: Component { Letter { } }
    property real timeUntilSpawnLetter: 1.0

    /*!
        Erzeugt nach Ablauf der Wartezeit einen zufälligen Buchstaben.
        Erfolgreich erzeugte Buchstaben bleiben bis zum nächsten
        Durchlauf aus der Auswahl.
     */
    function spawnLetter( deltaTime ) {
        timeUntilSpawnLetter -= deltaTime;

        if ( timeUntilSpawnLetter <= 0 ) {
            if ( letters.length === 0 ) {
                letters = letterStack;
                letterStack = [];
            }

            if ( letters.length === 0 )
                return;

            const index = Math.floor( Math.random() * letters.length );
            const letterObject = letters[index];

            const control = letterComponent.createObject( world,
                                                         { letter: letterObject.letter,
                                                             backgroundSource: letterObject.img }
                                                         );
            if ( control ) {
                const pos = Utils.randomPosition( control );
                control.x = pos.x;
                control.y = pos.y;
                letters.splice(index, 1);
                letterStack.push(letterObject);
            }

            timeUntilSpawnLetter = 0.5 + Math.random() * 1.0;;
        }
    } //                                                                        # !LETTERS

    //                                                                          # ENEMIES
    readonly property Component enemyComponent : Component { Enemy { } }
    property real timeUntilSpawnEnemy: 10.0
    property int maxEnemies: 3

    /*!
           Erzeugt nach Ablauf der Wartezeit einen Gegner. Solange bereits
           maxEnemies Gegner in der Welt sind, läuft die Wartezeit nicht weiter.
    */
    function spawnEnemy( deltaTime ) {
        const existingsItems = world.children.filter( child => child instanceof Enemy );
        if ( existingsItems.length >= maxEnemies )
            return;

        timeUntilSpawnEnemy -= deltaTime;
        if ( timeUntilSpawnEnemy <= 0 ) {
            const e = enemyComponent.createObject( world );
            timeUntilSpawnEnemy = 10 + Math.random() * 20;;
        }
    } //                                                                        # !ENEMIES


}
























