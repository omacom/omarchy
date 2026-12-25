# Web-Apps

Eine Web-App ist eine Website in ihrem eigenen rahmenlosen Fenster, mit ihrem eigenen Eintrag im Omarchy-Menü und in der Apps-Übersicht und, wenn du magst, ihrem eigenen Hotkey. Sie fühlt sich an wie eine App, aber darunter steckt dein Browser. Omarchy wird mit einem Satz davon ausgeliefert, und du kannst jede beliebige Site hinzufügen.

## Eigene hinzufügen

Füge eine Web-App über _Installieren > Web-App_ im Omarchy-Menü (`Super + Space`) hinzu. Sie fragt dich nach dem App-Namen, der App-URL und der Icon-URL, falls sie das Icon nicht selbst von der Site abrufen kann. Tolle PNG-Icons für viele beliebte Web-Apps findest du auf [Dashboard Icons](https://dashboardicons.com).

Sie ist dann über das Omarchy-Menü (`Super + Space`) erreichbar. Um ihr einen Hotkey zu geben oder einen der bestehenden zu ändern, gehe zu _Einrichtung > Tastatur > Tastenkombinationen_.

Wenn du eine Web-App entfernen möchtest, gehe einfach zu _Entfernen > Web-App_ im Omarchy-Menü.

Zwei Dinge, die du wissen solltest:

- Am besten meldest du dich in einem normalen Browser bei all deinen Konten an, bevor du die Web-Apps verwendest. Das rahmenlose Fenster funktioniert nicht gut mit 1Password, also ist es einfacher, wenn du bereits angemeldet bist.
- Wenn du in einer Web-App bist, kannst du die aktuelle URL mit `Alt + Shift + L` in die Zwischenablage kopieren.

## Die mitinstallierten Web-Apps

| Web-App | Hotkey | Was es ist |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` für eine neue E-Mail) | Ein E-Mail-Dienst, der eine großartige Alternative für Leute ist, die Gmail, Outlook oder Apple Mail satt haben. Er wird von [37signals](https://37signals.com/) gemacht, wo Omarchy entstanden ist |
| HEY Calendar | `Super + Shift + C` | Der Kalender, der zu HEY gehört |
| [Basecamp](https://basecamp.com/) | Omarchy-Menü | Ein Projektmanagement-Dienst, der kleinen Teams hilft, schneller voranzukommen, mit allem an einem Ort statt einem Durcheinander aus Trello, Slack, Asana, Notion oder was auch immer. Ebenfalls von 37signals gemacht |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Der beliebteste KI-Chatbot der Welt |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Der Chatbot von xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Einer der beliebtesten Messaging-Dienste der Welt. Er öffnet sich mit Omarchys WhatsApp Slim-Erweiterung, die ihn an dein Theme anpasst und die Chatliste einklappt, wenn das Fenster schmal ist |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy-Menü | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` für einen neuen Post) | Wo Neuigkeiten zuerst auftauchen |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Die beliebteste Videoplattform der Welt |
| [Netflix](https://www.netflix.com/) | Omarchy-Menü | Bei Neuinstallationen enthalten |
| [Zoom](https://zoom.us/) | Omarchy-Menü | Das beliebteste Videochat-System in den USA. Omarchy verpackt den Web-Client von Zoom, und Zoom-Meeting-Links öffnen sich direkt darin. 40-minütige Meetings können ohne kostenpflichtiges Konto abgehalten werden |
| [Discord](https://discord.com/) | Omarchy-Menü | Wo die meisten Gaming- und Open-Source-Communities unterwegs sind, einschließlich [Omarchys eigener](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) ist auch eine Web-App, auf `Super + Shift + M`. Die China-Edition tauscht die Dienste, die auf dem chinesischen Festland nicht funktionieren, gegen lokale aus; siehe [Apps starten](10-hotkeys.md#launching-apps).

## Microsoft-Apps

Wähle _Installieren > Dienst > Microsoft_, um Outlook, Word, Excel, PowerPoint, Teams und OneDrive als Web-Apps hinzuzufügen. Jede App hat ihren eigenen Launcher und öffnet sich direkt, mit den kommerziellen Microsoft 365-URLs und deinem bestehenden Browserprofil. Sie öffnen sich in denselben rahmenlosen Fenstern wie Omarchys andere Web-Apps; sie installieren nicht den separaten Teams for Linux-Client.

Entferne das Paket mit _Entfernen > Dienst > Microsoft_, oder entferne einzelne Apps mit _Entfernen > Web-App_. Du kannst auch nur die Apps installieren, die du willst, über _Installieren > Web-App_.

### Andere Microsoft-Clouds und Arbeitsprofile

Für eine Regierungs- oder souveräne Cloud bearbeite die URL in der `Exec=`-Zeile im entsprechenden Launcher unter `~/.local/share/applications/`, zum Beispiel `Microsoft Teams.desktop`, mit der URL, die deine Organisation bereitstellt. Schreibe jedes literale `%` in dieser Zeile als `%%`. Änderungen werden beim nächsten Start wirksam. Wenn du den Paket-Installer erneut ausführst, ersetzt er seine Launcher durch die Standard-URLs.

Um Arbeits-Anmeldungen getrennt zu halten, hänge ein Browser-Datenverzeichnis an die `Exec=`-Zeile jedes Launchers an:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Ersetze das Beispielverzeichnis durch einen absoluten Pfad deiner Wahl und verwende denselben Pfad für alle sechs Launcher, um Arbeits-Anmeldungen zwischen ihnen zu teilen. Die Web-Apps verwenden Omarchys ausgewählten unterstützten Browser und fallen auf Chrome, dann Chromium zurück, wenn der Standardbrowser nicht unterstützt wird.
