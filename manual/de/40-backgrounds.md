# Hintergründe

Jedes Theme bringt seine eigenen Hintergründe mit. Drücke `Super + Ctrl + W`, um zwischen denen für dein aktuelles Theme zu wählen. Ein Theme ohne eigene Hintergründe bekommt einen, der aus seinen Farben gezeichnet wird: das Omarchy-Logo in der Akzentfarbe des Themes auf seiner Hintergrundfarbe.

## Eigene hinzufügen

Zusätzliche Hintergründe werden pro Theme gespeichert, sodass einer, den du hinzufügst, nur bei dem Theme auftaucht, zu dem du ihn hinzugefügt hast. So fügst du einen hinzu:

1. Gehe im Omarchy-Menü (`Super + Space`) zu _Darstellung > Hintergrund > Installieren_. Dadurch öffnet sich der Ordner, in dem die Hintergründe für dein aktuelles Theme gespeichert sind.
2. Drücke `Super + Shift + F`, um einen weiteren Dateimanager zu starten, suche deinen Hintergrund und kopiere ihn hinüber.
3. Drücke `Super + Ctrl + W`, und er steht mit zur Auswahl.

Wenn du zu einem Theme, das keine eigenen Hintergründe hatte, einen eigenen hinzufügst, ersetzt das den gezeichneten Logo-Hintergrund.

Eine riesige Sammlung cooler, kuratierter Hintergründe findest du in [dharmx/walls](https://github.com/dharmx/walls).

## Videohintergründe

Hintergründe können genauso gut Videos wie Standbilder sein. Lege eine `mp4`-, `m4v`-, `mov`-, `webm`-, `mkv`- oder `avi`-Datei in denselben Ordner, und sie erscheint neben den Bildern.

Videos werden von der OWE-Wallpaper-Engine abgespielt. Sie decodiert das Video einmal für alle Monitore, spielt seinen Ton über die Standard-Audioausgabe ab und stoppt die Wiedergabe, sobald nichts es sehen kann. Ein Videohintergrund verbraucht trotzdem deutlich mehr Strom als ein Standbild.

Der Sperrbildschirm zeigt ein Standbild eines Videohintergrunds, genauso wie er ein Standbild eines animierten GIF zeigt.

## Intros und Loops

Ein Theme kann einem Standbild-Hintergrund zwei Arten von Begleitvideos mitgeben. Keines von beiden taucht in der Hintergrundauswahl auf.

| | Intro | Loop |
| --- | --- | --- |
| Was es ist | Ein kurzes Video, das einmal abgespielt wird und dann zum Standbild zurückkehrt | Eine ruhige Version desselben Bildes, die sich ständig bewegt und anstelle des Standbildes gezeigt wird |
| Datei für `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Wann es abgespielt wird | Beim Booten, beim Wechsel zu einem Theme mit diesem ausgewählten Hintergrund und beim Auswählen dieses Hintergrunds. Nicht beim Aktualisieren eines Themes. | Die ganze Zeit, nach dem Intro, falls es eines gibt. Im Akkubetrieb wird stattdessen das Standbild angezeigt, und der Loop kommt zurück, sobald du das Netzteil einsteckst. |

Mit _Darstellung > Animationen aus_ schaltest du sowohl Intros als auch Loops aus, und Omarchy macht das in einer virtuellen Maschine standardmäßig. Um nur die Intros auszuschalten, führe `omarchy theme bg intro toggle` aus.
