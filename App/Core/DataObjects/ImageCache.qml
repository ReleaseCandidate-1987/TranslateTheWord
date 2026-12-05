import QtQuick

/*!
    Erstellt Pixelmasken aus der Deckkraft von Bildern und speichert sie
    nach Bildquelle. Lädt die angeforderten Bilder nacheinander.
*/
Canvas {
    width: 1; height: 1

    readonly property var masks: new Map()
    readonly property var pending: []
    property string loadingSource: ""
    property int revision: 0

    onAvailableChanged: loadNext()
    onImageLoaded: finishImage()

    /*!
        Nimmt eine Bildquelle zur Verarbeitung auf. Leere und bereits
        erfasste Quellen werden übersprungen.
    */
    function request( source ) {
        source = String(source || "");
        if ( !source || masks.has(source) )
            return;

        // Die Quelle vormerken, bevor das Bild geladen wird.
        masks.set( source, null );

        if ( loadingSource === source || pending.includes( source ) )
            return;

        pending.push( source );
        Qt.callLater( loadNext );
    }

    /*!
        Startet den nächsten Ladeauftrag, sobald die Zeichenfläche bereit
        ist und kein anderes Bild geladen wird.
    */
    function loadNext() {
        if ( !available || pending.length === 0 || loadingSource )
            return;

        loadingSource = pending.shift();
        loadImage( loadingSource );
        // Falls das Bild bereits verfügbar ist, kann es sofort verarbeitet werden.
        finishImage();
    }

    /*!
        Schließt den aktuellen Ladeauftrag ab und speichert bei Erfolg
        die Pixelmaske. Gibt danach das Bild frei und stößt den nächsten
        Ladeauftrag an.
    */
    function finishImage( ) {
        if ( !loadingSource || isImageLoading( loadingSource ) )
            return;

        const source = loadingSource;

        if ( isImageLoaded( source ) ) {
            const context = getContext( "2d" );
            const image = context.createImageData( source );

            if ( masks.get( source ) === null )
                masks.set( source, measureMask( image ) );
        }

        unloadImage( source );
        loadingSource = "";
        ++revision;
        Qt.callLater( loadNext );

    }

    /*!
        Erstellt eine Maske mit einem Wert pro Bildpixel. Ein Pixel gilt
        bei einem Alphawert über 100 als treffbar.
    */
    function measureMask( image ) {
        const pixels = image.data;
        const maskPixels = new Uint8Array(image.width * image.height);
        // Von den vier Werten pro Bildpixel enthält der letzte die Deckkraft.
        for ( let i = 0; i < maskPixels.length; ++i )
                maskPixels[i] = pixels[i * 4 + 3] > 100 ? 1 : 0;
        return { width: image.width, height: image.height, pixels: maskPixels };
    }
}