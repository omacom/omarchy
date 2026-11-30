# Sneltoetsen

Je ziet alle belangrijke toetscombinaties met `Super + K` (Tmux-combinaties met `Super + Alt + K` en Herdr-combinaties met `Super + Ctrl + K`).

## Hoe sneltoetsen zijn ingedeeld

Elke sneltoets zit op een niveau, bepaald door de modificatietoetsen, en elk niveau heeft één taak. Daardoor lopen de sneltoetsen niet door elkaar, en kun je meestal raden waar iets zit.

| Niveau | Wat daar zit | Voorbeelden |
| --- | --- | --- |
| `Super + key` | Het systeem: vensters, werkruimtes, lay-outs en kernmenu's | `Super + Space` Omarchy-menu, `Super + W` venster sluiten, `Super + F` volledig scherm |
| `Super + Shift + key` | Apps | `Super + Shift + B` browser, `Super + Shift + E` e-mail, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Panelen en systeemmenu's | `Super + Ctrl + A` audio, `Super + Ctrl + N` netwerk, `Super + Ctrl + C` vastlegmenu |
| `Super + Ctrl + Alt + key` | Snelle acties en meldingen | `Super + Ctrl + Alt + T` tijd weergeven, `Super + Ctrl + Alt + B` batterij, `Super + Ctrl + Alt + C` schermafbeelding |

Als je `Alt` aan een sneltoets toevoegt, krijg je een variant van hetzelfde, nooit iets totaal anders:

- `Super + Shift + B` opent de browser; `Super + Shift + Alt + B` opent een privévenster
- `Super + Shift + E` opent e-mail; `Super + Shift + Alt + E` start een nieuwe
- `Super + F` gaat naar volledig scherm; `Super + Alt + F` gaat naar volledige breedte
- `Super + Ctrl + C` opent het vastlegmenu; `Super + Ctrl + Alt + C` slaat het menu over en maakt een schermafbeelding

Een sneltoets toevoegen:

1. Kies het niveau op basis van wat de toets doet, en kies daarna de toets.
2. Verplaats geen bestaande sneltoets om ruimte te maken. Zoek een vrije toets op het juiste niveau.
3. Gebruik `Alt` alleen voor een variant van de sneltoets zonder `Alt`.

Een paar sneltoetsen breken deze regels omdat dat handig is. `Shift` met een pijltjestoets of `Tab` verplaatst of keert om in plaats van een app te openen, en `Print`, de mediatoetsen, `Alt + Tab` en `Ctrl + Alt + Del` werken zoals ze overal elders werken. Het zijn uitzonderingen, geen patronen om te kopiëren.

Als een standaardinstelling je niet bevalt (stel dat je `Super + Shift + S` wilt voor schermafbeeldingen, zoals op Windows), wijs hem dan opnieuw toe in `~/.config/hypr/bindings.lua`.

## Navigeren

