# Klávesové zkratky

Tohle je přehled všech klávesových zkratek, které Omarchy nastavuje. Nemusíte se je učit nazpaměť: `Super + K` zobrazí všechny hlavní zkratky na obrazovce (`Super + Alt + K` pro Tmux a `Super + Ctrl + K` pro Herdr). Pokud teprve začínáte, přečtěte si nejdřív [okna a pracovní plochy](08-navigation.md).

Super je klávesa Windows na PC klávesnici a Command na Macu.

## Jak jsou klávesové zkratky uspořádané

Každá klávesová zkratka leží v jedné rovině dané jejími modifikátory a každá rovina má jeden úkol. Díky tomu se zkratky nepletou dohromady a většinou uhodnete, kde co najdete.

| Rovina | Co tam patří | Příklady |
| --- | --- | --- |
| `Super + key` | Systém: okna, pracovní plochy, rozložení a základní nabídky | `Super + Space` nabídka Omarchy, `Super + W` zavřít okno, `Super + F` celá obrazovka |
| `Super + Shift + key` | Aplikace | `Super + Shift + B` prohlížeč, `Super + Shift + E` e-mail, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Panely a systémové nabídky | `Super + Ctrl + A` zvuk, `Super + Ctrl + N` síť, `Super + Ctrl + C` nabídka zachycení |
| `Super + Ctrl + Alt + key` | Rychlé akce a oznámení | `Super + Ctrl + Alt + T` zobrazit čas, `Super + Ctrl + Alt + B` baterie, `Super + Ctrl + Alt + C` snímek obrazovky |

Přidání `Alt` ke klávesové zkratce vám dá variantu téže věci, nikdy něco nesouvisejícího:

- `Super + Shift + B` otevře prohlížeč; `Super + Shift + Alt + B` otevře soukromé okno
- `Super + Shift + E` otevře e-mail; `Super + Shift + Alt + E` začne nový
- `Super + F` přepne na celou obrazovku; `Super + Alt + F` přepne na celou šířku
- `Super + Ctrl + C` otevře nabídku zachycení; `Super + Ctrl + Alt + C` nabídku přeskočí a pořídí snímek obrazovky

Když přidáváte klávesovou zkratku:

1. Vyberte rovinu podle toho, co zkratka dělá, a pak vyberte klávesu.
2. Nepřesouvejte existující zkratku, abyste uvolnili místo. Najděte volnou klávesu ve správné rovině.
3. `Alt` používejte jen pro variantu zkratky bez něj.

Pár zkratek tato pravidla porušuje, protože je to pohodlné. `Shift` se šipkou nebo `Tab` posouvá nebo obrací směr místo otevírání aplikace a `Print`, mediální klávesy, `Alt + Tab` a `Ctrl + Alt + Del` fungují stejně jako všude jinde. Jsou to výjimky, ne vzory ke kopírování.

Pokud vám výchozí nastavení nevyhovuje (třeba chcete `Super + Shift + S` pro snímky obrazovky jako ve Windows), přenastavte si ho v nabídce Omarchy pod _Setup > Keyboard > Keybindings_.

## Navigace

Průvodce těmito zkratkami najdete v části [okna a pracovní plochy](08-navigation.md).

### Nabídky a nápověda

| Klávesová zkratka | Funkce |
| --- | --- |
| `Super + Space` | Nabídka Omarchy (aplikace a všechno ostatní) |
| `Super + Alt + Space` | Mřížka aplikací |
| `Super + D` | Začít nebo ukončit hovor s Omi (ukončíte vyslovením "stop") |
| `Super + Escape` | Systémová nabídka (uspání, restart atd.) |
| `Super + Ctrl + L` | Zamknout počítač |
| `Super + K` | Zobrazit všechny klávesové zkratky |
| `Super + Alt + K` | Zobrazit klávesové zkratky tmux |
| `Super + Ctrl + K` | Zobrazit klávesové zkratky herdr |
| `Super + I` | Přepnout jazyk vstupu (při více rozloženích nebo metodách vstupu) |
| `Super + Shift + I` | Přepnout jazyk vstupu zpět |

### Okna a zaměření

