# Horná lišta

Pás pozdĺž hornej časti obrazovky je horná lišta. Zobrazuje vaše pracovné plochy, hodiny a stav zvuku, siete, batérie a ostatných vecí a každá ikona na nej otvára panel, v ktorom tieto veci meníte. Je to jediný kúsok pracovnej plochy, ktorý je vždy na obrazovke, takže sa oplatí vedieť, čo všetky tie malé glyfy robia.

Horná lišta je súčasťou shellu Omarchy, jediného programu, ktorý kreslí aj menu, oznámenia, vyskakovacie okná hlasitosti a jasu a zamykaciu obrazovku. Preto dokonale ladí so všetkým ostatným a preto sa panel otvorí okamžite, namiesto aby sa spúšťala nová aplikácia.

## Čo na nej je predvolene

Horná lišta má tri časti:

- **Vľavo:** logo Omarchy (ktoré otvára menu Omarchy) a indikátory pracovných plôch.
- **V strede:** stavové [indikátory](#indicators), hodiny, Elsewhen (svetové hodiny), počasie a odznak aktualizácie Omarchy.
- **Vpravo:** systémová lišta (ikony z bežiacich aplikácií), rozloženie klávesnice, agenti, bluetooth, zvuk, sieť, displej a napájanie.

![Ľavá časť hornej lišty: logo Omarchy a čísla pracovných plôch](images/top-bar-left.webp)
![Stred hornej lišty: stavové indikátory, hodiny, svetové hodiny a počasie](images/top-bar-center.webp)

![Pravá časť hornej lišty: systémová lišta, potom agenti, bluetooth, zvuk, displej, sieť a napájanie](images/top-bar-right.webp)

Niektoré z nich sa zobrazia len vtedy, keď majú čo povedať:

- Rozloženie klávesnice sa zobrazí len vtedy, ak ste nakonfigurovali viac než jedno rozloženie alebo metódu vstupu.
- Odznak aktualizácie sa zobrazí len vtedy, keď čaká aktualizácia Omarchy.
- Widget kamery sa zobrazí vpravo, kým sa používa vaša webkamera, s gamou, kontrastom a sýtosťou pre jej obraz.
- Widget Shure MV7+ sa zobrazí vpravo, kým je pripojený tento mikrofón.

## Klikanie po lište

Takmer každý widget robí niečo pri kliknutí ľavým, pravým a stredným tlačidlom a niekoľko z nich reaguje na posúvanie. Toto je časť, ktorú ľudia prehliadajú: pravé a stredné tlačidlá sú tie, kde sa skrýva veľa dobrých vecí.

| Widget | Ľavé | Pravé | Stredné / posúvanie |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nový terminál | — |
| Pracovné plochy | Zamerať túto pracovnú plochu na tomto monitore | — | Posúvanie: ďalšia/predchádzajúca pracovná plocha |
| Hodiny | Vyskakovacie okno kalendára | Prepnúť formát popisku | Stredné: výber časového pásma |
| Svetové hodiny | Panel svetových hodín | Obnoviť | Stredné: obnoviť |
| Počasie | Vyskakovacie okno predpovede | Úplné počasie ako oznámenie | Stredné: obnoviť |
| Zvuk | Panel zvuku | Stlmiť | Stredné: panel · posúvanie: hlasitosť |
| Mikrofón | Stlmiť mikrofón | — | Stredné: panel zvuku · posúvanie: vstupná hlasitosť |
| Sieť | Panel siete | — | — |
| Bluetooth | Panel Bluetooth | Prepnúť rádio | — |
| Displej | Panel displeja | — | Posúvanie: jas |
| Napájanie | Panel napájania | Prepnúť percento batérie | — |
| Médiá | Prehrať/pozastaviť | Vyskakovacie okno s obalom | Stredné: ďalšie · posúvanie: predch./ďalšie |
| Agenti | Panel agentov | Spustiť vášho agenta | Stredné: obnoviť využitie |
| Systémová lišta | Prejdením myšou odhaliť zásuvku | Pravé kliknutie na šípku pre správu | — |
| Aktualizácia Omarchy | Spustiť aktualizáciu | — | — |

Nie všetko v tejto tabuľke je na vašej hornej lište hneď po vybalení. Widget médií (čo sa práve hrá, s posúvajúcou sa skladbou a interpretom) aj widget mikrofónu sú zabudované, ale predvolene vypnuté. Pridajte si ich, ak ich chcete, ako je popísané v časti [preskupovanie lišty](#rearranging-the-bar).

## Panely

Kliknutím na ikonu na hornej lište sa otvorí panel, ktorý je riadnym vyskakovacím oknom s posuvníkmi, zoznamami a navigáciou klávesnicou, a nie popisom. Každý z nich má aj klávesovú skratku, takže nikdy nemusíte mieriť na 16-pixelový glyf:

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
| `Super + Ctrl + 1-9` | Prepnúť n-tý panel v pravej časti |

Bluetooth, Zvuk, Displej a Napájanie sú aj v menu Omarchy pod _Nastavenie > Hardvér_ a Wi-Fi pod _Nastavenie > Sieť_, vždy dovtedy, kým je ich ikona na lište.

Panely nie sú len na čítanie. Práve v nich vec skutočne urobíte:

- **Zvuk** má hlavný posuvník hlasitosti, výber výstupného zariadenia a mixér pre jednotlivé aplikácie, takže môžete stíšiť tú jednu kartu prehliadača bez toho, aby ste zasiahli do všetkého ostatného.
- **Sieť** vyhľadáva Wi-Fi, zobrazuje silu signálu, pripája sa a umožňuje vám vybrať poskytovateľa DNS.
- **Bluetooth** uvádza vaše zariadenia s pripojením/odpojením a úrovňami batérie. Spárovanie nového zariadenia je popísané v časti [zvuk a Bluetooth](#sound-and-bluetooth).
- **Napájanie** zobrazuje nabitie, veľkosť a zdravie vašej batérie a koľko batérie spotreboval posledný spánok. Graficky znázorňuje posledných 24 hodín úrovne batérie a času na napájaní (prejdením myšou nad hodinou uvidíte, čo spotrebovala) spolu s časom zapnutej obrazovky. Takisto obmedzuje nabíjanie, aby šetrilo batériu (s jednorazovým dobitím na 100 % pre prípad, keď cestujete), a prepína profily napájania (pamätá si samostatnú voľbu pre batériu a pre AC).
- **Displej** zobrazuje jeden displej naraz s jeho jasom, veľkosťou textu, mierkou, rozlíšením a obnovovacou frekvenciou. Pri viac než jednej obrazovke mapa nižšie zobrazuje všetky v ich relatívnych veľkostiach: potiahnutím jednej vedľa druhej ich usporiadate, pravým kliknutím na jednu ju otočíte, alebo prepnete celé nastavenie medzi režimami Rozšíriť a Zrkadliť. Viac nájdete v časti [monitory](34-monitors.md).
- **Hodiny** otvárajú mesačnú mriežku s číslami týždňov podľa ISO a prepínaním mesiacov.
- **Svetové hodiny** uchovávajú riadok pre každé mesto s jeho počasím a tým, ako sa mu darí počas dňa. Vyhľadávanie nájde mestečká aj časové pásma, takže Fort Lauderdale je Fort Lauderdale a nie New York. Ak riadok navrchu uvádza nesprávne mesto, kliknite naň a povedzte, kde ste. Vyberte si niekde v inom časovom pásme a systémové hodiny sa tam presunú tiež, čo sa hodí, keď cestujete. Prejdite myšou nad mesto a kliknite na tlačidlo osoby, aby ste povedali, kto tam žije: jednoduché mená alebo identifikátory GitHub začínajúce znakom `@`, aby ste priniesli aj ich tváre.

Každý panel prijíma aj klávesnicu, nielen myš: šípky sa pohybujú, `Return` aktivuje, `Tab` prejde na susedný panel a `Esc` zatvorí.

`Super + Ctrl + 1-9` počíta panely zľava doprava v pravej časti, pričom vynecháva systémovú lištu, pretože tá nemá vlastný panel. Číslo teda zodpovedá ikone, na ktorú by ste ukázali.

### Tailscale a Dropbox

Ďalšie dva widgety sa na hornej lište zobrazia až vtedy, keď nainštalujete zodpovedajúcu službu z _Inštalovať > Služba_, a oba robia viac než len hlásia stav. Samotné služby nájdete v časti [komerčné aplikácie a služby](22-commercial-apps-services.md).

Panel **Tailscale** pripája a odpája vašu tailnet (súkromnú sieť, ktorú Tailscale vytvára z vašich počítačov), prepína medzi účtami a vyberá výstupný uzol, počítač, cez ktorý odchádza vaša internetová prevádzka (v tomto zozname sa zobrazia vaše vlastné počítače aj regióny Mullvad).

Takisto prechádza vaše počítače. Keď je jeden vybraný, kláves `s` mu odošle súbory cez Taildrop, prenos súborov od Tailscale, čo je najrýchlejší spôsob, ako presunúť súbor do telefónu alebo iného notebooku. Kláves `c` skopíruje IP adresu počítača, `n` jeho názov a `d` jeho úplný názov DNS. Na každom riadku počítača je aj tlačidlo odoslania, ak radšej klikáte. To isté z terminálu je `omarchy tailscale send <machine> [file...]`. Viac nájdete v časti [sieťovanie](36-networking.md).

Panel **Dropbox** rieši prihlásenie, zobrazuje, koľko úložiska ste využili, a uvádza nedávno synchronizované súbory.

Odstránením ktorejkoľvek služby sa jej widget vráti späť z hornej lišty.

## Zvuk a Bluetooth

Dva panely pokrývajú všetko o tom, čo počujete a čo počuje vás: Zvuk na `Super + Ctrl + A` a Bluetooth na `Super + Ctrl + B`. Oba sa otvárajú aj z ich ikon na hornej lište.

### Pripájanie slúchadiel, reproduktorov, myší a klávesníc Bluetooth

1. Prepnite zariadenie do režimu párovania. Zvyčajne je to dlhé stlačenie jeho tlačidla napájania alebo Bluetooth, kým nezačne blikať kontrolka.
2. Otvorte panel Bluetooth pomocou `Super + Ctrl + B`. Hneď po otvorení začne vyhľadávať. Ak je Bluetooth vypnuté, najprv ho v paneli zapnite.
3. Nájdite zariadenie pod _DOSTUPNÉ_ a stlačte _Spárovať_.

To je všetko. Zariadenie sa presunie nahor pod _PRIPOJENÉ_ a odvtedy sa samo znova pripojí, keď ho zapnete v blízkosti. Kým je preč, zostáva v paneli pod _SPÁROVANÉ_, kde ho môžete ručne _Pripojiť_, _Odpojiť_ alebo _Zabudnúť_, aby ste začali odznova.

Ak po pripojení slúchadiel stále vychádza zvuk z notebooku, vyberte ich ako výstup v paneli Zvuk.

### Výber, odkiaľ zvuk vychádza a kam ide

Panel Zvuk má tri časti:

- _VÝSTUP_ má hlasitosť a každé miesto, kam môže zvuk ísť: reproduktory notebooku, slúchadlá, monitor cez HDMI, reproduktor Bluetooth. Kliknutím na jedno tam pošlete všetko, vrátane toho, čo už hrá. AirPods s potlačením hluku tu tiež zobrazujú svoju batériu a tri režimy počúvania: _Bezhlukový_ blokuje okolitý svet, _Adaptívny_ sa mu prispôsobuje a _Transparentný_ ho prepúšťa dnu.
- _VSTUP_ robí to isté pre mikrofóny.
- _ZDROJE_ uvádzajú každú aplikáciu, ktorá práve vydáva zvuk, s jej vlastnou hlasitosťou, takže môžete stíšiť jednu kartu prehliadača alebo hru bez toho, aby ste zasiahli do ostatných. Zobrazí sa len vtedy, kým sa niečo hrá.

Na klávesnici robia klávesy hlasitosti a stlmenia to, čo by ste čakali, a `Alt` spolu so zvýšením alebo znížením hlasitosti sa pohybuje v jemnejších krokoch. `Shift + Mute` preskočí na ďalší výstup, čo je rýchly spôsob, ako prepínať medzi reproduktormi a slúchadlami. Kláves stlmenia mikrofónu stlmí mikrofón.

### Z terminálu

| Príkaz | Čo robí |
| --- | --- |
| `omarchy bluetooth status` | Či je Bluetooth zapnuté a čo je pripojené |
| `omarchy bluetooth on`, `off`, `toggle` | Rádio Bluetooth, zapamätané aj po reštartoch |
| `omarchy bluetooth scan` | Vyhľadať zariadenia v okolí |
| `omarchy bluetooth pair "AirPods Pro"` | Spárovať, dôverovať a pripojiť zariadenie, podľa názvu alebo adresy |
| `omarchy bluetooth connect`, `disconnect`, `forget` | To isté ako tlačidlá v paneli |
| `omarchy audio output switch` | Prejsť na ďalší výstup |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hlasitosť, alebo `+1` a `-1` pre jemné kroky |
| `omarchy audio input mute` | Stlmiť alebo zrušiť stlmenie mikrofónu |

Ak zvuk alebo Bluetooth prestane fungovať úplne, pozrite si [riešenie problémov](50-troubleshooting.md).

## Indikátory

Malý zhluk v strede je widget indikátorov. Sú to stavové glyfy pre režimy, ktoré ste zapli: nerušiť, nočné svetlo, zaradená [pripomienka](13-reminders.md), aktívne nahrávanie obrazovky a zostať bdelý, plus varovania, vo väčšine tém červenou, kým je zapnuté sudo bez hesla alebo [prihlásenie bez hesla](49-security.md#passwordless-login). Rozsvietia sa, keď je režim aktívny, a inak zostávajú mimo cesty. Prejdite myšou hneď vedľa nich, tam, kde by sedeli tie neaktívne, a tie sa stlmene zobrazia, takže môžete kliknúť na jeden a zapnúť ho bez toho, aby ste poznali jeho klávesovú skratku. Kliknutím na aktívny ho znova vypnete. Ešte jeden je len stavový: vzdialená relácia sa rozsvieti načerveno, kým je niekto pripojený k tomuto počítaču cez gliff. Samotné režimy sú popísané v časti [prepínače](16-toggles-idle-screensaver.md).

Kým [Omarchy Dictation](15-text-extraction-dictation.md) počúva, na lište sa zobrazí mikrofón. Kliknutím naň zastavíte nahrávanie a vložíte text.

Ak by ste radšej chceli, aby boli vždy viditeľné, nastavte `alwaysShow` na `true` pri položke `omarchy.indicators` v [konfiguračnom súbore](#the-config-file). A ak vám záleží len na niektorých z nich, uveďte tie, ktoré chcete, v `items`: `["Dnd", "Reminder", "NightLight"]`. Widgetov indikátorov môžete mať viac než jeden, takže rôzne časti môžu zobrazovať rôzne podmnožiny.

## Preskupovanie lišty

Na presúvanie vecí nemusíte otvárať konfiguračný súbor. Robíte to myšou:

- **Presunúť lištu.** Chyťte prázdne miesto na lište okolo stredu a potiahnite ho smerom k inému okraju obrazovky a lišta sa tam presunie. Ľavý, pravý, horný aj dolný okraj fungujú a každý widget sa prispôsobí (zvislé lišty sa vrátia ku kompaktným formám len s ikonami). Kliknutie a podržanie spustí rovnaké potiahnutie.
- **Zmeniť jej pozadie.** Dvojitým kliknutím ľavým tlačidlom na to isté prázdne miesto prepínate pozadie lišty z priehľadného na sklené až po nepriehľadné.
- **Presunúť widget.** Potiahnutím ľubovoľného widgetu ho preusporiadate alebo hodíte do inej časti. Ostatné widgety sa rozostúpia, aby uvoľnili miesto tam, kde pristane.

Stred lišty je box: čokoľvek je v ňom, zostáva vycentrované ako jedna skupina a widgety po jeho stranách visia z jeho okrajov. Kým ťaháte widget, box sa zobrazí ako obrys, alebo ako čiara cez lištu, keď je prázdny, a môžete ho pustiť doň alebo vedľa neho. Keď by pustenie pristálo v boxe, box sa zväčší, aby widget prijal.

Widget, ktorý chcete mať poruke, ale nie vždy na očiach, môže ísť do zásuvky systémovej lišty: potiahnite ho na systémovú lištu a zásuvka sa otvorí, aby ho prijala. Sedí tam za ikonami aplikácií, zobrazí sa vždy, keď sa zobrazí zásuvka, a kým je jeho panel otvorený, necháva svoju zásuvku otvorenú. Potiahnutím späť von na lištu ho vrátite späť.

Ak si radšej vyberáte z menu, _Vzhľad > Lišta_ má polohu a _Pozadie_ vyberá, ako sa lišta kreslí: _Nepriehľadné_, _Sklené_ (priehľadné, s rozostreným pozadím za ním) alebo _Priehľadné_.

Tie isté veci majú príkazy, čo je to, čo chcete pre nastavenie [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Ak chcete widget úplne pridať alebo odstrániť, použite príkazy pluginov. `omarchy plugin list` vypíše každý widget, ktorý shell pozná, spolu s jeho id, a potom:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Panel úloh alebo lišta ponúk

Ďalšie tri widgety sú zabudované a predvolene vypnuté, pre lištu, ktorá funguje ako tá na počítači, z ktorého ste prišli. Zobrazujú sa na lište pozdĺž hornej alebo dolnej časti.

| Widget | Čo to je | Ako ho zapnúť |
| --- | --- | --- |
| Zoznam okien | Okná pracovnej plochy podľa ikony a názvu. Kliknutím na jedno ho zameráte, alebo minimalizujete to, v ktorom ste; kliknutie stredným tlačidlom ho zatvorí | `omarchy plugin enable omarchy.window-list` |
| Lišta ponúk | Ponuky pre aplikáciu, v ktorej ste, a jej okná, a jedna pre systém, keď menu Omarchy nie je na lište | `omarchy plugin enable omarchy.menu-bar` |
| Titulok obrazovky | Verzia Omarchy a voľná pamäť | `omarchy plugin enable omarchy.screen-title` |

Zoznam okien a lišta ponúk tiež prinášajú minimalizované okná späť. Bez ktoréhokoľvek z nich sa dok, ktorý je vypnutý, ukáže, kým je okno minimalizované.

Menu Omarchy môže vedľa svojho loga niesť slovo, napríklad Start:

```bash
omarchy bar set omarchy.menu label Start
```

Menu sa otvára v strede obrazovky. Ak chcete, aby sa namiesto toho otváralo pri svojom tlačidle, ako to robí ponuka Štart:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Skrytie lišty

`Super + Shift + Space` prepína lištu vypnutú a znova zapnutú. Panely a klávesové skratky fungujú ďalej, len získate späť pixely. Je to aj v menu pod _Vzhľad > Lišta > Skryť_.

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

Každý widget je jedna položka v jednom z piatich polí rozloženia a jeho nastavenia sedia priamo na tejto položke. Neexistuje žiadny samostatný súbor nastavení a žiadny podobjekt `config`. Hodinové `format`, `formatAlt` (na čo prepína pravé kliknutie) a `verticalFormat` žijú všetky priamo tam na `{ "id": "omarchy.clock" }`.

`center` je box v strede lišty: všetko v ňom je vycentrované na obrazovke ako jedna skupina. `centerBegin` a `centerEnd` visia z oboch strán boxu, čo je spôsob, ako hodiny zostávajú presne v strede, aj keď počasie a odznak aktualizácie prichádzajú a odchádzajú. Vložte do `center` viac než jeden widget a budú vycentrované spolu; nechajte ho prázdny a `centerBegin` a `centerEnd` sa stretnú v strede lišty.

Jedno pravidlo, ktoré sa oplatí si osvojiť: **keď máte vlastný `shell.json`, počíta sa ten**. Kým si nič neprispôsobíte, shell číta predvolený súbor Omarchy. V okamihu, keď potiahnete widget, spustíte `omarchy bar` alebo súbor upravíte sami, patrí vám. Omarchy nezlučuje svoje predvolené hodnoty do vášho súboru, takže nové predvolené widgety v budúcich vydaniach Omarchy sa na vašej lište neobjavia automaticky. `omarchy bar defaults` vráti dodávané rozloženie späť, kedykoľvek chcete čistý štít.

Ten istý súbor uchováva aj vaše časy nečinnosti na najvyššej úrovni, mimo kľúča `bar`. Pozrite si [nečinnosť](16-toggles-idle-screensaver.md#idle).
