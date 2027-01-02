# FAQ

Krátké odpovědi na otázky, které lidé kladou v prvních týdnech, s odkazem na kapitolu, kde najdeš celý příběh. Pokud je něco spíš rozbité než neznámé, podívej se na [Odstraňování problémů](50-troubleshooting.md).

## První den

### Jak otevřu nabídku nebo spustím aplikaci?

Stiskni `Super + Space`. Tím otevřeš nabídku Omarchy, která slouží i jako spouštěč aplikací: začni psát název aplikace a stiskni `Enter`. `Super + Alt + Space` zobrazí všechny aplikace jako mřížku. Viz [okna a pracovní plochy](08-navigation.md).

### Jak zavřu okno?

`Super + W`. Přesouvání, změnu velikosti a zbytek najdeš v [oknech a pracovních plochách](08-navigation.md).

### Jak zobrazím všechny klávesové zkratky?

`Super + K` zobrazí všechny ty hlavní na obrazovce. Kompletní přehled najdeš v [klávesových zkratkách](10-hotkeys.md).

### Jak nainstaluji aplikaci?

Vyber v nabídce Omarchy _Install > Package_ a napiš její název. Pokud tam není, zkus _Install > AUR_. Viz [instalace a odebírání softwaru](17-other-packages.md).

### Jak se zbavím všeho toho softwaru navíc?

Pokud nechceš programy jako Obsidian nebo LibreOffice ani žádnou další předinstalovanou věc, můžeš je velmi snadno odebrat:

- **Jeden balíček po druhém:** spusť _Remove > Package_ a uvidíš všechny nainstalované balíčky. Klávesou `Tab` vyber všechny, které chceš odebrat, a pak všechno vybrané odstraň klávesou `Return`.
- **Webové aplikace:** pomocí _Remove > Web App_ odeber všechny předinstalované webové aplikace, které nechceš.
- **Všechno najednou:** spusť _Remove > Preinstalls_ a všechna předinstalovaná rozšíření (webové aplikace, TUIs a volitelné aplikace) vymeteš jedním tahem. Klávesové zkratky, které je spouštěly, zmizí s nimi, takže ti zůstane čistý štít vazeb, který si můžeš zaplnit vlastními pod _Setup > Keyboard > Keybindings_.

### Jak vrátím aktualizaci, která se pokazila?

Nabootuj zpět do snímku, který Omarchy vytvořilo před aktualizací. Viz [snímky systému](48-system-snapshots.md).

### Jak změním své heslo?

_Update > Password_ v nabídce Omarchy změní tvoje přihlašovací heslo a heslo k disku najednou. Viz [zabezpečení](49-security.md#changing-your-passwords).

### Jak spustím Omarchy vedle Windows?

Viz [dual boot s Windows](04-dual-boot-install.md). Pokud chceš místo toho spustit Windows uvnitř Omarchy, podívej se na [Windows VM](24-windows-vm.md).

## Klávesnice, hodiny a region

### Jak přepínám mezi rozloženími klávesnice?

Vyber rozložení, která chceš, v nabídce Omarchy pod _Setup > Keyboard > Layouts_, pak jimi procházej stisknutím `Super + I` a zpět se vracej pomocí `Super + Shift + I`. Jakmile máš víc než jedno rozložení, horní lišta ukazuje to aktuální a přepnout můžeš i kliknutím na něj. Viz [Klávesnice, myš, trackpad](35-keyboard-mouse-trackpad.md).

### Jak změním formát hodin na 12hodinový?

Klikni pravým tlačítkem na hodiny v horní liště a procházej běžné formáty včetně těch 12hodinových. Formát můžeš nastavit i přímo:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Tím se zobrazí neděle 10:55 AM.

### Jak změním své časové pásmo?

Spusť v nabídce Omarchy _Setup > Region > Timezone_ a vyber ze seznamu. Když cestuješ, Omarchy si všimne, že místní čas je jiný, a nabídne přepnutí. Pokud je časové pásmo správně, ale hodiny samotné se rozcházejí, _Update > Time_ za tebe restartuje synchronizaci času.

## Síť a disky

### Jak změním své DNS, nasdílím svou Wi-Fi nebo zkontroluji rychlost připojení?

DNS najdeš pod _Setup > Network > DNS_, _Setup > Network > QR Code_ zobrazí kód, který může telefon naskenovat a připojit se k tvé Wi-Fi, a _Trigger > Speed Test > Network_ změří tvoje připojení. Viz [síťové nastavení](36-networking.md).

### Jak zkontroluji, jak rychlý je můj disk?

_Trigger > Speed Test > Disk_ měří aktuální rychlost čtení a zápisu na tvém disku, nebo z terminálu použij `omarchy disk speedtest`.

## Tiskárny a displeje

### Jak přidám tiskárnu?

Tisk je nastavený a běží hned po instalaci, ale tiskárny na síti se samy od sebe neobjeví, takže si každou přidáš sám:

1. Otevři _Print Settings_ z mřížky aplikací (`Super + Alt + Space`).
2. Zvol _Add_ a dej tomu chvíli na hledání. Tiskárna zapojená přes USB a většina síťových tiskáren se najde za tebe.
3. Pokud ta tvoje v seznamu není, vyber _Network Printer > Internet Printing Protocol (ipp)_ a zadej její adresu. Vlastní displej tiskárny nebo její webová stránka ti řeknou, co to je, obvykle něco jako `192.168.1.50` s frontou `ipp/print`.
4. Zvol _Forward_ a vyber ovladač. Moderní tiskárna funguje nejlépe na bezovladačovém profilu _IPP Everywhere_ a starší chce vlastní ovladač daného modelu.

Klikni na tiskárnu pravým tlačítkem a zvol _Set as Default_, abys vybral, po které budou tvoje aplikace sahat jako první, a _Properties_ pro nastavení velikosti papíru, oboustranného tisku a kvality.

Tisk do souboru PDF funguje i bez jakékoli tiskárny.

### Jak zprovozním reproduktory + webkameru na svém Apple Studio Display?

Člověk by si myslel, že to všechno bude fungovat pouhým zapojením USB-C, ale bohužel to tak není. Řešení, které jsem našel a díky kterému to funguje spolehlivě, je použití [kabelu WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Pak reproduktory a webkamera fungují na jedničku.

Ovládání jasu pro displeje Apple (Studio i XDR) je vestavěné, na běžných klávesách pro jas na klávesnici. Viz [monitory](34-monitors.md#apple-displays).

## Soubory

### Jak změním, kam se ukládají snímky obrazovky nebo záznamy obrazovky?

Uložené snímky obrazovky jdou ve výchozím nastavení do `~/Pictures/Screenshots`. Pokud chceš použít jiný adresář, přidej toto do souboru pod `~/.config/uwsm/env.d/` (třeba `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Totéž můžeš udělat pro záznamy obrazovky pomocí `OMARCHY_SCREENRECORD_DIR`.

Omasnap, nástroj pro snímky obrazovky, si adresář pro snímky obrazovky vytvoří automaticky. Adresář pro záznamy obrazovky si vytvoř sám a pak restartuj Omarchy, aby se kterákoli z těchto změn projevila.