| Klávesová zkratka | Funkce |
| --- | --- |
| `Super + W` or `Super + Q` | Zavřít okno |
| `Ctrl + Alt + Del` | Zavřít všechna okna |
| `Super + M` | Minimalizovat okno do docku |
| `Super + T` | Přepnout okno mezi dlaždicovým/plovoucím režimem |
| `Super + J` | Přepnout polohu okna (horizontální/vertikální) |
| `Super + O` | Přepnout vyskakovací okno do režimu sticky'n'floating |
| `Super + F` | Přepnout na celou obrazovku |
| `Super + Alt + F` | Přepnout na celou šířku |
| `Super + Ctrl + F` | Celá obrazovka uvnitř okna |
| `Super + Arrow` | Přesunout zaměření na okno ve směru šipky, na okraji obrazovky přejít na monitor na dané straně |
| `Super + Shift + Arrow` | Prohodit okno s jiným ve směru šipky, včetně okna na monitoru na dané straně |
| `Super + Left Mouse` | Táhnout okno |
| `Super + Right Mouse` | Změnit velikost okna |
| `Alt + Tab` | Procházet okna na aktivní pracovní ploše dopředu |
| `Alt + Shift + Tab` | Procházet okna na aktivní pracovní ploše dozadu |

### Rozložení

| Klávesová zkratka | Funkce |
| --- | --- |
| `Super + L` | Procházet rozložení dwindle, floating a scrolling |
| `Super + Alt + L` | Procházet rozložení v opačném pořadí |

### Pracovní plochy

| Klávesová zkratka | Funkce |
| --- | --- |
| `Super + 1…9/0` | Přejít na konkrétní pracovní plochu (0 je 10) na zaměřeném monitoru |
| `Super + Tab` | Přejít na další pracovní plochu na zaměřeném monitoru |
| `Super + Shift + Tab` | Přejít na předchozí pracovní plochu na zaměřeném monitoru |
| `Super + Ctrl + Tab` | Přejít na dřívější pracovní plochu na zaměřeném monitoru |
| `Super + Shift + 1…9/0` | Přesunout okno na pracovní plochu na zaměřeném monitoru |
| `Super + Shift + Alt + 1…9/0` | Přesunout okno na pracovní plochu na zaměřeném monitoru bez následování |
| `Super + Scroll Wheel` | Procházet pracovní plochy posouváním na zaměřeném monitoru |
| `Super + S` | Přepnout úplný scratchpad |
| `Super + Alt + S` | Přesunout okno do úplného scratchpadu |
| `Super + U` | Zobrazit nebo skrýt pracovní plochu agentů, kde vám agenti nepřekážejí |
| `Super + the key above Tab` (grave on US layouts) | Přepnout konzoli Quake |
| `Super + Shift + the key above Tab` (grave on US layouts) | Přesunout okno do konzole Quake |

Na touchpadu přepínají gesta přejetí třemi a čtyřmi prsty pracovní plochy, přesouvají okna a otevírají nabídku a konzoli Quake; gesta najdete v části [klávesnice, myš a trackpad](35-keyboard-mouse-trackpad.md).

### Monitory a přiblížení

| Klávesová zkratka | Funkce |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Přesunout okno na monitor v daném směru |
| `Super + Shift + Alt + Arrows` | Přesunout pracovní plochu na monitor v daném směru |
| `Ctrl + Alt + Tab`| Procházet zaměření mezi monitory dopředu |
| `Ctrl + Alt + Shift + Tab`| Procházet zaměření mezi monitory dozadu |
| `Super + /` | Procházet možnosti škálování monitoru dopředu |
| `Super + Alt + /` | Procházet možnosti škálování monitoru dozadu |
| `Super + Ctrl + Z` | Přiblížit obrazovku (opakováním přiblížíte víc) |
| `Super + Ctrl + Alt + Z` | Úplně oddálit obrazovku |

### Změna velikosti oken

| Klávesová zkratka | Funkce |
| --- | --- |
| `Super + Minus` | Rozšířit okno doleva |
| `Super + Equal` | Zúžit okno zleva |
| `Super + Shift + Minus` | Zúžit okno nahoru |
| `Super + Shift + Equal` | Rozšířit okno dolů |
| `Super + Alt + Minus/Equal` | Stejná změna velikosti v menších krocích |
| `Super + Ctrl + Minus/Equal` | Stejná změna velikosti ve větších krocích |
| `Super + Alt + Home` | Uložit šířku okna |
| `Super + Home` | Obnovit uloženou šířku okna |

