import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import "../../Controls"

/*!
    ProgressPage-Komponente

    Zeigt den Fortschritt im aktuellen Level, den Anteil an den maximalen
    Erfahrungspunkten und die Anzahl der gesammelten Wörter.
*/
CPage {
    id: progressPage
    title: "Progress"

    ListView {
        id: listView
        implicitHeight: contentHeight
        spacing: 4
        model: {
            // Die Einträge erst nach dem Wechsel zur Fortschrittsseite bereitstellen.
            if ( stack.currentIndex === 1 && stack.pageSwapFinished ) {
                const lvl = playField.player.progress.level;
                const currentExp = playField.player.progress.currentExp;
                const nextLevelExp = playField.player.progress.nextLevelExp;

                // Auf dem Maximallevel ist der Balken voll, da kein weiteres Level folgt.
                const currentExpProgress = lvl >= playField.player.progress.maxLevel
                    ? 1 : Math.max(0, Math.min(1, currentExp / nextLevelExp));

                const maxExp = playField.player.progress.maxExp;
                const exp = Math.min(maxExp, Math.floor(playField.player.progress.exp));
                const totalExpProgress = playField.player.progress.expProgress;

                const collectedWords = playField.player.progress.collectedWords.count;
                const allWords = playField.gameData.translationModel.count;

                return [
                    { title: `Lvl. ${lvl}`, progress: currentExpProgress, progressText: `${Math.floor(currentExpProgress * 100)}%` },
                    { title: `Exp ${exp}`, progress: totalExpProgress, progressText: `${(totalExpProgress * 100).toFixed(0)}%` },
                    { title: `Words`, progress: collectedWords / allWords, progressText: `${collectedWords}/${allWords}` },
                ];
            }

            return [];
        }

        delegate: Attribute {
            width: ListView.view.width
        }
    }
}