| Sneltoets | Functie |
| --- | --- |
| `Super + Space` | Omarchy-menu (apps en alles wat er verder is) |
| `Super + Alt + Space` | App-overzicht |
| `Super + Escape` | Systeemmenu (slaapstand, herstarten, enz.) |
| `Super + Ctrl + L` | Computer vergrendelen |
| `Super + W` of `Super + Q` | Venster sluiten |
| `Ctrl + Alt + Del` | Alle vensters sluiten |
| `Super + K` | Alle sneltoetsen weergeven |
| `Super + Alt + K` | Tmux-sneltoetsen weergeven |
| `Super + Ctrl + K` | Herdr-sneltoetsen weergeven |
| `Super + M` | Venster minimaliseren naar het dock |
| `Super + T` | Venster schakelen tussen tegelend/zwevend |
| `Super + J` | Vensterpositie schakelen (horizontaal/verticaal) |
| `Super + O` | Sticky'n'floating voor een venster in-/uitschakelen |
| `Super + L` | Door de dwindle-, floating- en scrolling-lay-outs bladeren |
| `Super + Alt + L` | In omgekeerde volgorde door de lay-outs bladeren |
| `Super + F` | Naar volledig scherm |
| `Super + Alt + F` | Naar volledige breedte |
| `Super + Ctrl + F` | Naar volledig scherm binnen het venster |
| `Super + 1…9/0` | Naar een specifieke werkruimte springen (0 is 10) op de monitor met focus |
| `Super + Tab` | Naar de volgende werkruimte springen op de monitor met focus |
| `Super + Shift + Tab` | Naar de vorige werkruimte springen op de monitor met focus |
| `Super + Ctrl + Tab` | Naar de eerdere werkruimte springen op de monitor met focus |
| `Super + Shift + 1…9/0` | Venster naar werkruimte verplaatsen op de monitor met focus |
| `Super + Shift + Alt + 1…9/0` | Venster naar werkruimte verplaatsen op de monitor met focus zonder mee te gaan |
| `Super + S` | Volledig scratchpad in-/uitschakelen |
| `Super + Alt + S` | Venster naar volledig scratchpad verplaatsen |
| `Super + the key above Tab` (accent grave op Amerikaanse lay-outs) | Quake-console in-/uitschakelen |
| `Super + Shift + the key above Tab` (accent grave op Amerikaanse lay-outs) | Venster naar Quake-console verplaatsen |
| `Super + Shift + Ctrl + Arrows` | Venster naar de monitor in die richting verplaatsen |
| `Super + Shift + Alt + Arrows` | Werkruimte naar de monitor in die richting verplaatsen |
| `Super + Arrow` | Focus naar venster in de richting van de pijl verplaatsen, aan de schermrand oversteken naar de monitor aan die kant |
| `Super + Shift + Arrow` | Venster verwisselen met een ander in de richting van de pijl, inclusief een venster op de monitor aan die kant |
| `Super + Minus` | Venster naar links uitbreiden |
| `Super + Equal` | Venster naar links verkleinen |
| `Super + Shift + Minus` | Venster naar boven verkleinen |
| `Super + Shift + Equal` | Venster naar beneden uitbreiden |
| `Super + Alt + Minus/Equal` | Zelfde formaatwijziging in kleinere stappen |
| `Super + Ctrl + Minus/Equal` | Zelfde formaatwijziging in grotere stappen |
| `Super + Alt + Home` | Vensterbreedte opslaan |
| `Super + Home` | Opgeslagen vensterbreedte herstellen |
| `Super + Left Mouse` | Venster verslepen |
| `Super + Right Mouse` | Vensterformaat wijzigen |
| `Super + Scroll Wheel` | Door werkruimtes scrollen op de monitor met focus |
| `Super + G` | Venstergroepering in-/uitschakelen |
| `Super + Alt + G` | Venster uit groepering halen |
| `Super + Alt + Tab` | Tussen vensters in groepering bladeren |
| `Super + Alt + Shift + Tab` | Achteruit tussen vensters in groepering bladeren |
| `Super + Alt + Scroll Wheel` | Tussen vensters in groepering bladeren |
| `Super + Alt + 1/2/3/4/5` | Naar een specifiek venster in groepering springen |
| `Super + Alt + Arrow` | Venster in groepering plaatsen in de richting van de pijl, inclusief een venster op de monitor aan die kant |
| `Super + Ctrl + Left/Right` | Tussen vensters binnen een tegelgroep bewegen |
| `Super + Ctrl + Z` | Inzoomen op het scherm (herhalen voor meer zoom) |
| `Super + Ctrl + Alt + Z` | Volledig uitzoomen van het scherm |
| `Super + /` | Vooruit door opties voor monitorschaling stappen |
| `Super + Alt + /` | Achteruit door opties voor monitorschaling stappen |
| `Alt + Tab` | Vooruit door vensters op de actieve werkruimte bladeren |
| `Alt + Shift + Tab` | Achteruit door vensters op de actieve werkruimte bladeren |
| `Ctrl + Alt + Tab` | Focus vooruit door monitors bladeren |
| `Ctrl + Alt + Shift + Tab` | Focus achteruit door monitors bladeren |
| `Super + I` | Invoertaal wisselen (met meer dan één lay-out of invoermethode) |
| `Super + Shift + I` | Invoertaal terugwisselen |

Op een touchpad wisselen veegbewegingen met drie en vier vingers tussen werkruimtes, verplaatsen ze vensters, en openen ze het menu en de Quake-console; zie [toetsenbord, muis en trackpad](34-keyboard-mouse-trackpad.md) voor de gebaren.

