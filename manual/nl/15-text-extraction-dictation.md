# Tekstextractie & dictatie

Twee manieren om tekst te krijgen zonder te typen: haal hem uit alles op het scherm, of spreek hem in.

### Tekstextractie

Druk op `Super + Ctrl + Print Screen` om een gebied op het scherm te selecteren voor tekstextractie. Tesseract, een opensource OCR-engine (tekstherkenning), zet die selectie vervolgens snel om in tekst en plaatst die op het klembord. Daarna druk je gewoon op `Super + V` om te plakken. Het staat ook onder _Trigger > Capture_ in het Omarchy-menu, samen met de rest van de [opnametools](14-screenshots-recording.md).

Dit is erg handig om adressen uit voetteksten van afbeeldingen of telefoonnummers in websitekoppen te pakken.

![Een melding die bevestigt dat tekst uit de selectie naar het klembord is gekopieerd](images/text-extraction.webp)

### Dicteren

Houd `Right Alt` ingedrukt en praat, en de gedicteerde tekst verschijnt in het invoerveld met focus. Of druk op `Alt + Space` om te beginnen met dicteren en nogmaals om te stoppen.

Er worden drie dictatiebackends (de programma's die het transcriberen doen) ondersteund, en dezelfde sneltoetsen werken met elk daarvan. Kies er een via _Setup > Dictation > Engine_ in het Omarchy-menu. Een backend selecteren installeert hem indien nodig en maakt hem de standaard voor dicteren.

| Backend | Hoe het werkt | Instellingen |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | De standaard bij nieuwe installaties in elke andere taal, waarbij hem de eerste keer dat je op `Alt + Space` drukt installeert (een download van 65MB). Gebruikt cloudverwerking zonder offline modeldownloads | Zijn eigen instellingenvenster, waar je kiest tussen cloud- of lokale verwerking. Hij wordt up-to-date gehouden door `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | De standaard bij nieuwe installaties in het Arabisch, Chinees, Nederlands, Engels, Frans, Duits, Grieks, Italiaans, Japans, Koreaans, Pools, Portugees, Spaans en Vietnamees, en hij hoort zelf welke van die talen je spreekt. Draait volledig op je machine, zonder account of achtergrondservice. Een download van 430MB, plus ongeveer 440MB op Intel Panther Lake, waar hij op de NPU draait. Haalt ook 'ehm's en valse starts eruit | Niets in te stellen. Hij typt alles in één keer wanneer je stopt, of terwijl je spreekt met _Setup > Dictation > Live_. Namen in het venster waarin je dicteert komen er goed uit, omdat hij het venster leest terwijl je praat, zonder iets op te slaan of te verzenden. Zet andere namen en termen die hij verkeerd verstaat onder _Setup > Dictation > Words_, één per regel. Terwijl hij luistert, pauzeren muziek en video's, verschijnt er een microfoonpictogram in de bovenbalk en volgt een gloed je stem langs de onderkant van het venster |
| [Hex](https://anoma.ly/hex/) | Draait op je machine. Downloadt zijn spraakmodel tijdens de installatie en draait als de `hex.service`-gebruikersservice | Open zijn venster vanuit het systeemvakpictogram in de bovenbalk of door `hex` uit te voeren om het model en andere instellingen te wijzigen |

Voer `omarchy default dictation` uit om te zien welke is geselecteerd.

Een paar dingen om te weten over de toetsen:

- `Right Alt` start ook dicteren wanneer hij samen met een andere modifier wordt gebruikt, dus gebruik `Left Alt` voor sneltoetsen die Alt nodig hebben.
- Op toetsenbordindelingen waar `Right Alt` AltGr is, ook wanneer zo'n indeling er een is waarnaar je overschakelt, houd je hem even op zichzelf ingedrukt om te dicteren. AltGr samen met een andere toets ingedrukt typt nog steeds het bijbehorende teken.
- Superwhisper selecteren schakelt zijn eigen sneltoets voor ingedrukt houden uit en stelt zijn eigen schakeltoets in op `Ctrl + Alt + Space`, waardoor hij gescheiden blijft van de opnametoetsen van Omarchy. Superwhisper vereist ten minste één eigen opnametoets, en zijn annuleertoets blijft beschikbaar. Er is geen Superwhisper-configuratie nodig in `~/.config/hypr/`.
- Als je dicteren hebt ingesteld voordat `Alt + Space` de standaard werd, heb je mogelijk nog steeds `F9` voor push-to-talk of `Super + Ctrl + X` om dicteren te schakelen. Het agentenpaneel gebruikt ook `Super + Ctrl + X`. Om die toetsen vrij te maken voor apps en het paneel, verwijder je eventuele oude dictatiebindingen onder _Setup > Keyboard > Keybindings_.

Gebruik voor je eigen sneltoetsen en scripts `omarchy dictation start`, `omarchy dictation stop` en `omarchy dictation toggle`. De geselecteerde backend handelt de opname en transcriptie af.

### Nog een backend toevoegen

Extra backends kunnen integreren zonder Omarchy te wijzigen:

- Lever een uitvoerbaar bestand met de naam `omarchy-dictation-<backend>` op `PATH` dat `start`, `stop` en `toggle` accepteert en direct terugkeert, met een status ongelijk aan nul bij een fout. `stop` moet slagen wanneer de provider inactief of onbeschikbaar is.
- Lever `omarchy-install-dictation-<backend>` voor de installatie; `omarchy default dictation <backend>` start hem. Hij configureert de provider en roept na een geslaagde installatie `omarchy-dictation-use <backend>` aan, waarmee de vorige backend wordt gestopt en de selectie wordt opgeslagen.
- Backendnamen gebruiken kleine letters, cijfers en koppeltekens.
- Voeg een menu-item toe onder `setup.dictation.engine` via een Omarchy-menuextensie om die selector aan te roepen.
- Optionele desktopintegratie kan in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` staan.
