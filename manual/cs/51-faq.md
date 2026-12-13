# Časté dotazy

Krátké odpovědi na otázky, které lidé kladou v prvních týdnech, s odkazem na kapitolu, kde najdete celý příběh. Pokud je něco spíš rozbité než neznámé, podívejte se na [Řešení potíží](50-troubleshooting.md).

## První den

### Jak otevřu nabídku nebo spustím aplikaci?

Stiskněte `Super + Space`. Tím otevřete nabídku Omarchy, která slouží i jako spouštěč aplikací: začněte psát název aplikace a stiskněte `Enter`. `Super + Alt + Space` zobrazí všechny aplikace jako mřížku. Viz [okna a pracovní plochy](08-navigation.md).

### Jak zavřu okno?

`Super + W`. Přesouvání, změnu velikosti a vše ostatní najdete v části [okna a pracovní plochy](08-navigation.md).

### Jak zobrazím všechny klávesové zkratky?

`Super + K` zobrazí všechny hlavní zkratky na obrazovce. Úplný přehled najdete v části [klávesové zkratky](10-hotkeys.md).

### Jak nainstaluji aplikaci?

V nabídce Omarchy zvolte _Instalovat > Balíček_ a napište její název. Pokud tam není, zkuste _Instalovat > AUR_. Viz [instalace a odstraňování softwaru](17-other-packages.md).

### Jak se zbavím všeho toho softwaru navíc?

Pokud nechcete programy jako Obsidian nebo LibreOffice ani žádnou další předinstalovanou věc, můžete je velmi snadno odstranit:

- **Jeden balíček po druhém:** spusťte _Odstranit > Balíček_, kde uvidíte všechny nainstalované balíčky. Klávesou `Tab` vyberte všechny, které chcete odstranit, a klávesou `Return` odeberte vše, co jste vybrali.
- **Webové aplikace:** pomocí _Odstranit > Webová aplikace_ odstraňte všechny předinstalované webové aplikace, které nechcete.
- **Všechno najednou:** spusťte _Odstranit > Předinstalované_, čímž jedním tahem vymetete všechny předinstalované doplňky (webové aplikace, TUI a volitelné aplikace). Klávesové zkratky, které je spouštěly, zmizí s nimi, takže vám zůstane čistý stůl zkratek, který si můžete zaplnit vlastními v části _Nastavení > Klávesnice > Klávesové zkratky_.

### Jak vrátím zpět aktualizaci, která se pokazila?

Nabootujte zpět do snímku, který Omarchy vytvořila před aktualizací. Viz [snímky systému](48-system-snapshots.md).

### Jak změním heslo?

_Aktualizace > Heslo_ v nabídce Omarchy změní vaše přihlašovací heslo a heslo k disku společně. Viz [zabezpečení](49-security.md#changing-your-passwords).

### Jak spustím Omarchy vedle Windows?

Viz [dual boot s Windows](04-dual-boot-install.md). Chcete-li místo toho spustit Windows uvnitř Omarchy, viz [Windows VM](24-windows-vm.md).

## Klávesnice, hodiny a region

### Jak přepínám mezi rozloženími klávesnice?

V nabídce Omarchy si v části _Nastavení > Klávesnice > Vstupy klávesnice_ vyberte rozložení, která chcete, poté mezi nimi přepínejte stiskem `Super + I` a pomocí `Super + Shift + I` se vracejte zpět. Horní panel zobrazí vaše aktuální rozložení, jakmile jich máte více než jedno, a přepnout můžete i kliknutím na něj. Viz [Klávesnice, myš, trackpad](35-keyboard-mouse-trackpad.md).

### Jak změním formát hodin na 12hodinový?

Klikněte na hodiny v horním panelu pravým tlačítkem a procházejte běžné formáty včetně těch 12hodinových. Formát můžete nastavit i přímo:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Zobrazí se Neděle 10:55 AM.

### Jak změním časové pásmo?

V nabídce Omarchy spusťte _Nastavení > Region > Časové pásmo_ a vyberte si ze seznamu. Pokud je časové pásmo správné, ale hodiny samotné se rozešly, _Aktualizace > Čas_ za vás restartuje synchronizaci času.

## Síť a disky

### Jak změním DNS, nasdílím Wi-Fi nebo zkontroluji rychlost připojení?

DNS najdete v části _Nastavení > Síť > DNS_, část _Nastavení > Síť > QR kód_ zobrazí kód, který může telefon naskenovat a připojit se k vaší Wi-Fi, a část _Spouštěč > Test rychlosti > Test rychlosti sítě_ změří vaše připojení. Viz [síťování](36-networking.md).

### Jak zkontroluji, jak rychlý je můj disk?

_Spouštěč > Test rychlosti > Test rychlosti disku_ změří živou rychlost čtení a zápisu na vašem disku, případně `omarchy disk speedtest` z terminálu.

## Tiskárny a displeje

### Jak přidám tiskárnu?

Tisk je nastavený a běží hned po instalaci, ale tiskárny v síti se samy neobjeví, takže si každou přidáte sami:

1. Otevřete _Nastavení tisku_ z mřížky aplikací (`Super + Alt + Space`).
2. Zvolte _Přidat_ a dejte tomu chvíli na hledání. Tiskárna připojená přes USB a většina síťových tiskáren se najde za vás.
3. Pokud vaše v seznamu není, zvolte _Síťová tiskárna > Internet Printing Protocol (ipp)_ a zadejte její adresu. Vlastní displej tiskárny nebo její webová stránka vám řekne, jaká to je, obvykle něco jako `192.168.1.50` s frontou `ipp/print`.
4. Zvolte _Vpřed_ a vyberte ovladač. Moderní tiskárna funguje nejlépe s bezovladačovým profilem _IPP Everywhere_ a starší chce vlastní ovladač pro daný model.

Klikněte na tiskárnu pravým tlačítkem a zvolte _Nastavit jako výchozí_, abyste vybrali, po které vaše aplikace sáhnou jako první, a _Vlastnosti_ pro nastavení velikosti papíru, oboustranného tisku a kvality.

Tisk do PDF souboru funguje i bez jakékoli tiskárny.

### Jak zprovozním reproduktory + webkameru na mém Apple Studio Display?

Člověk by si myslel, že to všechno musí fungovat po pouhém zapojení USB-C, ale bohužel tomu tak není. Řešení, které jsem našel a díky kterému to funguje spolehlivě, je použití [kabelu WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Pak reproduktory a webkamera fungují na jedničku.

Ovládání jasu u Apple displejů (Studio i XDR) je vestavěné, na běžných klávesách pro jas na klávesnici. Viz [monitory](34-monitors.md#apple-displays).

## Soubory

### Jak změním, kam se ukládají snímky obrazovky nebo nahrávky obrazovky?

Uložené snímky obrazovky jdou ve výchozím nastavení do `~/Pictures/Screenshots`. Chcete-li použít jiný adresář, přidejte toto do souboru v `~/.config/uwsm/env.d/` (například `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Totéž můžete udělat pro nahrávky obrazovky pomocí `OMARCHY_SCREENRECORD_DIR`.

Omasnap, nástroj pro snímky obrazovky, svůj adresář pro snímky obrazovky vytvoří automaticky. Adresář pro nahrávky obrazovky si vytvořte sami, poté Omarchy restartujte, aby se kterákoli ze změn projevila.
