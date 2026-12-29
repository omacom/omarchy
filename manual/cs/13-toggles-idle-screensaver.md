# Přepínače, nečinnost a spořič obrazovky

Spoustu toho, co denně měníte, vlastně není nastavení. Je to režim, který na hodinu zapnete a pak zase vypnete: noční světlo, když pracujete dlouho do noci, nerušit, když prezentujete, zůstat vzhůru, když se na něco díváte. Omarchy jim říká přepínače a všechny fungují stejně — klávesová zkratka, položka v menu a příkaz, všechny míří na stejný spínač.

### Menu přepínačů

`Super + Ctrl + O` otevře přímo _Trigger > Toggle_, nebo tam můžete dojít z menu Omarchy (`Super + Space`). Všechno v tom seznamu je spínač, který můžete přepnout, aniž byste přemýšleli, kde žije jeho stav. Spínače pro vzhled plochy sedí hned vedle, pod _Appearance_.

Z terminálu jsou stejné spínače `omarchy toggle <thing>`. Samotné `omarchy toggle` spusťte, abyste viděli celou skupinu.

| Přepínač | Klávesová zkratka | Příkaz |
| ------ | ------ | ------- |
| Noční světlo | — | `omarchy toggle nightlight` |
| Ztlumení oznámení | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Zůstat vzhůru (bez zamykání při nečinnosti) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Zachytávání pádů | — | `omarchy toggle crash-capture` |
| Spořič obrazovky | — | `omarchy toggle screensaver` |
| Synchronizace motivu [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Lišta menu | `Super + Shift + Space` | `omarchy toggle bar` |
| Plocha na celou obrazovku (bez lišty, bez mezer) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animace, rozostření a stíny | — | `omarchy toggle animations` |
| Touchpad | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Dotyková obrazovka | — | `omarchy device touchscreen` |
| Uspání | — | `omarchy toggle suspend` |
| Hybridní GPU | — | `omarchy device gpu hybrid` |

Přepínače pro touchpad, dotykovou obrazovku a hybridní GPU najdete pod _Trigger > Hardware_ (`Super + Ctrl + H`) spíše než pod Toggle, protože se zobrazí jen tehdy, když takový hardware skutečně máte. Přepínače pro touchpad a dotykovou obrazovku přežijí opětovné načtení Hyprland — název vypnutého zařízení se uloží do malého stavového souboru, který Hyprland při spuštění přečte, aby ho znovu vypnul.

_Appearance_ obsahuje lištu menu a animace a navíc pár věcí, které nejsou příkazy `omarchy toggle`, ale chovají se stejně: procenta baterie v liště, výchozí rozložení pracovních ploch a pod _Windows_ mezery mezi okny (`Super + Shift + Backspace`) a čtvercový poměr stran pro 1 okno (`Super + Ctrl + Backspace`).

Když Hyprland nemá GPU, se kterou by mohl kreslit, a vykresluje místo toho přes CPU (llvmpipe), jako na počítačích Mac, jejichž GPU zatím není podporovaná, ve většině virtuálních strojů, nebo když se nepodaří načíst grafický ovladač, Omarchy pro danou relaci vypne animace, rozostření a stíny a jednou vám to oznámí upozorněním. _Appearance > Animations On_ je vrátí zpět a Omarchy si to zapamatuje i pro další relace.

Většina z nich je jen příznakový soubor pod `~/.local/state/omarchy/toggles/`. Pokud na některém z nich chcete ve skriptu větvit, `omarchy-toggle-enabled` vám dá návratový kód, místo abyste ho museli hledat sami:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

Příznaky jsou pojmenované podle vypnutého stavu — `screensaver-off`, `suspend-off`, `bar-off` — takže jejich přítomnost znamená, že je funkce vypnutá.

### Indikátory v liště

Když je režim zapnutý, uprostřed horní lišty vedle hodin se objeví malý glyf. To je widget indikátorů a nese nahrávání obrazovky, čekající připomínky, noční světlo, nerušit a zůstat vzhůru, plus varování, když je zapnuté sudo bez hesla nebo přihlášení bez hesla, nebo když je někdo připojený ke vzdálené relaci.

Neaktivní indikátory jsou skryté. Najeďte těsně vedle aktivních, tam, kde by seděly ty skryté, a vybledle se zobrazí, takže na některý můžete kliknout a zapnout ho, aniž byste znali jeho klávesovou zkratku. Kliknutím na aktivní ho zase vypnete. Pokud je raději chcete vidět všechny pořád, nastavte `alwaysShow` na `true` u položky `omarchy.indicators` v `~/.config/omarchy/shell.json` — viz [horní lišta](05-the-top-bar.md), kde je popsáno, jak se widgety lišty konfigurují.

### Noční světlo

Noční světlo zahřeje obrazovku na 4000K a opětovným přepnutím ji vrátí na 6500K. Přepnete ho z menu přepínačů (`Super + Ctrl + O`) nebo příkazem `omarchy toggle nightlight`. Pohání ho hyprsunset, který přepínač za vás spustí, pokud ještě neběží.

Ve výchozím nastavení hyprsunset s vaší obrazovkou nedělá vůbec nic. `~/.config/hypr/hyprsunset.conf` se dodává s identitním profilem právě proto, aby displej zůstal nedotčený, dokud si o teplo neřeknete. Pokud chcete, aby se přepínal podle hodin, nahraďte ho časovým profilem:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Pak hyprsunset spouštějte při přihlášení přidáním `o.launch_on_start("hyprsunset")` do `~/.config/hypr/autostart.lua`. Dvojice 4000K/6500K, kterou přepínač používá, je pevná, takže pokud chcete jinou teplotu, zamiřte do konfiguračního souboru.

### Nerušit

`Super + Ctrl + Alt + ,` ztlumí oznámení. Dokud je zapnutý, nevyskakují žádná toast oznámení a v liště sedí přeškrtnutý zvonek, aby vám připomínal, proč je na ploše ticho.

Nic se neztratí. Ztlumená oznámení se podrží: poslední z nich vrátíte zpět na obrazovku pomocí `Super + Shift + Alt + ,`. Zbytek viz [oznámení](10-notices.md).

Tři druhy zpráv přesto projdou: vlastní potvrzovací toasty Omarchy pro něco, co jste právě udělali ("Theme changed", "Screenshot saved"), kritická upozornění odeslaná z příkazové řádky a ověřovací kódy. Chatovací aplikace, které označují všechno jako kritické, aby si vynutily vaši pozornost, se nekvalifikují.

### Nečinnost

Shell Omarchy má na starosti chování při nečinnosti a časování je blok `idle` na nejvyšší úrovni v `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Obě čísla jsou sekundy počítané od okamžiku, kdy jste přestali být aktivní — ne od sebe navzájem. Takže s výchozím nastavením se spořič obrazovky objeví po dvou a půl minutách a zamykací obrazovka převezme vládu v pěti minutách, ať už spořič běžel, nebo ne. Uložte soubor a shell nové časování převezme okamžitě.

Pokud spořič obrazovky zavřete před termínem zamknutí, počítá se to jako aktivita a čekající zamknutí se zruší. Nezamknete se ven jen proto, že jste se na stroj letmo podívali.

Chcete-li zamykání při nečinnosti úplně zastavit, `Super + Ctrl + I` — nebo `omarchy toggle idle` — zapne režim zůstat vzhůru a v liště se objeví indikátor šálku kávy. Ten zmáčkněte před dlouhou prezentací nebo buildem, který chcete sledovat. Zmáčkněte ho znovu a vrátíte se do normálu. `omarchy toggle idle status` vytiskne aktuální stav jako JSON, pokud ho potřebujete ze skriptu.

Tady jde o zamykání a spořič obrazovky, ne o napájení. Uspání a hibernace mají vlastní nastavení ve [spánku systému](36-system-sleep.md).

### Spořič obrazovky

Spořič obrazovky Omarchy je ASCII art procházející náhodnými textovými efekty, jedna instance na monitor. Jakákoli klávesa nebo pohyb myši ho ukončí.

Spustit ho můžete na vyžádání ze _System > Screensaver_ (`Super + Esc`), což ho vynutí i tehdy, když jste spořič při nečinnosti vypnuli. Ve výchozím nastavení k němu není přiřazená žádná klávesová zkratka.

`omarchy toggle screensaver` vypne ten při nečinnosti, pokud chcete přejít rovnou od práce k zamknutí. Jakákoli klávesa, kliknutí, scrollování nebo pohyb myši ho zavře.

Logo, které kreslí, si můžete změnit pod _Appearance > Branding > Screensaver_. Nahrajte png nebo svg a Omarchy ho převede do ASCII. Viz [branding](41-branding.md).

### Zamykací obrazovka

`Super + Ctrl + L` stroj zamkne. Spustí to zamykací obrazovku ze shellu Omarchy, zhasne displej, resetuje rozložení klávesnice na první, abyste nepsali heslo v nesprávné abecedě, a — pokud ho máte spuštěný — cestou ven zamkne 1Password.

Zamykací obrazovka přijímá heslo a přijme i otisk prstu, jakmile si ho nastavíte. To a další způsoby ověřování pokrývá [hardwarové ověřování](37-hardware-authentication.md).
