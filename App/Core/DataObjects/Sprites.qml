pragma Singleton
import QtQuick

QtObject {

    property real birdSpeed: 100
    readonly property list<Sprite> bird: [
        Sprite {
            name: "01"; frameCount: 1; frameDuration: birdSpeed; to: ( { "02" : 1 } )
            source: "../../../assets/images/sprites/bird/01.png";
        },
        Sprite {
            name: "02"; frameCount: 1; frameDuration: birdSpeed; to: ( { "03" : 1 } )
            source: "../../../assets/images/sprites/bird/02.png";
        },
        Sprite {
            name: "03"; frameCount: 1; frameDuration: birdSpeed; to: ( { "04" : 1 } )
            source: "../../../assets/images/sprites/bird/03.png";
        },
        Sprite {
            name: "04"; frameCount: 1; frameDuration: birdSpeed; to: ( { "01" : 1 } )
            source: "../../../assets/images/sprites/bird/04.png";
        }
    ]

}
