# Tekstextractie & dicteren

Twee manieren om tekst te krijgen zonder te typen: haal het uit alles wat op het scherm staat, of spreek het.

### Tekstextractie

Druk op `Super + Ctrl + Print Screen` om een gebied op het scherm te selecteren voor tekstextractie. Tesseract, een open source OCR-engine (tekstherkenning), zet die selectie dan snel om in tekst en plaatst die op het klembord. Daarna druk je gewoon op `Super + V` om te plakken. Het staat ook onder _Trigger > Capture_ in het Omarchy-menu, samen met de rest van de [opnamehulpmiddelen](14-screenshots-recording.md).

Dit is erg handig om adressen uit voetteksten van afbeeldingen te halen of telefoonnummers die in koppen van websites zijn verwerkt.

![Een melding die bevestigt dat tekst uit de selectie naar het klembord is gekopieerd](images/text-extraction.webp)

### Dicteren

Houd `Right Alt` ingedrukt en praat, en de gedicteerde tekst verschijnt in het gefocuste invoerveld. Of druk op `Alt + Space` om te beginnen met dicteren en nogmaals om te stoppen.

Er worden vier dicteerbackends ondersteund (de programma's die het transcriberen doen), en dezelfde sneltoetsen werken met allemaal. Kies er een via _Setup > Dictation > Engine_ in het Omarchy-menu. Als je een backend selecteert, wordt die indien nodig geïnstalleerd en ingesteld als standaard voor dicteren.

| Backend | Hoe het werkt | Instellingen |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | De standaard op nieuwe installaties in elke andere taal, met cloudverwerking zonder offline modeldownloads | Het eigen instellingenvenster, waar je kiest voor cloud- of lokale verwerking. Het wordt up-to-date gehouden door `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | De standaard op nieuwe installaties in het Arabisch, Chinees, Nederlands, Engels, Frans, Duits, Grieks, Italiaans, Japans, Koreaans, Pools, Portugees, Spaans en Vietnamees, en het hoort zelf welke van die talen je spreekt. Draait volledig op je machine, zonder account of achtergrondservice. Een download van 430MB, plus ongeveer 440MB op Intel Panther Lake, waar het op de NPU draait. Haalt ook "eh"s en valse starts weg | Niets in te stellen. Het typt alles in één keer wanneer je stopt, of terwijl je spreekt met _Setup > Dictation > Live_. Namen in het venster waarin je dicteert komen er goed uit, omdat het het venster leest terwijl je praat, zonder iets op te slaan of te versturen. Zet andere namen en termen die het fout doet onder _Setup > Dictation > Words_, één per regel. Terwijl het luistert, pauzeren muziek en video's, verschijnt er een microfoonpictogram in de bovenste balk en volgt een gloed je stem langs de onderkant van het venster |
| [Voxtype](https://voxtype.io/) | Draait op je machine. Laadt een Engels basismodel dat 150MB in beslag neemt | Wijzig het model met `voxtype setup model`, en andere instellingen in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Draait op je machine. Downloadt zijn spraakmodel tijdens de installatie en draait als de `hex.service`-gebruikersservice | Open het venster via het pictogram in het systeemvak in de bovenste balk of door `hex` uit te voeren om het model en andere instellingen te wijzigen |

Voer `omarchy default dictation` uit om te zien welke is geselecteerd.

Een paar dingen die je moet weten over de toetsen:

- `Right Alt` start ook dicteren wanneer het samen met een andere modificatietoets wordt gebruikt, dus gebruik `Left Alt` voor sneltoetsen waarvoor Alt nodig is.
- Op toetsenbordindelingen waarbij `Right Alt` AltGr is, ook wanneer zo'n indeling een indeling is waar je naartoe schakelt, houd je hem even op zichzelf ingedrukt om te dicteren. AltGr die samen met een andere toets wordt ingedrukt, typt nog steeds het bijbehorende teken.
- Als je Superwhisper selecteert, wordt de eigen sneltoets voor ingedrukt houden uitgeschakeld en wordt de eigen schakeltoets ingesteld op `Ctrl + Alt + Space`, zodat die gescheiden blijft van de opnametoetsen van Omarchy. Superwhisper vereist minstens één eigen opnamesneltoets, en de eigen annuleringssneltoets blijft beschikbaar. Er is geen configuratie van Superwhisper nodig in `~/.config/hypr/`.
- Als je dicteren hebt ingesteld voordat `Alt + Space` de standaard werd, heb je misschien nog `F9` voor push-to-talk of `Super + Ctrl + X` om dicteren in en uit te schakelen. Het agents-paneel gebruikt ook `Super + Ctrl + X`. Om die toetsen vrij te maken voor apps en het paneel, verwijder je eventuele oude dicteerbindingen onder _Setup > Keyboard > Keybindings_.

Voor je eigen sneltoetsen en scripts gebruik je `omarchy dictation start`, `omarchy dictation stop` en `omarchy dictation toggle`. De geselecteerde backend handelt de opname en transcriptie af.

### Nog een backend toevoegen

Extra backends kunnen integreren zonder Omarchy te wijzigen:

- Lever een uitvoerbaar bestand met de naam `omarchy-dictation-<backend>` op `PATH` dat `start`, `stop` en `toggle` accepteert en direct terugkeert, met een status die niet nul is bij een fout. `stop` moet slagen wanneer de provider inactief of niet beschikbaar is.
- Lever `omarchy-install-dictation-<backend>` voor de installatie; `omarchy default dictation <backend>` start het. Het configureert de provider en roept na een geslaagde installatie `omarchy-dictation-use <backend>` aan, waarmee de vorige backend wordt gestopt en de selectie wordt opgeslagen.
- Namen van backends gebruiken kleine letters, cijfers en koppeltekens.
- Voeg een menu-item toe onder `setup.dictation.engine` via een uitbreiding van het Omarchy-menu om die selector aan te roepen.
- Optionele desktopintegratie kan staan in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
