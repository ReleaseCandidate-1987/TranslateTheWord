/**
 * Rundet eine Koordinate auf die nächstgelegene Rasterlinie.
 */
function snapToGrid( position, cellSize ) {
    return Math.round( position / cellSize ) * cellSize;
}

/**
 * Bestimmt eine zufällige Position für das Objekt oberhalb des Bodens.
 * Bei gültigen Basismaßen wird das Objekt in seiner Rasterzelle zentriert.
 */
function randomPosition( control ) {
    const rndX = Math.floor(Math.random() * worldData.width);
    const rndY = Math.floor(Math.random() * worldData.height);

    const x = Math.max( 100, Math.min(worldData.width - 200 - control.width, rndX ));
    const y = Math.max( 100, Math.min(worldData.groundY - 200 - control.height, rndY ));

    if ( control.baseWidth <= 0 || control.baseHeight <= 0 )
        return Qt.point(x, y);

    // Die halbe Differenz zwischen Basismaß und skalierter Größe zentriert das Objekt.
    const roundedX = snapToGrid( x, control.baseWidth )
    const centeredX = roundedX + (control.baseWidth - control.scaledWidth) / 2

    const roundedY = snapToGrid( y, control.baseHeight )
    const centeredY = roundedY + (control.baseHeight - control.scaledHeight) / 2

    // console.log(pos.x, Math.round(pos.x / 100) * 100)
    return Qt.point(centeredX, centeredY);
}

/**
 * Misst die synchrone Ausführungszeit von cb und gibt sie unter name
 * in der Konsole aus. Ein optionaler Kommentar erscheint vor der Messung.
 */
function bench( cb, name="bench", comment = null ) {
    if ( comment )
        console.log(comment)
    console.time(name);
    cb();
    console.timeEnd(name);
    console.trace();
    console.log("====================================================")
}

/**
 * Bestimmt eine zufällige vertikale Position unter Berücksichtigung der
 * Objekthöhe und zentriert das Objekt bei gültigen Basismaßen im Raster.
 */
function randomY( control, minY = 0, maxY = 300 ) {
    const rndY = Math.floor(Math.random() * (maxY - control.height));
    const y = Math.max( minY, rndY );
    if ( control.baseWidth <= 0 || control.baseHeight <= 0 )
        return y;
    const roundedY = snapToGrid( y, control.baseHeight )
    return roundedY + (control.baseHeight - control.scaledHeight) / 2;
}

/**
 * Löst einen vorhandenen Ressourcenpfad auf. Bei einer leeren Quelle
 * wird ein leerer String zurückgegeben.
 */
function resolveSource( source ) {
    return source ? Qt.resolvedUrl( source ) : ""
}

/**
 * Ordnet sichtbare interaktive Weltobjekte anhand ihrer horizontalen Mitte
 * Pixelspalten zu. Die Zuordnung dient der Auflageprüfung beim Fallen.
 */
function getInteractiveItemsByColumn () {
    const children = world.children;

    // Stapelkandidaten einmal pro Bild nach ihrer X-Position gruppieren.
    const interactiveItemsByColumn = new Map();

    for ( let i = 0; i < children.length; ++i ) {
        const control = children[i];

        if ( !(control instanceof WorldInteractiveItem) || !control.visible )
            continue;

        const column = Math.floor(control.centerX);

        if ( !interactiveItemsByColumn.has(column) )
            interactiveItemsByColumn.set(column, []);

        interactiveItemsByColumn.get(column).push(control);
    }
    return interactiveItemsByColumn;
}




















