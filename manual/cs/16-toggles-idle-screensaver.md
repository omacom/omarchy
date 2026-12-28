# Přepínače, nečinnost a spořič obrazovky

Spousta toho, co denně měníte, vlastně není nastavení. Je to režim, který na hodinu zapnete a pak zase vypnete: noční světlo, když pracujete do noci, nerušit, když prezentujete, zůstat vzhůru, když se na něco díváte. Omarchy jim říká přepínače a všechny fungují stejně: klávesová zkratka, položka v nabídce a příkaz, všechny míří na stejný přepínač.

Tato kapitola se věnuje i tomu, co se děje, když odejdete: spořiči obrazovky, zámku při nečinnosti a zamykací obrazovce.

### Nabídka přepínačů

`Super + Ctrl + O` otevře přímo _Trigger > Toggle_, nebo tam můžete dojít z nabídky Omarchy (`Super + Space`). Přepínače pro vzhled pracovní plochy sedí hned vedle, pod _Appearance_.

Z terminálu jsou stejné přepínače `omarchy toggle <thing>`. Spusťte samotné `omarchy toggle` a uvidíte celou skupinu.

| Přepínač | Klávesová zkratka | Příkaz |
| ------ | ------ | ------- |
| Noční světlo | — | `omarchy toggle nightlight` |
| Umlčení oznámení | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Zůstat vzhůru (bez zámku při nečinnosti) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Zachytávání pádů | — | `omarchy toggle crash-capture` |
| Spořič obrazovky | — | `omarchy toggle screensaver` |
| Synchronizace tématu [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Horní lišta | `Super + Shift + Space` | `omarchy toggle bar` |
| Plocha na celou obrazovku (bez lišty, bez mezer) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animace, rozmazání a stíny | — | `omarchy toggle animations` |
| Touchpad | klávesa `Touchpad Toggle` | `omarchy device touchpad` |
| Dotyková obrazovka | — | `omarchy device touchscreen` |
| Uspání | — | `omarchy toggle suspend` |
| Hybridní GPU | — | `omarchy device gpu hybrid` |

Přepínače pro touchpad, dotykovou obrazovku a hybridní GPU najdete pod _Trigger > Hardware_ (`Super + Ctrl + H`), ne pod Toggle, protože se zobrazují jen tehdy, když takový hardware skutečně máte. Touchpad nebo dotyková obrazovka, kterou vypnete, zůstane vypnutá i po restartu.

_Appearance_ drží horní lištu (pod _Menu Bar_) a animace a navíc pár věcí, které nejsou příkazy `omarchy toggle`, ale chovají se stejně: procenta baterie v horní liště, výchozí rozložení pracovních ploch a pod _Windows_ mezery mezi okny (`Super + Shift + Backspace`) a čtvercový poměr stran pro 1 okno (`Super + Ctrl + Backspace`).

Když plocha nemá GPU, přes kterou by mohla kreslit, a musí místo toho kreslit přes CPU, jako na Macích, jejichž GPU ještě není podporovaná, ve většině virtuálních strojů nebo když se nepodaří načíst grafický ovladač, Omarchy pro danou relaci vypne animace, rozmazání a stíny a jednou vám to oznámí upozorněním. Přes _Appearance > Animations On_ je zapnete zpět a Omarchy si to zapamatuje i pro další relace.

Chcete-li přepínač zkontrolovat ze skriptu, použijte `omarchy toggle enabled`, které odpovídá svým návratovým kódem:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Většina přepínačů je příznakový soubor pod `~/.local/state/omarchy/toggles/`. Příznaky jsou pojmenované podle vypnutého stavu (`screensaver-off`, `suspend-off`, `bar-off`), takže jejich přítomnost znamená, že je funkce vypnutá.

### Indikátory v horní liště

Když je nějaký režim zapnutý, uprostřed horní lišty vedle hodin se vám ukáže malý glyf. Kliknutím na něj režim zase vypnete. Co který z nich znamená a jak je udržet stále viditelné, najdete v části [indikátory](09-the-top-bar.md#indicators).

### Noční světlo

Noční světlo zahřeje obrazovku na 4000K a dalším přepnutím ji vrátí na 6500K. Přepnete ho z nabídky přepínačů (`Super + Ctrl + O`) nebo příkazem `omarchy toggle nightlight`. Pohání ho program hyprsunset, který za vás přepínač spustí, pokud už neběží.

Ve výchozím nastavení zůstane obrazovka beze změny, dokud si o teplejší podání neřeknete. Pokud chcete, aby se přepínala podle hodin, otevřete _Setup > Config > Hyprsunset_ a nahraďte profil časovým profilem:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Pak hyprsunset spouštějte při přihlášení přidáním `o.launch_on_start("hyprsunset")` do `~/.config/hypr/autostart.lua`. Dvojice 4000K/6500K, kterou přepínač používá, je pevná, takže do _Setup > Config > Hyprsunset_ jdete i tehdy, když chcete jinou teplotu.

### Nerušit

`Super + Ctrl + Alt + ,` umlčí oznámení a po dobu, kdy je režim zapnutý, sedí v horní liště indikátor přeškrtnutého zvonku. Nic se neztratí: umlčená oznámení se pozdrží a `Super + Shift + Alt + ,` vrátí posledních pár zpět na obrazovku. Co se i přesto dostane skrz, najdete v části [umlčení oznámení](12-notices.md#silencing-notifications).

### Nečinnost

Když přestanete počítač používat, spořič obrazovky se spustí po dvou a půl minutách a obrazovka se zamkne po pěti. Načasování je blok `idle` na nejvyšší úrovni v `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Obě čísla jsou sekundy počítané od okamžiku, kdy jste se stali nečinnými, ne jedno od druhého. Ve výchozím nastavení tedy zamykací obrazovka převezme vládu po pěti minutách, ať už spořič běžel, nebo ne. Soubor uložte a shell si nová načasování převezme okamžitě.

Pokud spořič obrazovky zrušíte před lhůtou pro zamknutí, počítá se to jako aktivita a čekající zamknutí se zruší. Za letmý pohled na počítač vás nezamkne.

Chcete-li zamykání při nečinnosti úplně zastavit, `Super + Ctrl + I` (nebo `omarchy toggle idle`) zapne režim zůstat vzhůru a v horní liště se objeví indikátor šálku kávy. Ten zmáčkněte před dlouhou prezentací nebo před buildem, který chcete sledovat. Dalším stiskem se vrátíte do normálu. `omarchy toggle idle status` vypíše aktuální stav jako JSON, pokud ho potřebujete ze skriptu.

Tady jde o zamykání a spořič obrazovky, ne o napájení. Uspání a hibernace mají vlastní nastavení v části [spánek systému](37-system-sleep.md).

### Spořič obrazovky

Spořič obrazovky v Omarchy je ASCII art, na které běží náhodné textové efekty, jedna instance na každý monitor. Zavře ho jakákoli klávesa, kliknutí, posun kolečkem nebo pohyb myši.

Na vyžádání ho spustíte ze _System > Screensaver_ (`Super + Esc` otevře nabídku System), čímž ho vynutíte, i když jste spořič při nečinnosti vypnuli. Ve výchozím nastavení nemá vlastní klávesovou zkratku.

Příkaz `omarchy toggle screensaver` vypne ten při nečinnosti, pokud chcete přejít rovnou od práce k zamknutí.

Logo, které kreslí, si můžete změnit pod _Appearance > Branding > Screensaver_. Nahrajte png nebo svg a Omarchy ho převede do ASCII. Viz [vlastní značka](42-branding.md).

Tenhle se jmenuje Terminal Effects a je výchozí, ale není jediný. Pod _Appearance > Screensaver_ vyberte _Medusa_ a dostanete průsvitné medúzy plavoucí za světlem v barvách vašeho tématu. Výběr se vám hned ukáže.

Položka _Install_ pod seznamem přidá další z git repozitáře (`omarchy screensaver install <url>`) a položky _Update_ a _Remove_ se objeví, jakmile budete mít nějaké vlastní. Nebo nechte svého agenta, ať jeden vyrobí od nuly: poproste o létající toastovače, hvězdné pole nebo cokoli, na co s láskou vzpomínáte, a skill omarchy-make-screensaver se o to postará dál. Spořič, který vyrobil někdo jiný, je kód běžící na vašem počítači, stejně jako [plugin](46-shell-plugins.md), takže instalujte jen od lidí, kterým věříte. Na počítači bez GPU, přes kterou by mohl kreslit, jako je většina virtuálních strojů, Omarchy ukáže Terminal Effects, ať jste vybrali cokoli.

### Zamykací obrazovka

`Super + Ctrl + L` zamkne počítač. Spustí to zamykací obrazovku ze shellu Omarchy, zhasne displej, resetuje rozložení klávesnice na první, abyste nepsali heslo ve špatné abecedě, a pokud ho máte spuštěný, cestou ven zamkne i 1Password.

Zamykací obrazovka přijímá heslo a přijme i otisk prstu, jakmile si ho nastavíte. To a další způsoby ověřování popisuje část [hardwarové ověřování](38-hardware-authentication.md).

`omarchy lock screen layout` vybírá, jak vypadá: `field` pro samotné pole pro heslo, `clock` pro velké hodiny nad ním, `corner` pro malé hodiny v rohu nebo `splash` pro stejnou obrazovku, která odemyká váš disk. `omarchy lock screen blur off` nechá tapetu ostrou a `omarchy-shell lock preview` ukáže výsledek bez zamknutí. Některá témata si přinášejí vlastní zamykací obrazovku a ta vaše se vrátí, když přepnete na další téma.
