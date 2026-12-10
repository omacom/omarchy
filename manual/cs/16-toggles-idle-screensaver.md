# Přepínače, nečinnost a spořič obrazovky

Spousta toho, co denně měníte, ve skutečnosti není nastavení. Je to režim, který zapnete na hodinu a zase vypnete: noční světlo, když pracujete dlouho do noci, nerušit, když prezentujete, zůstat vzhůru, když se na něco díváte. Omarchy jim říká přepínače a všechny fungují stejně: klávesová zkratka, položka v nabídce a příkaz, všechny míří na stejný přepínač.

Tato kapitola se věnuje také tomu, co se stane, když odejdete: spořiči obrazovky, zámku při nečinnosti a zamykací obrazovce.

### Nabídka přepínačů

`Super + Ctrl + O` otevře přímo _Spouštěč > Přepínač_, nebo se tam dostanete z nabídky Omarchy (`Super + Space`). Přepínače toho, jak plocha vypadá, sedí hned vedle, pod _Vzhled_.

Z terminálu jsou tytéž přepínače `omarchy toggle <thing>`. Spusťte samotné `omarchy toggle` a uvidíte celou skupinu.

| Přepínač | Klávesová zkratka | Příkaz |
| ------ | ------ | ------- |
| Noční světlo | — | `omarchy toggle nightlight` |
| Ztišení oznámení | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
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

Přepínače touchpadu, dotykové obrazovky a hybridní GPU žijí pod _Spouštěč > Hardware_ (`Super + Ctrl + H`), ne pod Přepínač, protože se zobrazí jen tehdy, když ten hardware skutečně máte. Touchpad nebo dotyková obrazovka, kterou vypnete, zůstane vypnutá i po restartu.

_Vzhled_ obsahuje horní lištu (pod _Lišta nabídky_) a animace, plus pár věcí, které nejsou příkazy `omarchy toggle`, ale chovají se stejně: procenta baterie v horní liště, výchozí rozložení pracovních ploch a pod _Okna_ mezery oken (`Super + Shift + Backspace`) a čtvercový poměr stran pro 1 okno (`Super + Ctrl + Backspace`).

Když plocha nemá GPU, se kterou by mohla kreslit, a musí místo toho kreslit na CPU, jako na Macích, jejichž GPU zatím není podporovaná, ve většině virtuálních strojů nebo když se nepodaří načíst grafický ovladač, Omarchy pro danou relaci vypne animace, rozostření a stíny a jednou vám to oznámí upozorněním. _Vzhled > Animations On_ je vrátí zpět a Omarchy si to zapamatuje i pro další relace.

Chcete-li přepínač zkontrolovat ze skriptu, použijte `omarchy toggle enabled`, které odpovídá svým návratovým kódem:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Většina přepínačů je soubor příznaku pod `~/.local/state/omarchy/toggles/`. Příznaky jsou pojmenované podle vypnutého stavu (`screensaver-off`, `suspend-off`, `bar-off`), takže jejich přítomnost znamená, že je funkce vypnutá.

### Indikátory v horní liště

Když je režim zapnutý, dostanete malý glyf uprostřed horní lišty vedle hodin. Kliknutím na něj režim zase vypnete. Co jednotlivé znamenají a jak je mít vždy viditelné, najdete v části [indikátory](09-the-top-bar.md#indicators).

### Noční světlo

Noční světlo ohřeje obrazovku na 4000K a opětovným přepnutím ji vrátí na 6500K. Přepnete ho z nabídky přepínačů (`Super + Ctrl + O`) nebo příkazem `omarchy toggle nightlight`. Pohání ho program hyprsunset, který za vás přepínač spustí, pokud už neběží.

Ve výchozím nastavení zůstává obrazovka nedotčená, dokud si o teplo neřeknete. Pokud chcete, aby se přepínala podle hodin, otevřete _Nastavení > Konfigurace > Hyprsunset_ a nahraďte profil časovým profilem:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Pak hyprsunset spouštějte při přihlášení přidáním `o.launch_on_start("hyprsunset")` do `~/.config/hypr/autostart.lua`. Dvojice 4000K/6500K, kterou přepínač používá, je pevná, takže _Nastavení > Konfigurace > Hyprsunset_ je také místo, kam jdete, když chcete jinou teplotu.

### Nerušit

`Super + Ctrl + Alt + ,` ztiší oznámení a po dobu, kdy je zapnuté, sedí v horní liště indikátor přeškrtnutého zvonku. Nic se neztratí: ztišená oznámení jsou pozdržená a `Super + Shift + Alt + ,` vrátí posledních pár zpět na obrazovku. Co projde i tak, najdete v části [ztišení oznámení](12-notices.md#silencing-notifications).

### Nečinnost

Když stroj přestanete používat, spořič obrazovky se spustí po dvou a půl minutách a obrazovka se zamkne po pěti. Časování je blok `idle` nejvyšší úrovně v `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Obě čísla jsou sekundy počítané od okamžiku, kdy jste se stali nečinnými, ne jedno od druhého. Takže s výchozím nastavením zamykací obrazovka převezme vládu po pěti minutách, ať už spořič běžel, nebo ne. Uložte soubor a shell nové časování převezme okamžitě.

Pokud spořič obrazovky zrušíte před termínem zámku, počítá se to jako aktivita a čekající zámek se zruší. Za letmý pohled na svůj stroj vás nevymkne.

Chcete-li zamykání při nečinnosti úplně zastavit, `Super + Ctrl + I` (nebo `omarchy toggle idle`) zapne zůstat vzhůru a v horní liště se objeví indikátor šálku kávy. Ten zmáčkněte před dlouhou prezentací nebo buildem, který chcete sledovat. Zmáčkněte ho znovu a vrátíte se k normálu. `omarchy toggle idle status` vypíše aktuální stav jako JSON, pokud ho potřebujete ze skriptu.

Tady jde o zamykání a spořič obrazovky, ne o napájení. Uspání a hibernace mají vlastní nastavení v části [uspání systému](37-system-sleep.md).

### Spořič obrazovky

Spořič obrazovky Omarchy je ASCII art, které prochází náhodnými textovými efekty, jedna instance na monitor. Zavře ho jakákoli klávesa, kliknutí, rolování nebo pohyb myši.

Můžete ho spustit na požádání ze _Systém > Spořič obrazovky_ (`Super + Esc` otevře nabídku Systém), což ho vynutí i tehdy, když máte spořič při nečinnosti vypnutý. Ve výchozím nastavení nemá vlastní klávesovou zkratku.

`omarchy toggle screensaver` vypíná ten při nečinnosti, pokud chcete přejít rovnou od práce k zamčení.

Logo, které kreslí, si můžete změnit pod _Vzhled > Branding > Spořič obrazovky_. Nahrajte png nebo svg a Omarchy ho převede do ASCII. Viz [branding](42-branding.md).

### Zamykací obrazovka

`Super + Ctrl + L` stroj zamkne. Spustí to zamykací obrazovku ze shellu Omarchy, zhasne displej, resetuje rozložení klávesnice na první, abyste nepsali heslo ve špatné abecedě, a pokud ho máte spuštěný, cestou ven zamkne 1Password.

Zamykací obrazovka bere heslo a vezme i otisk prstu, jakmile si ho nastavíte. To a další způsoby ověřování pokrývá [hardwarové ověřování](38-hardware-authentication.md).