Změna velikosti používá dvě klávesy vpravo od 0, ať už na nich vaše klávesnice tiskne cokoli: `-` a `=` na amerických klávesnicích, `+` a `´` na dánských a švédských, `+` a `\` na norských, `ß` a `´` na německých, `'` a `¡` na španělských a `-` a `^` na japonských (JIS). `Super + K` je uvádí tak, jak je tiskne vaše klávesnice. Na JIS je `Super + ^` totéž co `Super + Equal`, zatímco `Super + Shift + -` (které píše `=`) je `Super + Shift + Minus`. Škálování monitoru a správce hesel používají `/`; na rozloženích, která píšou `/` jen se Shift, jako většina evropských, místo toho používají klávesu vlevo od pravého Shift (`-` na dánských a německých).

### Skupiny oken

| Klávesová zkratka | Funkce |
| --- | --- |
| `Super + G` | Přepnout seskupování oken |
| `Super + Alt + G` | Přesunout okno ze skupiny ven |
| `Super + Alt + Tab` | Procházet okna ve skupině |
| `Super + Alt + Shift + Tab` | Procházet okna ve skupině dozadu |
| `Super + Alt + Scroll Wheel` | Procházet okna ve skupině |
| `Super + Alt + 1/2/3/4/5` | Přejít na konkrétní okno ve skupině |
| `Super + Alt + Arrow` | Přesunout okno do skupiny ve směru šipky, včetně okna na monitoru na dané straně |
| `Super + Ctrl + Left/Right` | Přecházet mezi okny uvnitř dlaždicové skupiny |

## Systémové ovládání

| Klávesová zkratka                  | Funkce              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Panel zvuku    |
| `Super + Ctrl + B`           | Panel Bluetooth    |
| `Super + Ctrl + N`           | Panel Wi-Fi/sítě    |
| `Super + Ctrl + D`           | Panel displeje    |
| `Super + Ctrl + P`           | Panel napájení    |
| `Super + Ctrl + X`           | Panel agentů    |
| `Super + Ctrl + Alt + D`           | Panel kalendáře    |
| `Super + Ctrl + Alt + E`           | Panel světového času    |
| `Super + Ctrl + 1-9`           | Přepnout panel lišty podle pozice    |
| `Super + Ctrl + S` | Nabídka sdílení (přes LocalSend) |
| `Super + Ctrl + C` | Nabídka zachycení (snímek obrazovky, nahrávání, výběr barvy) |
| `Super + Ctrl + O` | Nabídka přepínačů |
| `Super + Ctrl + H` | Nabídka hardwaru |
| `Super + Ctrl + E` | Výběr emoji |
| `Super + Ctrl + .` | Překódovat média |
| `Super + Shift + Ctrl + A` | Spustit výchozího agenta |
| `Power` key | Systémová nabídka |
| `Super + Shift + Copilot` key | Nabídka Omarchy |

## Úpravy

| Klávesová zkratka                  | Funkce              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maximální jas obrazovky |
| `Shift + Brightness Down` | Minimální jas obrazovky |
| `Alt + Brightness Up/Down` | Přesné změny jasu po 1 % |
| `Alt + Volume Up/Down` | Přesné změny hlasitosti po 1 % |
| `Keyboard Brightness Up/Down` | Jasnější/slabší podsvícení klávesnice |
| `Keyboard Backlight` | Procházet úrovně podsvícení klávesnice |
| `Ctrl + Brightness Up/Down` | Jasnější/slabší podsvícení klávesnice na klávesnicích bez vlastních kláves |
| `Mic Mute` | Ztlumit mikrofon |
| `Shift + Mute` | Přepnout výstup zvuku |
| `Touchpad Toggle` | Zapnout nebo vypnout touchpad |
| `Display` key | Procházet rozložení pracovní plochy |
| `Alt + Play` | Další skladba |
| `Alt + Shift + Play` | Předchozí skladba |

## Spouštění aplikací

