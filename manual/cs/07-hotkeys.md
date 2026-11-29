# Klávesové zkratky

Všechna hlavní klávesová propojení si můžete zobrazit pomocí `Super + K` (propojení Tmux pomocí `Super + Alt + K` a propojení Herdr pomocí `Super + Ctrl + K`).

## Jak jsou klávesové zkratky uspořádané

Každá klávesová zkratka leží v rovině dané jejími modifikátory a každá rovina má jeden úkol. Díky tomu se zkratky nepletou dohromady a obvykle uhodnete, kde co žije.

| Rovina | Co tam žije | Příklady |
| --- | --- | --- |
| `Super + key` | Systém: okna, pracovní plochy, rozvržení a hlavní nabídky | `Super + Space` nabídka Omarchy, `Super + W` zavřít okno, `Super + F` celá obrazovka |
| `Super + Shift + key` | Aplikace | `Super + Shift + B` prohlížeč, `Super + Shift + E` e-mail, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Panely a systémové nabídky | `Super + Ctrl + A` zvuk, `Super + Ctrl + N` síť, `Super + Ctrl + C` nabídka zachytávání |
| `Super + Ctrl + Alt + key` | Rychlé akce a oznámení | `Super + Ctrl + Alt + T` zobrazit čas, `Super + Ctrl + Alt + B` baterie, `Super + Ctrl + Alt + C` snímek obrazovky |

Přidání `Alt` ke zkratce vám dá variantu téže věci, nikdy něco nesouvisejícího:

- `Super + Shift + B` otevře prohlížeč; `Super + Shift + Alt + B` otevře soukromé okno
- `Super + Shift + E` otevře e-mail; `Super + Shift + Alt + E` začne nový
- `Super + F` přejde na celou obrazovku; `Super + Alt + F` přejde na celou šířku
- `Super + Ctrl + C` otevře nabídku zachytávání; `Super + Ctrl + Alt + C` nabídku přeskočí a pořídí snímek obrazovky

Při přidávání zkratky:

1. Nejprve podle toho, co dělá, vyberte rovinu, pak vyberte klávesu.
2. Nepřesouvejte existující zkratku, abyste uvolnili místo. Najděte volnou klávesu ve správné rovině.
3. `Alt` používejte jen pro variantu zkratky bez něj.

Pár zkratek tato pravidla porušuje, protože je to pohodlné. `Shift` se šipkou nebo `Tab` přesouvá nebo obrací směr místo otevírání aplikace a `Print`, multimediální klávesy, `Alt + Tab` a `Ctrl + Alt + Del` fungují tak, jako všude jinde. Jsou to výjimky, ne vzory ke kopírování.

Pokud vám výchozí nastavení nevyhovuje (třeba chcete pro snímky obrazovky `Super + Shift + S` jako ve Windows), přepojte si ho v `~/.config/hypr/bindings.lua`.

## Navigace

