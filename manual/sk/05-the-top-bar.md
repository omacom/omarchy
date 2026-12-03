# Horný panel

Pruh pozdĺž hornej časti obrazovky je panel Omarchy. Nie je to prišróbovaný stavový pruh, ale súčasť shellu Omarchy, jediného dlho bežiaceho procesu Quickshell, ktorý kreslí aj menu, oznámenia, vyskakovacie okná OSD a uzamykaciu obrazovku. Preto dokonale ladí so všetkým ostatným a preto sa panel otvorí okamžite, namiesto spúšťania novej aplikácie.

Je to zároveň jediná časť pracovnej plochy, ktorá je vždy na obrazovke, takže sa oplatí vedieť, čo robia všetky tie malé glyfy.

## Čo je na ňom predvolene

Panel má tri časti. Vľavo sedí logo Omarchy (spúšťač menu) a indikátory pracovných plôch. V strede máte indikátory stavu, hodiny, Elsewhen (svetové hodiny), počasie a odznak aktualizácie Omarchy. Vpravo: systémový zásobník, rozloženie klávesnice (keď je nakonfigurované viac než jedno rozloženie alebo metóda vstupu), agenti, bluetooth, sieť, zvuk, displej a napájanie.

Niektoré z nich sa zobrazia, len keď majú čo povedať. Rozloženie klávesnice sa objaví, len ak ste nakonfigurovali viac než jedno rozloženie alebo metódu vstupu. Odznak aktualizácie sa objaví, len keď čaká aktualizácia Omarchy.

## Klikanie

Takmer každý widget niečo robí pri ľavom, pravom a strednom kliknutí a niekoľko reaguje na posúvanie. Toto je časť, ktorú ľudia prehliadajú — práve pod pravým a stredným tlačidlom sa skrýva veľa dobrých vecí.

| Widget | Ľavé | Pravé | Stredné / posúvanie |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nový terminál | — |
| Pracovné plochy | Zamerať tú pracovnú plochu na tomto monitore | — | Posúvanie: ďalšia/predchádzajúca pracovná plocha |
| Hodiny | Vyskakovacie okno kalendára | Prepnúť formát popisku | Stredné: výber časového pásma |
| Svetové hodiny | Panel svetových hodín | Obnoviť | Stredné: obnoviť |
| Počasie | Vyskakovacie okno predpovede | Úplné počasie ako oznámenie | Stredné: obnoviť |
| Zvuk | Panel zvuku | Stlmiť | Stredné: panel · posúvanie: hlasitosť |
| Mikrofón | Stlmiť mikrofón | — | Stredné: panel zvuku · posúvanie: vstupná hlasitosť |
| Sieť | Panel siete | — | — |
| Bluetooth | Panel Bluetooth | Prepnúť rádio | — |
| Displej | Panel displeja | — | Posúvanie: jas |
| Napájanie | Panel napájania | Prepnúť percento batérie | — |
| Médiá | Prehrať/pozastaviť | Vyskakovacie okno obalu | Stredné: ďalšie · posúvanie: predch./ďalšie |
| Agenti | Panel agentov | Spustiť vášho agenta | Stredné: obnoviť využitie |
| Zásobník | Prejdením myšou odhaliť zásuvku | Pravé na šípke pre správu | — |
| Aktualizácia Omarchy | Spustiť aktualizáciu | — | — |

Nie všetko v tej tabuľke je na vašom paneli hneď po vybalení. Widget médií (MPRIS práve prehrávané, s posúvajúcou sa skladbou a interpretom) aj widget mikrofónu sú vstavané, ale predvolene vypnuté — pridajte si ich, ak ich chcete, ako je popísané nižšie.

## Panely

Kliknutím na ikonu panela sa otvorí panel, čo je poriadne vyskakovacie okno s posuvníkmi, zoznamami a navigáciou klávesnicou, nie popisek. Každý má aj klávesovú skratku, takže nikdy nemusíte mieriť na 16-pixelový glyf:

| Skratka | Panel |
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

Panely nie sú len výpisy. Práve v nich vec skutočne urobíte:

