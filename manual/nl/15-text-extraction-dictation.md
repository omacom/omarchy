# Tekstextractie & dicteren

Twee manieren om tekst te krijgen zonder te typen: haal het uit alles wat op het scherm staat, of spreek het in.

### Tekstextractie

Druk op `Super + Ctrl + Print Screen` om een gebied op het scherm te selecteren voor tekstextractie. Tesseract, een open source OCR-engine (tekstherkenning), zet die selectie vervolgens snel om in tekst en plaatst die op het klembord. Daarna druk je gewoon op `Super + V` om te plakken. Het staat ook onder _Trigger > Capture_ in het Omarchy-menu, samen met de rest van de [opnametools](14-screenshots-recording.md).

Dit is erg handig om adressen uit voetteksten van afbeeldingen of telefoonnummers in koppen op websites te halen.

![Een melding die bevestigt dat tekst uit de selectie naar het klembord is gekopieerd](images/text-extraction.webp)

### Dicteren

Houd `Right Alt` ingedrukt en praat, en de gedicteerde tekst verschijnt in het invoerveld met focus. Of druk op `Alt + Space` om te beginnen met dicteren en nogmaals om te stoppen.

Er worden twee dicteerbackends (de programma's die het transcriberen doen) ondersteund, en dezelfde sneltoetsen werken met beide. Kies er een via _Setup > Dictation > Engine_ in het Omarchy-menu. Als je een backend selecteert, wordt die indien nodig geïnstalleerd en ingesteld als standaard voor dicteren.

| Backend | Hoe het werkt | Instellingen |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | De standaard op nieuwe installaties in elke andere taal, waarbij het de eerste keer dat je op `Alt + Space` drukt wordt geïnstalleerd (een download van 65MB). Gebruikt cloudverwerking zonder downloads van offline modellen | Het eigen instellingenvenster, waar je kiest voor cloud- of lokale verwerking. Het wordt up-to-date gehouden door `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | De standaard op nieuwe installaties in het Arabisch, Chinees, Nederlands, Engels, Frans, Duits, Grieks, Italiaans, Japans, Koreaans, Pools, Portugees, Spaans en Vietnamees, en het hoort zelf welke van die talen je spreekt. Draait volledig op je eigen machine, zonder account of achtergrondservice. Een download van 430MB, plus ongeveer 440MB op Intel Panther Lake, waar het op de NPU draait. Haalt ook "ehm"s en valse starts weg | Niets om in te stellen. Het typt alles in één keer wanneer je stopt, of terwijl je spreekt met _Setup > Dictation > Live_. Namen in het venster waarin je dicteert, komen er goed uit, omdat het het venster leest terwijl je praat, zonder iets op te slaan of te verzenden. Zet andere namen en termen die het verkeerd verstaat onder _Setup > Dictation > Words_, één per regel. Terwijl het luistert, pauzeren muziek en video's, verschijnt er een microfoonpictogram in de bovenste balk en volgt een gloed je stem langs de onderkant van het venster |

Voer `omarchy default dictation` uit om te zien welke is geselecteerd.

Een paar dingen die je moet weten over de toetsen:

- `Right Alt` start ook dicteren wanneer het samen met een andere modifier wordt gebruikt, dus gebruik `Left Alt` voor sneltoetsen waar Alt voor nodig is.
- Op toetsenbordindelingen waar `Right Alt` AltGr is, ook wanneer zo'n indeling er een is waar je naartoe schakelt, houd je het even op zichzelf ingedrukt om te dicteren. AltGr die samen met een andere toets wordt ingedrukt, typt nog steeds het bijbehorende teken.
- Als je Superwhisper selecteert, wordt de eigen sneltoets voor ingedrukt houden uitgeschakeld en wordt de eigen toggle ingesteld op `Ctrl + Alt + Space`, zodat die gescheiden blijft van de opnametoetsen van Omarchy. Superwhisper vereist minstens één eigen opnamesneltoets, en de eigen annuleersneltoets blijft beschikbaar. Er is geen Superwhisper-configuratie nodig in `~/.config/hypr/`.
- Als je dicteren hebt ingesteld voordat `Alt + Space` de standaard werd, heb je mogelijk nog steeds `F9` voor push-to-talk of `Super + Ctrl + X` om dicteren te toggelen. Het agentpaneel gebruikt ook `Super + Ctrl + X`. Om die toetsen vrij te maken voor apps en het paneel, verwijder je eventuele oude dicteerbindingen onder _Setup > Keyboard > Keybindings_.

Gebruik voor je eigen sneltoetsen en scripts `omarchy dictation start`, `omarchy dictation stop` en `omarchy dictation toggle`. De geselecteerde backend verzorgt de opname en transcriptie.

### Een andere backend toevoegen

Extra backends kunnen integreren zonder Omarchy te wijzigen:

- Zorg voor een uitvoerbaar bestand met de naam `omarchy-dictation-<backend>` op `PATH` dat `start`, `stop` en `toggle` accepteert en direct terugkeert, met een status ongelijk aan nul bij een fout. `stop` moet slagen wanneer de provider inactief of niet beschikbaar is.
- Zorg voor `omarchy-install-dictation-<backend>` voor de installatie; `omarchy default dictation <backend>` start het. Het configureert de provider en roept `omarchy-dictation-use <backend>` aan na een geslaagde installatie, wat de vorige backend stopt en de selectie opslaat.
- Backendnamen gebruiken kleine letters, cijfers en koppeltekens.
- Voeg een menu-item toe onder `setup.dictation.engine` via een Omarchy-menu-extensie om die selector aan te roepen.
- Optionele desktopintegratie kan in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` staan.