Voor formaat wijzigen gebruik je de twee toetsen rechts van 0, wat je toetsenbord er ook op drukt: `-` en `=` op Amerikaanse toetsenborden, `+` en `´` op Deense en Zweedse, `+` en `\` op Noorse, `ß` en `´` op Duitse, `'` en `¡` op Spaanse, en `-` en `^` op Japanse (JIS). `Super + K` geeft ze weer zoals je toetsenbord ze afdrukt. Op JIS is `Super + ^` hetzelfde als `Super + Equal`, terwijl `Super + Shift + -` (waarmee je `=` typt) hetzelfde is als `Super + Shift + Minus`. Monitorschaling en de wachtwoordmanager gebruiken `/`; op lay-outs waar je `/` alleen met Shift typt, zoals de meeste Europese, gebruiken ze in plaats daarvan de toets links van de rechter Shift (`-` op Deens en Duits).

## Systeembediening

| Sneltoets | Functie |
| --- | --- |
| `Super + Ctrl + A` | Audiopaneel |
| `Super + Ctrl + B` | Bluetooth-paneel |
| `Super + Ctrl + N` | Wifi/netwerkpaneel |
| `Super + Ctrl + D` | Beeldschermpaneel |
| `Super + Ctrl + P` | Energiepaneel |
| `Super + Ctrl + X` | Agents-paneel |
| `Super + Ctrl + Alt + D` | Agendapaneel |
| `Super + Ctrl + Alt + E` | Wereldklokpaneel |
| `Super + Ctrl + 1-9` | Balkpaneel op positie in-/uitschakelen |
| `Super + Ctrl + S` | Deelmenu (via LocalSend) |
| `Super + Ctrl + C` | Vastlegbediening (schermafbeelding/-opname/kiezer) |
| `Super + Ctrl + O` | Menu in-/uitschakelen |
| `Super + Ctrl + H` | Hardwaremenu |
| `Super + Ctrl + E` | Emoji-kiezer |
| `Super + Ctrl + .` | Media transcoderen |
| `Super + Shift + Ctrl + A` | Je standaardagent starten |
| `Power` toets | Systeemmenu |
| `Super + Shift + Copilot` toets | Omarchy-menu |

## Aanpassingen

| Sneltoets | Functie |
| --- | --- |
| `Shift + Brightness Up` | Maximale schermhelderheid |
| `Shift + Brightness Down` | Minimale schermhelderheid |
| `Alt + Brightness Up/Down` | Nauwkeurige helderheidswijzigingen van 1% |
| `Alt + Volume Up/Down` | Nauwkeurige volumewijzigingen van 1% |
| `Keyboard Brightness Up/Down` | Toetsenbordverlichting helderder/donkerder |
| `Keyboard Backlight` | Door de niveaus van de toetsenbordverlichting bladeren |
| `Ctrl + Brightness Up/Down` | Toetsenbordverlichting helderder/donkerder, op toetsenborden zonder eigen toetsen daarvoor |
| `Mic Mute` | De microfoon dempen |
| `Shift + Mute` | Audio-uitvoer wisselen |
| `Touchpad Toggle` | Het touchpad in- of uitschakelen |
| `Display` toets | Door de werkruimtelay-out bladeren |
| `Alt + Play` | Volgend nummer |
| `Alt + Shift + Play` | Vorig nummer |

## Apps starten

