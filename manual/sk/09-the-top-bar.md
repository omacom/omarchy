# Horný panel

Pruh pozdĺž vrchu obrazovky je horný panel. Zobrazuje vaše pracovné priestory, hodiny a stav zvuku, siete, batérie a všetkého ostatného a každá ikona na ňom otvára panel, v ktorom tieto veci meníte. Je to jediný kus pracovnej plochy, ktorý je stále na obrazovke, takže sa oplatí vedieť, čo všetky tie malé glyfy robia.

Horný panel je súčasťou shellu Omarchy, jediného programu, ktorý kreslí aj ponuku, oznámenia, vyskakovacie okná hlasitosti a jasu a uzamykaciu obrazovku. Preto sa dokonale tematicky zhoduje so všetkým ostatným a preto sa panel otvorí okamžite, namiesto spúšťania novej aplikácie.

## Čo je na ňom predvolene

Horný panel má tri sekcie:

- **Vľavo:** logo Omarchy (ktoré otvára ponuku Omarchy) a indikátory pracovných priestorov.
- **V strede:** stavové [indikátory](#indicators), hodiny, Elsewhen (svetové hodiny), počasie a odznak aktualizácie Omarchy.
- **Vpravo:** systémový zásobník (ikony spustených aplikácií), rozloženie klávesnice, agenti, bluetooth, zvuk, sieť, displej a napájanie.

![Ľavá časť horného panela: logo Omarchy a čísla pracovných priestorov](images/top-bar-left.webp)
![Stred horného panela: stavové indikátory, hodiny, svetové hodiny a počasie](images/top-bar-center.webp)

![Pravá časť horného panela: zásobník, potom agenti, bluetooth, zvuk, displej, sieť a napájanie](images/top-bar-right.webp)

Niektoré z nich sa zobrazia, len keď majú čo povedať:

- Rozloženie klávesnice sa zobrazí, len ak máte nakonfigurované viac než jedno rozloženie alebo metódu vstupu.
- Odznak aktualizácie sa zobrazí, len keď čaká aktualizácia Omarchy.
- Widget kamery sa zobrazí vpravo, kým sa používa vaša webkamera, s hodnotami gamma, kontrastu a sýtosti pre jej obraz.
- Widget Shure MV7+ sa zobrazí vpravo, kým je pripojený tento mikrofón.

## Klikanie

Takmer každý widget robí niečo po kliknutí ľavým, pravým a stredným tlačidlom a niekoľko z nich reaguje na posúvanie. Toto je časť, ktorú ľudia prehliadajú: pravé a stredné tlačidlo sú miestom, kde sa skrýva veľa dobrých vecí.

| Widget | Ľavé | Pravé | Stredné / posúvanie |
| --- | --- | --- | --- |
| Ponuka | Ponuka Omarchy | Nový terminál | — |
| Pracovné priestory | Zamerať daný pracovný priestor na tomto monitore | — | Posúvanie: ďalší/predchádzajúci pracovný priestor |
| Hodiny | Vyskakovacie okno kalendára | Prepnúť formát popisku | Stredné: výber časového pásma |
| Svetové hodiny | Panel svetových hodín | Obnoviť | Stredné: obnoviť |
| Počasie | Vyskakovacie okno predpovede | Úplné počasie ako oznámenie | Stredné: obnoviť |
| Zvuk | Panel zvuku | Stlmiť | Stredné: panel · posúvanie: hlasitosť |
| Mikrofón | Stlmiť mikrofón | — | Stredné: panel zvuku · posúvanie: vstupná hlasitosť |
| Sieť | Panel siete | — | — |
| Bluetooth | Panel Bluetooth | Prepnúť rádio | — |
| Displej | Panel displeja | — | Posúvanie: jas |
| Napájanie | Panel napájania | Prepnúť percento batérie | — |
| Médiá | Prehrať/pozastaviť | Vyskakovacie okno s obalom albumu | Stredné: ďalšie · posúvanie: predchádzajúce/ďalšie |
| Agenti | Panel agentov | Spustiť vášho agenta | Stredné: obnoviť používanie |
| Zásobník | Prejdením odkryť zásuvku | Pravým tlačidlom na šípku na správu | — |
| Aktualizácia Omarchy | Spustiť aktualizáciu | — | — |

Nie všetko v tejto tabuľke je na vašom hornom paneli hneď po vybalení. Widget médií (čo práve hrá, s posúvajúcou sa skladbou a interpretom) a widget mikrofónu sú oba zabudované, ale predvolene vypnuté. Pridajte si ich, ak ich chcete, ako je opísané v časti [preusporiadanie panela](#rearranging-the-bar).

## Panely

Kliknutím na ikonu na hornom paneli sa otvorí panel, čo je poriadne vyskakovacie okno s posuvníkmi, zoznamami a navigáciou klávesnicou, a nie popisok. Každý má aj klávesovú skratku, takže nikdy nemusíte mieriť na 16-pixelový glyf:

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

Panely nie sú len údaje na čítanie. Sú miestom, kde vec skutočne urobíte:

- **Zvuk** má hlavný posuvník hlasitosti, výber výstupného zariadenia a mixér pre jednotlivé aplikácie, takže môžete stíšiť tú jednu kartu prehliadača bez toho, aby ste sa dotkli všetkého ostatného.
- **Sieť** vyhľadáva Wi-Fi, zobrazuje silu signálu, pripája a umožňuje vám vybrať poskytovateľa DNS.
- **Bluetooth** uvádza vaše zariadenia s pripojením/odpojením a úrovňami batérie. Spárovanie nového je popísané v časti [zvuk a Bluetooth](#sound-and-bluetooth).
- **Napájanie** zobrazuje nabitie, veľkosť a zdravie vašej batérie a koľko batérie spotreboval posledný spánok. Graficky zobrazuje posledných 24 hodín úrovne batérie a času na napájaní (prejdením na hodinu uvidíte, čo spotrebovala) spolu s časom zapnutej obrazovky. Obmedzuje tiež nabíjanie, aby šetrilo batériu (s jednorazovým dobitím na 100 % na cesty), a prepína profily napájania (pamätá si samostatnú voľbu pre batériu a AC).
- **Displej** zobrazuje jeden displej naraz s jeho jasom, veľkosťou textu, mierkou, rozlíšením a obnovovacou frekvenciou. Pri viac než jednej obrazovke mapa nižšie zobrazuje všetky v ich relatívnych veľkostiach: potiahnutím jedného vedľa druhého ich usporiadate, kliknutím pravým tlačidlom na jeden ho otočíte alebo prepnete celé nastavenie medzi Extend a Mirror. Viac nájdete v časti [monitory](34-monitors.md).
- **Hodiny** otvárajú mesačnú mriežku s číslami týždňov ISO a prechádzaním mesiacov.
- **Svetové hodiny** uchovávajú riadok pre každé mesto s jeho počasím a tým, ako prebieha jeho deň. Vyhľadávanie nájde mestečká aj časové pásma, takže Fort Lauderdale je Fort Lauderdale a nie New York. Ak riadok navrchu uvádza nesprávne mesto, kliknite naň a povedzte, kde ste. Vyberte si miesto v inom časovom pásme a systémové hodiny sa tam presunú tiež, čo sa hodí pri cestovaní. Prejdite na mesto a kliknite na tlačidlo osoby, aby ste povedali, kto tam žije: obyčajné mená alebo `@` GitHub handles, aby ste priniesli aj ich tváre.

Každý panel prijíma aj klávesnicu aj myš: šípky sa pohybujú, `Return` aktivuje, `Tab` prejde na susedný panel a `Esc` zatvorí.

`Super + Ctrl + 1-9` počíta panely zľava doprava v pravej sekcii, pričom preskakuje zásobník, pretože ten nemá vlastný panel. Číslo teda zodpovedá ikone, na ktorú by ste ukázali.

### Tailscale a Dropbox

Ďalšie dva widgety sa na hornom paneli zobrazia, až keď nainštalujete zodpovedajúcu službu z _Install > Service_, a oba robia viac než len hlásia stav. Samotné služby nájdete v časti [komerčné aplikácie a služby](22-commercial-apps-services.md).

Panel **Tailscale** pripája a odpája váš tailnet (súkromnú sieť, ktorú Tailscale vytvára z vašich strojov), prepína medzi účtami a vyberá výstupný uzol, stroj, cez ktorý vaša internetová prevádzka odchádza (v tomto zozname sa zobrazia vaše vlastné stroje aj regióny Mullvad).

Prezerá si aj vaše stroje. Keď je jeden vybraný, `s` naň odosiela súbory cez Taildrop, prenos súborov Tailscale, čo je najrýchlejší spôsob, ako presunúť súbor do telefónu alebo iného notebooku. `c` skopíruje IP stroja, `n` jeho názov a `d` jeho úplný názov DNS. Na každom riadku stroja je aj tlačidlo odoslania, ak radšej klikáte. To isté z terminálu je `omarchy tailscale send <machine> [file...]`. Viac nájdete v časti [sieťovanie](36-networking.md).

Panel **Dropbox** zabezpečuje prihlásenie, zobrazuje, koľko úložiska ste využili, a uvádza nedávno synchronizované súbory.

Odstránením ktorejkoľvek služby sa jej widget odstráni aj z horného panela.

## Zvuk a Bluetooth

Dva panely pokrývajú všetko o tom, čo počujete a čo počuje vás: Zvuk na `Super + Ctrl + A` a Bluetooth na `Super + Ctrl + B`. Oba sa tiež otvárajú z ich ikon na hornom paneli.

### Pripájanie Bluetooth slúchadiel, reproduktorov, myší a klávesníc

1. Prepnite zariadenie do režimu párovania. Zvyčajne je to dlhé stlačenie jeho tlačidla napájania alebo Bluetooth, kým nezačne blikať svetlo.
2. Otvorte panel Bluetooth pomocou `Super + Ctrl + B`. Hneď po otvorení začne vyhľadávať. Ak je Bluetooth vypnuté, najprv ho zapnite v paneli.
3. Nájdite zariadenie v časti _AVAILABLE_ a stlačte _Pair_.

To je všetko. Zariadenie sa presunie do _CONNECTED_ a odvtedy sa samo znova pripojí, keď je zapnuté v blízkosti. Kým je preč, zostáva v paneli pod _PAIRED_, kde ho môžete ručne _Connect_, _Disconnect_ alebo _Forget_, aby ste začali odznova.

Ak zvuk po pripojení slúchadiel naďalej vychádza z notebooku, vyberte ich ako výstup v paneli Zvuk.

### Výber, odkiaľ zvuk vychádza a kam vstupuje

Panel Zvuk má tri časti:

- _OUTPUT_ má hlasitosť a každé miesto, kam môže zvuk ísť: reproduktory notebooku, slúchadlá, monitor cez HDMI, Bluetooth reproduktor. Kliknutím na jedno tam pošlete všetko, vrátane toho, čo už hrá.
- _INPUT_ robí to isté pre mikrofóny.
- _SOURCES_ uvádza každú aplikáciu, ktorá práve vydáva zvuk, s vlastnou hlasitosťou, takže môžete stíšiť jednu kartu prehliadača alebo hru bez toho, aby ste sa dotkli zvyšku. Zobrazí sa len vtedy, keď niečo hrá.

Na klávesnici klávesy hlasitosti a stlmenia robia to, čo by ste čakali, a `Alt` s hlasitosťou nahor alebo nadol sa pohybuje v jemnejších krokoch. `Shift + Mute` preskočí na ďalší výstup, čo je rýchly spôsob prepínania medzi reproduktormi a slúchadlami. Kláves stlmenia mikrofónu stlmí mikrofón.

### Z terminálu

| Príkaz | Čo robí |
| --- | --- |
| `omarchy bluetooth status` | Či je Bluetooth zapnuté a čo je pripojené |
| `omarchy bluetooth on`, `off`, `toggle` | Rádio Bluetooth, zapamätané aj po reštarte |
| `omarchy bluetooth scan` | Hľadať zariadenia v okolí |
| `omarchy bluetooth pair "AirPods Pro"` | Spárovať, dôverovať a pripojiť zariadenie podľa názvu alebo adresy |
| `omarchy bluetooth connect`, `disconnect`, `forget` | To isté ako tlačidlá panela |
| `omarchy audio output switch` | Preskočiť na ďalší výstup |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hlasitosť, alebo `+1` a `-1` pre jemné kroky |
| `omarchy audio input mute` | Stlmiť alebo zrušiť stlmenie mikrofónu |

Ak zvuk alebo Bluetooth prestane úplne fungovať, pozrite si [riešenie problémov](50-troubleshooting.md).

## Indikátory

Malý zhluk v strede je widget indikátorov. Sú to stavové glyfy pre režimy, ktoré ste zapli: nerušiť, nočné svetlo, zaradená [pripomienka](13-reminders.md), aktívne nahrávanie obrazovky a nezaspať, plus červené varovania, kým je zapnuté sudo bez hesla alebo [prihlásenie bez hesla](49-security.md#passwordless-login). Rozsvietia sa, keď je režim aktívny, a inak zostávajú mimo cesty. Prejdite tesne vedľa nich, kde by sedeli neaktívne, a tie sa stlmene zjavia, takže na jeden môžete kliknúť a zapnúť ho bez znalosti jeho klávesovej skratky. Kliknutím na aktívny ho znova vypnete. Ešte jeden je len stavový: vzdialená relácia svieti na červeno, kým je niekto pripojený k tomuto stroju cez gliff. Samotné režimy sú popísané v časti [prepínače](16-toggles-idle-screensaver.md).

Ak by ste ich radšej mali vždy viditeľné, nastavte `alwaysShow` na `true` na položke `omarchy.indicators` v [konfiguračnom súbore](#the-config-file). A ak vám záleží len na niektorých z nich, uveďte tie, ktoré chcete, v `items`: `["Dnd", "Reminder", "NightLight"]`. Môžete mať viac než jeden widget indikátorov, takže rôzne sekcie môžu zobrazovať rôzne podmnožiny.

## Preusporiadanie panela

Nemusíte otvárať konfiguračný súbor, aby ste veci presúvali. Robíte to myšou:

- **Presunúť panel.** Chyťte prázdne miesto na paneli okolo stredu a potiahnite ho k inému okraju obrazovky a panel sa tam presunie. Ľavý, pravý, horný alebo dolný okraj fungujú všetky a každý widget sa prispôsobí (zvislé panely sa vrátia ku kompaktným formám len s ikonami). Kliknutie a podržanie spustí rovnaké potiahnutie.
- **Zmeniť jeho pozadie.** Dvojitým kliknutím ľavým tlačidlom na to isté prázdne miesto cyklicky prepnete pozadie panela z priehľadného cez sklenené až po nepriehľadné.
- **Presunúť widget.** Potiahnite ktorýkoľvek widget, aby ste ho preusporiadali alebo hodili do inej sekcie. Ostatné widgety sa roztiahnu, aby uvoľnili miesto tam, kde pristane.

Stred panela je box: čokoľvek je v ňom, zostáva vycentrované ako jedna skupina a widgety po jeho stranách visia z jeho okrajov. Kým ťaháte widget, box sa zobrazí ako obrys, alebo ako čiara cez panel, keď je prázdny, a môžete ho pustiť doň alebo vedľa neho. Keď by pustenie pristálo v boxe, box sa zväčší, aby widget prijal.

Widget, ktorý chcete mať poruke, ale nie vždy na očiach, môže ísť do zásuvky zásobníka: potiahnite ho na zásobník a zásuvka sa otvorí, aby ho prijala. Sedí tam za ikonami aplikácií, zobrazí sa vždy, keď sa zobrazí zásuvka, a kým je jeho panel hore, drží svoju zásuvku otvorenú. Potiahnite ho späť na panel, aby ste ho vrátili.

Ak radšej vyberáte z ponuky, _Appearance > Menu Bar_ má polohu a _Background_ vyberá, ako sa panel kreslí: _Opaque_, _Glassy_ (priehľadné, s rozmazaným pozadím za ním) alebo _Clear_.

Tie isté veci majú príkazy, čo je to, čo chcete pre nastavenie [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Na úplné pridanie alebo odstránenie widgetu použite príkazy pluginov. `omarchy plugin list` vypíše každý widget, ktorý shell pozná, s jeho id, a potom:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Skrytie panela

`Super + Shift + Space` prepína panel vypnutý a zapnutý. Panely a klávesové skratky naďalej fungujú, len získate späť pixely. Nachádza sa to aj v ponuke pod _Appearance > Menu Bar > Hide_.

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

Každý widget je jedna položka v jednom z piatich polí rozloženia a jeho nastavenia sedia priamo na tejto položke. Neexistuje žiadny samostatný súbor nastavení ani podobjekt `config`. Hodnoty `format`, `formatAlt` (na čo prepne kliknutie pravým tlačidlom) a `verticalFormat` hodín žijú priamo tam na `{ "id": "omarchy.clock" }`.

`center` je box v strede panela: všetko v ňom je vycentrované na obrazovke ako jedna skupina. `centerBegin` a `centerEnd` visia po oboch stranách boxu, vďaka čomu hodiny zostávajú presne v strede, aj keď počasie a odznak aktualizácie prichádzajú a odchádzajú. Vložte viac než jeden widget do `center` a budú vycentrované spolu; nechajte ho prázdne a `centerBegin` a `centerEnd` sa stretnú v strede panela.

Jedno pravidlo, ktoré sa oplatí osvojiť: **keď máte vlastný `shell.json`, počíta sa ten**. Kým si nič neprispôsobíte, shell číta predvolený súbor Omarchy. V okamihu, keď potiahnete widget, spustíte `omarchy bar` alebo súbor upravíte sami, vlastníte ho. Omarchy nezlučuje svoje predvolené hodnoty do vášho súboru, takže nové predvolené widgety v budúcich vydaniach Omarchy sa na vašom paneli neobjavia automaticky. `omarchy bar defaults` vráti dodávané rozloženie, kedykoľvek chcete čistý štít.

Ten istý súbor tiež uchováva vaše časovania nečinnosti na najvyššej úrovni, mimo kľúča `bar`. Pozrite si [nečinnosť](16-toggles-idle-screensaver.md#idle).
