# Horný panel

Pruh pozdĺž hornej časti obrazovky je horný panel. Ukazuje vaše pracovné plochy, hodiny a stav zvuku, siete, batérie a ostatných vecí a každá ikona na ňom otvára panel, v ktorom tieto veci meníte. Je to jediná časť pracovnej plochy, ktorá je vždy na obrazovke, takže sa oplatí vedieť, čo robia všetky tie malé glyfy.

Horný panel je súčasťou shellu Omarchy, jediného programu, ktorý kreslí aj menu, notifikácie, vyskakovacie okná hlasitosti a jasu a uzamykaciu obrazovku. Preto dokonale ladí so všetkým ostatným a preto sa panel otvára okamžite, namiesto spúšťania novej aplikácie.

## Čo je na ňom predvolene

Horný panel má tri sekcie:

- **Vľavo:** logo Omarchy (ktoré otvára menu Omarchy) a indikátory pracovných plôch.
- **V strede:** stavové [indikátory](#indicators), hodiny, Elsewhen (svetové hodiny), počasie a odznak aktualizácie Omarchy.
- **Vpravo:** systémová lišta (ikony z bežiacich aplikácií), rozloženie klávesnice, agenti, bluetooth, zvuk, sieť, displej a napájanie.

![Ľavá časť horného panela: logo Omarchy a čísla pracovných plôch](images/top-bar-left.webp)
![Stred horného panela: stavové indikátory, hodiny, svetové hodiny a počasie](images/top-bar-center.webp)

![Pravá časť horného panela: lišta, potom agenti, bluetooth, zvuk, displej, sieť a napájanie](images/top-bar-right.webp)

Niektoré z nich sa zobrazia, len keď majú čo povedať:

- Rozloženie klávesnice sa zobrazí, len ak máte nakonfigurované viac než jedno rozloženie alebo metódu vstupu.
- Odznak aktualizácie sa zobrazí, len keď čaká aktualizácia Omarchy.
- Widget kamery sa zobrazí vpravo, kým sa používa webkamera, s hodnotami gamma, kontrastu a sýtosti pre jej obraz.
- Widget Shure MV7+ sa zobrazí vpravo, kým je zapojený tento mikrofón.

## Klikanie

Takmer každý widget robí niečo po kliknutí ľavým, pravým a stredným tlačidlom a niekoľko ich reaguje aj na rolovanie. Toto je časť, ktorú ľudia prehliadajú: za pravým a stredným tlačidlom sa skrýva veľa dobrých vecí.

| Widget | Ľavé | Pravé | Stredné / rolovanie |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nový terminál | — |
| Pracovné plochy | Zamerať túto pracovnú plochu na tomto monitore | — | Rolovanie: ďalšia/predchádzajúca pracovná plocha |
| Hodiny | Vyskakovacie okno kalendára | Prepnúť formát štítku | Stredné: výber časového pásma |
| Svetové hodiny | Panel svetových hodín | Obnoviť | Stredné: obnoviť |
| Počasie | Vyskakovacie okno predpovede | Úplné počasie ako notifikácia | Stredné: obnoviť |
| Zvuk | Panel zvuku | Stlmiť | Stredné: panel · rolovanie: hlasitosť |
| Mikrofón | Stlmiť mikrofón | — | Stredné: panel zvuku · rolovanie: vstupná hlasitosť |
| Sieť | Panel siete | — | — |
| Bluetooth | Panel Bluetooth | Prepnúť rádio | — |
| Displej | Panel displeja | — | Rolovanie: jas |
| Napájanie | Panel napájania | Prepnúť percento batérie | — |
| Médiá | Prehrať/pozastaviť | Vyskakovacie okno obalu | Stredné: ďalšie · rolovanie: predchádzajúce/ďalšie |
| Agenti | Panel agentov | Spustiť vášho agenta | Stredné: obnoviť využitie |
| Lišta | Prejdením kurzora odkryjete zásuvku | Pravé na šípku pre správu | — |
| Aktualizácia Omarchy | Spustiť aktualizáciu | — | — |

Nie všetko z tejto tabuľky máte na hornom paneli hneď po vybalení. Widget médií (čo práve hrá, s posúvajúcou sa skladbou a interpretom) aj widget mikrofónu sú zabudované, ale predvolene vypnuté. Pridajte si ich, ak ich chcete, ako je popísané v časti [preusporiadanie panela](#rearranging-the-bar).

## Panely

Kliknutím na ikonu na hornom paneli otvoríte panel, čo je riadne vyskakovacie okno s posuvníkmi, zoznamami a navigáciou klávesnicou, nie len popisok. Každý má aj klávesovú skratku, takže nikdy nemusíte mieriť na 16-pixelový glyf:

| Klávesová skratka | Panel |
| --- | --- |
| `Super + Ctrl + A` | Zvuk |
| `Super + Ctrl + N` | Sieť |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Displej |
| `Super + Ctrl + P` | Napájanie |
| `Super + Ctrl + Alt + D` | Kalendár |
| `Super + Ctrl + Alt + E` | Svetové hodiny |
| `Super + Ctrl + X` | Agenti |
| `Super + Ctrl + 1-9` | Prepnúť n-tý panel v pravej sekcii |

Bluetooth, Zvuk, Displej a Napájanie sú aj v menu Omarchy v časti _Setup > Hardware_ a Wi-Fi v časti _Setup > Network_, vždy kým je ich ikona na paneli.

Panely nie sú len údaje na čítanie. Práve v nich danú vec skutočne urobíte:

- **Zvuk** má hlavný posuvník hlasitosti, výber výstupného zariadenia a mixér pre jednotlivé aplikácie, takže môžete stíšiť jednu kartu prehliadača bez toho, aby ste sa dotkli všetkého ostatného.
- **Sieť** vyhľadáva Wi-Fi, ukazuje silu signálu, pripája a umožňuje vybrať poskytovateľa DNS.
- **Bluetooth** uvádza vaše zariadenia s pripojením/odpojením a úrovňami batérie. Párovanie nového zariadenia je popísané v časti [zvuk a Bluetooth](#sound-and-bluetooth).
- **Napájanie** ukazuje nabitie, veľkosť a zdravie batérie a koľko batérie spotreboval posledný spánok. Zobrazuje graf posledných 24 hodín úrovne batérie a času na napájaní (podržte kurzor nad hodinou a uvidíte, čo spotrebovala) spolu s časom zapnutej obrazovky. Obmedzuje aj nabíjanie, aby šetrilo batériu (s jednorazovým dobitím na 100 %, keď cestujete), a prepína profily napájania (pamätá si samostatnú voľbu pre batériu a AC).
- **Displej** ukazuje jeden displej naraz s jeho jasom, veľkosťou textu, mierkou, rozlíšením a obnovovacou frekvenciou. Pri viacerých obrazovkách mapa nižšie ukazuje všetky v ich relatívnych veľkostiach: potiahnutím jedného vedľa druhého ich usporiadate, kliknutím pravým tlačidlom na jeden ho otočíte alebo prepnete celé nastavenie medzi Extend a Mirror. Viac nájdete v časti [monitory](34-monitors.md).
- **Hodiny** otvárajú mesačnú mriežku s číslami týždňov ISO a posúvaním po mesiacoch.
- **Svetové hodiny** uchovávajú riadok pre každé mesto s jeho počasím a tým, ako jeho deň prebieha. Vyhľadávanie nájde mestá rovnako ako časové pásma, takže Fort Lauderdale je Fort Lauderdale a nie New York. Ak riadok hore uvádza nesprávne mesto, kliknite naň a povedzte, kde ste. Vyberte si miesto v inom časovom pásme a systémové hodiny sa tam presunú tiež, čo sa hodí, keď cestujete. Podržte kurzor nad mestom a kliknite na tlačidlo osoby, aby ste povedali, kto tam žije: obyčajné mená alebo `@` GitHub mená, aby ste priniesli aj ich tváre.

Každý panel prijíma aj klávesnicu rovnako ako myš: šípky posúvajú, `Return` aktivuje, `Tab` preskočí na susedný panel a `Esc` zatvára.

`Super + Ctrl + 1-9` počíta panely zľava doprava v pravej sekcii, pričom preskakuje lištu, pretože nemá vlastný panel. Číslo teda zodpovedá ikone, na ktorú by ste ukázali.

### Tailscale a Dropbox

Ďalšie dva widgety sa zobrazia na hornom paneli, až keď nainštalujete zodpovedajúcu službu z _Install > Service_, a oba robia viac než len hlásia stav. Samotné služby nájdete v časti [komerčné aplikácie a služby](22-commercial-apps-services.md).

Panel **Tailscale** pripája a odpája vašu tailnet (súkromnú sieť, ktorú Tailscale vytvára z vašich zariadení), prepína medzi účtami a vyberá výstupný uzol, zariadenie, cez ktoré vaša internetová prevádzka odchádza (v tomto zozname sa zobrazia vaše vlastné zariadenia aj regióny Mullvad).

Prechádza aj vaše zariadenia. Pri vybratom zariadení `s` pošle súbory naň cez Taildrop, prenos súborov Tailscale, čo je najrýchlejší spôsob, ako presunúť súbor do telefónu alebo iného laptopu. `c` skopíruje IP zariadenia, `n` jeho názov a `d` jeho úplný názov DNS. Na každom riadku zariadenia je aj tlačidlo odoslania, ak radšej klikáte. To isté z terminálu je `omarchy tailscale send <machine> [file...]`. Viac nájdete v časti [sieťovanie](36-networking.md).

Panel **Dropbox** zabezpečuje prihlásenie, ukazuje, koľko úložiska ste použili, a uvádza nedávno synchronizované súbory.

Odstránením ktorejkoľvek služby sa jej widget z horného panela znova odstráni.

## Zvuk a Bluetooth

Dva panely pokrývajú všetko o tom, čo počujete a čo počuje vás: Zvuk na `Super + Ctrl + A` a Bluetooth na `Super + Ctrl + B`. Oba sa otvárajú aj z ich ikon na hornom paneli.

### Pripájanie Bluetooth slúchadiel, reproduktorov, myší a klávesníc

1. Prepnite zariadenie do režimu párovania. Zvyčajne je to dlhé stlačenie jeho tlačidla napájania alebo Bluetooth, kým nezačne blikať svetlo.
2. Otvorte panel Bluetooth pomocou `Super + Ctrl + B`. Hneď po otvorení začne vyhľadávať. Ak je Bluetooth vypnuté, najprv ho v paneli zapnite.
3. Nájdite zariadenie v časti _AVAILABLE_ a stlačte _Pair_.

To je všetko. Zariadenie sa presunie do _CONNECTED_ a odvtedy sa samo znova pripojí, keď je zapnuté v blízkosti. Kým je preč, zostáva v paneli v časti _PAIRED_, kde ho môžete ručne _Connect_, _Disconnect_ alebo _Forget_, aby ste začali odznova.

Ak zvuk po pripojení slúchadiel stále vychádza z laptopu, vyberte ich ako výstup v paneli Zvuk.

### Výber, odkiaľ zvuk vychádza a kam ide

Panel Zvuk má tri časti:

- _OUTPUT_ má hlasitosť a každé miesto, kam môže zvuk ísť: reproduktory laptopu, slúchadlá, monitor cez HDMI, Bluetooth reproduktor. Kliknutím na jedno pošlete všetko tam, vrátane toho, čo už hrá. AirPods s potlačením hluku tu ukazujú aj svoju batériu a tri režimy počúvania: _Noiseless_ blokuje svet vonku, _Adaptive_ sa mu prispôsobuje a _Transparent_ ho pustí dnu.
- _INPUT_ robí to isté pre mikrofóny.
- _SOURCES_ uvádza každú aplikáciu, ktorá práve vydáva zvuk, s vlastnou hlasitosťou, takže môžete stíšiť jednu kartu prehliadača alebo hru bez toho, aby ste sa dotkli ostatných. Zobrazí sa, len kým niečo hrá.

Na klávesnici klávesy hlasitosti a stlmenia robia to, čo by ste čakali, a `Alt` so zvýšením alebo znížením hlasitosti posúva v jemnejších krokoch. `Shift + Mute` preskočí na ďalší výstup, čo je rýchly spôsob prepínania medzi reproduktormi a slúchadlami. Kláves stlmenia mikrofónu stlmí mikrofón.

### Z terminálu

| Príkaz | Čo robí |
| --- | --- |
| `omarchy bluetooth status` | Či je Bluetooth zapnuté a čo je pripojené |
| `omarchy bluetooth on`, `off`, `toggle` | Rádio Bluetooth, zapamätané pri reštartoch |
| `omarchy bluetooth scan` | Vyhľadať zariadenia v blízkosti |
| `omarchy bluetooth pair "AirPods Pro"` | Spárovať, dôverovať a pripojiť zariadenie podľa názvu alebo adresy |
| `omarchy bluetooth connect`, `disconnect`, `forget` | To isté ako tlačidlá panela |
| `omarchy audio output switch` | Preskočiť na ďalší výstup |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hlasitosť alebo `+1` a `-1` pre jemné kroky |
| `omarchy audio input mute` | Stlmiť alebo zrušiť stlmenie mikrofónu |

Ak zvuk alebo Bluetooth prestanú úplne fungovať, pozrite si [riešenie problémov](50-troubleshooting.md).

## Indikátory

Malý zhluk v strede je widget indikátorov. Sú to stavové glyfy pre režimy, ktoré ste zapli: nerušiť, nočné svetlo, [pripomienka](13-reminders.md) vo fronte, aktívne nahrávanie obrazovky a zostať hore, plus varovania, vo väčšine tém červené, kým je zapnuté sudo bez hesla alebo [prihlásenie bez hesla](49-security.md#passwordless-login). Rozsvietia sa, keď je režim aktívny, a inak zostávajú mimo cesty. Podržte kurzor tesne vedľa nich, kde by sedeli neaktívne, a tie sa zobrazia stlmené, takže môžete kliknúť na jeden a zapnúť ho bez toho, aby ste poznali jeho klávesovú skratku. Kliknutím na aktívny ho znova vypnete. Ešte jeden je len stavový: vzdialená relácia svieti načerveno, kým je niekto pripojený k tomuto zariadeniu cez gliff. Samotné režimy sú popísané v časti [prepínače](16-toggles-idle-screensaver.md).

Kým [Omarchy Dictation](15-text-extraction-dictation.md) počúva, v paneli sa zobrazí mikrofón. Kliknutím naň zastavíte nahrávanie a prilepíte text.

Ak chcete, aby boli vždy viditeľné, nastavte `alwaysShow` na `true` v položke `omarchy.indicators` v [konfiguračnom súbore](#the-config-file). A ak vám záleží len na niektorých z nich, uveďte tie, ktoré chcete, v `items`: `["Dnd", "Reminder", "NightLight"]`. Môžete mať viac než jeden widget indikátorov, takže rôzne sekcie môžu zobrazovať rôzne podmnožiny.

## Preusporiadanie panela

Nemusíte otvárať konfiguračný súbor, aby ste veci presúvali. Robíte to myšou:

- **Presunutie panela.** Chyťte prázdne miesto panela okolo stredu a potiahnite ho k inému okraju obrazovky a panel sa tam presunie. Vľavo, vpravo, hore alebo dole funguje všetko a každý widget sa prispôsobí (vertikálne panely prejdú na kompaktné formy len s ikonami). Kliknutie a podržanie spustí rovnaké potiahnutie.
- **Zmena jeho pozadia.** Dvojitým kliknutím ľavým tlačidlom na to isté prázdne miesto prepínate pozadie panela z priehľadného na sklenené a nepriehľadné.
- **Presunutie widgetu.** Potiahnite ktorýkoľvek widget, aby ste zmenili jeho poradie alebo ho hodili do inej sekcie. Ostatné widgety sa posunú od seba, aby urobili miesto tam, kde pristane.

Stred panela je box: čokoľvek je v ňom, zostáva vycentrované ako jedna skupina a widgety po oboch stranách visia z jeho okrajov. Kým ťaháte widget, box sa zobrazí ako obrys alebo ako čiara cez panel, keď je prázdny, a môžete ho pustiť doň alebo vedľa neho. Keď by pustením pristál v boxe, box sa zväčší, aby widget prijal.

Widget, ktorý chcete mať poruke, ale nie vždy na očiach, môže ísť do zásuvky lišty: potiahnite ho na lištu a zásuvka sa otvorí, aby ho prijala. Sedí tam za ikonami aplikácií, zobrazí sa vždy, keď sa zobrazí zásuvka, a kým je jeho panel hore, necháva svoju zásuvku otvorenú. Potiahnite ho späť na panel, aby ste ho vrátili.

Ak si radšej vyberáte z menu, _Appearance > Menu Bar_ má polohu a _Background_ vyberá, ako sa panel kreslí: _Opaque_, _Glassy_ (priehľadný, s rozmazaným pozadím) alebo _Clear_.

To isté má príkazy, čo je to, čo chcete pre nastavenie [dotfiles](44-dotfiles.md):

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

### Panel úloh alebo panel menu

Ďalšie tri widgety sú zabudované a predvolene vypnuté, pre panel, ktorý funguje ako ten na počítači, z ktorého ste prišli. Zobrazujú sa na paneli hore alebo dole.

| Widget | Čo to je | Zapnutie |
| --- | --- | --- |
| Zoznam okien | Okná pracovnej plochy podľa ikony a názvu. Kliknutím na jedno ho zameriate alebo minimalizujete to, v ktorom ste; kliknutie stredným tlačidlom ho zatvorí | `omarchy plugin enable omarchy.window-list` |
| Panel menu | Menu pre aplikáciu, v ktorej ste, a jej okná, a jedno pre systém, keď menu Omarchy nie je na paneli | `omarchy plugin enable omarchy.menu-bar` |
| Názov obrazovky | Verzia Omarchy a voľná pamäť | `omarchy plugin enable omarchy.screen-title` |

Zoznam okien a panel menu tiež prinášajú minimalizované okná späť. Bez ktoréhokoľvek z nich sa vypnutý dock objaví, kým je okno minimalizované.

Menu Omarchy môže mať vedľa svojho loga slovo, napríklad Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Skrytie panela

`Super + Shift + Space` vypne panel a znova ho zapne. Panely a klávesové skratky fungujú ďalej, len získate späť pixely. Je to aj v menu v časti _Appearance > Menu Bar > Hide_.

## Konfiguračný súbor

Všetko je uložené v `~/.config/omarchy/shell.json` pod kľúčom `bar`. Tu je skrátená verzia:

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

Každý widget je jedna položka v jednom z piatich polí rozloženia a jeho nastavenia sedia priamo v tejto položke. Neexistuje samostatný súbor nastavení ani podobjekt `config`. `format`, `formatAlt` (to, na čo prepína kliknutie pravým tlačidlom) a `verticalFormat` hodín žijú priamo tam v `{ "id": "omarchy.clock" }`.

`center` je box v strede panela: všetko v ňom je vycentrované na obrazovke ako jedna skupina. `centerBegin` a `centerEnd` visia z oboch strán boxu, vďaka čomu hodiny zostávajú presne v strede, aj keď počasie a odznak aktualizácie prichádzajú a odchádzajú. Dajte do `center` viac než jeden widget a budú vycentrované spolu; nechajte ho prázdny a `centerBegin` a `centerEnd` sa stretnú v strede panela.

Jedno pravidlo, ktoré si treba osvojiť: **keď máte vlastný `shell.json`, počíta sa ten**. Kým si nič neprispôsobíte, shell číta predvolený súbor Omarchy. V okamihu, keď potiahnete widget, spustíte `omarchy bar` alebo súbor upravíte sami, vlastníte ho. Omarchy nezlučuje svoje predvolené hodnoty do vášho súboru, takže nové predvolené widgety v budúcich vydaniach Omarchy sa na vašom paneli automaticky nezobrazia. `omarchy bar defaults` vráti dodávané rozloženie, kedykoľvek chcete čistý začiatok.

Ten istý súbor uchováva aj vaše načasovania nečinnosti na najvyššej úrovni, mimo kľúča `bar`. Pozrite si [nečinnosť](16-toggles-idle-screensaver.md#idle).