| Sneltoets | Functie |
| --- | --- |
| `Super + Return` | Terminal |
| `Super + Alt + Return` | Tmux-terminal |
| `Super + Ctrl + Return` | Herdr (agentmanager) |
| `Super + Shift + Return` of `Super + Shift + B` | Browser |
| `Super + Shift + Alt + B` | Browser (privé/incognito) |
| `Super + Shift + F` | Bestandsbeheerder |
| `Super + Shift + Alt + F` | Bestandsbeheerder in de cwd van de terminal |
| `Super + Shift + M` | Muziek (Spotify) |
| `Super + Shift + Alt + M` | Muziek (cliamp) |
| `Super + Shift + /` | Wachtwoordmanager (1password) |
| `Super + Shift + Q` of `Calculator` toets | Rekenmachine (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, na installatie) |
| `Super + Shift + T` | Activiteit (btop) |
| `Super + Shift + N` | Editor (Plain, of je gekozen standaard) |
| `Super + Shift + C` | Agenda ([HEY](https://hey.com/)) |
| `Super + Shift + E` | E-mail ([HEY](https://hey.com/)) |
| `Super + Shift + Alt + E` | Nieuwe e-mail ([HEY](https://hey.com/)) |
| `Super + Shift + A` | AI (ChatGPT) |
| `Super + Shift + Alt + A` | AI (Grok) |
| `Super + Shift + G` | Messenger (Signal) |
| `Super + Shift + P` | Google Photos |
| `Super + Shift + S` | Google Maps |
| `Super + Shift + Alt + G` | Messenger (WhatsApp) |
| `Super + Shift + Ctrl + G` | Messenger (Google) |
| `Super + Shift + O` | Obsidian |
| `Super + Shift + W` | Schrijven (Omawrite) |
| `Super + Shift + X` | X |
| `Super + Shift + Alt + X` | X (nieuw bericht) |
| `Super + Shift + Y` | YouTube |

Wijzig/voeg combinaties toe in `~/.config/hypr/bindings.lua`.

## Universeel klembord

| Sneltoets | Functie |
| --- | --- |
| `Super + A` | Alles selecteren in apps die `Ctrl + A` ondersteunen |
| `Super + C` | Kopiëren |
| `Super + X` | Knippen (niet in de terminal) |
| `Super + V` | Plakken |
| `Super + Ctrl + V` | Klembordmanager |

Op Linux heb je normaal `Ctrl + Shift + C/V` nodig om te kopiëren-en-plakken in de terminal en `Ctrl + C/V` om dat overal elders te doen. Deze uniforme klembordsneltoetsen van Omarchy werken overal.

## Vastleggen

| Sneltoets | Functie |
| --- | --- |
| `Print Screen` | Schermafbeelding |
| `Super + Ctrl + Alt + C` | Schermafbeelding (dezelfde opname, voor toetsenborden zonder Print Screen-toets) |
| `Super + Ctrl + C` | Vastlegmenu |
| `Alt + Print Screen` | Schermopname |
| `Super + Shift + Ctrl + Alt + C` | Schermopname zonder audio, het menu overslaan (opnieuw indrukken om te stoppen) |
| `Super + Print Screen` | Kleurenkiezer |
| `Super + Ctrl + Print Screen` | Tekstextractie naar klembord |
| `Super + Alt + [` | Webcam-overlay kleiner maken tijdens opname |
| `Super + Alt + ]` | Webcam-overlay groter maken tijdens opname |
| `Alt + Shift + L` | Huidige URL uit webapp of browser kopiëren |
| `Alt + Shift + D` | De video op de huidige pagina downloaden naar `~/Videos` |
| `Alt + Space` | Dicteren starten/stoppen (vereist _Setup > Defaults > Dictation_) |
| `Right Alt` | Ingedrukt houden om te dicteren (vereist _Setup > Defaults > Dictation_) |

Bij schermopnames vraagt de sneltoets eerst welke audio je wilt, en start daarna de opname. Druk hem opnieuw in om te stoppen. Zie [schermafbeeldingen en opnames](12-screenshots-recording.md) voor de details.

Alle vastlegopties zijn ook beschikbaar onder _Trigger > Capture_ in het Omarchy-menu (`Super + Space`).

## Meldingen

| Sneltoets | Functie |
| --- | --- |
| `Super + ,` | Handelen op de nieuwste melding: open hem of druk op de enige knop, kies uit de opties, of sluit hem als hij er geen heeft |
| `Super + Shift + ,` | Alle meldingen sluiten |
| `Super + Ctrl + ,` | Meldingen bedienen met het toetsenbord |
| `Super + Alt + ,` | Nieuwste melding sluiten |
| `Super + Shift + Alt + ,` | Meldingsgeschiedenis openen |
| `Super + Ctrl + Alt + ,` | Meldingen dempen in-/uitschakelen |

## Stijl

| Sneltoets | Functie |
| --- | --- |
| `Super + Ctrl + T` | Een nieuw thema kiezen (ook `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Achtergrond van het thema kiezen (ook `Super + Ctrl + Space`) |
| `Super + Backspace` | Transparantie van een venster in-/uitschakelen |
| `Super + Ctrl + Backspace` | Vierkante verhouding voor één venster in-/uitschakelen |

Extra achtergrondafbeeldingen staan in `~/.config/omarchy/backgrounds/<theme name>`. Ook beschikbaar via _Install > Style > Background_ in het Omarchy-menu.

Alle stijlopties zijn ook beschikbaar onder _Appearance_ in het Omarchy-menu (`Super + Space`).

## Schakelaars

| Sneltoets | Functie |
| --- | --- |
| `Super + Ctrl + I` | Vergrendelen bij inactiviteit in-/uitschakelen |
| `Super + Ctrl + Delete` | Laptopscherm aan/uit schakelen |
| `Super + Ctrl + Alt + Delete` | Laptopscherm spiegelen in-/uitschakelen |
| `Super + Shift + Space` | De bovenste balk in-/uitschakelen |
| `Shift + Mute` | Naar de volgende audio-uitvoer schakelen |
| `Shift + Play` | Naar de volgende mediabron schakelen |
| `Super + Shift + Backspace` | Venstertussenruimtes in-/uitschakelen |
| `Super + Ctrl + Alt + F` | Bureaublad op volledig scherm in-/uitschakelen (bovenste balk + venstertussenruimtes) |

## Herinneringen

| Sneltoets | Functie |
| --- | --- |
| `Super + Ctrl + R` | Een herinnering instellen |
| `Super + Ctrl + Alt + R` | Alle herinneringen bekijken |
| `Super + Ctrl + Shift + R` | Alle herinneringen wissen |

## Statusmeldingen

| Sneltoets | Functie |
| --- | --- |
| `Super + Ctrl + Alt + T` | Tijd weergeven als melding |
| `Super + Ctrl + Alt + B` | Batterij weergeven als melding |
| `Super + Ctrl + Alt + W` | Weer als melding in-/uitschakelen |

## Tmux

De prefixtoets is `Ctrl + Space` (`Ctrl + B` werkt ook). Je kunt deze combinaties wijzigen in `~/.config/tmux/tmux.conf`.

### Deelvensters

| Sneltoets | Functie |
| --- | --- |
| `Prefix + v` | Deelvenster ernaast splitsen (verticaal) |
| `Prefix + h` | Deelvenster eronder splitsen (horizontaal) |
| `Prefix + x` | Deelvenster beëindigen |
| `Prefix + z` | Zoom van deelvenster in-/uitschakelen (volledig scherm) |
| `Alt + Enter` | Deelvenster eronder splitsen (geen prefix) |
| `Alt + Shift + Enter` | Deelvenster ernaast splitsen (geen prefix) |
| `Alt + Escape` | Deelvenster beëindigen (geen prefix) |
| `Ctrl + Alt + Arrows` | Tussen deelvensters bewegen |
| `Ctrl + Alt + Shift + Arrows` | Formaat van deelvensters wijzigen |

### Vensters

| Sneltoets | Functie |
| --- | --- |
| `Prefix + c` | Nieuw venster |
| `Prefix + k` | Venster beëindigen |
| `Prefix + r` | Venster hernoemen |
| `Alt + 1-9` | Naar een specifiek venster gaan |
| `Alt + Arrow Left/Right` | Tussen vensters bewegen |
| `Alt + Shift + Arrow Left/Right` | Venster naar links/rechts verplaatsen |

### Sessies

| Sneltoets | Functie |
| --- | --- |
| `Prefix + C` | Nieuwe sessie |
| `Prefix + K` | Sessie beëindigen |
| `Prefix + R` | Sessie hernoemen |
| `Prefix + N` | Volgende sessie |
| `Prefix + P` | Vorige sessie |
| `Alt + Arrow Up/Down` | Tussen sessies bewegen |
| `Prefix + s` | Sessies weergeven |
| `Prefix + d` | Van sessie loskoppelen |

### Kopieermodus (vi-stijl)

| Sneltoets | Functie |
| --- | --- |
| `Prefix + [` | Kopieermodus openen |
| `v` | Selectie beginnen (in kopieermodus) |
| `y` | Selectie kopiëren (in kopieermodus) |

### Algemeen

| Sneltoets | Functie |
| --- | --- |
| `Prefix + q` | Configuratie opnieuw laden |
| `Prefix + ?` | Tmux-toetscombinaties weergeven |
| `Prefix + :` | Opdrachtprompt |

### Tmux-lay-outfuncties

Deze functies moeten binnen een Tmux-sessie worden uitgevoerd.

| Opdracht | Functie |
| --- | --- |
| `tdl <ai> [<second_ai>]` | Dev-lay-out maken met editor, AI en terminal |
| `tdlm <ai> [<second_ai>]` | Dev-lay-out per submap maken |
| `tsl <count> <command>` | Swarm-lay-out met meerdere deelvensters maken |

## Ghostty Terminal

De Ghostty-terminal wordt geïnstalleerd via _Install > Terminal_ in het Omarchy-menu.

| Sneltoets | Functie |
| --- | --- |
| `Ctrl + Shift + E` | Nieuwe splitsing eronder |
| `Ctrl + Shift + O` | Nieuwe splitsing ernaast |
| `Ctrl + Alt + Arrows` | Tussen splitsingen bewegen |
| `Super + Ctrl + Shift + Arrows` | Formaat van splitsing met 10 regels wijzigen |
| `Super + Ctrl + Shift + Alt + Arrows` | Formaat van splitsing met 100 regels wijzigen |
| `Ctrl + Shift + T` | Nieuw tabblad |
| `Ctrl + Shift + Arrows` | Tussen tabbladen bewegen |
| `Alt + Numbers` | Naar een specifiek tabblad gaan |
| `Shift + Pg Up/Down` | Door de geschiedenis scrollen |
| `Ctrl + Left mouse` | Link in browser openen |

## Bestandsbeheerder

| Sneltoets | Functie |
| --- | --- |
| `Ctrl + L` | Naar pad gaan |
| `Space` | Bestand voorvertonen (pijltjestoetsen navigeren) |
| `Alt + Up` | Omhoog naar bovenliggende map |

## Neovim (met lazyvim)

### Navigatie

| Sneltoets | Functie |
| --- | --- |
| `Space` | Opties voor opdrachten weergeven |
| `Space Space` | Bestand openen via fuzzy zoeken |
| `Space E` | Zijbalk in-/uitschakelen |
| `Space G G` | Git-bediening weergeven |
| `Space S G` | Inhoud van bestanden zoeken |
| `Ctrl + W W` | Tussen zijbalk en editor springen |
| `Ctrl + Left/right arrow` | Grootte van de zijbalk wijzigen |
| `Shift + H` | Naar het linkse bestandstabblad gaan |
| `Shift + L` | Naar het rechtse bestandstabblad gaan |
| `Space B D` | Bestandstabblad sluiten |

### In de zijbalk

| Sneltoets | Functie |
| --- | --- |
| `A` | Nieuw bestand in bovenliggende map toevoegen |
| `Shift + A` | Nieuwe submap in bovenliggende map toevoegen |
| `D` | Gemarkeerd bestand/map verwijderen |
| `M` | Gemarkeerd bestand/map verplaatsen |
| `R` | Gemarkeerd bestand/map hernoemen |
| `?` | Help voor alle opdrachten weergeven |

[Bekijk alle Neovim-sneltoetsen die door LazyVim zijn geconfigureerd](https://www.lazyvim.org/keymaps).

## Snelle emoji's

Je kunt `Super + Ctrl + E` gebruiken om een volledige emoji-kiezer te tonen die de selectie op het klembord zet, of je kunt deze snelle toegangsopties gebruiken.

| Sneltoets | EM | Aanwijzing |
| --- | --- | --- |
| `Shift + CapsLock M S` | 😄 | glimlach |
| `Shift + CapsLock M C` | 😂 | huilen |
| `Shift + CapsLock M L` | 😍 | liefde |
| `Shift + CapsLock M V` | ✌️ | overwinning |
| `Shift + CapsLock M H` | ❤️ | hart |
| `Shift + CapsLock M Y` | 👍 | ja |
| `Shift + CapsLock M N` | 👎 | nee |
| `Shift + CapsLock M F` | 🖕 | fuck |
| `Shift + CapsLock M W` | 🤞 | wens |
| `Shift + CapsLock M R` | 🤘 | rock |
| `Shift + CapsLock M K` | 😘 | kus |
| `Shift + CapsLock M E` | 🙄 | oogrol |
| `Shift + CapsLock M I` | 😉 | knipoog |
| `Shift + CapsLock M P` | 🙏 | bidden |
| `Shift + CapsLock M D` | 🤤 | kwijlen |
| `Shift + CapsLock M M` | 💰 | geld |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | proost |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | groet |
| `Shift + CapsLock M A` |💪 | arm |
| `Shift + CapsLock M B` |🤯 | omvergeblazen |

## Snelle aanvullingen

| Sneltoets | Aanvulling |
| --- | --- |
| `Shift + CapsLock Space Space` | — (gedachtestreep) |
| `Shift + CapsLock Space N` | Je naam (zoals ingevoerd tijdens de installatie) |
| `Shift + CapsLock Space E` | Je e-mail (zoals ingevoerd tijdens de installatie) |

Je kunt er zelf meer toevoegen door `~/.XCompose` te bewerken, en daarna `omarchy restart xcompose` in de terminal uit te voeren zodat de wijzigingen worden overgenomen.
