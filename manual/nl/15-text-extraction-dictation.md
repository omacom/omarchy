# Tekstextractie & Dicteren

Twee manieren om tekst te krijgen zonder te typen: haal het uit alles wat er op het scherm staat, of spreek het in.

### Tekstextractie

Druk op `Super + Ctrl + Print Screen` om een gebied op het scherm te selecteren voor tekstextractie. Tesseract, een open source OCR-engine (tekstherkenning), zet die selectie vervolgens snel om in tekst en plaatst die op het klembord. Daarna druk je gewoon op `Super + V` om te plakken. Het staat ook onder _Trigger > Capture_ in het Omarchy-menu, samen met de rest van de [opnametools](14-screenshots-recording.md).

Dit is erg handig om adressen uit afbeeldingsvoetteksten of telefoonnummers in websitekoppen te halen.

![Een melding die bevestigt dat tekst uit de selectie naar het klembord is gekopieerd](images/text-extraction.webp)

### Dicteren

Houd `Right Alt` ingedrukt en praat, en de gedicteerde tekst verschijnt in het invoerveld met focus. Of druk op `Alt + Space` om te beginnen met dicteren en nogmaals om te stoppen.

Er worden vier dicteerbackends (de programma's die het transcriberen) ondersteund, en dezelfde sneltoetsen werken met allemaal. Kies er een via _Setup > Defaults > Dictation_ in het Omarchy-menu. Als je een backend selecteert, wordt die indien nodig geïnstalleerd en ingesteld als standaard voor dicteren.

| Backend | Hoe het werkt | Instellingen |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | De standaard bij nieuwe installaties in elke andere taal, met cloudverwerking zonder offline modeldownloads | Het eigen instellingsvenster, waar je kiest voor cloud- of lokale verwerking. Het wordt up-to-date gehouden door `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | De standaard bij nieuwe installaties in het Arabisch, Chinees, Nederlands, Engels, Frans, Duits, Grieks, Italiaans, Japans, Koreaans, Pools, Portugees, Spaans en Vietnamees, en het hoort zelf welke van deze talen je spreekt. Draait volledig op je eigen machine, zonder account of achtergrondservice. Een download van 430MB, plus ongeveer 440MB op Intel Panther Lake, waar het op de NPU draait. Haalt ook "um"s en valse starts eruit | Niets in te stellen. Het typt bij elke pauze terwijl je spreekt. Terwijl het luistert, pauzeren muziek en video's, verschijnt er een microfoonpictogram in de bovenbalk en volgt een gloed je stem langs de onderkant van het venster |
| [Voxtype](https://voxtype.io/) | Draait op je eigen machine. Laadt een Engels basismodel dat 150MB in beslag neemt | Wijzig het model met `voxtype setup model`, en andere instellingen in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Draait op je eigen machine. Downloadt zijn spraakmodel tijdens de installatie en draait als de `hex.service`-gebruikersservice | Open het venster via het systeemvakpictogram in de bovenbalk of door `hex` uit te voeren om het model en andere instellingen te wijzigen |

Voer `omarchy default dictation` uit om te zien welke is geselecteerd.

Een paar dingen die je over de toetsen moet weten:

- `Right Alt` start dicteren ook wanneer het samen met een andere wijzigingstoets wordt gebruikt, dus gebruik `Left Alt` voor sneltoetsen die Alt nodig hebben.
- Bij toetsenbordindelingen waarbij `Right Alt` AltGr is, ook wanneer zo'n indeling er een is waar je naartoe schakelt, houd je hem even op zichzelf ingedrukt om te dicteren. AltGr samen met een andere toets ingedrukt typt nog steeds zijn teken.
- Als je Superwhisper selecteert, wordt zijn eigen ingedrukt-houden-sneltoets uitgeschakeld en wordt zijn eigen schakeltoets ingesteld op `Ctrl + Alt + Space`, zodat die apart blijft van de opnametoetsen van Omarchy. Superwhisper vereist minstens één eigen opnamesneltoets, en zijn annuleringssneltoets blijft beschikbaar. Er is geen Superwhisper-configuratie nodig in `~/.config/hypr/`.
- Als je dicteren hebt ingesteld voordat `Alt + Space` de standaard werd, heb je misschien nog steeds `F9` voor push-to-talk of `Super + Ctrl + X` om dicteren in en uit te schakelen. Het agentenpaneel gebruikt ook `Super + Ctrl + X`. Om die toetsen vrij te maken voor apps en het paneel, verwijder je eventuele oude dicteerbindingen onder _Setup > Keyboard > Keybindings_.

Voor je eigen sneltoetsen en scripts gebruik je `omarchy dictation start`, `omarchy dictation stop` en `omarchy dictation toggle`. De geselecteerde backend verzorgt de opname en transcriptie.

### Een andere backend toevoegen

Extra backends kunnen integreren zonder Omarchy te wijzigen:

- Lever een uitvoerbaar bestand met de naam `omarchy-dictation-<backend>` op `PATH` dat `start`, `stop` en `toggle` accepteert en snel terugkeert, met een status die niet nul is bij een fout. `stop` moet slagen wanneer de provider inactief of niet beschikbaar is.
- Lever `omarchy-install-dictation-<backend>` voor de installatie; `omarchy default dictation <backend>` start het. Het configureert de provider en roept na een geslaagde installatie `omarchy-dictation-use <backend>` aan, wat de vorige backend stopt en de selectie opslaat.
- Backendnamen gebruiken kleine letters, cijfers en koppeltekens.
- Voeg een menu-item voor Defaults toe via een Omarchy-menuextensie om die selector aan te roepen.
- Optionele desktopintegratie kan staan in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