| Klávesová zkratka                  | Funkce              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminál    |
| `Super + Alt + Return` | Terminál Tmux |
| `Super + Ctrl + Return` | Herdr (správce agentů) |
| `Super + Shift + Return` or `Super + Shift + B`  | Prohlížeč    |
| `Super + Shift + Alt + B`           | Prohlížeč (soukromé/inkognito)    |
| `Super + Shift + F`           | Správce souborů    |
| `Super + Shift + Alt + F`           | Správce souborů v cwd terminálu    |
| `Super + Shift + M`           | Hudba (Spotify)    |
| `Super + Shift + Alt + M`           | Hudba (cliamp)    |
| `Super + Shift + /`           | Správce hesel (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Kalkulačka (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, po instalaci)    |
| `Super + Shift + T`           | Aktivita (btop)    |
| `Super + Shift + N`           | Editor (Plain, nebo váš zvolený výchozí)  |
| `Super + Shift + C`           | Kalendář ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-mail ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Nový e-mail ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Komunikátor (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Komunikátor (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Komunikátor (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Psaní (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (nový příspěvek) |
| `Super + Shift + Y`           | YouTube |

Klávesové zkratky můžete změnit nebo přidat pod _Setup > Keyboard > Keybindings_.

V čínské edici vedou zkratky pro služby, které v pevninské Číně nefungují, na jejich místní náhrady: `Super + Shift + A` otevře DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap a `Super + Shift + X` Weibo. Zkratky pro Spotify, Signal, HEY, WhatsApp, Google Messages a Google Photos tam zůstávají nepřiřazené.

## Univerzální schránka

| Klávesová zkratka                  | Funkce              |
| ----------------------- | --------------------- |
| `Super + A`           | Vybrat vše v aplikacích, které podporují `Ctrl + A`    |
| `Super + C`           | Kopírovat    |
| `Super + X`           | Vyjmout (ne v terminálu)    |
| `Super + V`           | Vložit    |
| `Super + Ctrl + V`           | Správce schránky    |

Tyto zkratky fungují všude, včetně terminálu. Viz [schránka](11-unified-clipboard-history.md).

## Zachycení

| Klávesová zkratka              | Funkce                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Snímek obrazovky                      |
| `Super + Ctrl + Alt + C`            | Snímek obrazovky (tentýž snímek, pro klávesnice bez klávesy Print Screen) |
| `Super + Ctrl + C` | Nabídka zachycení |
| `Alt + Print Screen`            | Nahrávání obrazovky                     |
| `Super + Shift + Ctrl + Alt + C` | Nahrávání obrazovky bez zvuku, bez nabídky (dalším stisknutím zastavíte) |
| `Super + Print Screen` | Výběr barvy |
| `Super + Ctrl + Print Screen` | Extrakce textu do schránky |
| `Super + Alt + [` | Zmenšit překryv webkamery během nahrávání |
| `Super + Alt + ]` | Zvětšit překryv webkamery během nahrávání |
| `Alt + Shift + L` | Kopírovat aktuální URL z webové aplikace nebo prohlížeče |
| `Alt + Shift + D` | Stáhnout video na aktuální stránce do `~/Videos` |
| `Alt + Space` | Spustit/zastavit diktování (vyžaduje _Setup > Dictation > Engine_) |
| `Right Alt` | Podržením diktovat (vyžaduje _Setup > Dictation > Engine_) |

U nahrávání obrazovky se zkratka nejdřív zeptá, jaký zvuk chcete, a pak začne nahrávat. Dalším stisknutím nahrávání zastavíte. Podrobnosti najdete v části [snímky obrazovky a nahrávání](14-screenshots-recording.md).

Všechny možnosti zachycení jsou dostupné také pod _Trigger > Capture_ v nabídce Omarchy (`Super + Space`).

## Oznámení

| Klávesová zkratka                  | Funkce              |
| ----------------------- | --------------------- |
| `Super + ,` | Provést akci u nejnovějšího oznámení: otevřít ho nebo stisknout jeho jediné tlačítko, vybrat z jeho možností, nebo ho zrušit, když žádné nemá  |
| `Super + Shift + ,` | Zrušit všechna oznámení |
| `Super + Ctrl + ,` | Ovládat oznámení klávesnicí  |
| `Super + Alt + ,` | Zrušit nejnovější oznámení  |
| `Super + Shift + Alt + ,` | Otevřít historii oznámení  |
| `Super + Ctrl + Alt + ,` | Přepnout ztišení oznámení  |

## Styl

| Klávesová zkratka                  | Funkce              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Vybrat nový motiv (také `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Vybrat pozadí motivu (také `Super + Ctrl + Space`) |
| `Super + Backspace` | Přepnout průhlednost okna |
| `Super + Ctrl + Backspace` | Přepnout čtvercový poměr stran jednoho okna |

Vlastní obrázky pozadí přidáte pomocí _Appearance > Background > Install_ v nabídce Omarchy.

Všechny možnosti stylu jsou dostupné také pod _Appearance_ v nabídce Omarchy (`Super + Space`).

## Přepínače

| Klávesová zkratka                  | Funkce              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Přepnout zamykání při nečinnosti |
| `Super + Ctrl + Delete` | Zapnout/vypnout displej notebooku |
| `Super + Ctrl + Alt + Delete` | Přepnout zrcadlení displeje notebooku |
| `Super + Shift + Space` | Přepnout horní lištu  |
| `Shift + Play` | Přepnout na další zdroj médií |
| `Super + Shift + Backspace` | Přepnout mezery mezi okny |
| `Super + Ctrl + Alt + F` | Přepnout celoobrazovkovou plochu (horní lišta + mezery mezi okny) |

## Připomínky

| Klávesová zkratka                  | Funkce              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Nastavit připomínku  |
| `Super + Ctrl + Alt + R` | Zobrazit všechny připomínky  |
| `Super + Ctrl + Shift + R` | Vymazat všechny připomínky  |

## Upozornění

| Klávesová zkratka                  | Funkce              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Zobrazit čas jako oznámení  |
| `Super + Ctrl + Alt + B` | Zobrazit baterii jako oznámení  |
| `Super + Ctrl + Alt + W` | Přepnout počasí jako oznámení  |

## Tmux

Většina klávesových zkratek Tmux začíná prefixovou klávesou: stiskněte ji, pusťte a pak stiskněte další klávesu. Prefix je `Ctrl + Space` (funguje i `Ctrl + B`). Tyto zkratky můžete změnit v `~/.config/tmux/tmux.conf`. Co je Tmux, najdete v části [terminál](25-terminal.md#tmux).

### Podokna

| Klávesová zkratka                  | Funkce              |
| ----------------------- | --------------------- |
| `Prefix + v` | Rozdělit podokno vedle (vertikálně) |
| `Prefix + h` | Rozdělit podokno pod (horizontálně) |
| `Prefix + x` | Ukončit podokno |
| `Prefix + z` | Přepnout přiblížení podokna (celá obrazovka) |
| `Alt + Return` | Rozdělit podokno pod (bez prefixu) |
| `Alt + Shift + Return` | Rozdělit podokno vedle (bez prefixu) |
| `Alt + Escape` | Ukončit podokno (bez prefixu) |
| `Ctrl + Alt + Arrows` | Přecházet mezi podokny |
| `Ctrl + Alt + Shift + Arrows` | Měnit velikost podoken |

### Okna

| Klávesová zkratka                  | Funkce              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nové okno |
| `Prefix + k` | Ukončit okno |
| `Prefix + r` | Přejmenovat okno |
| `Alt + 1-9` | Přejít na konkrétní okno |
| `Alt + Arrow Left/Right` | Přecházet mezi okny |
| `Alt + Shift + Arrow Left/Right` | Přesunout okno doleva/doprava |

### Relace

| Klávesová zkratka                  | Funkce              |
| ----------------------- | --------------------- |
| `Prefix + C` | Nová relace |
| `Prefix + K` | Ukončit relaci |
| `Prefix + R` | Přejmenovat relaci |
| `Prefix + N` | Další relace |
| `Prefix + P` | Předchozí relace |
| `Alt + Arrow Up/Down` | Přecházet mezi relacemi |
| `Prefix + s` | Seznam relací |
| `Prefix + d` | Odpojit se od relace |

### Režim kopírování (ve stylu vi)

| Klávesová zkratka                  | Funkce              |
| ----------------------- | --------------------- |
| `Prefix + [` | Vstoupit do režimu kopírování |
| `v` | Začít výběr (v režimu kopírování) |
| `y` | Kopírovat výběr (v režimu kopírování) |

### Obecné

| Klávesová zkratka                  | Funkce              |
| ----------------------- | --------------------- |
| `Prefix + q` | Znovu načíst konfiguraci |
| `Prefix + ?` | Zobrazit klávesové zkratky Tmux |
| `Prefix + :` | Příkazový řádek |

### Funkce rozložení Tmux

Tyto funkce musíte spustit uvnitř relace Tmux. Jak každá z nich vypadá, najdete v části [funkce rozložení Tmux](25-terminal.md#tmux-layout-functions).

| Příkaz | Funkce |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Vytvořit vývojové rozložení s editorem, AI a terminálem |
| `tdlm <ai> [<second_ai>]` | Vytvořit vývojové rozložení pro každý podadresář |
| `tds` | Vytvořit vývojový čtverec s editorem, sledováním diffu, terminálem a opencode |
| `tsl <count> <command>` | Vytvořit rozložení roje s více podokny |

## Terminál Ghostty

Ghostty je jeden z [terminálů](25-terminal.md), které můžete nainstalovat pomocí _Install > Terminal_ v nabídce Omarchy.

| Klávesová zkratka                  | Funkce              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nové rozdělení pod |
| `Ctrl + Shift + O` | Nové rozdělení vedle |
| `Ctrl + Alt + Arrows` | Přecházet mezi rozděleními |
| `Super + Ctrl + Shift + Arrows` | Změnit velikost rozdělení o 10 řádků |
| `Super + Ctrl + Shift + Alt + Arrows` | Změnit velikost rozdělení o 100 řádků |
| `Ctrl + Shift + T` | Nová karta  |
| `Ctrl + Shift + Arrows` | Přecházet mezi kartami |
| `Alt + Numbers` | Přejít na konkrétní kartu |
| `Shift + Pg Up/Down` | Posouvat historii |
| `Ctrl + Left mouse` | Otevřít odkaz v prohlížeči |

## Správce souborů

| Klávesová zkratka              | Funkce                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Přejít na cestu                     |
| `Space`               | Náhled souboru (navigace šipkami) |
| `Alt + Up`       | Přejít nahoru do nadřazené složky        |

## Neovim (w/ lazyvim)

### Navigace

| Klávesová zkratka                   | Funkce                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Zobrazit možnosti příkazů            |
| `Space Space`              | Otevřít soubor přes fuzzy vyhledávání      |
| `Space E`                  | Přepnout postranní panel                  |
| `Space G G`                | Zobrazit ovládání gitu               |
| `Space S G`                | Hledat obsah souboru             |
| `Ctrl + W W`               | Přeskakovat mezi postranním panelem a editorem |
| `Ctrl + Left/right arrow`  | Změnit velikost postranního panelu          |
| `Shift + H`                      | Přejít na levou kartu souboru             |
| `Shift + L`                      | Přejít na pravou kartu souboru            |
| `Space B D`                | Zavřít kartu souboru                  |

### V postranním panelu

| Klávesová zkratka                   | Funkce                        |
| ------------------------ | ------------------------------- |
| `A`                        | Přidat nový soubor v nadřazeném adresáři      |
| `Shift + A`                | Přidat nový podadresář v nadřazeném adresáři    |
| `D`                        | Smazat zvýrazněný soubor/adresář     |
| `M`                        | Přesunout zvýrazněný soubor/adresář       |
| `R`                        | Přejmenovat zvýrazněný soubor/adresář     |
| `?`                        | Zobrazit nápovědu pro všechny příkazy      |

[Zobrazit všechny klávesové zkratky Neovimu nakonfigurované LazyVim](https://www.lazyvim.org/keymaps).

## Rychlé emoji

Pomocí `Super + Ctrl + E` můžete zobrazit kompletní výběr emoji, který váš výběr napíše rovnou do aplikace, ve které jste, nebo můžete použít tyto možnosti rychlého přístupu. Stiskněte `Shift + CapsLock`, pusťte a pak napište dvě následující klávesy.

| Klávesová zkratka       | EM | Nápověda       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | úsměv      |
| `Shift + CapsLock M C` | 😂 | pláč        |
| `Shift + CapsLock M L` | 😍 | láska       |
| `Shift + CapsLock M V` | ✌️ | vítězství    |
| `Shift + CapsLock M H` | ❤️ | srdce      |
| `Shift + CapsLock M Y` | 👍 | ano        |
| `Shift + CapsLock M N` | 👎 | ne         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | přání       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | polibek       |
| `Shift + CapsLock M E` | 🙄 | protočení očí    |
| `Shift + CapsLock M I` | 😉 | mrknutí       |
| `Shift + CapsLock M P` | 🙏 | modlitba |
| `Shift + CapsLock M D` | 🤤 | slintání      |
| `Shift + CapsLock M M` | 💰 | peníze      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | přípitek      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | pozdrav |
| `Shift + CapsLock M A` |💪 | paže |
| `Shift + CapsLock M B` |🤯 | výbuch |

## Rychlá doplňování

| Klávesová zkratka       | Doplnění       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (dlouhá pomlčka)   |
| `Shift + CapsLock Space N` | Vaše jméno (jak jste zadali při nastavení)  |
| `Shift + CapsLock Space E` | Váš e-mail (jak jste zadali při nastavení)  |

Další vlastní můžete přidat úpravou `~/.XCompose` a pak spuštěním `omarchy restart xcompose` v terminálu, aby se změny načetly.
