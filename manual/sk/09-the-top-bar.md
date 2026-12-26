# Horný panel

Pruh na vrchu obrazovky je horný panel. Ukazuje vaše pracovné priestory, hodiny a stav zvuku, siete, batérie a ostatného a každá ikona na ňom otvorí panel, kde tieto veci zmeníte. Je to jediný kúsok pracovnej plochy, ktorý je vždy na obrazovke, takže stojí za to vedieť, čo robia všetky tie malé glyfy.

Horný panel je súčasťou shellu Omarchy, jediného programu, ktorý kreslí aj menu, notifikácie, vyskakovacie okná hlasitosti a jasu a uzamykaciu obrazovku. Preto dokonale ladí so všetkým ostatným a preto sa panel otvorí okamžite namiesto spúšťania novej aplikácie.

## Čo je na ňom predvolene

Horný panel má tri sekcie:

- **Vľavo:** logo Omarchy (ktoré otvorí menu Omarchy) a indikátory pracovných priestorov.
- **V strede:** stavové [indikátory](#indicators), hodiny, Elsewhen (svetové hodiny), počasie a odznak aktualizácie Omarchy.
- **Vpravo:** systémová lišta (ikony z bežiacich aplikácií), rozloženie klávesnice, agenti, bluetooth, zvuk, sieť, displej a napájanie.

![Ľavá časť horného panela: logo Omarchy a čísla pracovných priestorov](images/top-bar-left.webp)
![Stred horného panela: stavové indikátory, hodiny, svetové hodiny a počasie](images/top-bar-center.webp)

![Pravá časť horného panela: lišta, potom agenti, bluetooth, zvuk, displej, sieť a napájanie](images/top-bar-right.webp)

Niektoré z nich sa zobrazia, len keď majú čo povedať:

- Rozloženie klávesnice sa zobrazí, len ak ste nakonfigurovali viac než jedno rozloženie alebo metódu vstupu.
- Odznak aktualizácie sa zobrazí, len keď čaká aktualizácia Omarchy.
- Widget kamery sa zobrazí na pravej strane, kým sa používa vaša webkamera, s gamou, kontrastom a sýtosťou jej obrazu.
- Widget Shure MV7+ sa zobrazí na pravej strane, kým je daný mikrofón zapojený.

## Klikanie

Takmer každý widget robí niečo po kliknutí ľavým, pravým a stredným tlačidlom a niekoľko ich reaguje na rolovanie. Toto je časť, ktorú ľudia prehliadajú: za pravým a stredným tlačidlom sa skrýva veľa dobrých vecí.

| Widget | Ľavé | Pravé | Stredné / rolovanie |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nový terminál | — |
| Pracovné priestory | Prepnúť na daný pracovný priestor na tomto monitore | — | Rolovanie: ďalší/predchádzajúci pracovný priestor |
| Hodiny | Vyskakovacie okno kalendára | Prepnúť formát popisku | Stredné: výber časového pásma |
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
| Lišta | Prejsť myšou na odkrytie zásuvky | Pravé kliknutie na šípku na správu | — |
| Aktualizácia Omarchy | Spustiť aktualizáciu | — | — |

Nie všetko v tejto tabuľke je na vašom hornom paneli hneď od začiatku. Widget médií (čo práve hrá, s rolujúcou skladbou a interpretom) a widget mikrofónu sú oba zabudované, ale predvolene vypnuté. Pridajte si ich, ak ich chcete, ako je popísané v časti [preusporiadanie panela](#rearranging-the-bar).

## Panely

Kliknutie na ikonu na hornom paneli otvorí panel, čo je poriadne vyskakovacie okno s posuvníkmi, zoznamami a navigáciou klávesnicou namiesto tooltipu. Každý má aj klávesovú skratku, takže nikdy nemusíte mieriť na 16-pixelový glyf:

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

Bluetooth, Zvuk, Displej a Napájanie sú aj v menu Omarchy pod _Setup > Hardware_ a Wi-Fi pod _Setup > Network_, každé dovtedy, kým je jeho ikona na paneli.

Panely nie sú len údaje na čítanie. Tam vec skutočne urobíte:

- **Zvuk** má hlavný posuvník hlasitosti, výber výstupného zariadenia a mixér pre jednotlivé aplikácie, takže môžete stíšiť tú jednu kartu prehliadača bez toho, aby ste sa dotkli všetkého ostatného.
- **Sieť** vyhľadáva Wi-Fi, ukazuje silu signálu, pripája a umožňuje vám vybrať poskytovateľa DNS.
- **Bluetooth** uvádza vaše zariadenia s pripojením/odpojením a úrovňami batérie. Párovanie nového zariadenia je popísané v časti [zvuk a Bluetooth](#sound-and-bluetooth).
- **Napájanie** ukazuje nabitie, veľkosť a zdravie vašej batérie a koľko batérie spotreboval posledný spánok. Graficky znázorňuje posledných 24 hodín úrovne batérie a času na napájaní (prejdite myšou nad hodinu, aby ste videli, koľko spotrebovala) spolu s časom zapnutej obrazovky. Takisto obmedzuje nabíjanie, aby šetrilo batériu (s jednorazovým dobitím na 100 % na prípad, keď cestujete), a prepína profily napájania (pamätá si samostatnú voľbu pre batériu a AC).
- **Displej** ukazuje jeden displej naraz, s jeho jasom, veľkosťou textu, mierkou, rozlíšením a obnovovacou frekvenciou. Pri viac než jednej obrazovke mapa nižšie ukazuje všetky v ich relatívnych veľkostiach: potiahnite jednu vedľa druhej, aby ste ich usporiadali, kliknite pravým tlačidlom na jednu, aby ste ju otočili, alebo prepnite celú zostavu medzi režimami Extend a Mirror. Viac nájdete v časti [monitory](34-monitors.md).
- **Hodiny** otvoria mriežku mesiaca s číslami týždňov ISO a krokovaním po mesiacoch.
- **Svetové hodiny** udržujú riadok pre každé mesto, s jeho počasím a ako prebieha jeho deň. Vyhľadávanie nájde mestá rovnako ako časové pásma, takže Fort Lauderdale je Fort Lauderdale a nie New York. Ak riadok hore uvádza nesprávne mesto, kliknite naň a povedzte, kde ste. Vyberte si niekde v inom časovom pásme a systémové hodiny sa tam presunú tiež, čo je užitočné, keď cestujete. Prejdite myšou nad mesto a kliknite na tlačidlo osoby, aby ste povedali, kto tam žije: obyčajné mená, alebo `@` mená používateľov GitHubu, aby ste priniesli aj ich tváre.

Každý panel prijíma klávesnicu rovnako ako myš: šípky presúvajú, `Return` aktivuje, `Tab` prejde na susedný panel a `Esc` zatvorí.

`Super + Ctrl + 1-9` počíta panely zľava doprava v pravej sekcii, pričom preskakuje lištu, keďže tá nemá vlastný panel. Číslo tak zodpovedá ikone, na ktorú by ste ukázali.

### Tailscale a Dropbox

Ďalšie dva widgety sa zobrazia na hornom paneli, až keď nainštalujete zodpovedajúcu službu z _Install > Service_, a oba robia viac než len hlásia stav. Samotné služby nájdete v časti [komerčné aplikácie a služby](22-commercial-apps-services.md).

Panel **Tailscale** pripája a odpája vašu tailnet (súkromnú sieť, ktorú Tailscale vytvára z vašich zariadení), prepína medzi účtami a vyberá výstupný uzol, zariadenie, cez ktoré odchádza vaša internetová prevádzka (vo tom zozname sa zobrazia vaše vlastné zariadenia aj regióny Mullvad).

Prechádza aj vaše zariadenia. Keď je jedno vybrané, `s` mu pošle súbory cez Taildrop, prenos súborov Tailscale, čo je najrýchlejší spôsob, ako presunúť súbor do telefónu alebo iného notebooku. `c` skopíruje IP adresu zariadenia, `n` jeho názov a `d` jeho úplný názov DNS. Na každom riadku zariadenia je aj tlačidlo na odoslanie, ak radšej klikáte. To isté z terminálu je `omarchy tailscale send <machine> [file...]`. Viac nájdete v časti [sieťovanie](36-networking.md).

Panel **Dropbox** rieši prihlásenie, ukazuje, koľko úložiska ste využili, a uvádza nedávno synchronizované súbory.

Odstránenie ktorejkoľvek služby vezme jej widget späť z horného panela.

## Zvuk a Bluetooth

Dva panely pokrývajú všetko o tom, čo počujete a čo počuje vás: Zvuk na `Super + Ctrl + A` a Bluetooth na `Super + Ctrl + B`. Oba sa otvárajú aj z ich ikon na hornom paneli.

### Pripojenie Bluetooth slúchadiel, reproduktorov, myší a klávesníc

1. Prepnite zariadenie do režimu párovania. Zvyčajne je to dlhé stlačenie jeho tlačidla napájania alebo Bluetooth, kým nezačne blikať svetlo.
2. Otvorte panel Bluetooth pomocou `Super + Ctrl + B`. Začne vyhľadávať hneď, ako sa otvorí. Ak je Bluetooth vypnuté, najprv ho zapnite v paneli.
3. Nájdite zariadenie pod _AVAILABLE_ a stlačte _Pair_.

To je všetko. Zariadenie sa presunie hore do _CONNECTED_ a odvtedy sa samo znovu pripojí, keď je zapnuté v blízkosti. Kým je preč, zostáva v paneli pod _PAIRED_, kde ho môžete ručne _Connect_, _Disconnect_ alebo _Forget_, aby ste začali odznova.

Ak zvuk po pripojení slúchadiel stále vychádza z notebooku, vyberte ich ako výstup v paneli Zvuk.

### Výber, odkiaľ zvuk vychádza a kam ide

Panel Zvuk má tri časti:

- _OUTPUT_ má hlasitosť a každé miesto, kam môže ísť zvuk: reproduktory notebooku, slúchadlá, monitor cez HDMI, Bluetooth reproduktor. Kliknite na jedno, aby ste tam poslali všetko, vrátane toho, čo už hrá. AirPods s potlačením hluku tu ukazujú aj svoju batériu a tri režimy počúvania: _Noiseless_ blokuje svet vonku, _Adaptive_ sa mu prispôsobuje a _Transparent_ ho púšťa dnu.
- _INPUT_ robí to isté pre mikrofóny.
- _SOURCES_ uvádza každú aplikáciu, ktorá práve vydáva zvuk, s vlastnou hlasitosťou, takže môžete stíšiť jednu kartu prehliadača alebo hru bez toho, aby ste sa dotkli ostatného. Zobrazí sa, len kým niečo hrá.

Na klávesnici klávesy hlasitosti a stlmenia robia, čo by ste očakávali, a `Alt` s hlasitosťou hore alebo dole sa pohybuje v jemnejších krokoch. `Shift + Mute` preskočí na ďalší výstup, čo je rýchly spôsob, ako prepnúť medzi reproduktormi a slúchadlami. Kláves stlmenia mikrofónu stlmí mikrofón.

### Z terminálu

| Príkaz | Čo robí |
| --- | --- |
| `omarchy bluetooth status` | Či je Bluetooth zapnuté a čo je pripojené |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth rádio, zapamätané naprieč reštartmi |
| `omarchy bluetooth scan` | Hľadať zariadenia v okolí |
| `omarchy bluetooth pair "AirPods Pro"` | Spárovať, dôverovať a pripojiť zariadenie, podľa názvu alebo adresy |
| `omarchy bluetooth connect`, `disconnect`, `forget` | To isté ako tlačidlá panela |
| `omarchy audio output switch` | Preskočiť na ďalší výstup |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hlasitosť, alebo `+1` a `-1` pre jemné kroky |
| `omarchy audio input mute` | Stlmiť alebo zrušiť stlmenie mikrofónu |

Ak zvuk alebo Bluetooth prestanú úplne fungovať, pozrite si [riešenie problémov](50-troubleshooting.md).

## Indikátory

Malá skupina v strede je widget indikátorov. Sú to stavové glyfy pre režimy, ktoré ste zapli: nerušiť, nočné svetlo, zaradená [pripomienka](13-reminders.md), aktívne nahrávanie obrazovky a zostať hore, plus červené varovania, kým je zapnuté sudo bez hesla alebo [prihlásenie bez hesla](49-security.md#passwordless-login). Rozsvietia sa, keď je režim aktívny, a inak zostávajú mimo cesty. Prejdite myšou tesne vedľa nich, kde by sedeli neaktívne, a tie sa objavia stlmené, takže môžete kliknúť na jeden a zapnúť ho bez znalosti jeho klávesovej skratky. Kliknutie na aktívny ho znova vypne. Ešte jeden je len stavový: vzdialená relácia svieti načerveno, kým je niekto pripojený k tomuto zariadeniu cez gliff. Samotné režimy sú popísané v časti [prepínače](16-toggles-idle-screensaver.md).

Ak by ste radšej chceli, aby boli vždy viditeľné, nastavte `alwaysShow` na `true` pri položke `omarchy.indicators` v [konfiguračnom súbore](#the-config-file). A ak vám záleží len na niektorých, uveďte tie, ktoré chcete, v `items`: `["Dnd", "Reminder", "NightLight"]`. Môžete mať viac než jeden widget indikátorov, takže rôzne sekcie môžu zobrazovať rôzne podmnožiny.

## Preusporiadanie panela

Nemusíte otvárať konfiguračný súbor, aby ste veci presúvali. Robíte to myšou:

- **Presunutie panela.** Chyťte prázdne miesto panela okolo stredu a potiahnite ho k inému okraju obrazovky a panel sa tam presunie. Vľavo, vpravo, hore alebo dole všetko funguje a každý widget sa prispôsobí (zvislé panely sa vrátia ku kompaktným formám len s ikonami). Kliknutie a podržanie spustí rovnaké potiahnutie.
- **Zmena jeho pozadia.** Dvakrát kliknite ľavým tlačidlom na to isté prázdne miesto, aby ste prepli pozadie panela z priehľadného na sklenené na nepriehľadné.
- **Presunutie widgetu.** Potiahnite ľubovoľný widget, aby ste ho preusporiadali alebo hodili do inej sekcie. Ostatné widgety sa posunú od seba, aby urobili miesto tam, kde pristane.

Stred panela je krabica: čokoľvek je v nej, zostáva vycentrované ako jedna skupina a widgety po jej stranách visia z jej okrajov. Kým ťaháte widget, krabica sa zobrazí ako obrys, alebo ako čiara cez panel, keď je prázdna, a môžete pustiť do nej alebo vedľa nej. Keď by pustenie pristálo v krabici, krabica narastie, aby widget vzala dnu.

Widget, ktorý chcete mať poruke, ale nie vždy na očiach, môže ísť do zásuvky lišty: potiahnite ho na lištu a zásuvka sa otvorí, aby ho prijala. Sedí tam za ikonami aplikácií, zobrazí sa vždy, keď sa zobrazí zásuvka, a nechá svoju zásuvku otvorenú, kým je jeho panel hore. Potiahnite ho späť von na panel, aby ste ho vrátili.

Ak si radšej vyberiete z menu, _Appearance > Menu Bar_ má polohu a _Background_ vyberá, ako sa panel kreslí: _Opaque_, _Glassy_ (priehľadné, s tým, čo je za ním, rozmazaným) alebo _Clear_.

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

## Skrytie panela

`Super + Shift + Space` vypne panel a znova ho zapne. Panely a klávesové skratky stále fungujú, len získate späť pixely. Je to aj v menu pod _Appearance > Menu Bar > Hide_.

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

Každý widget je jedna položka v jednom z piatich polí rozloženia a jeho nastavenia sedia priamo na tej položke. Neexistuje žiadny samostatný súbor nastavení a žiadny podobjekt `config`. `format`, `formatAlt` (na čo prepína pravé kliknutie) a `verticalFormat` hodín žijú priamo tam na `{ "id": "omarchy.clock" }`.

`center` je krabica v strede panela: všetko v nej je vycentrované na obrazovke ako jedna skupina. `centerBegin` a `centerEnd` visia po oboch stranách krabice, čo je spôsob, ako hodiny zostávajú presne v strede, aj keď počasie a odznak aktualizácie prichádzajú a odchádzajú. Vložte viac než jeden widget do `center` a budú vycentrované spolu; nechajte ho prázdny a `centerBegin` a `centerEnd` sa stretnú v strede panela.

Jedno pravidlo, ktoré stojí za to si osvojiť: **keď máte vlastný `shell.json`, je to ten, ktorý sa počíta**. Kým nič neprispôsobíte, shell číta predvolený súbor Omarchy. V momente, keď potiahnete widget, spustíte `omarchy bar` alebo sami upravíte súbor, vlastníte ho vy. Omarchy nezlučuje svoje predvolené hodnoty do vášho súboru, takže nové predvolené widgety v budúcich vydaniach Omarchy sa na vašom paneli automaticky nezobrazia. `omarchy bar defaults` vráti dodávané rozloženie, kedykoľvek chcete čistý štít.

Ten istý súbor uchováva aj vaše načasovanie nečinnosti na najvyššej úrovni, mimo kľúča `bar`. Pozrite si [nečinnosť](16-toggles-idle-screensaver.md#idle).
