# Přepínače, nečinnost a spořič obrazovky

Spousta toho, co denně měníte, vlastně není žádné nastavení. Je to režim, který na hodinu zapnete a pak zase vypnete: noční světlo, když pracujete do pozdních hodin, nerušit, když prezentujete, zůstat vzhůru, když se na něco díváte. Omarchy jim říká přepínače a všechny fungují stejně: klávesová zkratka, položka v menu a příkaz, všechny míří na stejný přepínač.

Tato kapitola se věnuje i tomu, co se děje, když od počítače odejdete: spořiči obrazovky, zamykání při nečinnosti a zamykací obrazovce.

### Menu přepínačů

`Super + Ctrl + O` otevře přímo _Trigger > Toggle_, nebo tam můžete dojít z menu Omarchy (`Super + Space`). Přepínače pro vzhled pracovní plochy sedí hned vedle, pod _Appearance_.

Z terminálu jsou tytéž přepínače dostupné jako `omarchy toggle <thing>`. Spusťte samotné `omarchy toggle` a uvidíte celou skupinu.

| Přepínač | Klávesová zkratka | Příkaz |
| ------ | ------ | ------- |
| Noční světlo | — | `omarchy toggle nightlight` |
| Umlčení oznámení | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Zůstat vzhůru (bez zamykání při nečinnosti) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Zachytávání pádů | — | `omarchy toggle crash-capture` |
| Spořič obrazovky | — | `omarchy toggle screensaver` |
| Synchronizace motivu [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Horní lišta | `Super + Shift + Space` | `omarchy toggle bar` |
| Pracovní plocha na celou obrazovku (bez lišty, bez mezer) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animace, rozmazání a stíny | — | `omarchy toggle animations` |
| Touchpad | klávesa `Touchpad Toggle` | `omarchy device touchpad` |
| Dotyková obrazovka | — | `omarchy device touchscreen` |
| Uspání | — | `omarchy toggle suspend` |
| Hybridní GPU | — | `omarchy device gpu hybrid` |

Přepínače touchpadu, dotykové obrazovky a hybridní GPU žijí pod _Trigger > Hardware_ (`Super + Ctrl + H`), ne pod Toggle, protože se zobrazí jen tehdy, když takový hardware skutečně máte. Touchpad nebo dotyková obrazovka, které vypnete, zůstanou vypnuté i po restartu.

_Appearance_ obsahuje horní lištu (pod _Menu Bar_) a animace, plus pár věcí, které nejsou příkazy `omarchy toggle`, ale chovají se stejně: procenta baterie v horní liště, výchozí rozložení pracovních ploch a pod _Windows_ mezery mezi okny (`Super + Shift + Backspace`) a čtvercový poměr stran pro 1 okno (`Super + Ctrl + Backspace`).

Když pracovní plocha nemá GPU, se kterou by mohla kreslit, a musí místo toho kreslit na CPU, jako na počítačích Mac, jejichž GPU ještě není podporovaná, ve většině virtuálních strojů nebo když se nepodaří načíst grafický ovladač, Omarchy pro danou relaci vypne animace, rozmazání a stíny a jednou vám to oznámí oznámením. _Appearance > Animations On_ je vrátí zpět a Omarchy si to zapamatuje i pro další relace.

Pokud chcete přepínač zkontrolovat ze skriptu, použijte `omarchy toggle enabled`, které odpoví svým návratovým kódem:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Většina přepínačů je příznakový soubor pod `~/.local/state/omarchy/toggles/`. Příznaky jsou pojmenované podle vypnutého stavu (`screensaver-off`, `suspend-off`, `bar-off`), takže jejich přítomnost znamená, že je funkce vypnutá.

### Indikátory v horní liště

Když je režim zapnutý, uprostřed horní lišty vedle hodin se objeví malý glyf. Kliknutím na něj režim zase vypnete. Co který z nich znamená a jak je udržet stále viditelné, najdete v části [indikátory](09-the-top-bar.md#indicators).

### Noční světlo

Noční světlo zahřeje obrazovku na 4000K a opětovným přepnutím ji vrátí zpět na 6500K. Přepnete ho z menu přepínačů (`Super + Ctrl + O`) nebo příkazem `omarchy toggle nightlight`. Pohání ho program hyprsunset, který za vás přepínač spustí, pokud už neběží.

Ve výchozím nastavení zůstane obrazovka nedotčená, dokud si o teplo neřeknete. Pokud chcete, aby se přepínala podle hodin, otevřete _Setup > Config > Hyprsunset_ a nahraďte profil časovým profilem:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Pak hyprsunset spouštějte při přihlášení přidáním `o.launch_on_start("hyprsunset")` do `~/.config/hypr/autostart.lua`. Dvojice 4000K/6500K, kterou přepínač používá, je pevná, takže _Setup > Config > Hyprsunset_ je také místo, kam zamíříte, když chcete jinou teplotu.

### Nerušit

`Super + Ctrl + Alt + ,` umlčí oznámení a po dobu, kdy je režim zapnutý, sedí v horní liště indikátor přeškrtnutého zvonku. Nic se neztratí: umlčená oznámení se pozdrží a `Super + Shift + Alt + ,` jich posledních pár vrátí zpět na obrazovku. Co se i přesto dostane skrz, najdete v části [umlčování oznámení](12-notices.md#silencing-notifications).

### Nečinnost

Když počítač přestanete používat, spořič obrazovky se spustí po dvou a půl minutách a obrazovka se zamkne po pěti. Časování je blok `idle` na nejvyšší úrovni v `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Obě čísla jsou sekundy počítané od okamžiku, kdy jste přešli do nečinnosti, ne od sebe navzájem. Ve výchozím nastavení tedy zamykací obrazovka převezme vládu v pěti minutách, ať už spořič obrazovky běžel, nebo ne. Uložte soubor a shell nová časování převezme okamžitě.

Pokud spořič obrazovky zrušíte před termínem zamknutí, počítá se to jako aktivita a čekající zamknutí se zruší. Nebudete uzamčeni za to, že jste se na počítač jen podívali.

Chcete-li zamykání při nečinnosti úplně zastavit, `Super + Ctrl + I` (nebo `omarchy toggle idle`) zapne režim zůstat vzhůru a v horní liště se objeví indikátor šálku kávy. Ten zmáčkněte před dlouhou prezentací nebo před buildem, který chcete sledovat. Opětovným stisknutím se vrátíte do normálu. `omarchy toggle idle status` vypíše aktuální stav jako JSON, pokud ho potřebujete ze skriptu.

Tady jde o zamykání a spořič obrazovky, ne o napájení. Uspání a hibernace mají vlastní nastavení v části [režim spánku systému](37-system-sleep.md).

### Spořič obrazovky

Spořič obrazovky v Omarchy je ASCII art procházející náhodnými textovými efekty, jedna instance na monitor. Zavře ho jakákoli klávesa, kliknutí, posun kolečkem nebo pohyb myši.

Na vyžádání ho spustíte z _System > Screensaver_ (`Super + Esc` otevře menu System), čímž ho vynutíte, i když jste spořič při nečinnosti vypnuli. Ve výchozím nastavení nemá vlastní klávesovou zkratku.

`omarchy toggle screensaver` je to, co vypne ten při nečinnosti, pokud chcete přejít rovnou od práce k zamknutí.

Logo, které kreslí, si můžete změnit pod _Appearance > Branding > Screensaver_. Nahrajte png nebo svg a Omarchy ho převede do ASCII. Viz [značka](42-branding.md).

Ten se jmenuje Terminal Effects a je výchozí, ale není jediný. Pod _Appearance > Screensaver_ vyberte _Medusa_ a dostanete průsvitné medúzy plavající za světlem, v barvách vašeho motivu. Výběr ho hned ukáže.

_Install_ pod seznamem přidá další z git repozitáře (`omarchy screensaver install <url>`) a _Update_ a _Remove_ se objeví, jakmile budete mít nějaké vlastní. Nebo si nechte jeden vyrobit od svého agenta úplně od nuly: požádejte o létající toustovače, hvězdné pole nebo cokoli, na co s láskou vzpomínáte, a skill omarchy-make-screensaver se toho od toho bodu ujme. Spořič obrazovky, který vyrobil někdo jiný, je kód běžící na vašem počítači, stejně jako [zásuvný modul](46-shell-plugins.md), takže instalujte jen od lidí, kterým důvěřujete. Na počítači bez GPU, se kterou by mohla kreslit, jako je většina virtuálních strojů, Omarchy zobrazí Terminal Effects, ať jste vybrali cokoli.

### Zamykací obrazovka

`Super + Ctrl + L` počítač zamkne. Tím se spustí zamykací obrazovka z shellu Omarchy, zhasne displej, resetuje rozložení klávesnice na první, abyste heslo nepsali ve špatné abecedě, a pokud máte spuštěný 1Password, cestou ven ho zamkne.

Zamykací obrazovka přijímá heslo a přijme i otisk prstu, jakmile si ho nastavíte. To a další způsoby ověřování popisuje část [hardwarové ověřování](38-hardware-authentication.md).