| Klávesová zkratka | Funkce |
| ----------------------- | --------------------- |
| `Super + Space` | Nabídka Omarchy (aplikace a všechno ostatní) |
| `Super + Alt + Space` | Mřížka aplikací |
| `Super + Escape` | Systémová nabídka (uspání, restart atd.) |
| `Super + Ctrl + L` | Zamknout počítač |
| `Super + W` or `Super + Q` | Zavřít okno |
| `Ctrl + Alt + Del` | Zavřít všechna okna |
| `Super + K` | Zobrazit všechny klávesové zkratky |
| `Super + Alt + K` | Zobrazit klávesové zkratky tmux |
| `Super + Ctrl + K` | Zobrazit klávesové zkratky herdr |
| `Super + M` | Minimalizovat okno do docku |
| `Super + T` | Přepnout okno mezi dlážděním/plovoucím režimem |
| `Super + J` | Přepnout polohu okna (vodorovná/svislá) |
| `Super + O` | Přepnout vyskočení okna do sticky'n'floating |
| `Super + L` | Procházet rozvržení dwindle, floating a scrolling |
| `Super + Alt + L` | Procházet rozvržení v opačném pořadí |
| `Super + P` | Přepnout styl pseudo okna (přirozený v roztažený) |
| `Super + F` | Přejít na celou obrazovku |
| `Super + Alt + F` | Přejít na celou šířku |
| `Super + Ctrl + F` | Přejít na celou obrazovku uvnitř okna |
| `Super + 1…9/0` | Přejít na konkrétní pracovní plochu (0 je 10) na zaměřeném monitoru |
| `Super + Tab` | Přejít na další pracovní plochu na zaměřeném monitoru |
| `Super + Shift + Tab` | Přejít na předchozí pracovní plochu na zaměřeném monitoru |
| `Super + Ctrl + Tab` | Přejít na bývalou pracovní plochu na zaměřeném monitoru |
| `Super + Shift + 1…9/0` | Přesunout okno na pracovní plochu na zaměřeném monitoru |
| `Super + Shift + Alt + 1…9/0` | Přesunout okno na pracovní plochu na zaměřeném monitoru bez následování |
| `Super + S` | Přepnout plný scratchpad |
| `Super + Alt + S` | Přesunout okno do plného scratchpadu |
| `Super + the key above Tab` (grave on US layouts) | Přepnout konzoli Quake |
| `Super + Shift + the key above Tab` (grave on US layouts) | Přesunout okno do konzole Quake |
| `Super + Shift + Ctrl + Arrows` | Přesunout okno na monitor v daném směru |
| `Super + Shift + Alt + Arrows` | Přesunout pracovní plochu na monitor v daném směru |
| `Super + Arrow` | Přesunout zaměření na okno ve směru šipky, na okraji obrazovky přejít na monitor na té straně |
| `Super + Shift + Arrow` | Prohodit okno s jiným ve směru šipky, včetně okna na monitoru na té straně |
| `Super + Minus` | Rozšířit okno doleva |
| `Super + Equal` | Zúžit okno doleva |
| `Super + Shift + Minus` | Zúžit okno nahoru |
| `Super + Shift + Equal` | Rozšířit okno dolů |
| `Super + Alt + Minus/Equal` | Totéž měnění velikosti v menších krocích |
| `Super + Ctrl + Minus/Equal` | Totéž měnění velikosti ve větších krocích |
| `Super + Alt + Home` | Uložit šířku okna |
| `Super + Home` | Obnovit uloženou šířku okna |
| `Super + Left Mouse` | Táhnout okno kolem |
| `Super + Right Mouse` | Měnit velikost okna |
| `Super + Scroll Wheel` | Procházet pracovní plochy na zaměřeném monitoru |
| `Super + G` | Přepnout seskupování oken |
| `Super + Alt + G` | Přesunout okno ze seskupení |
| `Super + Alt + Tab` | Procházet okna ve skupině |
| `Super + Alt + Shift + Tab` | Procházet okna ve skupině pozpátku |
| `Super + Alt + Scroll Wheel` | Procházet okna ve skupině |
| `Super + Alt + 1/2/3/4/5` | Přejít na konkrétní okno ve skupině |
| `Super + Alt + Arrow` | Přesunout okno do seskupení ve směru šipky, včetně okna na monitoru na té straně |
| `Super + Ctrl + Left/Right` | Přecházet mezi okny uvnitř dlaždicové skupiny |
| `Super + Ctrl + Z` | Přiblížit obrazovku (opakováním pro větší přiblížení) |
| `Super + Ctrl + Alt + Z` | Úplně oddálit obrazovku |
| `Super + /` | Krok vpřed mezi možnostmi škálování monitoru |
| `Super + Alt + /` | Krok vzad mezi možnostmi škálování monitoru |
| `Alt + Tab` | Procházet vpřed okna na aktivní pracovní ploše |
| `Alt + Shift + Tab` | Procházet pozpátku okna na aktivní pracovní ploše |
| `Ctrl + Alt + Tab` | Procházet zaměření vpřed mezi monitory |
| `Ctrl + Alt + Shift + Tab` | Procházet zaměření pozpátku mezi monitory |
| `Super + I` | Přepnout jazyk vstupu (při více než jednom rozložení nebo metodě vstupu) |
| `Super + Shift + I` | Přepnout jazyk vstupu zpět |

Na touchpadu přepínají přejetí třemi a čtyřmi prsty pracovní plochy, přesouvají okna a otevírají nabídku a konzoli Quake; gesta viz [klávesnice, myš a trackpad](34-keyboard-mouse-trackpad.md).

