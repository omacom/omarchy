# Web-Apps

Eine Web-App ist eine Website in einem eigenen rahmenlosen Fenster, mit einem eigenen Eintrag im Omarchy-Menü und in der Apps-Übersicht und, wenn du willst, mit einer eigenen Tastenkombination. Sie fühlt sich wie eine App an, aber darunter läuft dein Browser. Omarchy liefert eine ganze Reihe davon mit, und du kannst jede beliebige Website hinzufügen.

## Eigene hinzufügen

Füge eine Web-App über _Install > Web App_ im Omarchy-Menü (`Super + Space`) hinzu. Sie fragt dich nach dem Namen der App, der URL der App und der URL des Icons, wenn sie das Icon nicht selbst von der Website abrufen kann. Tolle PNG-Icons für viele beliebte Web-Apps findest du auf [Dashboard Icons](https://dashboardicons.com).

Danach ist sie über das Omarchy-Menü (`Super + Space`) erreichbar. Um ihr eine Tastenkombination zu geben oder eine der bestehenden zu ändern, gehe zu _Setup > Keyboard > Keybindings_.

Wenn du eine Web-App entfernen möchtest, gehe einfach zu _Remove > Web App_ im Omarchy-Menü.

Zwei Dinge, die du wissen solltest:

- Am besten meldest du dich in einem normalen Browser bei all deinen Konten an, bevor du die Web-Apps verwendest. Das rahmenlose Fenster funktioniert nicht gut mit 1Password, also ist es einfacher, wenn du bereits angemeldet bist.
- Wenn du in einer Web-App bist, kannst du die aktuelle URL mit `Alt + Shift + L` in die Zwischenablage kopieren.

## Die vorinstallierten Web-Apps

| Web-App | Tastenkombination | Was es ist |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` für eine neue E-Mail) | Ein E-Mail-Dienst, der eine großartige Alternative für alle ist, die Gmail, Outlook oder Apple Mail leid sind. Er stammt von [37signals](https://37signals.com/), wo Omarchy seinen Ursprung hat |
| HEY Calendar | `Super + Shift + C` | Der Kalender, der zu HEY gehört |
| [Basecamp](https://basecamp.com/) | Omarchy-Menü | Ein Projektmanagement-Dienst, der kleinen Teams hilft, schneller voranzukommen, mit allem an einem Ort statt eines Durcheinanders aus Trello, Slack, Asana, Notion oder was auch immer. Ebenfalls von 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Der beliebteste KI-Chatbot der Welt |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Der Chatbot von xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Einer der beliebtesten Nachrichtendienste der Welt. Er öffnet sich mit Omarchys WhatsApp Slim-Erweiterung, die ihn an dein Theme anpasst und die Chatliste einklappt, wenn das Fenster schmal ist |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy-Menü | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` für einen neuen Beitrag) | Wo Nachrichten zuerst durchbrechen |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Die beliebteste Videoplattform der Welt |
| [Netflix](https://www.netflix.com/) | Omarchy-Menü | Bei Neuinstallationen enthalten |
| [Zoom](https://zoom.us/) | Omarchy-Menü | Das in den USA am häufigsten verwendete Videochat-System. Omarchy kapselt den Web-Client von Zoom, und Zoom-Meeting-Links öffnen sich direkt darin. 40-minütige Meetings können ohne ein kostenpflichtiges Konto abgehalten werden |
| [Discord](https://discord.com/) | Omarchy-Menü | Wo die meisten Gaming- und Open-Source-Communities abhängen, darunter auch [Omarchys eigene](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) ist ebenfalls eine Web-App, auf `Super + Shift + M`. Die China-Edition tauscht die Dienste aus, die in Festlandchina nicht funktionieren, gegen lokale; siehe [Apps starten](10-hotkeys.md#launching-apps).

## Microsoft-Apps

Wähle _Install > Service > Microsoft_, um Outlook, Word, Excel, PowerPoint, Teams und OneDrive als Web-Apps hinzuzufügen. Jede App hat ihren eigenen Launcher und öffnet sich direkt, mit den kommerziellen Microsoft 365-URLs und deinem bestehenden Browserprofil. Sie öffnen sich in denselben rahmenlosen Fenstern wie Omarchys andere Web-Apps; sie installieren nicht den separaten Teams-for-Linux-Client.

Entferne das Bundle mit _Remove > Services > Microsoft_ oder entferne einzelne Apps mit _Remove > Web App_. Du kannst auch nur die Apps installieren, die du haben möchtest, über _Install > Web App_.

### Andere Microsoft-Clouds und Arbeitsprofile

Für eine behördliche oder souveräne Cloud bearbeite die URL in der `Exec=`-Zeile in dem betreffenden Launcher unter `~/.local/share/applications/`, etwa `Microsoft Teams.desktop`, und verwende dabei die URL, die dir deine Organisation bereitgestellt hat. Schreibe jedes literale `%` in dieser Zeile als `%%`. Die Änderungen werden beim nächsten Start wirksam. Wenn du den Bundle-Installer erneut ausführst, ersetzt er seine Launcher durch die Standard-URLs.

Um Anmeldungen für die Arbeit getrennt zu halten, hänge ein Browser-Datenverzeichnis an die `Exec=`-Zeile jedes Launchers an:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Ersetze das Beispielverzeichnis durch einen absoluten Pfad deiner Wahl und verwende denselben Pfad für alle sechs Launcher, um die Anmeldungen für die Arbeit zwischen ihnen zu teilen. Die Web-Apps verwenden den von Omarchy ausgewählten unterstützten Browser und weichen auf Chrome und dann auf Chromium aus, wenn der Standardbrowser nicht unterstützt wird.
