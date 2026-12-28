# Horný panel

Prúžok pozdĺž hornej časti vašej obrazovky je horný panel. Ukazuje vaše pracovné plochy, hodiny a stav zvuku, siete, batérie a ostatného a každá ikona na ňom otvorí panel, kde tieto veci zmeníte. Je to jediný kúsok pracovnej plochy, ktorý je vždy na obrazovke, takže sa oplatí vedieť, čo robia všetky tie malé glyfy.

Horný panel je súčasťou shellu Omarchy, jediného programu, ktorý kreslí aj menu, oznámenia, vyskakovacie okná hlasitosti a jasu a uzamykaciu obrazovku. Preto dokonale ladí so všetkým ostatným a preto sa panel otvorí okamžite namiesto spustenia novej aplikácie.

## Čo je na ňom predvolene

Horný panel má tri sekcie:

- **Vľavo:** logo Omarchy (ktoré otvára menu Omarchy) a indikátory pracovných plôch.
- **V strede:** stavové [indikátory](#indicators), hodiny, Elsewhen (svetové hodiny), počasie a odznak aktualizácie Omarchy.
- **Vpravo:** systémová oblasť oznámení (ikony z bežiacich aplikácií), rozloženie klávesnice, agenti, bluetooth, zvuk, sieť, displej a napájanie.

![Ľavá časť horného panela: logo Omarchy a čísla pracovných plôch](images/top-bar-left.webp)
![Stred horného panela: stavové indikátory, hodiny, svetové hodiny a počasie](images/top-bar-center.webp)

![Pravá časť horného panela: oblasť oznámení, potom agenti, bluetooth, zvuk, displej, sieť a napájanie](images/top-bar-right.webp)

Niektoré z nich sa zobrazia, len keď majú čo povedať:

- Rozloženie klávesnice sa zobrazí, len ak ste nakonfigurovali viac než jedno rozloženie alebo metódu vstupu.
- Odznak aktualizácie sa zobrazí, len keď čaká aktualizácia Omarchy.
- Widget kamery sa zobrazí vpravo, kým sa používa vaša webkamera, s gamou, kontrastom a sýtosťou pre jej obraz.
- Widget Shure MV7+ sa zobrazí vpravo, kým je tento mikrofón pripojený.

## Klikanie

Takmer každý widget robí niečo po kliknutí ľavým, pravým a stredným tlačidlom a niekoľko z nich reaguje na rolovanie. Toto je časť, ktorú ľudia prehliadnu: pravé a stredné tlačidlá sú tie, kde sa skrýva veľa dobrých vecí.

| Widget | Ľavé | Pravé | Stredné / rolovanie |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nový terminál | — |
| Pracovné plochy | Zamerať tú pracovnú plochu na tomto monitore | — | Rolovanie: ďalšia/predchádzajúca pracovná plocha |
| Hodiny | Vyskakovacie okno kalendára | Prepnúť formát štítka | Stredné: výber časového pásma |
| Svetové hodiny | Panel svetových hodín | Obnoviť | Stredné: obnoviť |
| Počasie | Vyskakovacie okno predpovede | Úplné počasie ako oznámenie | Stredné: obnoviť |
| Zvuk | Panel zvuku | Stlmiť | Stredné: panel · rolovanie: hlasitosť |
| Mikrofón | Stlmiť mikrofón | — | Stredné: panel zvuku · rolovanie: vstupná hlasitosť |
| Sieť | Panel siete | — | — |
| Bluetooth | Panel Bluetooth | Prepnúť rádio | — |
| Displej | Panel displeja | — | Rolovanie: jas |
| Napájanie | Panel napájania | Prepnúť percento batérie | — |
| Médiá | Prehrať/pozastaviť | Vyskakovacie okno s obalom | Stredné: ďalšie · rolovanie: predch./ďalšie |
| Agenti | Panel agentov | Spustiť vášho agenta | Stredné: obnoviť využitie |
| Oblasť oznámení | Prejdením myšou odhaliť zásuvku | Pravé na šípke pre správu | — |
| Aktualizácia Omarchy | Spustiť aktualizáciu | — | — |

Nie všetko v tej tabuľke je na vašom hornom paneli hneď od začiatku. Widget médií (čo práve hrá, s rolujúcou skladbou a interpretom) aj widget mikrofónu sú zabudované, ale predvolene vypnuté. Pridajte ich, ak ich chcete, ako je popísané pod [preusporiadaním panela](#rearranging-the-bar).

## Panely

Kliknutie na ikonu na hornom paneli otvorí panel, čo je riadne vyskakovacie okno s posuvníkmi, zoznamami a navigáciou klávesnicou namiesto popisku. Každý má aj klávesovú skratku, takže nikdy nemusíte mieriť na 16-pixelový glyf:

| Klávesová skratka | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Prepnúť n-tý panel v pravej sekcii |

Bluetooth, Audio, Display a Power sú aj v menu Omarchy pod _Setup > Hardware_ a Wi-Fi pod _Setup > Network_, každé tak dlho, kým je jeho ikona na paneli.

Panely nie sú len ukazovatele. Sú tam, kde vec skutočne urobíte:

- **Audio** má hlavný posuvník hlasitosti, výber výstupného zariadenia a mixér pre jednotlivé aplikácie, takže môžete stíšiť tú jednu kartu prehliadača bez toho, aby ste sa dotkli všetkého ostatného.
- **Network** vyhľadáva Wi-Fi, ukazuje silu signálu, pripája a umožňuje vám vybrať poskytovateľa DNS.
- **Bluetooth** uvádza vaše zariadenia s pripojením/odpojením a úrovňami batérie. Spárovanie nového je popísané pod [zvuk a Bluetooth](#sound-and-bluetooth).
- **Power** ukazuje nabitie, veľkosť a zdravie vašej batérie a koľko batérie spotreboval posledný spánok. Graficky zobrazuje posledných 24 hodín úrovne batérie a času na napájaní (prejdite myšou nad hodinu, aby ste videli, čo spotrebovala) spolu s časom zapnutej obrazovky. Tiež obmedzuje nabíjanie, aby šetrilo batériu (s jednorazovým dobitím na 100 % pre prípad, keď cestujete), a prepína profily napájania (pamätá si samostatnú voľbu pre batériu a AC).
- **Display** ukazuje jeden displej naraz, s jeho jasom, veľkosťou textu, mierkou, rozlíšením a obnovovacou frekvenciou. Pri viac než jednej obrazovke mapa nižšie ukazuje všetky v ich relatívnych veľkostiach: potiahnite jeden vedľa druhého, aby ste ich usporiadali, kliknite pravým tlačidlom na jeden, aby ste ho otočili, alebo prepnite celé nastavenie medzi Extend a Mirror. Viac nájdete v [monitory](34-monitors.md).
- **Clock** otvára mesačnú mriežku s číslami týždňov ISO a prechádzaním mesiacov.
- **World clock** uchováva riadok pre každé mesto, s jeho počasím a tým, ako prebieha jeho deň. Vyhľadávanie nájde mestečká aj časové pásma, takže Fort Lauderdale je Fort Lauderdale a nie New York. Ak riadok na vrchu uvádza nesprávne mesto, kliknite naň a povedzte, kde ste. Vyberte niekde v inom časovom pásme a systémové hodiny sa tam presunú tiež, čo je užitočné, keď cestujete. Prejdite myšou nad mesto a kliknite na tlačidlo osoby, aby ste povedali, kto tam žije: obyčajné mená, alebo popisovače `@` na GitHub, aby ste priviedli aj ich tváre.

Každý panel prijíma klávesnicu aj myš: šípky sa pohybujú, `Return` aktivuje, `Tab` prejde na susedný panel a `Esc` zatvára.

`Super + Ctrl + 1-9` počíta panely zľava doprava v pravej sekcii, pričom preskakuje oblasť oznámení, pretože nemá vlastný panel. Takže číslo zodpovedá ikone, na ktorú by ste ukázali.

### Tailscale a Dropbox

Dva ďalšie widgety sa zobrazia na hornom paneli, až keď nainštalujete zodpovedajúcu službu z _Install > Service_, a oba robia viac než len hlásia stav. Samotné služby nájdete v [komerčné aplikácie a služby](22-commercial-apps-services.md).

Panel **Tailscale** pripája a odpája vašu tailnet (súkromnú sieť, ktorú Tailscale vytvára z vašich strojov), prepína medzi účtami a vyberá výstupný uzol, stroj, cez ktorý odchádza vaša internetová prevádzka (v tom zozname sa zobrazia vaše vlastné stroje aj regióny Mullvad).

Tiež prechádza vaše stroje. Keď je jeden vybraný, `s` mu posiela súbory cez Taildrop, prenos súborov Tailscale, čo je najrýchlejší spôsob, ako presunúť súbor do vášho telefónu alebo iného notebooku. `c` skopíruje IP stroja, `n` jeho názov a `d` jeho úplný názov DNS. Na každom riadku stroja je tiež tlačidlo odoslať, ak radšej klikáte. To isté z terminálu je `omarchy tailscale send <machine> [file...]`. Viac nájdete v [sieťovanie](36-networking.md).

Panel **Dropbox** rieši prihlásenie, ukazuje, koľko úložiska ste použili, a uvádza nedávno synchronizované súbory.

Odstránenie ktorejkoľvek služby vezme jej widget späť z horného panela.

## Zvuk a Bluetooth

Dva panely pokrývajú všetko o tom, čo počujete a čo počuje vás: Audio na `Super + Ctrl + A` a Bluetooth na `Super + Ctrl + B`. Oba sa tiež otvárajú z ich ikon na hornom paneli.

### Pripájanie Bluetooth slúchadiel, reproduktorov, myší a klávesníc

1. Prepnite zariadenie do režimu párovania. To je zvyčajne dlhé stlačenie jeho tlačidla napájania alebo Bluetooth, kým nezabliká svetlo.
2. Otvorte panel Bluetooth pomocou `Super + Ctrl + B`. Hneď po otvorení vyhľadáva. Ak je Bluetooth vypnuté, najprv ho zapnite v paneli.
3. Nájdite zariadenie pod _AVAILABLE_ a stlačte _Pair_.

To je všetko. Zariadenie sa presunie hore do _CONNECTED_ a odvtedy sa samo znova pripojí, keď je zapnuté nablízku. Zostáva v paneli pod _PAIRED_, kým je preč, kde ho môžete ručne _Connect_, _Disconnect_ alebo _Forget_, aby ste začali odznova.

Ak zvuk stále vychádza z notebooku po pripojení slúchadiel, vyberte ich ako výstup v paneli Audio.

### Výber, odkiaľ zvuk vychádza a kam ide

Panel Audio má tri časti:

- _OUTPUT_ má hlasitosť a každé miesto, kam môže zvuk ísť: reproduktory notebooku, slúchadlá, monitor cez HDMI, Bluetooth reproduktor. Kliknite na jedno, aby ste tam poslali všetko, vrátane toho, čo už hrá. AirPods s potlačením hluku tu tiež ukazujú svoju batériu a tri režimy počúvania: _Noiseless_ blokuje svet vonku, _Adaptive_ sa mu prispôsobuje a _Transparent_ ho púšťa dnu.
- _INPUT_ robí to isté pre mikrofóny.
- _SOURCES_ uvádza každú aplikáciu, ktorá práve vydáva zvuk, s vlastnou hlasitosťou, takže môžete stíšiť jednu kartu prehliadača alebo hru bez dotyku ostatného. Zobrazí sa, len kým niečo hrá.

Na klávesnici klávesy hlasitosti a stlmenia robia, čo by ste čakali, a `Alt` s hlasitosťou hore alebo dole sa pohybuje v jemnejších krokoch. `Shift + Mute` preskočí na ďalší výstup, čo je rýchly spôsob prepínania medzi reproduktormi a slúchadlami. Kláves stlmenia mikrofónu stlmí mikrofón.

### Z terminálu

| Príkaz | Čo robí |
| --- | --- |
| `omarchy bluetooth status` | Či je Bluetooth zapnuté a čo je pripojené |
| `omarchy bluetooth on`, `off`, `toggle` | Rádio Bluetooth, zapamätané aj po reštartoch |
| `omarchy bluetooth scan` | Hľadať zariadenia v okolí |
| `omarchy bluetooth pair "AirPods Pro"` | Spárovať, dôverovať a pripojiť zariadenie, podľa názvu alebo adresy |
| `omarchy bluetooth connect`, `disconnect`, `forget` | To isté ako tlačidlá panela |
| `omarchy audio output switch` | Preskočiť na ďalší výstup |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hlasitosť, alebo `+1` a `-1` pre jemné kroky |
| `omarchy audio input mute` | Stlmiť alebo zrušiť stlmenie mikrofónu |

Ak zvuk alebo Bluetooth úplne prestane fungovať, pozrite [riešenie problémov](50-troubleshooting.md).

## Indikátory

Malý zhluk v strede je widget indikátorov. Sú to stavové glyfy pre režimy, ktoré ste zapli: nerušiť, nočné svetlo, zaradená [pripomienka](13-reminders.md), aktívne nahrávanie obrazovky a zostať hore, plus červené varovania, kým je zapnuté sudo bez hesla alebo [prihlásenie bez hesla](49-security.md#passwordless-login). Rozsvietia sa, keď je režim aktívny, a inak zostávajú mimo cesty. Prejdite myšou tesne vedľa nich, kde by sedeli neaktívne, a tie sa objavia stlmené, takže môžete kliknúť na jeden, aby ste ho zapli bez znalosti jeho klávesovej skratky. Kliknutie na aktívny ho znova vypne. Ešte jeden je len stavový: vzdialená relácia svieti načerveno, kým je niekto pripojený k tomuto stroju cez gliff. Samotné režimy sú popísané v [prepínače](16-toggles-idle-screensaver.md).

Kým [Omarchy Dictation](15-text-extraction-dictation.md) počúva, v paneli sa objaví mikrofón. Kliknite naň, aby ste zastavili nahrávanie a vložili text.

Ak by ste radšej, aby boli vždy viditeľné, nastavte `alwaysShow` na `true` na položke `omarchy.indicators` v [konfiguračnom súbore](#the-config-file). A ak vám záleží len na niektorých z nich, uveďte tie, ktoré chcete, v `items`: `["Dnd", "Reminder", "NightLight"]`. Môžete mať viac než jeden widget indikátorov, takže rôzne sekcie môžu zobrazovať rôzne podmnožiny.

## Preusporiadanie panela

Nemusíte otvárať konfiguračný súbor, aby ste veci presunuli. Robíte to myšou:

- **Presunúť panel.** Chyťte prázdne miesto panela okolo stredu a potiahnite ho k inému okraju obrazovky a panel sa tam presunie. Ľavý, pravý, horný alebo dolný všetky fungujú a každý widget sa prispôsobí (zvislé panely sa vrátia ku kompaktným formám len s ikonami). Kliknutie a podržanie spustí rovnaké ťahanie.
- **Zmeniť jeho pozadie.** Dvojitým kliknutím ľavým tlačidlom na to isté prázdne miesto prepínate pozadie panela z priehľadného na sklené na nepriehľadné.
- **Presunúť widget.** Potiahnite ľubovoľný widget, aby ste ho preusporiadali alebo hodili do inej sekcie. Ostatné widgety sa rozostúpia, aby urobili miesto tam, kde pristane.

Stred panela je box: čokoľvek v ňom zostáva vycentrované ako jedna skupina a widgety na oboch jeho stranách visia z jeho okrajov. Kým ťaháte widget, box sa zobrazí ako obrys, alebo čiara cez panel, keď je prázdny, a môžete pustiť doň alebo vedľa neho. Keď by pustenie pristálo v boxe, box narastie, aby widget prijal.

Widget, ktorý chcete mať poruke, ale nie vždy na očiach, môže ísť do zásuvky oblasti oznámení: potiahnite ho na oblasť oznámení a zásuvka sa otvorí, aby ho prijala. Sedí tam za ikonami aplikácií, zobrazí sa vždy, keď sa zobrazí zásuvka, a udrží svoju zásuvku otvorenú, kým je jeho panel hore. Potiahnite ho späť na panel, aby ste ho vrátili.

Ak radšej vyberáte z menu, _Appearance > Menu Bar_ má polohu a _Background_ vyberá, ako sa panel kreslí: _Opaque_, _Glassy_ (priehľadné, s tým, čo je za ním, rozmazané) alebo _Clear_.

Tie isté veci majú príkazy, čo je to, čo chcete pre nastavenie [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Ak chcete widget úplne pridať alebo odstrániť, použite príkazy pluginu. `omarchy plugin list` vypíše každý widget, ktorý shell pozná, s jeho id, a potom:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Panel úloh alebo lišta menu

Tri ďalšie widgety sú zabudované a predvolene vypnuté, pre panel, ktorý funguje ako ten na počítači, z ktorého ste prišli. Zobrazujú sa na paneli pozdĺž hornej alebo dolnej časti.

| Widget | Čo to je | Zapnúť to |
| --- | --- | --- |
| Zoznam okien | Okná pracovnej plochy podľa ikony a názvu. Kliknite na jedno, aby ste ho zamerali, alebo aby ste minimalizovali to, v ktorom ste; stredné kliknutie ho zatvorí | `omarchy plugin enable omarchy.window-list` |
| Lišta menu | Menu pre aplikáciu, v ktorej ste, a jej okná, a jedno pre systém, keď menu Omarchy nie je na paneli | `omarchy plugin enable omarchy.menu-bar` |
| Názov obrazovky | Verzia Omarchy a voľná pamäť | `omarchy plugin enable omarchy.screen-title` |

Zoznam okien a lišta menu tiež privádzajú minimalizované okná späť. Bez jedného z nich dok, ktorý je vypnutý, vyjde von, kým je okno minimalizované.

Menu Omarchy môže niesť slovo vedľa svojho loga, napríklad Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Skrytie panela

`Super + Shift + Space` prepína panel vypnutý a späť zapnutý. Panely a klávesové skratky naďalej fungujú, len získate späť pixely. Je to tiež v menu pod _Appearance > Menu Bar > Hide_.

## Konfiguračný súbor

Všetko je uložené v `~/.config/omarchy/shell.json`, pod kľúčom `bar`. Tu je skrátená verzia:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Každý widget je jedna položka v jednom z piatich polí rozloženia a jeho nastavenia sedia priamo na tej položke. Neexistuje žiadny samostatný súbor nastavení a žiadny podobjekt `config`. Hodinové `format`, `formatAlt` (na čo prepína pravé kliknutie) a `verticalFormat` všetky žijú priamo tam na `{ "id": "omarchy.clock" }`.

`center` je box v strede panela: všetko v ňom je vycentrované na obrazovke ako jedna skupina. `centerBegin` a `centerEnd` visia z oboch strán boxu, čo je spôsob, ako hodiny zostávajú presne v strede, aj keď počasie a odznak aktualizácie prichádzajú a odchádzajú. Vložte viac než jeden widget do `center` a budú vycentrované spolu; nechajte ho prázdny a `centerBegin` a `centerEnd` sa stretnú v strede panela.

Jedno pravidlo, ktoré sa oplatí osvojiť si: **keď už máte vlastný `shell.json`, počíta sa ten**. Kým si nič neprispôsobíte, shell číta predvolený súbor Omarchy. V momente, keď potiahnete widget, spustíte `omarchy bar` alebo súbor sami upravíte, vlastníte ho. Omarchy nezlučuje svoje predvoľby do vášho súboru, takže nové predvolené widgety v budúcich vydaniach Omarchy sa na vašom paneli automaticky nezobrazia. `omarchy bar defaults` vráti dodávané rozloženie, kedykoľvek chcete čistý štít.

Ten istý súbor tiež uchováva vaše časovania nečinnosti na najvyššej úrovni, mimo kľúča `bar`. Pozrite [nečinnosť](16-toggles-idle-screensaver.md#idle).
