# Browser

Omarchy wird mit [Google Chrome](https://www.google.com/chrome/) als Standardbrowser ausgeliefert. `Super + Shift + Return` (oder `Super + Shift + B`) öffnet ihn, und `Super + Shift + Alt + B` öffnet ein privates Fenster. Er ist an das Theme des restlichen Systems angepasst, und in ihm läuft jede [Web-App](19-web-apps.md).

![Google Chrome im Omarchy-Theme mit omarchy.org](images/browsers-chrome.webp)

Chrome öffnet sich direkt mit einem Browserfenster: Es gibt keinen Begrüßungsbildschirm und keine Aufforderung zur Anmeldung, Nutzungsstatistiken und Absturzberichte werden nicht an Google gesendet, und die Abfragen zum Datenschutz bei Werbung sind abgeschaltet. Du kannst dich trotzdem jederzeit über die Profilschaltfläche bei deinem Google-Konto anmelden, wenn du eine Synchronisierung willst.

Wenn Chrome nicht dein Geschmack ist, musst du nicht dabei bleiben. Unter _Install > Browser_ im Omarchy-Menü findest du [Chromium](https://www.chromium.org/) (die schlichte Open-Source-Version, aus der Chrome gemacht ist), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) und [Ladybird](https://ladybird.org/) (Edge nur auf x86-Rechnern). Wähle einen aus, und Omarchy installiert ihn, richtet ihn mit sinnvollen Standardeinstellungen ein und wendet dein aktuelles Theme auf ihn an.

## Einen zum Standard machen

Einen Browser zu installieren, macht ihn noch nicht zum Standard. Um zu wechseln, gehe zu _Setup > Defaults > Browser_ und wähle einen aus. Der aktuelle Standard ist mit einem Häkchen markiert, und wenn du einen Browser auswählst, den du noch nicht hast, wird er zuerst installiert.

Im Terminal geht es so:

```bash
omarchy default browser firefox
```

Führe ihn ohne Argument aus, und er zeigt dir den aktuellen Standard an. Damit wird der Standard für das gesamte System gesetzt, es sind also nicht nur Omarchys Tastenkürzel, die sich daran halten. Alles, was einen Link öffnet, von einer Chat-App bis zu einem Terminalbefehl, geht an den Browser, den du ausgewählt hast.

## Copy URL und Download Video

Die Browser der Chromium-Familie (Chromium selbst, Chrome, Edge, Brave und Brave Origin) kommen mit drei Omarchy-Erweiterungen: zwei, die aus dem Browser herausgreifen und in den Rest deines Systems hineinreichen, und eine, die WhatsApp aufräumt.

**Copy URL** legt die Adresse des aktuellen Tabs mit `Alt + Shift + L` in deine Zwischenablage. Das geht schneller, als in die Adressleiste zu klicken und zu kopieren, und weil es über die Systemzwischenablage statt über die des Browsers läuft, bekommst du eine Omarchy-Benachrichtigung als Bestätigung, und die URL ist sofort im [Verlauf der Zwischenablage](11-unified-clipboard-history.md) und in jeder anderen App verfügbar. Es gibt auch eine Schaltfläche in der Symbolleiste, falls du lieber klickst.

**Download Video** greift sich das Video, das auf der Seite läuft, die du gerade ansiehst, mit `Alt + Shift + D`. Es übergibt die URL an [yt-dlp](https://github.com/yt-dlp/yt-dlp), also funktioniert es auf weit mehr als nur YouTube, und der Download landet in `~/Videos`. Der Fortschritt wird in derselben Bildschirmanzeige dargestellt, die auch Lautstärke und Helligkeit nutzen, und wird direkt dort aktualisiert, statt Benachrichtigungen zu stapeln. Setze `OMARCHY_YTDLP_DIR`, wenn die Dateien lieber woanders landen sollen. Siehe die [FAQ](51-faq.md), wo Umgebungsvariablen hingehören.

Beide Erweiterungen sprechen über einen kleinen Helfer mit Omarchy, der zusammen mit dem Browser für dich installiert wird. Das ist das Stück, das es ermöglicht, dass ein Video von einer Webseite in deinem Home-Verzeichnis und eine URL in deinem Verlauf der Zwischenablage landet, was eine normale Erweiterung allein nicht kann.

**WhatsApp Slim** lässt WhatsApp Web deinem System-Theme folgen und klappt seine Chatliste ein, wenn das Fenster schmal ist.

Diese gibt es nur für die Chromium-Familie. Firefox und Zen bekommen sie nicht.

## Firefox und Zen

Firefox und Zen sind eine andere Familie, also werden sie anders behandelt: Omarchy richtet sie mit sinnvollen Standardeinstellungen ein und schaltet sie in den nativen Wayland-Modus (Wayland ist das Anzeigesystem, auf dem Omarchy läuft), den du für fraktionale Skalierung und flüssiges Scrollen mit dem Trackpad willst.

Sie bekommen die Chromium-Erweiterungen oben nicht, und sie werden von Omarchy nicht mit einem Theme versehen, also musst du diese Teile der Erfahrung selbst einrichten.

## Ladybird

Ladybird ist ein von Grund auf neu geschriebener Browser, mit einer eigenen Engine statt der von Chromium oder Firefox. Er ist noch in der Alpha-Phase, erwarte also Seiten, die noch nicht funktionieren, und Omarchy installiert ihn so, wie er kommt: keine Erweiterungen, kein Theme, keine Richtlinien. Er hat auch kein privates Fenster, also öffnet `Super + Shift + Alt + B` ihn mit einem temporären Profil, das gelöscht wird, wenn du ihn schließt. [Web-Apps](19-web-apps.md) laufen weiterhin in Chrome oder Chromium.

## Einen wieder entfernen

Jeder dieser Browser, Chrome eingeschlossen, kann unter _Remove > Browser_ wieder entfernt werden. Links gehen dann an Chrome oder Chromium, wenn der andere noch installiert ist.