Pro měnění velikosti se používají dvě klávesy vpravo od 0, ať už na nich vaše klávesnice tiskne cokoli: `-` a `=` na amerických klávesnicích, `+` a `´` na dánských a švédských, `+` a `\\` na norských, `ß` a `´` na německých, `'` a `¡` na španělských a `-` a `^` na japonských (JIS). `Super + K` je vypisuje tak, jak je tiskne vaše klávesnice. Na JIS je `Super + ^` `Super + Equal`, zatímco `Super + Shift + -` (které píše `=`) je `Super + Shift + Minus`. Škálování monitoru a správce hesel používají `/`; na rozloženích, která `/` píší jen se Shift, jako většina evropských, používají místo toho klávesu vlevo od pravého Shift (`-` na dánských a německých).

## Ovládání systému

| Klávesová zkratka | Funkce |
| ----------------------- | --------------------- |
| `Super + Ctrl + A` | Panel zvuku |
| `Super + Ctrl + B` | Panel Bluetooth |
| `Super + Ctrl + N` | Panel Wifi/sítě |
| `Super + Ctrl + D` | Panel displeje |
| `Super + Ctrl + P` | Panel napájení |
| `Super + Ctrl + X` | Panel Agents |
| `Super + Ctrl + Alt + D` | Panel kalendáře |
| `Super + Ctrl + Alt + E` | Panel světového času |
| `Super + Ctrl + 1-9` | Přepnout panel lišty podle pozice |
| `Super + Ctrl + S` | Nabídka sdílení (přes LocalSend) |
| `Super + Ctrl + C` | Ovládání zachytávání (snímek/záznam/výběr) |
| `Super + Ctrl + O` | Nabídka přepínání |
| `Super + Ctrl + H` | Nabídka hardwaru |
| `Super + Ctrl + E` | Výběr emoji |
| `Super + Ctrl + .` | Překódovat média |
| `Super + Shift + Ctrl + A` | Spustit vašeho výchozího agenta |
| `Power` key | Systémová nabídka |
| `Super + Shift + Copilot` key | Nabídka Omarchy |

## Úpravy

| Klávesová zkratka | Funkce |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maximální jas obrazovky |
| `Shift + Brightness Down` | Minimální jas obrazovky |
| `Alt + Brightness Up/Down` | Přesné změny jasu o 1 % |
| `Alt + Volume Up/Down` | Přesné změny hlasitosti o 1 % |
| `Keyboard Brightness Up/Down` | Jasnější/tmavší podsvícení klávesnice |
| `Keyboard Backlight` | Procházet úrovně podsvícení klávesnice |
| `Ctrl + Brightness Up/Down` | Jasnější/tmavší podsvícení klávesnice, na klávesnicích bez vlastních kláves |
| `Mic Mute` | Ztlumit mikrofon |
| `Shift + Mute` | Přepnout výstup zvuku |
| `Touchpad Toggle` | Zapnout nebo vypnout touchpad |
| `Display` key | Procházet rozvržení pracovní plochy |
| `Alt + Play` | Další skladba |
| `Alt + Shift + Play` | Předchozí skladba |

## Spouštění aplikací

