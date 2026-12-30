# Browser

Omarchy wird mit [Google Chrome](https://www.google.com/chrome/) als Standardbrowser ausgeliefert. `Super + Shift + Return` (oder `Super + Shift + B`) öffnet ihn, und `Super + Shift + Alt + B` öffnet ein privates Fenster. Er ist an den Rest deines Systems angepasst gethemt, und darin läuft jede [Web-App](19-web-apps.md).

![Google Chrome im Omarchy-Theme, das omarchy.org zeigt](images/browsers-chrome.webp)

Chrome öffnet sich direkt als Browserfenster: Es gibt keinen Willkommensbildschirm und keine Aufforderung zur Anmeldung, Nutzungsstatistiken und Absturzberichte werden nicht an Google gesendet, und die Aufforderungen zum Anzeigen-Datenschutz sind ausgeschaltet. Du kannst dich trotzdem jederzeit über die Profilschaltfläche bei deinem Google-Konto anmelden, wenn du Sync haben willst.

Wenn Chrome nicht dein Geschmack ist, bist du nicht darauf festgenagelt. Unter _Install > Browser_ im Omarchy-Menü findest du [Chromium](https://www.chromium.org/) (den schlichten Open-Source-Bau, aus dem Chrome gemacht wird), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) und [Ladybird](https://ladybird.org/) (Edge nur auf x86-Maschinen). Suche dir einen aus, und Omarchy installiert ihn, richtet ihn mit sinnvollen Standardwerten ein und wendet dein aktuelles Theme auf ihn an.

## Einen zum Standard machen

Einen Browser zu installieren, befördert ihn nicht zum Standard. Um zu wechseln, gehe zu _Setup > Defaults > Browser_ und suche dir einen aus. Der aktuelle Standard ist mit einem Haken markiert, und wenn du einen Browser auswählst, den du noch nicht hast, wird er zuerst installiert.

Vom Terminal aus geht das so:

```bash
omarchy default browser firefox
```

Führe den Befehl ohne Argument aus, und er sagt dir den aktuellen Standard. Damit wird der Standard für das gesamte System gesetzt, also folgen nicht nur Omarchys Hotkeys. Alles, was einen Link öffnet, von einer Chat-App bis zu einem Terminalbefehl, geht zu dem Browser, den du ausgewählt hast.

## Copy URL und Download Video

Die Browser der Chromium-Familie (Chromium selbst, Chrome, Edge, Brave und Brave Origin) kommen mit drei Omarchy-Erweiterungen: zwei, die aus dem Browser heraus in den Rest deines Systems greifen, und eine, die WhatsApp aufräumt.

**Copy URL** legt die Adresse des aktuellen Tabs mit `Alt + Shift + L` in deine Zwischenablage. Das geht schneller, als in die Adressleiste zu klicken und zu kopieren, und weil das über die Zwischenablage des Systems statt über die des Browsers läuft, bekommst du eine Omarchy-Benachrichtigung als Bestätigung, und die URL ist sofort im [Verlauf der Zwischenablage](11-unified-clipboard-history.md) und in jeder anderen App verfügbar. Es gibt auch eine Schaltfläche in der Toolbar, falls du lieber klickst.

**Download Video** schnappt sich mit `Alt + Shift + D` das Video, das auf der Seite läuft, die du dir gerade ansiehst. Es übergibt die URL an [yt-dlp](https://github.com/yt-dlp/yt-dlp), also funktioniert es auf weitaus mehr als nur YouTube, und der Download landet in `~/Videos`. Eine Benachrichtigung begleitet den Download mit seinem Namen und seiner Größe und spielt das Video ab, wenn du es am Ende anklickst. Falls der Download fehlschlägt, sagt sie dir, warum, und bietet an, es noch einmal zu versuchen. Setze `OMARCHY_YTDLP_DIR`, wenn die Dateien lieber woanders landen sollen. In der [FAQ](51-faq.md) steht, wohin Umgebungsvariablen gehören.

Beide Erweiterungen sprechen über einen kleinen Helfer mit Omarchy, der für dich zusammen mit dem Browser installiert wird. Das ist das Stück, mit dem ein Video einer Webseite in deinem Home-Verzeichnis und eine URL in deinem Verlauf der Zwischenablage landen kann, was eine normale Erweiterung allein nicht schafft.

**WhatsApp Slim** lässt WhatsApp Web deinem System-Theme folgen und klappt seine Chatliste ein, wenn das Fenster schmal ist.

Die gibt es nur für die Chromium-Familie. Firefox und Zen bekommen sie nicht.

## Firefox und Zen

Firefox und Zen gehören zu einer anderen Familie, also werden sie anders behandelt: Omarchy richtet sie mit sinnvollen Standardwerten ein und schaltet sie in den nativen Wayland-Modus (Wayland ist das Anzeigesystem, auf dem Omarchy läuft), den du für fraktionelle Skalierung und geschmeidiges Scrollen mit dem Trackpad haben willst.

Sie bekommen die Chromium-Erweiterungen oben nicht, und sie werden von Omarchy nicht gethemt, also musst du diese Teile des Erlebnisses selbst einrichten.

## Ladybird

Ladybird ist ein von Grund auf neu geschriebener Browser mit einer eigenen Engine statt der von Chromium oder Firefox. Er ist noch in der Alpha, also rechne mit Seiten, die noch nicht funktionieren, und Omarchy installiert ihn so, wie er kommt: keine Erweiterungen, kein Theme, keine Richtlinien. Er hat auch kein privates Fenster, also öffnet ihn `Super + Shift + Alt + B` mit einem temporären Profil, das gelöscht wird, wenn du ihn schließt. [Web-Apps](19-web-apps.md) laufen weiterhin in Chrome oder Chromium.

## Einen wieder entfernen

Jeder dieser Browser, Chrome eingeschlossen, kann unter _Remove > Browser_ wieder entfernt werden. Links gehen dann zu Chrome oder Chromium, falls der andere noch installiert ist.