- **Zvuk** má hlavný posuvník hlasitosti, výber výstupného zariadenia a mixér pre jednotlivé aplikácie, takže môžete stíšiť tú jednu kartu prehliadača bez toho, aby ste sa dotkli všetkého ostatného.
- **Sieť** vyhľadáva Wi-Fi, ukazuje silu signálu, pripája a umožní vám vybrať poskytovateľa DNS.
- **Bluetooth** uvádza vaše zariadenia s pripojením/odpojením a úrovňami batérie.
- **Napájanie** ukazuje štatistiky batérie, graf posledných 24 hodín úrovne batérie a času na napájaní (prejdite myšou nad hodinu, aby ste videli, čo spotrebovala) spolu s časom zapnutej obrazovky, obmedzuje nabíjanie, aby šetrilo batériu, prepína profily napájania (pamätá si samostatnú voľbu pre batériu a AC) a vypíše niektoré systémové informácie.
- **Displej** nesie posuvník jasu, veľkosť textu, predvoľby škálovania monitora a — keď máte viac než jednu obrazovku — ovládacie prvky pre jednotlivé monitory. Pozrite si [monitory](33-monitors.md) pre hlbší príbeh.
- **Hodiny** otvoria mriežku mesiaca s číslami týždňov ISO a krokovaním po mesiacoch.
- **Svetové hodiny** majú riadok pre každé mesto, s jeho počasím a tým, ako prebieha jeho deň. Vyhľadávanie nájde mestečká aj časové pásma, takže Fort Lauderdale je Fort Lauderdale a nie New York. Ak riadok navrchu uvádza nesprávne mesto, kliknite naň a povedzte, kde ste; vyberte si niekde v inom časovom pásme a systémové hodiny sa tam presunú tiež, čo je užitočné, keď cestujete. Prejdite myšou nad mesto a kliknite na tlačidlo osoby, aby ste povedali, kto tam žije — obyčajné mená, alebo popisovače `@` GitHub, aby ste so sebou priniesli aj ich tváre.

Každý panel prijíma klávesnicu rovnako ako myš: šípky posúvajú, Return aktivuje, Tab prejde na susedný panel a Escape zatvorí.

`Super + Ctrl + 1-9` počíta panely zľava doprava v pravej časti, pričom preskakuje zásobník, keďže nemá vlastný panel. Číslo teda zodpovedá ikone, na ktorú by ste ukázali.

### Tailscale a Dropbox

Dva ďalšie widgety sa na paneli objavia, až keď nainštalujete zodpovedajúcu službu z **Inštalácia → Služba**, a oba sa oplatí poznať, pretože robia viac, než len hlásia stav.

Panel **Tailscale** pripája a odpája tailnet, prepína medzi účtami a vyberá výstupný uzol (vo tom zozname sa objavia vaše vlastné stroje aj regióny Mullvad). Prechádza aj vaše stroje — a keď je jeden vybraný, `s` mu odošle súbory cez Taildrop, čo je najrýchlejší spôsob, ako presunúť súbor do telefónu alebo iného notebooku. `c` skopíruje IP stroja, `n` jeho názov a `d` jeho úplný názov DNS. Na každom riadku stroja je aj tlačidlo odoslania, ak radšej klikáte. To isté z terminálu je `omarchy tailscale send <machine> [file...]`.

Panel **Dropbox** rieši prihlásenie, ukazuje, koľko úložiska ste využili, a uvádza nedávno synchronizované súbory.

Odstránením ktorejkoľvek služby sa jej widget z panela zase odstráni.

## Indikátory

Malý zhluk v strede je widget indikátorov. Sú to stavové glyfy pre režimy, ktoré ste zapli: nerušiť, nočné svetlo, zaradená [pripomenka](09-reminders.md), aktívne nahrávanie obrazovky a neuspať, plus varovania, kým je zapnuté sudo bez hesla alebo je niekto pripojený k vzdialenej relácii. Rozsvietia sa, keď je režim aktívny, inak nezavadzajú — prejdite myšou hneď vedľa nich, kde by sedeli tie neaktívne, aby ste na ne nazreli. Kliknutím na indikátor sa daný režim prepne. Ešte jeden je len stavový: vzdialená relácia svieti načerveno, kým je niekto pripojený k tomuto stroju cez gliff.

Ak chcete, aby boli vždy viditeľné, nastavte na widgete `alwaysShow` na `true`. A ak vám záleží len na niektorých, uveďte tie, ktoré chcete, v `items`: `["Dnd", "Reminder", "NightLight"]`. Môžete mať viac než jeden widget indikátorov, takže rôzne časti môžu zobrazovať rôzne podmnožiny.