| Klávesová zkratka | Funkce |
| ----------------------- | --------------------- |
| `Super + Return` | Terminál |
| `Super + Alt + Return` | Terminál Tmux |
| `Super + Ctrl + Return` | Herdr (správce agentů) |
| `Super + Shift + Return` or `Super + Shift + B` | Prohlížeč |
| `Super + Shift + Alt + B` | Prohlížeč (soukromý/inkognito) |
| `Super + Shift + F` | Správce souborů |
| `Super + Shift + Alt + F` | Správce souborů v cwd terminálu |
| `Super + Shift + M` | Hudba (Spotify) |
| `Super + Shift + Alt + M` | Hudba (cliamp) |
| `Super + Shift + /` | Správce hesel (1password) |
| `Super + Shift + Q` or `Calculator` key | Kalkulačka (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, po instalaci) |
| `Super + Shift + T` | Aktivita (btop) |
| `Super + Shift + N` | Editor (Plain, nebo vámi zvolený výchozí) |
| `Super + Shift + C` | Kalendář ([HEY](https://hey.com/)) |
| `Super + Shift + E` | E-mail ([HEY](https://hey.com/)) |
| `Super + Shift + Alt + E` | Nový e-mail ([HEY](https://hey.com/)) |
| `Super + Shift + A` | AI (ChatGPT) |
| `Super + Shift + Alt + A` | AI (Grok) |
| `Super + Shift + G` | Messenger (Signal) |
| `Super + Shift + P` | Google Photos |
| `Super + Shift + S` | Google Maps |
| `Super + Shift + Alt + G` | Messenger (WhatsApp) |
| `Super + Shift + Ctrl + G` | Messenger (Google) |
| `Super + Shift + O` | Obsidian |
| `Super + Shift + W` | Psaní (Omawrite) |
| `Super + Shift + X` | X |
| `Super + Shift + Alt + X` | X (nový příspěvek) |
| `Super + Shift + Y` | YouTube |

Změňte/přidejte propojení v `~/.config/hypr/bindings.lua`.

## Univerzální schránka

| Klávesová zkratka | Funkce |
| ----------------------- | --------------------- |
| `Super + A` | Vybrat vše v aplikacích, které podporují `Ctrl + A` |
| `Super + C` | Kopírovat |
| `Super + X` | Vyjmout (ne v terminálu) |
| `Super + V` | Vložit |
| `Super + Ctrl + V` | Správce schránky |

Obvykle na Linuxu potřebujete `Ctrl + Shift + C/V` pro kopírování'n'vkládání v terminálu a `Ctrl + C/V` pro to všude jinde. Tyto sjednocené klávesové zkratky schránky v Omarchy fungují všude.

## Zachytávání

| Klávesová zkratka | Funkce |
| ------------------- | ------------------------------ |
| `Print Screen` | Snímek obrazovky |
| `Super + Ctrl + Alt + C` | Snímek obrazovky (tentýž snímek, pro klávesnice bez klávesy Print Screen) |
| `Super + Ctrl + C` | Nabídka zachytávání |
| `Alt + Print Screen` | Záznam obrazovky |
| `Super + Shift + Ctrl + Alt + C` | Záznam obrazovky bez zvuku, s přeskočením nabídky (opětovným stisknutím zastavíte) |
| `Super + Print Screen` | Výběr barvy |
| `Super + Ctrl + Print Screen` | Extrakce textu do schránky |
| `Super + Alt + [` | Zmenšit překryv webkamery během nahrávání |
| `Super + Alt + ]` | Zvětšit překryv webkamery během nahrávání |
| `Alt + Shift + L` | Kopírovat aktuální URL z webové aplikace nebo prohlížeče |
| `Alt + Shift + D` | Stáhnout video na aktuální stránce do `~/Videos` |
| `Alt + Space` | Spustit/zastavit diktování (vyžaduje _Setup > Defaults > Dictation_) |
| `Right Alt` | Podržením diktovat (vyžaduje _Setup > Defaults > Dictation_) |

U záznamů obrazovky se zkratka nejprve zeptá, jaký zvuk chcete, a pak začne nahrávat. Opětovným stisknutím nahrávání zastavíte. Podrobnosti viz [snímky obrazovky a nahrávání](12-screenshots-recording.md).

Všechny možnosti zachytávání jsou dostupné i pod _Trigger > Capture_ v nabídce Omarchy (`Super + Space`).

## Oznámení

| Klávesová zkratka | Funkce |
| ----------------------- | --------------------- |
| `Super + ,` | Provést akci u nejnovějšího oznámení: otevřít ho nebo stisknout jeho jediné tlačítko, vybrat z jeho možností, nebo ho zrušit, když žádné nemá |
| `Super + Shift + ,` | Zrušit všechna oznámení |
| `Super + Ctrl + ,` | Ovládat oznámení klávesnicí |
| `Super + Alt + ,` | Zrušit nejnovější oznámení |
| `Super + Shift + Alt + ,` | Otevřít historii oznámení |
| `Super + Ctrl + Alt + ,` | Přepnout ztišení oznámení |

## Styl

| Klávesová zkratka | Funkce |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Vybrat nové téma (také `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Vybrat pozadí tématu (také `Super + Ctrl + Space`) |
| `Super + Backspace` | Přepnout průhlednost okna |
| `Super + Ctrl + Backspace` | Přepnout čtvercový poměr stran jednoho okna |

Další obrázky pozadí žijí v `~/.config/omarchy/backgrounds/<theme name>`. Dostupné také přes _Install > Style > Background_ v nabídce Omarchy.

Všechny možnosti stylu jsou dostupné i pod _Appearance_ v nabídce Omarchy (`Super + Space`).

## Přepínače

| Klávesová zkratka | Funkce |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Přepnout zamykání při nečinnosti |
| `Super + Ctrl + Delete` | Přepnout zapnutí/vypnutí displeje notebooku |
| `Super + Ctrl + Alt + Delete` | Přepnout zrcadlení displeje notebooku |
| `Super + Shift + Space` | Přepnout horní lištu |
| `Shift + Mute` | Přepnout na další výstup zvuku |
| `Shift + Play` | Přepnout na další zdroj médií |
| `Super + Shift + Backspace` | Přepnout mezery mezi okny |
| `Super + Ctrl + Alt + F` | Přepnout celoobrazovkovou plochu (horní lišta + mezery mezi okny) |

## Připomínky

| Klávesová zkratka | Funkce |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Nastavit připomínku |
| `Super + Ctrl + Alt + R` | Zobrazit všechny připomínky |
| `Super + Ctrl + Shift + R` | Vymazat všechny připomínky |

## Upozornění

| Klávesová zkratka | Funkce |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Zobrazit čas jako oznámení |
| `Super + Ctrl + Alt + B` | Zobrazit baterii jako oznámení |
| `Super + Ctrl + Alt + W` | Přepnout počasí jako oznámení |

## Tmux

Prefixová klávesa je `Ctrl + Space` (funguje také `Ctrl + B`). Tato propojení můžete změnit v `~/.config/tmux/tmux.conf`.

### Podokna

| Klávesová zkratka | Funkce |
| ----------------------- | --------------------- |
| `Prefix + v` | Rozdělit podokno vedle (svisle) |
| `Prefix + h` | Rozdělit podokno níže (vodorovně) |
| `Prefix + x` | Zabít podokno |
| `Prefix + z` | Přepnout přiblížení podokna (celá obrazovka) |
| `Alt + Enter` | Rozdělit podokno níže (bez prefixu) |
| `Alt + Shift + Enter` | Rozdělit podokno vedle (bez prefixu) |
| `Alt + Escape` | Zabít podokno (bez prefixu) |
| `Ctrl + Alt + Arrows` | Přecházet mezi podokny |
| `Ctrl + Alt + Shift + Arrows` | Měnit velikost podoken |

### Okna

| Klávesová zkratka | Funkce |
| ----------------------- | --------------------- |
| `Prefix + c` | Nové okno |
| `Prefix + k` | Zabít okno |
| `Prefix + r` | Přejmenovat okno |
| `Alt + 1-9` | Přejít na konkrétní okno |
| `Alt + Arrow Left/Right` | Přecházet mezi okny |
| `Alt + Shift + Arrow Left/Right` | Přesunout okno doleva/doprava |

### Relace

| Klávesová zkratka | Funkce |
| ----------------------- | --------------------- |
| `Prefix + C` | Nová relace |
| `Prefix + K` | Zabít relaci |
| `Prefix + R` | Přejmenovat relaci |
| `Prefix + N` | Další relace |
| `Prefix + P` | Předchozí relace |
| `Alt + Arrow Up/Down` | Přecházet mezi relacemi |
| `Prefix + s` | Vypsat relace |
| `Prefix + d` | Odpojit se od relace |

### Režim kopírování (ve stylu vi)

| Klávesová zkratka | Funkce |
| ----------------------- | --------------------- |
| `Prefix + [` | Vstoupit do režimu kopírování |
| `v` | Začít výběr (v režimu kopírování) |
| `y` | Kopírovat výběr (v režimu kopírování) |

### Obecné

| Klávesová zkratka | Funkce |
| ----------------------- | --------------------- |
| `Prefix + q` | Znovu načíst konfiguraci |
| `Prefix + ?` | Zobrazit klávesová propojení Tmux |
| `Prefix + :` | Příkazový řádek |

### Funkce rozvržení Tmux

Tyto funkce musí běžet uvnitř relace Tmux.

| Příkaz | Funkce |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Vytvořit vývojové rozvržení s editorem, AI a terminálem |
| `tdlm <ai> [<second_ai>]` | Vytvořit vývojové rozvržení pro každý podadresář |
| `tsl <count> <command>` | Vytvořit rojové rozvržení s více podokny |

## Terminál Ghostty

Terminál Ghostty se instaluje pomocí _Install > Terminal_ přes nabídku Omarchy.

| Klávesová zkratka | Funkce |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nové rozdělení níže |
| `Ctrl + Shift + O` | Nové rozdělení vedle |
| `Ctrl + Alt + Arrows` | Přecházet mezi rozděleními |
| `Super + Ctrl + Shift + Arrows` | Měnit velikost rozdělení o 10 řádků |
| `Super + Ctrl + Shift + Alt + Arrows` | Měnit velikost rozdělení o 100 řádků |
| `Ctrl + Shift + T` | Nová karta |
| `Ctrl + Shift + Arrows` | Přecházet mezi kartami |
| `Alt + Numbers` | Přejít na konkrétní kartu |
| `Shift + Pg Up/Down` | Posouvat historii |
| `Ctrl + Left mouse` | Otevřít odkaz v prohlížeči |

## Správce souborů

| Klávesová zkratka | Funkce |
| ------------------- | ------------------------------ |
| `Ctrl + L` | Přejít na cestu |
| `Space` | Náhled souboru (šipky navigují) |
| `Alt + Up` | Přejít nahoru do nadřazené složky |

## Neovim (w/ lazyvim)

### Navigace

| Klávesová zkratka | Funkce |
| ------------------------ | ------------------------------- |
| `Space` | Zobrazit možnosti příkazů |
| `Space Space` | Otevřít soubor přes fuzzy vyhledávání |
| `Space E` | Přepnout postranní panel |
| `Space G G` | Zobrazit ovládání git |
| `Space S G` | Hledat obsah souboru |
| `Ctrl + W W` | Skákat mezi postranním panelem a editorem |
| `Ctrl + Left/right arrow` | Změnit velikost postranního panelu |
| `Shift + H` | Přejít na levou kartu souboru |
| `Shift + L` | Přejít na pravou kartu souboru |
| `Space B D` | Zavřít kartu souboru |

### V postranním panelu

| Klávesová zkratka | Funkce |
| ------------------------ | ------------------------------- |
| `A` | Přidat nový soubor v nadřazeném adresáři |
| `Shift + A` | Přidat nový podadresář v nadřazeném adresáři |
| `D` | Smazat zvýrazněný soubor/adresář |
| `M` | Přesunout zvýrazněný soubor/adresář |
| `R` | Přejmenovat zvýrazněný soubor/adresář |
| `?` | Zobrazit nápovědu pro všechny příkazy |

[Zobrazit všechny klávesové zkratky Neovim nakonfigurované LazyVim](https://www.lazyvim.org/keymaps).

## Rychlé emoji

Pomocí `Super + Ctrl + E` můžete zobrazit kompletní výběr emoji, který umístí vybrané do schránky, nebo můžete použít tyto možnosti rychlého přístupu.

| Klávesová zkratka | EM | Nápověda |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | úsměv |
| `Shift + CapsLock M C` | 😂 | pláč |
| `Shift + CapsLock M L` | 😍 | láska |
| `Shift + CapsLock M V` | ✌️ | vítězství |
| `Shift + CapsLock M H` | ❤️ | srdce |
| `Shift + CapsLock M Y` | 👍 | ano |
| `Shift + CapsLock M N` | 👎 | ne |
| `Shift + CapsLock M F` | 🖕 | fuck |
| `Shift + CapsLock M W` | 🤞 | přání |
| `Shift + CapsLock M R` | 🤘 | rock |
| `Shift + CapsLock M K` | 😘 | polibek |
| `Shift + CapsLock M E` | 🙄 | protočení očí |
| `Shift + CapsLock M I` | 😉 | mrknutí |
| `Shift + CapsLock M P` | 🙏 | modlitba |
| `Shift + CapsLock M D` | 🤤 | slintání |
| `Shift + CapsLock M M` | 💰 | peníze |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | přípitek |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | pozdrav |
| `Shift + CapsLock M A` |💪 | paže |
| `Shift + CapsLock M B` |🤯 | vybuchování |

## Rychlá doplňování

| Klávesová zkratka | Doplnění |
| ------------ | ---------- |
| `Shift + CapsLock Space Space` | — (mdash) |
| `Shift + CapsLock Space N` | Vaše jméno (jak bylo zadáno při nastavení) |
| `Shift + CapsLock Space E` | Váš e-mail (jak byl zadán při nastavení) |

Další vlastní můžete přidat úpravou `~/.XCompose` a poté spuštěním `omarchy restart xcompose` v terminálu, aby se změny převzaly.
