# Horný panel

Pás pozdĺž hornej časti obrazovky je panel Omarchy. Nie je to nejaký stavový panel prilepený navyše, ale súčasť shellu Omarchy, jediného dlho bežiaceho procesu Quickshell, ktorý vykresľuje aj menu, oznámenia, vyskakovacie okná OSD a uzamknutú obrazovku. Preto perfektne ladí so všetkým ostatným a preto sa panel otvorí okamžite, namiesto toho, aby spúšťal novú aplikáciu.

Je to tiež jediná časť pracovnej plochy, ktorá je vždy na obrazovke, takže sa oplatí vedieť, čo všetky tie malé glyfy robia.

## Čo je na ňom predvolene

Panel má tri časti. Vľavo sedí logo Omarchy (spúšťač menu) a indikátory pracovných plôch. V strede máte indikátory stavu, hodiny, Elsewhen (svetové hodiny), počasie a odznak aktualizácie Omarchy. Vpravo: systémový zásobník, rozloženie klávesnice (keď je nakonfigurované viac ako jedno rozloženie alebo metóda vstupu), agenti, bluetooth, zvuk, sieť, displej a napájanie.

Niektoré z nich sa zobrazia, len keď majú čo povedať. Rozloženie klávesnice sa zobrazí, len ak ste nakonfigurovali viac ako jedno rozloženie alebo metódu vstupu. Odznak aktualizácie sa zobrazí, len keď čaká aktualizácia Omarchy. Vpravo sedia ešte dva ďalšie widgety a zobrazia sa, len keď sa uplatnia: widget kamery, kým sa používa vaša webkamera, s hodnotami gamma, kontrastu a sýtosti pre jej obraz, a widget Shure MV7+, kým je zapojený tento mikrofón.

## Klikanie dookola

Takmer každý widget niečo urobí pri kliknutí ľavým, pravým a stredným tlačidlom a niekoľko z nich reaguje na rolovanie. Toto je časť, ktorú ľudia prehliadnu — za pravým a stredným tlačidlom sa skrýva veľa dobrých vecí.

| Widget | Ľavé tlačidlo | Pravé tlačidlo | Stredné tlačidlo / rolovanie |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nový terminál | — |
| Pracovné plochy | Zamerať danú pracovnú plochu na tomto monitore | — | Rolovanie: ďalšia/predchádzajúca pracovná plocha |
| Hodiny | Vyskakovací kalendár | Prepnúť formát popisku | Stredné tlačidlo: výber časového pásma |
| Svetové hodiny | Panel svetových hodín | Obnoviť | Stredné tlačidlo: obnoviť |
| Počasie | Vyskakovacia predpoveď | Úplné počasie ako oznámenie | Stredné tlačidlo: obnoviť |
| Zvuk | Panel zvuku | Stlmiť | Stredné tlačidlo: panel · rolovanie: hlasitosť |
| Mikrofón | Stlmiť mikrofón | — | Stredné tlačidlo: panel zvuku · rolovanie: vstupná hlasitosť |
| Sieť | Panel siete | — | — |
| Bluetooth | Panel Bluetooth | Prepnúť bezdrôtový modul | — |
| Displej | Panel displeja | — | Rolovanie: jas |
| Napájanie | Panel napájania | Prepnúť percentá batérie | — |
| Médiá | Prehrať/pozastaviť | Vyskakovací obrázok obalu | Stredné tlačidlo: ďalšie · rolovanie: predchádzajúce/ďalšie |
| Agenti | Panel agentov | Spustiť vášho agenta | Stredné tlačidlo: obnoviť využitie |
| Zásobník | Prejdením myšou odhaliť zásuvku | Pravé tlačidlo na šípke na správu | — |
| Aktualizácia Omarchy | Spustiť aktualizáciu | — | — |

Nie všetko v tejto tabuľke máte na paneli hneď od začiatku. Widget médií (MPRIS now-playing, s rolujúcou skladbou a interpretom) aj widget mikrofónu sú zabudované, ale predvolene vypnuté — pridajte si ich, ak ich chcete, ako je opísané nižšie.

## Panely

Kliknutím na ikonu na paneli sa otvorí panel, čo je riadne vyskakovacie okno s posuvníkmi, zoznamami a navigáciou klávesnicou, a nie popisok. Každý má aj klávesovú skratku, takže nikdy nemusíte mieriť na 16-pixelový glyf:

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

Panely nie sú len výpisy. Práve v nich danú vec skutočne urobíte:

