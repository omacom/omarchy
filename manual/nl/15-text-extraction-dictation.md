# Tekstextractie & dicteren

Twee manieren om tekst te krijgen zonder te typen: haal het uit alles op het scherm, of spreek het in.

### Tekstextractie

Druk op `Super + Ctrl + Print Screen` om een gebied op het scherm te selecteren voor tekstextractie. Tesseract, een opensource OCR-engine (tekstherkenning), zet die selectie vervolgens snel om in tekst en plaatst die op het klembord. Daarna druk je gewoon op `Super + V` om te plakken. Het staat ook onder _Trigger > Capture_ in het Omarchy-menu, samen met de rest van de [opnamehulpmiddelen](14-screenshots-recording.md).

Dit is erg handig om adressen uit afbeeldingsvoetteksten of telefoonnummers in websitekoppen te halen.

![Een melding die bevestigt dat tekst uit de selectie naar het klembord is gekopieerd](images/text-extraction.webp)

### Dicteren

Houd `Right Alt` ingedrukt en praat, en de gedicteerde tekst verschijnt in het gefocuste invoerveld wanneer je loslaat. Of druk op `Alt + Space` om te beginnen met dicteren en nogmaals om te stoppen.

Er worden drie dicteerbackends (de programma's die het transcriberen doen) ondersteund, en dezelfde sneltoetsen werken met allemaal. Kies er een via _Setup > Defaults > Dictation_ in het Omarchy-menu. Een backend selecteren installeert hem indien nodig en maakt hem de standaard voor dicteren.

| Backend | Hoe het werkt | Instellingen |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | De standaard op nieuwe installaties, met cloudverwerking zonder offline modeldownloads | Het eigen instellingenvenster, waar je cloud- of lokale verwerking kiest. Het wordt up-to-date gehouden door `omarchy update` |
| [Voxtype](https://voxtype.io/) | Draait op je machine. Laadt een basis Engels model dat 150MB inneemt | Wijzig het model met `voxtype setup model`, en andere instellingen in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Draait op je machine. Downloadt zijn spraakmodel tijdens de installatie en draait als de `hex.service` user service | Open het venster via het traypictogram in de bovenbalk of door `hex` uit te voeren om het model en andere instellingen te wijzigen |

Voer `omarchy default dictation` uit om te zien welke is geselecteerd.

Een paar dingen die je moet weten over de toetsen:

- `Right Alt` start ook dicteren wanneer hij samen met een andere modificatietoets wordt gebruikt, dus gebruik `Left Alt` voor sneltoetsen die Alt nodig hebben.
- Op toetsenbordindelingen waar `Right Alt` AltGr is, ook wanneer zo'n indeling er een is waar je naartoe schakelt, houd je hem even op zichzelf ingedrukt om te dicteren. AltGr samen met een andere toets ingedrukt typt nog steeds zijn teken.
- Superwhisper selecteren schakelt zijn eigen sneltoets voor ingedrukt houden uit en stelt zijn eigen schakeltoets in op `Ctrl + Alt + Space`, zodat die gescheiden blijft van de opnametoetsen van Omarchy. Superwhisper vereist minstens één eigen opnamesneltoets, en zijn annuleringssneltoets blijft beschikbaar. Er is geen Superwhisper-configuratie nodig in `~/.config/hypr/`.
- Als je dicteren hebt ingesteld voordat `Alt + Space` de standaard werd, heb je misschien nog steeds `F9` voor push-to-talk of `Super + Ctrl + X` om dicteren te schakelen. Het agents-paneel gebruikt ook `Super + Ctrl + X`. Om die toetsen vrij te maken voor apps en het paneel, verwijder je eventuele oude dicteerbindingen onder _Setup > Keyboard > Keybindings_.

Voor je eigen sneltoetsen en scripts gebruik je `omarchy dictation start`, `omarchy dictation stop` en `omarchy dictation toggle`. De geselecteerde backend handelt de opname en transcriptie af.

### Nog een backend toevoegen

Extra backends kunnen integreren zonder Omarchy te wijzigen:

- Lever een uitvoerbaar bestand met de naam `omarchy-dictation-<backend>` op `PATH` dat `start`, `stop` en `toggle` accepteert en prompt retourneert, met een status ongelijk aan nul bij mislukking. `stop` moet slagen wanneer de provider inactief of niet beschikbaar is.
- Lever `omarchy-install-dictation-<backend>` voor de installatie; `omarchy default dictation <backend>` start het. Het configureert de provider en roept na een geslaagde installatie `omarchy-dictation-use <backend>` aan, wat de vorige backend stopt en de selectie opslaat.
- Backendnamen gebruiken kleine letters, cijfers en koppeltekens.
- Voeg een menu-item toe aan Defaults via een Omarchy-menu-extensie om die selector aan te roepen.
- Optionele desktopintegratie kan in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` wonen.
