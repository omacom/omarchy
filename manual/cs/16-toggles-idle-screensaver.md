# Přepínače, nečinnost a spořič obrazovky

Spousta věcí, které denně měníte, vlastně nejsou nastavení. Jsou to režimy, které zapnete na hodinu a pak zase vypnete: noční světlo, když pracujete dlouho do noci, režim nerušit, když prezentujete, zůstat vzhůru, když se na něco díváte. Omarchy jim říká přepínače a všechny fungují stejně: klávesová zkratka, položka v nabídce a příkaz, které všechny míří na tentýž přepínač.

Tato kapitola se věnuje také tomu, co se stane, když od počítače odejdete: spořiči obrazovky, zámku při nečinnosti a zamykací obrazovce.

### Nabídka přepínačů

`Super + Ctrl + O` otevře přímo _Trigger > Toggle_, nebo tam můžete dojít z nabídky Omarchy (`Super + Space`). Přepínače pro vzhled plochy najdete hned vedle, v části _Appearance_.

Z terminálu jsou tytéž přepínače dostupné jako `omarchy toggle <thing>`. Samotné `omarchy toggle` vám ukáže celou skupinu.

| Přepínač | Klávesová zkratka | Příkaz |
| ------ | ------ | ------- |
| Noční světlo | — | `omarchy toggle nightlight` |
| Ztlumit oznámení | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Zůstat vzhůru (bez zámku při nečinnosti) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Zachytávání pádů | — | `omarchy toggle crash-capture` |
| Spořič obrazovky | — | `omarchy toggle screensaver` |
| Synchronizace motivu [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Horní lišta | `Super + Shift + Space` | `omarchy toggle bar` |
| Plocha na celou obrazovku (bez lišty, bez mezer) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animace, rozostření a stíny | — | `omarchy toggle animations` |
| Touchpad | klávesa `Touchpad Toggle` | `omarchy device touchpad` |
| Dotyková obrazovka | — | `omarchy device touchscreen` |
| Uspání | — | `omarchy toggle suspend` |
| Hybridní GPU | — | `omarchy device gpu hybrid` |

Přepínače pro touchpad, dotykovou obrazovku a hybridní GPU najdete v části _Trigger > Hardware_ (`Super + Ctrl + H`), nikoli v části Toggle, protože se zobrazují jen tehdy, když takový hardware skutečně máte. Touchpad nebo dotyková obrazovka, které vypnete, zůstanou vypnuté i po restartu.

V části _Appearance_ najdete horní lištu (v části _Menu Bar_) a animace a také pár věcí, které nejsou příkazy `omarchy toggle`, ale chovají se stejně: procenta baterie v horní liště, výchozí rozložení pracovních ploch a v části _Windows_ mezery mezi okny (`Super + Shift + Backspace`) a čtvercový poměr stran pro 1 okno (`Super + Ctrl + Backspace`).

Když plocha nemá GPU, se kterým by mohla kreslit, a musí místo toho kreslit na CPU, jako na počítačích Mac, jejichž GPU zatím není podporovaná, ve většině virtuálních strojů nebo když se nepodaří načíst grafický ovladač, Omarchy pro danou relaci vypne animace, rozostření a stíny a jednou vám to oznámí upozorněním. _Appearance > Animations On_ je zase zapne a Omarchy si to zapamatuje i pro další relace.

Jestli chcete přepínač zkontrolovat ze skriptu, použijte `omarchy toggle enabled`, které odpovídá návratovým kódem:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Většina přepínačů je soubor s příznakem v adresáři `~/.local/state/omarchy/toggles/`. Příznaky jsou pojmenované podle vypnutého stavu (`screensaver-off`, `suspend-off`, `bar-off`), takže jejich přítomnost znamená, že je daná funkce zakázaná.

### Indikátory v horní liště

Když je nějaký režim zapnutý, zobrazí se vám uprostřed horní lišty vedle hodin malý glyf. Kliknutím na něj režim zase vypnete. Podívejte se na [indikátory](09-the-top-bar.md#indicators), kde najdete, co který z nich znamená a jak je mít stále viditelné.

### Noční světlo

Noční světlo zahřeje obrazovku na 4000K a dalším přepnutím ji vrátí na 6500K. Přepnete ho z nabídky přepínačů (`Super + Ctrl + O`) nebo příkazem `omarchy toggle nightlight`. Pohání ho program hyprsunset, který přepínač za vás spustí, pokud ještě neběží.

Ve výchozím nastavení zůstane obrazovka nedotčená, dokud si o teplo sami neřeknete. Pokud chcete, aby se přepínala podle hodin, otevřete _Setup > Config > Hyprsunset_ a nahraďte profil časovým profilem:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Potom spusťte hyprsunset při přihlášení přidáním `o.launch_on_start("hyprsunset")` do souboru `~/.config/hypr/autostart.lua`. Dvojice 4000K/6500K, kterou používá přepínač, je pevná, takže do _Setup > Config > Hyprsunset_ zamíříte i tehdy, když chcete jinou teplotu.

### Nerušit

`Super + Ctrl + Alt + ,` ztlumí oznámení a v horní liště se po dobu zapnutí zobrazuje přeškrtnutý zvonek. Nic se neztratí: ztlumená oznámení se pozdrží a `Super + Shift + Alt + ,` vrátí posledních pár z nich zpět na obrazovku. Podívejte se na [ztlumení oznámení](12-notices.md#silencing-notifications), kde najdete, co se k vám přesto dostane.

### Nečinnost

Když stroj přestanete používat, spořič obrazovky se spustí po dvou a půl minutách a obrazovka se zamkne po pěti. Časy jsou v bloku `idle` na nejvyšší úrovni v souboru `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Obě čísla jsou sekundy počítané od okamžiku, kdy jste přestali být aktivní, nikoli jedno od druhého. S výchozím nastavením tedy zamykací obrazovka převezme vládu v pěti minutách, ať už spořič obrazovky běžel, nebo ne. Uložte soubor a shell si nové časy převezme okamžitě.

Pokud spořič obrazovky zrušíte před termínem zamknutí, počítá se to jako aktivita a čekající zamknutí se zruší. Za letmý pohled na počítač vás nikdo nezamkne venku.

Pokud chcete zamykání při nečinnosti úplně zastavit, `Super + Ctrl + I` (nebo `omarchy toggle idle`) zapne režim zůstat vzhůru a v horní liště se objeví indikátor šálku kávy. Ten zmáčkněte před dlouhou prezentací nebo buildem, který chcete sledovat. Dalším stisknutím se vrátíte do normálu. `omarchy toggle idle status` vypíše aktuální stav jako JSON, pokud ho potřebujete ze skriptu.

Tady jde o zamykání a spořič obrazovky, ne o napájení. Uspání a hibernace mají vlastní nastavení v části [uspání systému](37-system-sleep.md).

### Spořič obrazovky

Spořič obrazovky Omarchy je ASCII art prohnané náhodnými textovými efekty, jedna instance na každý monitor. Zavře ho libovolná klávesa, kliknutí, posun kolečkem nebo pohyb myši.

Na vyžádání ho spustíte z _System > Screensaver_ (nabídku System otevře `Super + Esc`), což ho vynutí i tehdy, když jste spořič při nečinnosti vypnuli. Ve výchozím nastavení nemá vlastní klávesovou zkratku.

`omarchy toggle screensaver` vypíná ten při nečinnosti, pokud chcete jít raději rovnou od práce k zamknutí.

Logo, které kreslí, si můžete změnit v části _Appearance > Branding > Screensaver_. Nahrajte png nebo svg a Omarchy ho převede do ASCII. Viz [branding](42-branding.md).

Ten se jmenuje Terminal Effects a je výchozí, ale není jediný. Zvolte _Medusa_ v části _Appearance > Screensaver_ a dostanete průsvitné medúzy plavající za světlem v barvách vašeho motivu. Když si nějaký vyberete, hned se vám ukáže.

_Install_ pod seznamem přidá spořič z git repozitáře (`omarchy screensaver install <url>`) a _Update_ a _Remove_ se objeví, jakmile budete mít nějaké vlastní. Nebo si nechte od svého agenta vytvořit jeden od nuly: poproste o létající toustovače, hvězdné pole nebo cokoli jiného, na co s láskou vzpomínáte, a skill omarchy-make-screensaver už se o to postará. Spořič obrazovky, který vytvořil někdo jiný, je kód běžící na vašem stroji, stejně jako [plugin](46-shell-plugins.md), takže instalujte jen od lidí, kterým důvěřujete. Na stroji bez GPU, se kterým by mohl kreslit, jako je většina virtuálních strojů, Omarchy ukáže Terminal Effects, ať jste si vybrali cokoli.

### Zamykací obrazovka

`Super + Ctrl + L` stroj zamkne. Tím se spustí zamykací obrazovka ze shellu Omarchy, zhasne displej, rozložení klávesnice se resetuje na první z nich, abyste heslo nepsali ve špatné abecedě, a pokud ho máte spuštěný, cestou ven zamkne i 1Password.

Zamykací obrazovka přijímá heslo a přijme i otisk prstu, jakmile si ho nastavíte. To a další způsoby ověřování popisuje část [hardwarové ověřování](38-hardware-authentication.md).

`omarchy lock screen layout` vybírá, jak bude vypadat: `field` pro samotné pole pro heslo, `clock` pro velké hodiny nad ním, `corner` pro malé hodiny v rohu nebo `splash` pro tutéž obrazovku, která odemyká váš disk. `omarchy lock screen blur off` nechá tapetu ostrou a `omarchy-shell lock preview` ukáže výsledek bez zamykání. Některé motivy si přinášejí vlastní zamykací obrazovku a ta vaše se vrátí, jakmile přepnete na další motiv. Pokud přes ni vyberete jiný vzhled, `omarchy lock screen layout theme` se vrátí k vzhledu motivu.