- **Zvuk** má hlavný posuvník hlasitosti, výber výstupného zariadenia a mixér pre jednotlivé aplikácie, takže môžete stíšiť práve tú jednu kartu prehliadača bez toho, aby ste sa dotkli všetkého ostatného.
- **Sieť** vyhľadáva Wi-Fi, ukazuje silu signálu, pripája sa a umožňuje vám vybrať poskytovateľa DNS.
- **Bluetooth** uvádza vaše zariadenia s pripojením/odpojením a úrovňami batérie.
- **Napájanie** ukazuje nabitie, veľkosť a zdravie vašej batérie, graficky znázorňuje posledných 24 hodín úrovne batérie a času na napájaní (prejdením myšou nad hodinou uvidíte, čo spotrebovala) spolu s časom zapnutej obrazovky, ukazuje, koľko batérie spotreboval posledný spánok, obmedzuje nabíjanie, aby šetrilo batériu (s jednorazovým dobitím na 100 % na prípad, keď cestujete), a prepína profily napájania (pamätá si osobitnú voľbu pre batériu a pre AC).
- **Displej** ukazuje vždy jeden displej, s jeho jasom, veľkosťou textu, mierkou, rozlíšením a obnovovacou frekvenciou. Pri viac ako jednej obrazovke mapa nižšie ukazuje všetky v ich relatívnych veľkostiach: potiahnutím jednej vedľa druhej ich usporiadate, kliknutím pravým tlačidlom na jednu ju otočíte, alebo prepnete celú zostavu medzi režimami Extend a Mirror. Hlbší príbeh nájdete v časti [monitory](33-monitors.md).
- **Hodiny** otvoria mriežku mesiaca s číslami týždňov podľa ISO a prechádzaním medzi mesiacmi.
- **Svetové hodiny** uchovávajú riadok pre každé mesto, s jeho počasím a tým, ako sa mu darí počas dňa. Vyhľadávanie nájde mestá aj obce, ako aj časové pásma, takže Fort Lauderdale je Fort Lauderdale a nie New York. Ak riadok navrchu uvádza nesprávne mesto, kliknite naň a povedzte, kde ste; vyberte miesto v inom časovom pásme a systémové hodiny sa tam presunú tiež, čo sa hodí pri cestovaní. Prejdite myšou nad mesto a kliknite na tlačidlo osoby, aby ste uviedli, kto tam žije — obyčajné mená, alebo `@` GitHub používateľské mená, aby ste so sebou priniesli aj ich tváre.

Každý panel prijíma klávesnicu rovnako ako myš: šípky presúvajú, Return aktivuje, Tab prejde na susedný panel a Escape zatvorí.

`Super + Ctrl + 1-9` počíta panely zľava doprava v pravej časti, pričom preskakuje zásobník, pretože ten nemá vlastný panel. Číslo tak zodpovedá ikone, na ktorú by ste ukázali.

### Tailscale a Dropbox

Ďalšie dva widgety sa na paneli zobrazia, až keď nainštalujete zodpovedajúcu službu z **Inštalovať → Služba**, a o oboch sa oplatí vedieť, pretože robia viac než len hlásia stav.

Panel **Tailscale** pripája a odpája tailnet, prepína medzi účtami a vyberá výstupný uzol (v tomto zozname sa zobrazia vaše vlastné stroje aj regióny Mullvad). Prechádza aj vaše stroje — a keď je jeden vybraný, `s` mu pošle súbory cez Taildrop, čo je najrýchlejší spôsob, ako presunúť súbor do telefónu alebo iného notebooku. `c` skopíruje IP stroja, `n` jeho názov a `d` jeho úplný názov DNS. Na každom riadku stroja je aj tlačidlo na odoslanie, ak radšej klikáte. To isté z terminálu je `omarchy tailscale send <machine> [file...]`.

Panel **Dropbox** zabezpečuje prihlásenie, ukazuje, koľko úložiska ste využili, a uvádza nedávno synchronizované súbory.

Odstránením ktorejkoľvek služby sa jej widget z panela zase odstráni.

## Indikátory

