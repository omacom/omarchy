# Horný panel

Prúžok pozdĺž hornej časti obrazovky je horný panel. Zobrazuje vaše pracovné plochy, hodiny a stav zvuku, siete, batérie a všetkého ostatného a každá ikona na ňom otvára panel, kde tieto veci meníte. Je to jediná časť pracovnej plochy, ktorá je vždy na obrazovke, takže sa oplatí vedieť, čo všetky tie malé glyfy robia.

Horný panel je súčasťou shellu Omarchy, jediného programu, ktorý kreslí aj ponuku, oznámenia, vyskakovacie okná hlasitosti a jasu a uzamykaciu obrazovku. Preto perfektne ladí so všetkým ostatným a preto sa panel otvára okamžite, namiesto toho, aby spúšťal novú aplikáciu.

## Čo je na ňom predvolene

Horný panel má tri časti:

- **Vľavo:** logo Omarchy (ktoré otvára ponuku Omarchy) a indikátory pracovných plôch.
- **V strede:** stavové [indikátory](#indicators), hodiny, Elsewhen (svetový čas), počasie a odznak aktualizácie Omarchy.
- **Vpravo:** systémová lišta (ikony spustených aplikácií), rozloženie klávesnice, agenti, bluetooth, zvuk, sieť, displej a napájanie. Keď [počítač zdieľa](49-security.md#sharing-a-computer) viac ľudí, na konci je ikona na prepínanie medzi nimi.

![Ľavá časť horného panela: logo Omarchy a čísla pracovných plôch](images/top-bar-left.webp)
![Stred horného panela: stavové indikátory, hodiny, svetový čas a počasie](images/top-bar-center.webp)

![Pravá časť horného panela: lišta, potom agenti, bluetooth, zvuk, displej, sieť a napájanie](images/top-bar-right.webp)

Niekoľko z nich sa zobrazuje, len keď majú čo povedať:

- Rozloženie klávesnice sa zobrazuje, len ak ste nakonfigurovali viac než jedno rozloženie alebo metódu vstupu.
- Odznak aktualizácie sa zobrazuje, len keď čaká aktualizácia Omarchy.
- Napravo sa zobrazuje widget kamery, kým sa používa vaša webkamera, s hodnotami gamma, kontrastu a sýtosti pre jej obraz.
- Napravo sa zobrazuje widget Shure MV7+, kým je zapojený tento mikrofón.

## Klikanie

Takmer každý widget niečo robí pri kliknutí ľavým, pravým a stredným tlačidlom a niekoľko z nich reaguje na posúvanie. Toto je časť, ktorú ľudia prehliadajú: za pravým a stredným tlačidlom sa skrýva veľa dobrých vecí.

| Widget | Ľavé | Pravé | Stredné / posúvanie |
| --- | --- | --- | --- |
| Ponuka | Ponuka Omarchy | Nový terminál | — |
| Pracovné plochy | Zamerať danú pracovnú plochu na tomto monitore | — | Posúvanie: ďalšia/predchádzajúca pracovná plocha |
| Hodiny | Vyskakovací kalendár | Prechádzať formáty popisku | Stredné: výber časového pásma |
| Svetový čas | Panel svetového času | Obnoviť | Stredné: obnoviť |
| Počasie | Vyskakovacia predpoveď | Úplné počasie ako oznámenie | Stredné: obnoviť |
| Zvuk | Panel zvuku | Stlmiť | Stredné: panel · posúvanie: hlasitosť |
| Mikrofón | Stlmiť mikrofón | — | Stredné: panel zvuku · posúvanie: vstupná hlasitosť |
| Sieť | Panel siete | — | — |
| Bluetooth | Panel Bluetooth | Prepnúť rádio | — |
| Displej | Panel displeja | — | Posúvanie: jas |
| Napájanie | Panel napájania | Prepnúť percento batérie | — |
| Médiá | Prehrať/pozastaviť | Vyskakovací obal albumu | Stredné: ďalšie · posúvanie: predchádzajúce/ďalšie |
| Agenti | Panel agentov | Spustiť vášho agenta | Stredné: obnoviť využitie |
| Lišta | Prejdením myšou odhaliť zásuvku | Pravým tlačidlom na šípku spravovať | — |
| Aktualizácia Omarchy | Spustiť aktualizáciu | — | — |

Nie všetko v tejto tabuľke je na vašom hornom paneli hneď od začiatku. Widget médií (čo sa práve hrá, s posúvajúcou sa skladbou a interpretom) a widget mikrofónu sú oba vstavané, ale predvolene vypnuté. Pridajte si ich, ak ich chcete, ako je opísané v časti [preusporiadanie panela](#rearranging-the-bar).

## Panely

Kliknutím na ikonu na hornom paneli sa otvára panel, čo je poriadne vyskakovacie okno s posuvníkmi, zoznamami a klávesovou navigáciou, a nie popisok. Každý má aj klávesovú skratku, takže nikdy nemusíte mieriť na 16-pixelový glyf:

| Klávesová skratka | Panel |
| --- | --- |
| `Super + Ctrl + A` | Zvuk |
| `Super + Ctrl + N` | Sieť |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Displej |
| `Super + Ctrl + P` | Napájanie |
| `Super + Ctrl + Alt + D` | Kalendár |
| `Super + Ctrl + Alt + E` | Svetový čas |
| `Super + Ctrl + X` | Agenti |
| `Super + Ctrl + 1-9` | Prepnúť n-tý panel v pravej časti |

Bluetooth, Zvuk, Displej a Napájanie sú aj v ponuke Omarchy pod _Nastavenie > Hardvér_ a Wi-Fi pod _Nastavenie > Sieť_, každý dovtedy, kým je jeho ikona na paneli.

Panely nie sú len údaje na čítanie. Sú miestom, kde vec skutočne urobíte:

- **Zvuk** má hlavný posuvník hlasitosti, výber výstupného zariadenia a mixér pre jednotlivé aplikácie, takže môžete stíšiť práve tú jednu kartu prehliadača bez toho, aby ste sa dotkli všetkého ostatného.
- **Sieť** vyhľadáva Wi-Fi, zobrazuje silu signálu, pripája a umožňuje vám vybrať poskytovateľa DNS.
- **Bluetooth** uvádza vaše zariadenia s pripojením/odpojením a úrovňami batérie. Spárovanie nového zariadenia je popísané v časti [zvuk a Bluetooth](#sound-and-bluetooth).
- **Napájanie** zobrazuje nabitie, veľkosť a zdravie vašej batérie a koľko batérie spotreboval posledný spánok. Graficky znázorňuje posledných 24 hodín úrovne batérie a času na napájaní (prejdením nad hodinou uvidíte, čo spotrebovala) spolu s časom zapnutej obrazovky. Takisto obmedzuje nabíjanie, aby šetrilo batériu (s jednorazovým dobitím na 100 % na cesty), a prepína profily napájania (pamätá si samostatnú voľbu pre batériu a AC).
- **Displej** zobrazuje jeden displej naraz s jeho jasom, veľkosťou textu, mierkou, rozlíšením a obnovovacou frekvenciou. Pri viac než jednej obrazovke mapa nižšie zobrazuje všetky v ich relatívnych veľkostiach: potiahnutím jednej vedľa druhej ich usporiadate, kliknutím pravým tlačidlom jednu otočíte alebo prepnete celé nastavenie medzi Rozšíriť a Zrkadliť. Viac nájdete v časti [monitory](34-monitors.md).
- **Hodiny** otvárajú mesačnú mriežku s číslami týždňov podľa ISO a krokovaním po mesiacoch.
- **Svetový čas** má riadok pre každé mesto s jeho počasím a ako prebieha jeho deň. Vyhľadávanie nájde aj mestečká, nielen časové pásma, takže Fort Lauderdale je Fort Lauderdale, a nie New York. Ak riadok navrchu uvádza nesprávne mesto, kliknite naň a povedzte, kde ste. Vyberte si niekde v inom časovom pásme a systémové hodiny sa tam presunú tiež, čo sa hodí na cestách. Prejdite nad mesto a kliknite na tlačidlo osoby, aby ste povedali, kto tam žije: obyčajné mená alebo handle na GitHube so znakom `@`, aby ste so sebou priniesli aj ich tváre.

Každý panel prijíma aj klávesnicu, nielen myš: šípky presúvajú, `Return` aktivuje, `Tab` prejde na susedný panel a `Esc` zatvára.

`Super + Ctrl + 1-9` počíta panely zľava doprava v pravej časti, pričom preskakuje lištu, keďže nemá vlastný panel. Číslo teda zodpovedá ikone, na ktorú by ste ukázali.

### Tailscale a Dropbox

Ďalšie dva widgety sa na hornom paneli objavia, až keď nainštalujete zodpovedajúcu službu z _Inštalovať > Služba_, a oba robia viac než len hlásia stav. Samotné služby nájdete v časti [komerčné aplikácie a služby](22-commercial-apps-services.md).

Panel **Tailscale** pripája a odpája vašu sieť tailnet (súkromnú sieť, ktorú Tailscale vytvára z vašich zariadení), prepína medzi účtami a vyberá výstupný uzol, zariadenie, cez ktoré vaša internetová prevádzka odchádza (v tomto zozname sa zobrazujú vaše vlastné zariadenia aj regióny Mullvad).

Prechádza aj vaše zariadenia. Keď je jedno vybrané, `s` mu odosiela súbory cez Taildrop, prenos súborov v Tailscale, čo je najrýchlejší spôsob, ako presunúť súbor do telefónu alebo iného notebooku. `c` kopíruje IP adresu zariadenia, `n` jeho názov a `d` jeho úplný názov DNS. Na každom riadku zariadenia je aj tlačidlo odoslania, ak radšej klikáte. To isté z terminálu je `omarchy tailscale send <machine> [file...]`. Viac nájdete v časti [sieťovanie](36-networking.md).

Panel **Dropbox** spravuje prihlásenie, zobrazuje, koľko úložiska ste využili, a uvádza nedávno synchronizované súbory.

Odstránením ktorejkoľvek služby sa jej widget vráti z horného panela preč.

## Zvuk a Bluetooth

Dva panely pokrývajú všetko o tom, čo počujete a čo počuje vás: Zvuk na `Super + Ctrl + A` a Bluetooth na `Super + Ctrl + B`. Oba sa otvárajú aj z ich ikon na hornom paneli.

### Pripájanie slúchadiel, reproduktorov, myší a klávesníc Bluetooth

1. Prepnite zariadenie do režimu párovania. Zvyčajne je to dlhé stlačenie jeho tlačidla napájania alebo Bluetooth, až kým nezabliká kontrolka.
2. Otvorte panel Bluetooth pomocou `Super + Ctrl + B`. Hneď po otvorení vyhľadáva. Ak je Bluetooth vypnuté, najprv ho v paneli zapnite.
3. Nájdite zariadenie pod _DOSTUPNÉ_ a stlačte _Spárovať_.

To je všetko. Zariadenie sa presunie do _PRIPOJENÉ_ a odvtedy sa samo znova pripojí, keď je zapnuté v blízkosti. Kým je preč, zostáva v paneli pod _SPÁROVANÉ_, kde ho môžete ručne _Pripojiť_, _Odpojiť_ alebo _Zabudnúť_, aby ste začali odznova.

Ak zvuk po pripojení slúchadiel naďalej vychádza z notebooku, vyberte ich ako výstup v paneli Zvuk.

### Výber, odkiaľ zvuk vychádza a kam smeruje

Panel Zvuk má tri časti:

- _VÝSTUP_ má hlasitosť a každé miesto, kam môže zvuk ísť: reproduktory notebooku, slúchadlá, monitor cez HDMI, reproduktor Bluetooth. Kliknutím na jedno tam pošlete všetko vrátane toho, čo sa už hrá. AirPods s potlačením hluku tu zobrazujú aj svoju batériu a tri režimy počúvania: _Bezhlukový_ blokuje okolitý svet, _Adaptívny_ sa mu prispôsobuje a _Transparentný_ ho prepúšťa dnu.
- _VSTUP_ robí to isté pre mikrofóny.
- _ZDROJE_ uvádza každú aplikáciu, ktorá práve vydáva zvuk, s vlastnou hlasitosťou, takže môžete stíšiť jednu kartu prehliadača alebo hru bez toho, aby ste sa dotkli zvyšku. Zobrazuje sa len vtedy, kým sa niečo hrá.

Na klávesnici robia klávesy hlasitosti a stlmenia to, čo by ste očakávali, a `Alt` so zvýšením alebo znížením hlasitosti sa pohybuje v jemnejších krokoch. `Shift + Mute` preskočí na ďalší výstup, čo je rýchly spôsob prepínania medzi reproduktormi a slúchadlami. Kláves stlmenia mikrofónu stlmí mikrofón.

### Z terminálu

| Príkaz | Čo robí |
| --- | --- |
| `omarchy bluetooth status` | Či je Bluetooth zapnuté a čo je pripojené |
| `omarchy bluetooth on`, `off`, `toggle` | Rádio Bluetooth, zapamätané aj po reštartoch |
| `omarchy bluetooth scan` | Vyhľadať zariadenia v okolí |
| `omarchy bluetooth pair "AirPods Pro"` | Spárovať, dôverovať a pripojiť zariadenie podľa názvu alebo adresy |
| `omarchy bluetooth connect`, `disconnect`, `forget` | To isté ako tlačidlá panela |
| `omarchy audio output switch` | Preskočiť na ďalší výstup |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hlasitosť, alebo `+1` a `-1` pre jemné kroky |
| `omarchy audio input mute` | Stlmiť alebo zrušiť stlmenie mikrofónu |

Ak zvuk alebo Bluetooth prestane úplne fungovať, pozrite si [riešenie problémov](50-troubleshooting.md).

## Indikátory

Malý zhluk v strede je widget indikátorov. Sú to stavové glyfy pre režimy, ktoré ste zapli: nerušiť, nočné svetlo, zaradenú [pripomienku](13-reminders.md), aktívne nahrávanie obrazovky a zostať hore, plus varovania, vo väčšine tém červenou, kým je zapnuté sudo bez hesla alebo [prihlásenie bez hesla](49-security.md#passwordless-login). Rozsvietia sa, keď je režim aktívny, a inak zostávajú mimo cesty. Prejdite tesne vedľa nich, kde by sedeli neaktívne, a tie sa vyblednuto zobrazia, takže môžete kliknúť na jeden a zapnúť ho bez toho, aby ste poznali jeho klávesovú skratku. Kliknutím na aktívny ho znova vypnete. Ešte jeden je len stavový: vzdialená relácia svieti načerveno, kým je niekto pripojený k tomuto zariadeniu cez gliff. Samotné režimy sú popísané v časti [prepínače](16-toggles-idle-screensaver.md).

Kým [Omarchy Dictation](15-text-extraction-dictation.md) počúva, v paneli sa zobrazí mikrofón. Kliknutím naň zastavíte nahrávanie a prilepíte text.

Ak by ste radšej mali, aby boli vždy viditeľné, nastavte `alwaysShow` na `true` na položke `omarchy.indicators` v [konfiguračnom súbore](#the-config-file). A ak vám záleží len na niektorých z nich, uveďte tie, ktoré chcete, v `items`: `["Dnd", "Reminder", "NightLight"]`. Môžete mať viac než jeden widget indikátorov, takže rôzne časti môžu zobrazovať rôzne podmnožiny.

## Preusporiadanie panela

Nemusíte otvárať konfiguračný súbor, aby ste veci presúvali. Robíte to myšou:

- **Presunutie panela.** Chyťte prázdne miesto panela okolo stredu a potiahnite ho k inému okraju obrazovky a panel sa tam presunie. Vľavo, vpravo, hore alebo dole funguje všetko a každý widget sa prispôsobí (zvislé panely sa vrátia ku kompaktným formám len s ikonami). Kliknutie a podržanie spustí rovnaké ťahanie.
- **Zmena jeho pozadia.** Dvojitým kliknutím ľavým tlačidlom na to isté prázdne miesto prepínate pozadie panela z priehľadného na sklené a na nepriehľadné.
- **Presunutie widgetu.** Potiahnite ľubovoľný widget, aby ste zmenili jeho poradie alebo ho hodili do inej časti. Ostatné widgety sa rozostúpia, aby uvoľnili miesto tam, kde pristane.

Stred panela je box: čokoľvek v ňom zostáva vycentrované ako jedna skupina a widgety po jeho stranách visia z jeho okrajov. Kým ťaháte widget, box sa zobrazuje ako obrys, alebo ako čiara cez panel, keď je prázdny, a môžete ho pustiť doň alebo vedľa neho. Keď by pustenie pristálo v boxe, box narastie, aby widget prijal.

Widget, ktorý chcete mať poruke, ale nie vždy na očiach, môže ísť do zásuvky lišty: potiahnite ho na lištu a zásuvka sa otvorí, aby ho prijala. Sedí tam za ikonami aplikácií, zobrazuje sa vždy, keď sa zobrazí zásuvka, a kým je jeho panel hore, drží svoju zásuvku otvorenú. Potiahnite ho späť na panel, aby ste ho vrátili.

Ak si radšej vyberáte z ponuky, _Vzhľad > Panel ponuky_ má polohu a _Pozadie_ vyberá, ako sa panel kreslí: _Nepriehľadné_, _Sklené_ (priehľadné, s rozmazaným pozadím za ním) alebo _Priehľadné_.

Tie isté veci majú príkazy, čo je to, čo chcete pre nastavenie [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Ak chcete widget úplne pridať alebo odstrániť, použite príkazy pluginov. `omarchy plugin list` vypíše každý widget, ktorý shell pozná, s jeho id, a potom:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Panel úloh alebo panel ponuky

Ďalšie tri widgety sú vstavané a predvolene vypnuté, pre panel, ktorý funguje ako ten na počítači, z ktorého ste prišli. Zobrazujú sa na paneli pozdĺž hornej alebo dolnej časti.

| Widget | Čo to je | Zapnutie |
| --- | --- | --- |
| Zoznam okien | Okná pracovnej plochy podľa ikony a názvu. Kliknutím na jedno ho zameriate alebo minimalizujete to, v ktorom ste; stredným kliknutím ho zatvoríte | `omarchy plugin enable omarchy.window-list` |
| Panel ponuky | Ponuky pre aplikáciu, v ktorej ste, a jej okná a jedna pre systém, keď ponuka Omarchy nie je na paneli | `omarchy plugin enable omarchy.menu-bar` |
| Názov obrazovky | Verzia Omarchy a voľná pamäť | `omarchy plugin enable omarchy.screen-title` |

Zoznam okien a panel ponuky tiež vracajú minimalizované okná späť. Bez jedného z nich sa vypnutý dock objaví, kým je okno minimalizované.

Ponuka Omarchy môže mať vedľa svojho loga slovo, napríklad Start:

```bash
omarchy bar set omarchy.menu label Start
```

Ponuka sa otvára v strede obrazovky. Ak chcete, aby sa otvárala pri svojom tlačidle, ako to robí ponuka štart:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Skrytie panela

`Super + Shift + Space` panel vypína a znova zapína. Panely a klávesové skratky fungujú ďalej, len získate späť pixely. Je to aj v ponuke pod _Vzhľad > Panel ponuky > Skryť_.

## Konfiguračný súbor

Všetko je uložené v `~/.config/omarchy/shell.json` pod kľúčom `bar`. Tu je orezaná verzia:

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

Každý widget je jedna položka v jednom z piatich polí rozloženia a jeho nastavenia sedia priamo na tej položke. Neexistuje samostatný súbor nastavení ani podobjekt `config`. Hodnoty `format`, `formatAlt` (na čo prepína kliknutie pravým tlačidlom) a `verticalFormat` hodín žijú priamo tam na `{ "id": "omarchy.clock" }`.

`center` je box v strede panela: všetko v ňom je vycentrované na obrazovke ako jedna skupina. `centerBegin` a `centerEnd` visia z oboch strán boxu, vďaka čomu hodiny zostávajú presne v strede, aj keď počasie a odznak aktualizácie prichádzajú a odchádzajú. Vložte do `center` viac než jeden widget a budú vycentrované spolu; nechajte ho prázdny a `centerBegin` a `centerEnd` sa stretnú v strede panela.

Jedno pravidlo, ktoré sa oplatí si osvojiť: **keď máte vlastný `shell.json`, počíta sa ten**. Kým si nič neprispôsobíte, shell číta predvolený súbor Omarchy. V momente, keď potiahnete widget, spustíte `omarchy bar` alebo sami upravíte súbor, vlastníte ho. Omarchy nezlučuje svoje predvolené hodnoty do vášho súboru, takže nové predvolené widgety v budúcich vydaniach Omarchy sa na vašom paneli automaticky neobjavia. `omarchy bar defaults` vráti dodávané rozloženie, kedykoľvek chcete čistý štít.

Ten istý súbor obsahuje aj vaše časovania nečinnosti na najvyššej úrovni, mimo kľúča `bar`. Pozrite si [nečinnosť](16-toggles-idle-screensaver.md#idle).
