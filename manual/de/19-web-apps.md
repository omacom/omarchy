# Web-Apps

Eine Web-App ist eine Website in einem eigenen rahmenlosen Fenster, mit einem eigenen Eintrag im Omarchy-Menü und im Apps-Raster und, wenn du möchtest, einem eigenen Tastenkürzel. Sie fühlt sich wie eine App an, aber darunter läuft dein Browser. Omarchy wird mit einer Reihe davon ausgeliefert, und du kannst jede beliebige Website hinzufügen.

## Eigene hinzufügen

Füge eine Web-App über _Install > Web App_ im Omarchy-Menü (`Super + Space`) hinzu. Du wirst nach dem Namen der App, der URL der App und der URL des Symbols gefragt, falls es das Symbol nicht selbst von der Website abrufen kann. Tolle PNG-Symbole für viele beliebte Web-Apps findest du auf [Dashboard Icons](https://dashboardicons.com).

Anschließend ist sie über das Omarchy-Menü (`Super + Space`) erreichbar. Um ihr ein Tastenkürzel zu geben oder eines der vorhandenen zu ändern, gehe zu _Setup > Keyboard > Keybindings_.

Wenn du eine Web-App entfernen möchtest, gehe einfach zu _Remove > Web App_ im Omarchy-Menü.

Zwei Dinge, die du wissen solltest:

- Am besten meldest du dich bei all deinen Konten über einen normalen Browser an, bevor du die Web-Apps nutzt. Das rahmenlose Fenster funktioniert nicht gut mit 1Password, deshalb ist es einfacher, wenn du bereits angemeldet bist.
- Wenn du dich in einer Web-App befindest, kannst du die aktuelle URL mit `Alt + Shift + L` in die Zwischenablage kopieren.

## Die mitgelieferten Web-Apps

| Web-App | Tastenkürzel | Was es ist |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` für eine neue E-Mail) | Ein E-Mail-Dienst, der eine großartige Alternative für alle ist, die Gmail, Outlook oder Apple Mail leid sind. Er wird von [37signals](https://37signals.com/) gemacht, wo Omarchy seinen Ursprung hat |
| HEY Calendar | `Super + Shift + C` | Der Kalender, der zu HEY gehört |
| [Basecamp](https://basecamp.com/) | Omarchy-Menü | Ein Projektmanagement-Dienst, der kleinen Teams hilft, schneller voranzukommen, mit allem an einem Ort statt eines Durcheinanders aus Trello, Slack, Asana, Notion oder was auch immer. Ebenfalls von 37signals gemacht |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Der beliebteste KI-Chatbot der Welt |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Der Chatbot von xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Einer der beliebtesten Nachrichtendienste der Welt. Er öffnet sich mit Omarchys WhatsApp Slim-Erweiterung, die dafür sorgt, dass er sich an dein Theme anpasst und die Chatliste einklappt, wenn das Fenster schmal ist |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` für einen neuen Beitrag) | Wo Neuigkeiten zuerst aufkommen |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Die beliebteste Videoplattform der Welt |
| [Netflix](https://www.netflix.com/) | Omarchy-Menü | Bei Neuinstallationen enthalten |
| [Zoom](https://zoom.us/) | Omarchy-Menü | Das beliebteste Videochat-System in den USA. Omarchy verpackt den Web-Client von Zoom, und Zoom-Meeting-Links öffnen sich direkt darin. 40-minütige Meetings können ohne kostenpflichtiges Konto abgehalten werden |
| [Discord](https://discord.com/) | Omarchy-Menü | Wo sich die meisten Gaming- und Open-Source-Communitys aufhalten, einschließlich [Omarchys eigener](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) ist ebenfalls eine Web-App, mit `Super + Shift + M`. Die China-Edition tauscht die Dienste, die in Festlandchina nicht funktionieren, gegen lokale aus; siehe [Apps starten](10-hotkeys.md#launching-apps).

## Google-Apps

Neuinstallationen enthalten einen _Google Services_-Starter im Omarchy-Menü. Öffne ihn, und er wird durch die untenstehenden Web-Apps ersetzt.

Wähle _Install > Service > Google_, um Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets und Slides als Web-Apps hinzuzufügen. Entferne das Paket mit _Remove > Service > Google_, oder entferne einzelne Apps mit _Remove > Web App_. _Remove > Preinstalls_ lässt das Paket an Ort und Stelle.

Zwei von ihnen haben Tastenkürzel, die die Website öffnen, unabhängig davon, ob du das Paket installiert hast oder nicht: `Super + Shift + Ctrl + G` für Messages und `Super + Shift + P` für Photos.

## Microsoft-Apps

Wähle _Install > Service > Microsoft_, um Outlook, Word, Excel, PowerPoint, Teams und OneDrive als Web-Apps hinzuzufügen. Jede App hat ihren eigenen Starter und öffnet sich direkt, wobei sie die kommerziellen Microsoft 365-URLs und dein vorhandenes Browserprofil verwendet. Sie öffnen sich in denselben rahmenlosen Fenstern wie Omarchys andere Web-Apps; sie installieren nicht den separaten Teams for Linux-Client.

Entferne das Paket mit _Remove > Service > Microsoft_, oder entferne einzelne Apps mit _Remove > Web App_. Du kannst auch nur die Apps installieren, die du möchtest, über _Install > Web App_.

### Andere Microsoft-Clouds und Arbeitsprofile

Für eine Regierungs- oder souveräne Cloud bearbeite die URL in der `Exec=`-Zeile im relevanten Starter unter `~/.local/share/applications/`, wie zum Beispiel `Microsoft Teams.desktop`, und verwende die von deiner Organisation bereitgestellte URL. Schreibe jedes literale `%` in dieser Zeile als `%%`. Änderungen werden beim nächsten Start wirksam. Wenn du das Paket-Installationsprogramm erneut ausführst, ersetzt es seine Starter durch die Standard-URLs.

Um Anmeldungen für die Arbeit getrennt zu halten, hänge ein Browser-Datenverzeichnis an die `Exec=`-Zeile jedes Starters an:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Ersetze das Beispielverzeichnis durch einen absoluten Pfad deiner Wahl und verwende denselben Pfad für alle sechs Starter, um Anmeldungen für die Arbeit zwischen ihnen zu teilen. Die Web-Apps verwenden Omarchys ausgewählten unterstützten Browser und fallen auf Chrome, dann Chromium zurück, wenn der Standardbrowser nicht unterstützt wird.