## Preskupovanie panela

Panel sa konfiguruje sám. Nemusíte otvárať konfiguračný súbor, aby ste veci presunuli.

Chyťte prázdne miesto panela okolo stredu a potiahnite ho k inému okraju obrazovky a panel sa tam presunie — funguje ľavý, pravý, horný aj dolný okraj a každý widget sa prispôsobí (zvislé panely sa vrátia ku kompaktným formám len s ikonami). Kliknutie a podržanie spustí rovnaké ťahanie. Dvojitým kliknutím ľavým tlačidlom na to isté prázdne miesto prepnete pozadie panela z priehľadného na sklené na nepriehľadné. A potiahnutím ktoréhokoľvek widgetu ho preskupíte alebo hodíte do inej časti; ostatné widgety sa roztiahnu, aby urobili miesto tam, kde pristane.

Stred panela je box: čokoľvek je v ňom, zostáva vycentrované ako jedna skupina a widgety po jeho stranách visia z jeho okrajov. Kým ťaháte widget, box sa zobrazuje ako obrys, alebo ako čiara cez panel, keď je prázdny, a môžete ho pustiť doň alebo vedľa neho. Keď by pustenie pristálo v boxe, box narastie, aby widget prijal.

Widget, ktorý chcete mať poruke, ale nie vždy na očiach, môže ísť do zásuvky zásobníka: potiahnite ho na zásobník a zásuvka sa otvorí, aby ho prijala. Sedí tam za ikonami aplikácií, zobrazí sa vždy, keď sa zobrazí zásuvka, a zásuvku nechá otvorenú, kým je jeho panel hore. Potiahnite ho späť von na panel, aby ste ho vrátili.

Ak radšej vyberáte z menu, **Vzhľad → Panel menu** má polohu a **Pozadie panela** vyberá, ako sa panel kreslí: **Nepriehľadný panel**, **Sklený panel** (priehľadný, s rozmazaným obsahom za ním) alebo **Priehľadný panel**.

To isté majú príkazy, čo je to, čo chcete pre nastavenie [dotfiles](31-dotfiles.md):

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

## Skrývanie panela

`Super + Shift + Space` prepne panel vypnutý a zase zapnutý bez zabitia shellu — panely a klávesové skratky fungujú ďalej, len získate späť pixely. Je to aj v menu pod **Vzhľad → Panel menu → Skryť panel**.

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

Každý widget je jeden záznam v jednom z piatich polí rozloženia a jeho nastavenia sedia priamo na tom zázname — neexistuje samostatný súbor nastavení a žiadny podobjekt `config`. `format`, `formatAlt` (na čo prepne pravé kliknutie) a `verticalFormat` hodín žijú priamo tam na `{ "id": "omarchy.clock" }`.

`center` je box uprostred panela: všetko v ňom je vycentrované na obrazovke ako jedna skupina. `centerBegin` a `centerEnd` visia z oboch strán boxu, vďaka čomu hodiny zostávajú presne v strede, aj keď počasie a odznak aktualizácie prichádzajú a odchádzajú. Dajte do `center` viac než jeden widget a budú vycentrované spolu; nechajte ho prázdny a `centerBegin` a `centerEnd` sa stretnú uprostred panela.

Jedno pravidlo, ktoré sa oplatí vstrebať: **keď máte vlastný `shell.json`, je kanonický**. Kým si nič neprispôsobíte, shell číta predvolený súbor Omarchy. V okamihu, keď potiahnete widget, spustíte `omarchy bar` alebo súbor upravíte sami, vlastníte ho — neexistuje žiadne hlboké zlučovanie, takže nové predvolené widgety v budúcich vydaniach Omarchy sa na vašom paneli neobjavia automaticky. `omarchy bar defaults` vráti dodávané rozloženie, kedykoľvek chcete čistý štít.

Ten istý súbor drží aj vaše časovania nečinnosti na najvyššej úrovni, mimo kľúča `bar`: `idle.screensaver` a `idle.lock`, obe v sekundách od vašej nečinnosti. Predvolený šetrič obrazovky sa teda spustí pri 150 sekundách a zámok pri 300.