Malý zhluk v strede je widget indikátorov. Sú to stavové glyfy pre režimy, ktoré ste zapli: nerušiť, nočné svetlo, [pripomienka](09-reminders.md) vo fronte, aktívne nahrávanie obrazovky a zostať hore, plus červené varovania, kým je zapnuté sudo bez hesla alebo [prihlásenie bez hesla](48-security.md#passwordless-login). Rozsvietia sa, keď je režim aktívny, a inak zostávajú bokom — prejdite myšou tesne vedľa nich, tam, kde by sedeli neaktívne, aby ste na ne nazreli. Kliknutím na indikátor daný režim prepnete. Ešte jeden je len na stav: vzdialená relácia sa rozsvieti načerveno, kým je niekto pripojený k tomuto stroju cez gliff.

Ak by ste radšej mali, aby boli vždy viditeľné, nastavte `alwaysShow` na `true` na widgete. A ak vám záleží len na niektorých z nich, uveďte tie, ktoré chcete, v `items`: `["Dnd", "Reminder", "NightLight"]`. Môžete mať viac ako jeden widget indikátorov, takže rôzne časti môžu ukazovať rôzne podmnožiny.

## Preskupovanie panela

Panel sa nakonfiguruje sám. Nemusíte otvárať konfiguračný súbor, aby ste veci presunuli.

Chyťte prázdne miesto na paneli okolo stredu a potiahnite ho k inému okraju obrazovky a panel sa tam presunie — doľava, doprava, hore alebo dole, všetko funguje a každý widget sa prispôsobí (zvislé panely sa vrátia ku kompaktným formám len s ikonami). Kliknutie a podržanie spustí rovnaké ťahanie. Dvojitým kliknutím ľavým tlačidlom na to isté prázdne miesto prepnete pozadie panela z priehľadného na sklenené a na nepriehľadné. A potiahnutím ktoréhokoľvek widgetu ho preusporiadate alebo hodíte do inej časti; ostatné widgety sa rozostúpia, aby urobili miesto tam, kde pristane.

Stred panela je box: čokoľvek je v ňom, zostáva vycentrované ako jedna skupina a widgety po jeho stranách visia na jeho okrajoch. Kým ťaháte widget, box sa zobrazuje ako obrys, alebo ako čiara naprieč panelom, keď je prázdny, a môžete ho pustiť doň alebo vedľa neho. Keď by pustenie pristálo v boxe, box narastie, aby widget prijal.

Widget, ktorý chcete mať poruke, ale nie vždy na očiach, môže ísť do zásuvky zásobníka: potiahnite ho na zásobník a zásuvka sa otvorí, aby ho prijala. Sedí tam za ikonami aplikácií, zobrazí sa vždy, keď sa zobrazí zásuvka, a kým je jeho panel hore, nechá svoju zásuvku otvorenú. Potiahnite ho späť na panel, aby ste ho vrátili.

Ak si radšej vyberáte z menu, **Vzhľad → Panel menu** má polohu a **Pozadie panela** vyberá, ako sa panel vykresľuje: **Nepriehľadný panel**, **Sklenený panel** (priehľadný, s rozostrením toho, čo je za ním) alebo **Priehľadný panel**.

Tie isté veci majú príkazy, čo je to, čo chcete pre nastavenie [dotfiles](31-dotfiles.md):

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

## Skrytie panela

`Super + Shift + Space` prepína panel vypnutý a zase zapnutý bez toho, aby zabilo shell — panely a klávesové skratky fungujú ďalej, len získate späť pixely. Je to aj v menu pod **Vzhľad → Panel menu → Skryť panel**.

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

Každý widget je jedna položka v jednom z piatich polí rozloženia a jeho nastavenia sedia priamo na tejto položke — nie je žiadny samostatný súbor nastavení a žiadny podobjekt `config`. Hodinové `format`, `formatAlt` (to, na čo prepína kliknutie pravým tlačidlom) a `verticalFormat` žijú všetky priamo tam na `{ "id": "omarchy.clock" }`.

`center` je box v strede panela: všetko v ňom je vycentrované na obrazovke ako jedna skupina. `centerBegin` a `centerEnd` visia na oboch stranách boxu, vďaka čomu hodiny zostávajú presne v strede, aj keď počasie a odznak aktualizácie prichádzajú a odchádzajú. Dajte do `center` viac ako jeden widget a budú vycentrované spolu; nechajte ho prázdny a `centerBegin` a `centerEnd` sa stretnú v strede panela.

Jedno pravidlo, ktoré sa oplatí osvojiť si: **keď už máte vlastný `shell.json`, je kanonický**. Kým si nič neprispôsobíte, shell číta predvolený súbor Omarchy. V okamihu, keď potiahnete widget, spustíte `omarchy bar` alebo sami upravíte súbor, vlastníte ho — nie je žiadne hlboké zlučovanie, takže nové predvolené widgety v budúcich vydaniach Omarchy sa na vašom paneli automaticky nezobrazia. `omarchy bar defaults` vráti dodávané rozloženie, kedykoľvek chcete čistý štít.

Ten istý súbor uchováva aj vaše načasovania nečinnosti na najvyššej úrovni, mimo kľúča `bar`: `idle.screensaver` a `idle.lock`, obe v sekundách odvtedy, čo ste prešli do nečinnosti. Predvolený šetrič obrazovky sa tak spustí po 150 sekundách a zámok po 300.
