# Horný panel

Prúžok pozdĺž horného okraja vašej obrazovky je horný panel. Ukazuje vaše pracovné plochy, hodiny a stav zvuku, siete, batérie a ostatného, a každá ikona na ňom otvorí panel, kde tieto veci zmeníte. Je to jediná časť pracovnej plochy, ktorá je vždy na obrazovke, takže sa oplatí vedieť, čo robia všetky tie malé glyfy.

Horný panel je súčasťou shellu Omarchy, jediného programu, ktorý kreslí aj menu, oznámenia, vyskakovacie okná hlasitosti a jasu a zamykaciu obrazovku. Preto dokonale ladí so všetkým ostatným a preto sa panel otvorí okamžite, namiesto toho, aby spúšťal novú aplikáciu.

## Čo je na ňom predvolene

Horný panel má tri sekcie:

- **Vľavo:** logo Omarchy (ktoré otvára menu Omarchy) a indikátory pracovných plôch.
- **V strede:** stavové [indikátory](#indicators), hodiny, Elsewhen (svetové hodiny), počasie a odznak aktualizácie Omarchy.
- **Vpravo:** systémová lišta (ikony z bežiacich aplikácií), rozloženie klávesnice, agenti, bluetooth, audio, sieť, displej a napájanie.

![Ľavá časť horného panela: logo Omarchy a čísla pracovných plôch](images/top-bar-left.webp)
![Stred horného panela: stavové indikátory, hodiny, svetové hodiny a počasie](images/top-bar-center.webp)

![Pravá časť horného panela: systémová lišta, potom agenti, bluetooth, audio, displej, sieť a napájanie](images/top-bar-right.webp)

Niekoľko z nich sa zobrazí len vtedy, keď majú čo povedať:

- Rozloženie klávesnice sa zobrazí len vtedy, ak ste nakonfigurovali viac než jedno rozloženie alebo metódu vstupu.
- Odznak aktualizácie sa zobrazí len vtedy, keď čaká aktualizácia Omarchy.
- Widget kamery sa zobrazí vpravo, kým sa používa vaša webkamera, s hodnotami gamma, kontrastu a sýtosti pre jej obraz.
- Widget Shure MV7+ sa zobrazí vpravo, kým je zapojený tento mikrofón.

## Klikanie

Takmer každý widget niečo robí pri ľavom, pravom a strednom kliknutí a niekoľko z nich reaguje na rolovanie. Toto je časť, ktorú ľudia prehliadnu: pravé a stredné tlačidlá sú miestom, kde sa skrýva veľa dobrých vecí.

| Widget | Ľavé | Pravé | Stredné / rolovanie |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nový terminál | — |
| Pracovné plochy | Zamerať túto pracovnú plochu na tomto monitore | — | Rolovanie: ďalšia/predchádzajúca pracovná plocha |
| Hodiny | Vyskakovacie okno kalendára | Prepnúť formát popisku | Stredné: výber časového pásma |
| Svetové hodiny | Panel svetových hodín | Obnoviť | Stredné: obnoviť |
| Počasie | Vyskakovacie okno predpovede | Úplné počasie ako oznámenie | Stredné: obnoviť |
| Audio | Panel audia | Stlmiť | Stredné: panel · rolovanie: hlasitosť |
| Mikrofón | Stlmiť mikrofón | — | Stredné: panel audia · rolovanie: vstupná hlasitosť |
| Sieť | Panel siete | — | — |
| Bluetooth | Panel Bluetooth | Prepnúť rádio | — |
| Displej | Panel displeja | — | Rolovanie: jas |
| Napájanie | Panel napájania | Prepnúť percento batérie | — |
| Médiá | Prehrať/pozastaviť | Vyskakovacie okno s obalom | Stredné: ďalšie · rolovanie: predch./ďalšie |
| Agenti | Panel agentov | Spustiť vášho agenta | Stredné: obnoviť využitie |
| Systémová lišta | Prejdením myšou odkryť zásuvku | Pravé kliknutie na šípku pre správu | — |
| Aktualizácia Omarchy | Spustiť aktualizáciu | — | — |

Nie všetko v tejto tabuľke je na vašom hornom paneli hneď od začiatku. Widget médií (čo práve hrá, s rolujúcou skladbou a interpretom) a widget mikrofónu sú oba zabudované, ale predvolene vypnuté. Pridajte si ich, ak ich chcete, ako je opísané v časti [preusporiadanie panela](#rearranging-the-bar).

## Panely

Kliknutím na ikonu na hornom paneli sa otvorí panel, čo je riadne vyskakovacie okno s posuvníkmi, zoznamami a navigáciou klávesnicou, a nie popisok. Každý má aj klávesovú skratku, takže nikdy nemusíte mieriť na 16-pixelový glyf:

| Klávesová skratka | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Sieť |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Displej |
| `Super + Ctrl + P` | Napájanie |
| `Super + Ctrl + Alt + D` | Kalendár |
| `Super + Ctrl + Alt + E` | Svetové hodiny |
| `Super + Ctrl + X` | Agenti |
| `Super + Ctrl + 1-9` | Prepnúť n-tý panel v pravej sekcii |

Bluetooth, Audio, Displej a Napájanie sú aj v menu Omarchy pod _Setup > Hardware_ a Wi-Fi pod _Setup > Network_, každý tak dlho, ako je jeho ikona na paneli.

Panely nie sú len údaje na čítanie. Sú miestom, kde vec skutočne urobíte:

- **Audio** má hlavný posuvník hlasitosti, výber výstupného zariadenia a mixér pre jednotlivé aplikácie, takže môžete stíšiť tú jednu kartu prehliadača bez toho, aby ste zasiahli všetko ostatné.
- **Network** vyhľadáva Wi-Fi, ukazuje silu signálu, pripája a umožňuje vám vybrať poskytovateľa DNS.
- **Bluetooth** uvádza vaše zariadenia s pripojením/odpojením a úrovňami batérie. Párovanie nového zariadenia je popísané v časti [zvuk a Bluetooth](#sound-and-bluetooth).
- **Power** ukazuje nabitie, veľkosť a zdravie vašej batérie a koľko batérie spotreboval posledný spánok. Graficky znázorňuje posledných 24 hodín úrovne batérie a času na napájaní (prejdite myšou nad hodinu, aby ste videli, čo spotrebovala) spolu s časom zapnutej obrazovky. Tiež obmedzuje nabíjanie, aby šetrilo batériu (s jednorazovým dobitím na 100 % pre prípad, že cestujete), a prepína profily napájania (pamätá si samostatnú voľbu pre batériu a AC).
- **Display** ukazuje jeden displej naraz, s jeho jasom, veľkosťou textu, mierkou, rozlíšením a obnovovacou frekvenciou. Pri viac než jednej obrazovke mapa nižšie ukazuje všetky v ich relatívnych veľkostiach: potiahnite jeden vedľa druhého, aby ste ich usporiadali, kliknite pravým tlačidlom na jeden, aby ste ho otočili, alebo prepnite celé nastavenie medzi Extend a Mirror. Viac nájdete v časti [monitory](34-monitors.md).
- **Clock** otvára mesačnú mriežku s číslami týždňov ISO a krokovaním po mesiacoch.
- **World clock** udržiava riadok pre každé mesto, s jeho počasím a tým, ako prebieha jeho deň. Vyhľadávanie nájde mestečká aj časové pásma, takže Fort Lauderdale je Fort Lauderdale a nie New York. Ak riadok navrchu uvádza nesprávne mesto, kliknite naň a povedzte, kde ste. Vyberte si miesto v inom časovom pásme a systémové hodiny sa tam presunú tiež, čo je užitočné, keď cestujete. Prejdite myšou nad mesto a kliknite na tlačidlo osoby, aby ste povedali, kto tam žije: jednoduché mená alebo `@` GitHub úchyty, aby ste priniesli aj ich tváre.

Každý panel prijíma klávesnicu aj myš: šípky sa pohybujú, `Return` aktivuje, `Tab` prejde na susedný panel a `Esc` zatvorí.

`Super + Ctrl + 1-9` počíta panely zľava doprava v pravej sekcii, pričom preskakuje systémovú lištu, pretože nemá vlastný panel. Takže číslo zodpovedá ikone, na ktorú by ste ukázali.

### Tailscale a Dropbox

Ďalšie dva widgety sa zobrazia na hornom paneli len vtedy, keď nainštalujete príslušnú službu z _Install > Service_, a oba robia viac než len hlásia stav. Samotné služby nájdete v časti [komerčné aplikácie a služby](22-commercial-apps-services.md).

Panel **Tailscale** pripája a odpája váš tailnet (privátnu sieť, ktorú Tailscale vytvára z vašich strojov), prepína medzi účtami a vyberá výstupný uzol, stroj, cez ktorý odchádza vaša internetová prevádzka (v tomto zozname sa zobrazia vaše vlastné stroje aj regióny Mullvad).

Prezerá aj vaše stroje. S vybratým jedným strojom `s` naň odošle súbory cez Taildrop, prenos súborov Tailscale, čo je najrýchlejší spôsob, ako presunúť súbor do vášho telefónu alebo iného laptopu. `c` skopíruje IP stroja, `n` jeho názov a `d` jeho úplný názov DNS. Na každom riadku stroja je aj tlačidlo odoslania, ak radšej klikáte. To isté z terminálu je `omarchy tailscale send <machine> [file...]`. Viac nájdete v časti [sieťovanie](36-networking.md).

Panel **Dropbox** rieši prihlásenie, ukazuje, koľko úložiska ste využili, a uvádza nedávno synchronizované súbory.

Odstránením ktorejkoľvek služby sa jej widget vráti späť z horného panela.

## Zvuk a Bluetooth

Dva panely pokrývajú všetko o tom, čo počujete a čo počuje vás: Audio na `Super + Ctrl + A` a Bluetooth na `Super + Ctrl + B`. Oba sa otvárajú aj z ich ikon na hornom paneli.

### Pripájanie Bluetooth slúchadiel, reproduktorov, myší a klávesníc

1. Prepnite zariadenie do režimu párovania. Zvyčajne je to dlhé stlačenie jeho tlačidla napájania alebo Bluetooth, až kým nezačne blikať svetlo.
2. Otvorte panel Bluetooth pomocou `Super + Ctrl + B`. Hneď po otvorení vyhľadáva. Ak je Bluetooth vypnuté, najprv ho zapnite v paneli.
3. Nájdite zariadenie pod _AVAILABLE_ a stlačte _Pair_.

To je všetko. Zariadenie sa presunie hore do _CONNECTED_ a odvtedy sa samo znovu pripojí, keď je zapnuté v blízkosti. Kým je preč, zostáva v paneli pod _PAIRED_, kde ho môžete ručne _Connect_, _Disconnect_ alebo _Forget_, aby ste začali odznova.

Ak zvuk po pripojení slúchadiel stále vychádza z laptopu, vyberte ich ako výstup v paneli Audio.

### Výber, odkiaľ zvuk vychádza a kam ide

Panel Audio má tri časti:

- _OUTPUT_ má hlasitosť a každé miesto, kam môže zvuk ísť: reproduktory laptopu, slúchadlá, monitor cez HDMI, Bluetooth reproduktor. Kliknite na jedno, aby ste tam poslali všetko, vrátane toho, čo už hrá. AirPods s potlačením hluku tu tiež ukazujú svoju batériu a tri režimy počúvania: _Noiseless_ blokuje svet vonku, _Adaptive_ sa mu prispôsobuje a _Transparent_ ho púšťa dnu.
- _INPUT_ robí to isté pre mikrofóny.
- _SOURCES_ uvádza každú aplikáciu, ktorá práve vydáva zvuk, s vlastnou hlasitosťou, takže môžete stíšiť jednu kartu prehliadača alebo hru bez toho, aby ste zasiahli ostatné. Zobrazí sa len vtedy, kým niečo hrá.

Na klávesnici klávesy hlasitosti a stlmenia robia to, čo by ste očakávali, a `Alt` s hlasitosťou nahor alebo nadol sa pohybuje v jemnejších krokoch. `Shift + Mute` preskočí na ďalší výstup, čo je rýchly spôsob, ako prepnúť medzi reproduktormi a slúchadlami. Kláves stlmenia mikrofónu stlmí mikrofón.

### Z terminálu

| Príkaz | Čo robí |
| --- | --- |
| `omarchy bluetooth status` | Či je Bluetooth zapnuté a čo je pripojené |
| `omarchy bluetooth on`, `off`, `toggle` | Rádio Bluetooth, zapamätané naprieč reštartmi |
| `omarchy bluetooth scan` | Vyhľadať zariadenia v okolí |
| `omarchy bluetooth pair "AirPods Pro"` | Spárovať, dôverovať a pripojiť zariadenie, podľa názvu alebo adresy |
| `omarchy bluetooth connect`, `disconnect`, `forget` | To isté ako tlačidlá panela |
| `omarchy audio output switch` | Preskočiť na ďalší výstup |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hlasitosť, alebo `+1` a `-1` pre jemné kroky |
| `omarchy audio input mute` | Stlmiť alebo zrušiť stlmenie mikrofónu |

Ak zvuk alebo Bluetooth prestane úplne fungovať, pozrite si [riešenie problémov](50-troubleshooting.md).

## Indikátory

Malý zhluk v strede je widget indikátorov. Sú to stavové glyfy pre režimy, ktoré ste zapli: nerušiť, nočné svetlo, zaradené [pripomenutie](13-reminders.md), aktívne nahrávanie obrazovky a zostať hore, plus červené varovania, kým je zapnuté sudo bez hesla alebo [prihlásenie bez hesla](49-security.md#passwordless-login). Rozsvietia sa, keď je režim aktívny, a inak zostávajú mimo cesty. Prejdite myšou hneď vedľa nich, kde by sedeli neaktívne, a tie sa objavia stlmene, takže môžete kliknúť na jeden a zapnúť ho bez znalosti jeho klávesovej skratky. Kliknutím na aktívny ho znova vypnete. Ešte jeden je len stavový: vzdialená relácia svieti načerveno, kým je niekto pripojený k tomuto stroju cez gliff. Samotné režimy sú popísané v časti [prepínače](16-toggles-idle-screensaver.md).

Ak by ste radšej, aby boli vždy viditeľné, nastavte `alwaysShow` na `true` na položke `omarchy.indicators` v [konfiguračnom súbore](#the-config-file). A ak vám záleží len na niektorých z nich, uveďte tie, ktoré chcete, v `items`: `["Dnd", "Reminder", "NightLight"]`. Môžete mať viac než jeden widget indikátorov, takže rôzne sekcie môžu zobrazovať rôzne podmnožiny.

## Preusporiadanie panela

Nemusíte otvárať konfiguračný súbor, aby ste veci presunuli. Robíte to myšou:

- **Presunúť panel.** Chyťte prázdne miesto na paneli okolo stredu a potiahnite ho smerom k inému okraju obrazovky a panel sa tam presunie. Vľavo, vpravo, hore alebo dole všetko funguje a každý widget sa prispôsobí (vertikálne panely sa vrátia ku kompaktným formám len s ikonami). Kliknutie a podržanie spustí rovnaké ťahanie.
- **Zmeniť jeho pozadie.** Dvojitým ľavým kliknutím na to isté prázdne miesto cyklujte pozadie panela z priehľadného na sklené na nepriehľadné.
- **Presunúť widget.** Potiahnite ľubovoľný widget, aby ste ho preusporiadali alebo hodili do inej sekcie. Ostatné widgety sa rozostúpia, aby urobili miesto tam, kde pristane.

Stred panela je box: čokoľvek je v ňom, zostáva vycentrované ako jedna skupina a widgety po jeho stranách visia z jeho okrajov. Kým ťaháte widget, box sa zobrazuje ako obrys alebo ako čiara cez panel, keď je prázdny, a môžete pustiť doň alebo vedľa neho. Keď by pustenie pristálo v boxe, box narastie, aby widget prijal.

Widget, ktorý chcete mať poruke, ale nie vždy na očiach, môže ísť do zásuvky systémovej lišty: potiahnite ho na systémovú lištu a zásuvka sa otvorí, aby ho prijala. Sedí tam za ikonami aplikácií, zobrazí sa vždy, keď sa zobrazí zásuvka, a udržiava svoju zásuvku otvorenú, kým je jeho panel hore. Potiahnite ho späť na panel, aby ste ho vrátili.

Ak radšej vyberáte z menu, _Appearance > Menu Bar_ má polohu a _Background_ vyberá, ako sa panel kreslí: _Opaque_, _Glassy_ (priehľadné, s rozmazaným pozadím za ním) alebo _Clear_.

Tie isté veci majú príkazy, čo je to, čo chcete pre nastavenie [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Na úplné pridanie alebo odstránenie widgetu použite príkazy pluginov. `omarchy plugin list` vytlačí každý widget, ktorý shell pozná, s jeho id, a potom:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Panel úloh alebo panel menu

Ďalšie tri widgety sú zabudované a predvolene vypnuté, pre panel, ktorý funguje ako ten na počítači, z ktorého ste prišli. Zobrazia sa na paneli pozdĺž horného alebo dolného okraja.

| Widget | Čo to je | Zapnúť |
| --- | --- | --- |
| Zoznam okien | Okná pracovnej plochy podľa ikony a názvu. Kliknite na jedno, aby ste ho zamerali, alebo aby ste minimalizovali to, v ktorom ste; stredné kliknutie ho zatvorí | `omarchy plugin enable omarchy.window-list` |
| Panel menu | Menu pre aplikáciu, v ktorej ste, a jej okná, a jedno pre systém, keď menu Omarchy nie je na paneli | `omarchy plugin enable omarchy.menu-bar` |
| Názov obrazovky | Verzia Omarchy a voľná pamäť | `omarchy plugin enable omarchy.screen-title` |

Zoznam okien a panel menu tiež prinášajú minimalizované okná späť, takže s ktorýmkoľvek zapnutým môžete vypnúť dock a stále minimalizovať.

Menu Omarchy môže niesť slovo vedľa svojho loga, napríklad Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Skrytie panela

`Super + Shift + Space` prepína panel vypnutý a späť zapnutý. Panely a klávesové skratky naďalej fungujú, len získate pixely späť. Je to aj v menu pod _Appearance > Menu Bar > Hide_.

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

Každý widget je jedna položka v jednom z piatich polí rozloženia a jeho nastavenia sedia priamo na tejto položke. Neexistuje samostatný súbor nastavení a žiadny podobjekt `config`. `format`, `formatAlt` (na čo cykluje pravé kliknutie) a `verticalFormat` hodín žijú priamo tam na `{ "id": "omarchy.clock" }`.

`center` je box v strede panela: všetko v ňom je vycentrované na obrazovke ako jedna skupina. `centerBegin` a `centerEnd` visia z oboch strán boxu, čo je spôsob, ako hodiny zostávajú presne v strede, aj keď počasie a odznak aktualizácie prichádzajú a odchádzajú. Vložte viac než jeden widget do `center` a sú vycentrované spolu; nechajte ho prázdny a `centerBegin` a `centerEnd` sa stretnú v strede panela.

Jedno pravidlo, ktoré stojí za to si osvojiť: **keď máte vlastný `shell.json`, počíta sa ten**. Kým si nič neprispôsobíte, shell číta predvolený súbor Omarchy. V momente, keď potiahnete widget, spustíte `omarchy bar` alebo sami upravíte súbor, vlastníte ho. Omarchy nezlučuje svoje predvolené hodnoty do vášho súboru, takže nové predvolené widgety v budúcich vydaniach Omarchy sa na vašom paneli automaticky neobjavia. `omarchy bar defaults` vráti dodávané rozloženie, kedykoľvek chcete čistý štít.

Ten istý súbor tiež obsahuje vaše časovania nečinnosti na najvyššej úrovni, mimo kľúča `bar`. Pozrite si [nečinnosť](16-toggles-idle-screensaver.md#idle).
