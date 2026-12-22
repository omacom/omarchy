# Horný panel

Pás pozdĺž hornej časti obrazovky je horný panel. Ukazuje vaše pracovné priestory, hodiny a stav zvuku, siete, batérie a ostatného, a každá ikona na ňom otvára panel, kde tie veci meníte. Je to jediný kus pracovnej plochy, ktorý je vždy na obrazovke, takže stojí za to vedieť, čo všetky tie malé glyfy robia.

Horný panel je súčasťou shellu Omarchy, jediného programu, ktorý kreslí aj menu, notifikácie, vyskakovacie okná hlasitosti a jasu a uzamykaciu obrazovku. Preto dokonale ladí témou so všetkým ostatným a preto sa panel otvorí okamžite, namiesto spúšťania novej aplikácie.

## Čo je na ňom predvolene

Horný panel má tri sekcie:

- **Vľavo:** logo Omarchy (ktoré otvára menu Omarchy) a indikátory pracovných priestorov.
- **V strede:** stavové [indikátory](#indicators), hodiny, Elsewhen (svetové hodiny), počasie a odznak aktualizácie Omarchy.
- **Vpravo:** systémová lišta (ikony z bežiacich aplikácií), rozloženie klávesnice, agenti, bluetooth, zvuk, sieť, displej a napájanie.

![Ľavá časť horného panela: logo Omarchy a čísla pracovných priestorov](images/top-bar-left.webp)
![Stredná časť horného panela: stavové indikátory, hodiny, svetové hodiny a počasie](images/top-bar-center.webp)

![Pravá časť horného panela: systémová lišta, potom agenti, bluetooth, zvuk, displej, sieť a napájanie](images/top-bar-right.webp)

Niektoré z nich sa zobrazia, len keď majú čo povedať:

- Rozloženie klávesnice sa zobrazí, len ak máte nakonfigurované viac než jedno rozloženie alebo metódu vstupu.
- Odznak aktualizácie sa zobrazí, len keď čaká aktualizácia Omarchy.
- Widget kamery sa zobrazí vpravo, kým sa používa vaša webkamera, s hodnotami gamma, kontrastu a sýtosti pre jej obraz.
- Widget Shure MV7+ sa zobrazí vpravo, kým je tento mikrofón pripojený.

## Klikanie sem a tam

Takmer každý widget niečo robí pri ľavom, pravom a strednom kliknutí a niekoľko z nich reaguje na rolovanie. Toto je časť, ktorú ľudia prehliadajú: pravé a stredné tlačidlo sú miestom, kde sa skrýva veľa dobrých vecí.

| Widget | Ľavé | Pravé | Stredné / rolovanie |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nový terminál | — |
| Pracovné priestory | Zamerať daný pracovný priestor na tomto monitore | — | Rolovanie: ďalší/predchádzajúci pracovný priestor |
| Hodiny | Vyskakovacie okno kalendára | Prepnúť formát popisku | Stredné: výber časového pásma |
| Svetové hodiny | Panel svetových hodín | Obnoviť | Stredné: obnoviť |
| Počasie | Vyskakovacie okno predpovede | Úplné počasie ako notifikácia | Stredné: obnoviť |
| Zvuk | Panel zvuku | Stlmiť | Stredné: panel · rolovanie: hlasitosť |
| Mikrofón | Stlmiť mikrofón | — | Stredné: panel zvuku · rolovanie: vstupná hlasitosť |
| Sieť | Panel siete | — | — |
| Bluetooth | Panel Bluetooth | Prepnúť rádio | — |
| Displej | Panel displeja | — | Rolovanie: jas |
| Napájanie | Panel napájania | Prepnúť percento batérie | — |
| Médiá | Prehrať/pozastaviť | Vyskakovacie okno s obalom | Stredné: ďalšie · rolovanie: predch./ďalšie |
| Agenti | Panel agentov | Spustiť vášho agenta | Stredné: obnoviť využitie |
| Systémová lišta | Prejdením myšou odkryť zásuvku | Pravé kliknutie na šípku pre správu | — |
| Aktualizácia Omarchy | Spustiť aktualizáciu | — | — |

Nie všetko v tej tabuľke je na vašom hornom paneli hneď po vybalení. Widget médií (čo práve hrá, s rolujúcou skladbou a interpretom) aj widget mikrofónu sú oba zabudované, ale predvolene vypnuté. Pridajte si ich, ak ich chcete, ako je popísané v časti [preskupovanie panela](#rearranging-the-bar).

## Panely

Kliknutie na ikonu na hornom paneli otvorí panel, čo je poriadne vyskakovacie okno s posuvníkmi, zoznamami a navigáciou klávesnicou, a nie popisok. Každý z nich má aj klávesovú skratku, takže nikdy nemusíte mieriť na 16-pixelový glyf:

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

Panely nie sú len výpisy. Sú miestom, kde vec skutočne urobíte:

- **Zvuk** má hlavný posuvník hlasitosti, výber výstupného zariadenia a mixér pre jednotlivé aplikácie, takže môžete stíšiť tú jednu kartu prehliadača bez toho, aby ste sa dotkli všetkého ostatného.
- **Sieť** skenuje Wi-Fi, ukazuje silu signálu, pripája a umožňuje vám vybrať poskytovateľa DNS.
- **Bluetooth** uvádza vaše zariadenia s pripojením/odpojením a úrovňami batérie. Párovanie nového je popísané v časti [zvuk a Bluetooth](#sound-and-bluetooth).
- **Napájanie** ukazuje nabitie, veľkosť a zdravie vašej batérie a koľko batérie spotreboval posledný spánok. Graficky zobrazuje posledných 24 hodín úrovne batérie a času na napájaní (prejdením myšou na hodinu uvidíte, čo spotrebovala) spolu s vašim časom zapnutej obrazovky. Taktiež obmedzuje nabíjanie, aby šetrilo batériu (s jednorazovým dobitím na 100 % pre prípad, keď cestujete), a prepína profily napájania (pamätá si samostatnú voľbu pre batériu a AC).
- **Displej** ukazuje jeden displej naraz, s jeho jasom, veľkosťou textu, mierkou, rozlíšením a obnovovacou frekvenciou. Pri viac než jednej obrazovke mapa nižšie ukazuje všetky v ich relatívnych veľkostiach: potiahnutím jedného vedľa druhého ich usporiadate, pravým kliknutím na jeden ho otočíte, alebo prepnete celú zostavu medzi režimami Extend a Mirror. Viac nájdete v časti [monitory](34-monitors.md).
- **Hodiny** otvárajú mesačnú mriežku s číslami týždňov ISO a prechádzaním po mesiacoch.
- **Svetové hodiny** udržiavajú riadok pre každé mesto, s jeho počasím a tým, ako prebieha jeho deň. Vyhľadávanie nájde mestečká aj časové pásma, takže Fort Lauderdale je Fort Lauderdale a nie New York. Ak riadok navrchu uvádza nesprávne mesto, kliknite naň a povedzte, kde ste. Vyberte si niekde v inom časovom pásme a systémové hodiny sa tam presunú tiež, čo je užitočné, keď cestujete. Prejdite myšou na mesto a kliknite na tlačidlo osoby, aby ste povedali, kto tam býva: obyčajné mená, alebo `@` používateľské mená GitHub, aby ste so sebou priniesli aj ich tváre.

Každý panel prijíma klávesnicu rovnako ako myš: šípky sa pohybujú, `Return` aktivuje, `Tab` prejde na susedný panel a `Esc` zatvára.

`Super + Ctrl + 1-9` počíta panely zľava doprava v pravej sekcii, pričom preskakuje systémovú lištu, keďže tá nemá vlastný panel. Takže číslo zodpovedá ikone, na ktorú by ste ukázali.

### Tailscale a Dropbox

Dva ďalšie widgety sa na hornom paneli objavia, až keď si nainštalujete zodpovedajúcu službu z _Install > Service_, a oba robia viac než len hlásia stav. Samotné služby nájdete v časti [komerčné aplikácie a služby](22-commercial-apps-services.md).

Panel **Tailscale** pripája a odpája vašu tailnet (súkromnú sieť, ktorú Tailscale vytvára z vašich zariadení), prepína medzi účtami a vyberá výstupný uzol, zariadenie, cez ktoré odchádza vaša internetová prevádzka (v tom zozname sa zobrazia vaše vlastné zariadenia aj regióny Mullvad).

Taktiež prehliada vaše zariadenia. Keď je jedno vybrané, `s` mu pošle súbory cez Taildrop, prenos súborov Tailscale, čo je najrýchlejší spôsob, ako presunúť súbor do telefónu alebo iného laptopu. `c` skopíruje IP zariadenia, `n` jeho názov a `d` jeho úplný názov DNS. Na každom riadku zariadenia je aj tlačidlo na odoslanie, ak radšej klikáte. To isté z terminálu je `omarchy tailscale send <machine> [file...]`. Viac nájdete v časti [sieťovanie](36-networking.md).

Panel **Dropbox** vybavuje prihlásenie, ukazuje, koľko úložiska ste využili, a uvádza nedávno synchronizované súbory.

Odstránenie ktorejkoľvek služby stiahne jej widget späť z horného panela.

## Zvuk a Bluetooth

Dva panely pokrývajú všetko o tom, čo počujete a čo počuje vás: Zvuk na `Super + Ctrl + A` a Bluetooth na `Super + Ctrl + B`. Oba sa otvárajú aj z ich ikon na hornom paneli.

### Pripájanie Bluetooth slúchadiel, reproduktorov, myší a klávesníc

1. Prepnite zariadenie do režimu párovania. Zvyčajne je to dlhé stlačenie jeho tlačidla napájania alebo Bluetooth, kým nezačne blikať svetlo.
2. Otvorte panel Bluetooth pomocou `Super + Ctrl + B`. Skenuje hneď, ako sa otvorí. Ak je Bluetooth vypnuté, najprv ho v paneli zapnite.
3. Nájdite zariadenie pod _AVAILABLE_ a stlačte _Pair_.

To je všetko. Zariadenie sa presunie hore do _CONNECTED_ a odvtedy sa samo znova pripojí, keď je zapnuté nablízku. Kým je preč, zostáva v paneli pod _PAIRED_, kde ho môžete ručne _Connect_, _Disconnect_ alebo _Forget_, aby ste začali odznova.

Ak po pripojení slúchadiel zvuk naďalej vychádza z laptopu, vyberte ich ako výstup v paneli Zvuku.

### Výber, odkiaľ zvuk vychádza a kam vstupuje

Panel Zvuku má tri časti:

- _OUTPUT_ má hlasitosť a každé miesto, kam môže zvuk ísť: reproduktory laptopu, slúchadlá, monitor cez HDMI, Bluetooth reproduktor. Kliknite na jedno, aby ste tam poslali všetko vrátane toho, čo už hrá.
- _INPUT_ robí to isté pre mikrofóny.
- _SOURCES_ uvádza každú aplikáciu, ktorá práve vydáva zvuk, s jej vlastnou hlasitosťou, takže môžete stíšiť jednu kartu prehliadača alebo hru bez toho, aby ste sa dotkli ostatného. Zobrazí sa, len kým niečo hrá.

Na klávesnici robia klávesy hlasitosti a stlmenia to, čo by ste čakali, a `Alt` s hlasitosťou hore alebo dole sa pohybuje v jemnejších krokoch. `Shift + Mute` preskočí na ďalší výstup, čo je rýchly spôsob, ako prepnúť medzi reproduktormi a slúchadlami. Kláves stlmenia mikrofónu stlmí mikrofón.

### Z terminálu

| Príkaz | Čo robí |
| --- | --- |
| `omarchy bluetooth status` | Či je Bluetooth zapnuté a čo je pripojené |
| `omarchy bluetooth on`, `off`, `toggle` | Rádio Bluetooth, zapamätané cez reštarty |
| `omarchy bluetooth scan` | Hľadať zariadenia nablízku |
| `omarchy bluetooth pair "AirPods Pro"` | Spárovať, dôverovať a pripojiť zariadenie, podľa názvu alebo adresy |
| `omarchy bluetooth connect`, `disconnect`, `forget` | To isté ako tlačidlá panela |
| `omarchy audio output switch` | Preskočiť na ďalší výstup |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hlasitosť, alebo `+1` a `-1` pre jemné kroky |
| `omarchy audio input mute` | Stlmiť alebo zrušiť stlmenie mikrofónu |

Ak zvuk alebo Bluetooth prestane fungovať úplne, pozrite si [riešenie problémov](50-troubleshooting.md).

## Indikátory

Malý zhluk v strede je widget indikátorov. Sú to stavové glyfy pre režimy, ktoré ste zapli: nerušiť, nočné svetlo, [pripomienku](13-reminders.md) vo fronte, aktívne nahrávanie obrazovky a zostať bdelý, plus červené varovania, kým je zapnuté sudo bez hesla alebo [prihlásenie bez hesla](49-security.md#passwordless-login). Rozsvietia sa, keď je režim aktívny, a inak zostávajú mimo cesty. Prejdite myšou tesne vedľa nich, kde by sedeli neaktívne, a tie sa stlmene ukážu, takže môžete na jeden kliknúť a zapnúť ho bez toho, aby ste poznali jeho klávesovú skratku. Kliknutie na aktívny ho znova vypne. Ešte jeden je len stavový: vzdialená relácia svieti načerveno, kým je niekto pripojený k tomuto zariadeniu cez gliff. Samotné režimy sú popísané v časti [prepínače](16-toggles-idle-screensaver.md).

Ak by ste radšej, aby boli vždy viditeľné, nastavte `alwaysShow` na `true` na položke `omarchy.indicators` v [konfiguračnom súbore](#the-config-file). A ak vám záleží len na niektorých z nich, uveďte tie, ktoré chcete, v `items`: `["Dnd", "Reminder", "NightLight"]`. Môžete mať viac než jeden widget indikátorov, takže rôzne sekcie môžu ukazovať rôzne podmnožiny.

## Preskupovanie panela

Na presúvanie vecí nemusíte otvárať konfiguračný súbor. Robíte to myšou:

- **Presunutie panela.** Chyťte prázdne miesto na paneli okolo stredu a potiahnite ho k inému okraju obrazovky a panel sa tam presunie. Vľavo, vpravo, hore alebo dole funguje všetko a každý widget sa prispôsobí (zvislé panely sa vrátia ku kompaktným formám len s ikonami). Kliknutie a podržanie spustí to isté potiahnutie.
- **Zmena jeho pozadia.** Dvojitým ľavým kliknutím na to isté prázdne miesto prepínate pozadie panela z číreho na sklené na nepriehľadné.
- **Presunutie widgetu.** Potiahnite ktorýkoľvek widget, aby ste zmenili jeho poradie alebo ho hodili do inej sekcie. Ostatné widgety sa roztiahnu, aby urobili miesto tam, kde pristane.

Stred panela je box: čokoľvek je v ňom, zostáva vycentrované ako jedna skupina a widgety po jeho stranách visia z jeho okrajov. Kým ťaháte widget, box sa ukáže ako obrys, alebo ako čiara cez panel, keď je prázdny, a môžete ho pustiť doň alebo vedľa neho. Keď by pustenie pristálo v boxe, box narastie, aby widget prijal.

Widget, ktorý chcete mať poruke, ale nie vždy na očiach, môže ísť do zásuvky systémovej lišty: potiahnite ho na systémovú lištu a zásuvka sa otvorí, aby ho prijala. Sedí tam za ikonami aplikácií, zobrazí sa vždy, keď sa zobrazí zásuvka, a necháva svoju zásuvku otvorenú, kým je jeho panel hore. Potiahnite ho späť von na panel, aby ste ho vrátili.

Ak si radšej vyberáte z menu, _Appearance > Menu Bar_ má polohu a _Bar Background_ vyberá, ako sa panel kreslí: _Opaque Bar_, _Glassy Bar_ (priehľadný, s rozmazaným tým, čo je za ním), alebo _Clear Bar_.

Tie isté veci majú príkazy, čo je to, čo chcete pre nastavenie [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Ak chcete widget pridať alebo odstrániť úplne, použite príkazy pluginov. `omarchy plugin list` vypíše každý widget, ktorý shell pozná, s jeho id, a potom:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Skrytie panela

`Super + Shift + Space` prepína panel vypnutý a znova zapnutý. Panely a klávesové skratky naďalej fungujú, len získate pixely späť. Je to aj v menu pod _Appearance > Menu Bar > Hide Bar_.

## Konfiguračný súbor

Všetko je uložené v `~/.config/omarchy/shell.json`, pod kľúčom `bar`. Tu je orezaná verzia:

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

Každý widget je jedna položka v jednom z piatich polí rozloženia a jeho nastavenia sedia priamo na tej položke. Neexistuje žiadny samostatný súbor nastavení a žiadny podobjekt `config`. Hodinové `format`, `formatAlt` (na čo prepína pravé kliknutie) a `verticalFormat` žijú priamo tam na `{ "id": "omarchy.clock" }`.

`center` je box v strede panela: všetko v ňom je vycentrované na obrazovke ako jedna skupina. `centerBegin` a `centerEnd` visia z oboch strán boxu, čo je spôsob, ako hodiny zostávajú presne v strede, aj keď počasie a odznak aktualizácie prichádzajú a odchádzajú. Vložte do `center` viac než jeden widget a budú vycentrované spolu; nechajte ho prázdny a `centerBegin` a `centerEnd` sa stretnú v strede panela.

Jedno pravidlo, ktoré sa oplatí zvnútorniť: **keď už máte vlastný `shell.json`, je to ten, ktorý sa počíta**. Kým si nič neprispôsobíte, shell číta predvolený súbor Omarchy. V okamihu, keď potiahnete widget, spustíte `omarchy bar` alebo súbor upravíte sami, vlastníte ho. Omarchy nezlučuje svoje predvolené hodnoty do vášho súboru, takže nové predvolené widgety v budúcich vydaniach Omarchy sa na vašom paneli neobjavia automaticky. `omarchy bar defaults` vráti dodávané rozloženie, kedykoľvek chcete čistý štít.

Ten istý súbor drží aj vaše časy nečinnosti na najvyššej úrovni, mimo kľúča `bar`. Pozrite si [nečinnosť](16-toggles-idle-screensaver.md#idle).
