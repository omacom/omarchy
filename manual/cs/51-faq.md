# Časté dotazy

Krátké odpovědi na otázky, které lidé kladou v prvních týdnech, s odkazem na kapitolu, kde najdete celý příběh. Pokud je něco spíš rozbité než neznámé, viz [Řešení potíží](50-troubleshooting.md).

## První den

### Jak otevřu menu nebo spustím aplikaci?

Stiskněte `Super + Space`. Tím otevřete menu Omarchy, které funguje i jako spouštěč aplikací: začněte psát název aplikace a stiskněte `Enter`. `Super + Alt + Space` zobrazí všechny aplikace v mřížce. Viz [okna a pracovní plochy](08-navigation.md).

### Jak zavřu okno?

`Super + W`. Přesouvání, změnu velikosti a další najdete v kapitole [okna a pracovní plochy](08-navigation.md).

### Jak zobrazím všechny klávesové zkratky?

`Super + K` zobrazí všechny hlavní zkratky na obrazovce. Úplný přehled najdete v kapitole [klávesové zkratky](10-hotkeys.md).

### Jak nainstaluji aplikaci?

V menu Omarchy zvolte _Install > Package_ a zadejte její název. Pokud tam není, zkuste _Install > AUR_. Viz [instalace a odebírání softwaru](17-other-packages.md).

### Jak se zbavím všeho toho softwaru navíc?

Pokud nechcete programy jako Obsidian nebo LibreOffice ani žádné další předinstalované věci, můžete je velmi snadno odebrat:

- **Jeden balíček po druhém:** spusťte _Remove > Package_ a zobrazí se vám každý nainstalovaný balíček. Pomocí `Tab` vyberte ty, které chcete odebrat, a pomocí `Return` pak odeberete vše vybrané.
- **Webové aplikace:** pomocí _Remove > Web App_ odeberete libovolné předinstalované webové aplikace, které nechcete.
- **Všechno najednou:** spusťte _Remove > Preinstalls_ a jedním tahem vymetete všechny předinstalované doplňky (webové aplikace, TUIs a volitelné aplikace). Klávesové zkratky, které je spouštěly, zmizí s nimi, takže vám zůstane čistý štít vazeb, které si můžete zaplnit vlastními v _Setup > Keyboard > Keybindings_.

### Jak vrátím zpět aktualizaci, která se pokazila?

Nabootujte zpět do snímku, který Omarchy pořídilo před aktualizací. Viz [snímky systému](48-system-snapshots.md).

### Jak změním své heslo?

_Update > Password_ v menu Omarchy změní vaše přihlašovací heslo a heslo disku zároveň. Viz [zabezpečení](49-security.md#changing-your-passwords).

### Jak spustím Omarchy vedle Windows?

Viz [dual boot s Windows](04-dual-boot-install.md). Pokud chcete místo toho provozovat Windows uvnitř Omarchy, viz [Windows VM](24-windows-vm.md).

## Klávesnice, hodiny a region

### Jak přepínám mezi rozloženími klávesnice?

V menu Omarchy si v _Setup > Keyboard > Layouts_ vyberte rozložení, která chcete, pak stisknutím `Super + I` mezi nimi procházíte vpřed a `Super + Shift + I` zpět. Jakmile máte víc než jedno, horní lišta zobrazuje vaše aktuální rozložení a přepnout můžete i kliknutím na něj. Viz [Klávesnice, myš a trackpad](35-keyboard-mouse-trackpad.md).

### Jak změním formát hodin na 12hodinový?

Klikněte pravým tlačítkem na hodiny v horní liště a procházejte běžné formáty, včetně 12hodinových. Formát můžete nastavit i přímo:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Zobrazí se neděle 10:55 AM.

### Jak změním své časové pásmo?

V menu Omarchy spusťte _Setup > Region > Timezone_ a vyberte ze seznamu. Pokud je časové pásmo správné, ale samotné hodiny se rozcházejí, _Update > Time_ za vás restartuje synchronizaci času.

## Síť a disky

### Jak změním svůj DNS, nasdílím svou Wi-Fi nebo zkontroluji rychlost připojení?

DNS najdete v _Setup > Network > DNS_, _Setup > Network > QR Code_ zobrazí kód, který může telefon naskenovat a připojit se k vaší Wi-Fi, a _Trigger > Speed Test > Network_ změří vaše připojení. Viz [síťování](36-networking.md).

### Jak zkontroluji, jak rychlý je můj disk?

_Trigger > Speed Test > Disk_ měří aktuální rychlost čtení a zápisu na vašem disku, případně `omarchy disk speedtest` z terminálu.

## Tiskárny a displeje

### Jak přidám tiskárnu?

Tisk je nastavený a běží hned po instalaci, ale tiskárny v síti se samy neobjeví, takže si každou přidáte sami:

1. Otevřete _Print Settings_ z mřížky aplikací (`Super + Alt + Space`).
2. Zvolte _Add_ a dejte tomu chvíli na vyhledání. Tiskárna připojená přes USB a většina síťových tiskáren se najde za vás.
3. Pokud ta vaše v seznamu není, vyberte _Network Printer > Internet Printing Protocol (ipp)_ a zadejte její adresu. Prozradí vám ji vlastní displej tiskárny nebo její webová stránka, obvykle něco jako `192.168.1.50` s frontou `ipp/print`.
4. Zvolte _Forward_ a vyberte ovladač. Moderní tiskárna funguje nejlépe s bezovladačovým profilem _IPP Everywhere_ a starší chce vlastní ovladač daného modelu.

Klikněte pravým tlačítkem na tiskárnu a zvolte _Set as Default_, čímž vyberete, po které vaše aplikace sáhnou jako první, a _Properties_ pro nastavení velikosti papíru, duplexu a kvality.

Tisk do souboru PDF funguje i bez jakékoli tiskárny.

### Jak zprovozním reproduktory + webkameru na mém Apple Studio Display?

Člověk by si myslel, že to všechno bude fungovat jen po zapojení USB-C, ale bohužel to tak není. Řešení, které jsem našel, aby to fungovalo spolehlivě, je použít [kabel WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Pak reproduktory a webkamera fungují naprosto bez problémů.

Ovládání jasu pro displeje Apple (Studio i XDR) je vestavěné, na běžných klávesách pro jas na klávesnici. Viz [monitory](34-monitors.md#apple-displays).

## Soubory

### Jak změním, kam se ukládají snímky obrazovky nebo nahrávky obrazovky?

Uložené snímky obrazovky jdou ve výchozím nastavení do `~/Pictures/Screenshots`. Pokud chcete použít jiný adresář, přidejte toto do souboru v `~/.config/uwsm/env.d/` (například `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Totéž můžete udělat pro nahrávky obrazovky pomocí `OMARCHY_SCREENRECORD_DIR`.

Omasnap, nástroj pro snímky obrazovky, si svůj adresář pro snímky obrazovky vytváří automaticky. Adresář pro nahrávky obrazovky si vytvořte sami, pak Omarchy restartujte, aby se kterákoli z těchto změn projevila.
