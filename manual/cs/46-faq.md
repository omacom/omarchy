# Časté dotazy

### Jak přepínám mezi rozloženími klávesnice?

Vyberte si rozložení, která chcete, v nabídce Omarchy pod _Setup > Keyboard > Keyboard Inputs_, pak mezi nimi přepínejte stisknutím `Super + I` a zpět se vracejte stisknutím `Super + Shift + I`. Jakmile máte víc než jedno rozložení, lišta ukazuje to aktuální a přepnout můžete i kliknutím na něj. Další informace najdete v části [Klávesnice, myš, trackpad](34-keyboard-mouse-trackpad.md).

### Jak změním formát hodin na 12hodinový?

Pravým tlačítkem klikněte na hodiny v liště a přepínejte mezi běžnými formáty včetně těch 12hodinových. Formát můžete nastavit i přímo:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Tím se zobrazí neděle 10:55 AM.

### Jak změním své časové pásmo?

V nabídce Omarchy spusťte _Setup > Region > Timezone_ a vyberte ze seznamu. Pokud je časové pásmo správně, ale hodiny samotné se rozcházejí, _Update > Time_ za vás restartuje synchronizaci času.

### Jak změním DNS, nasdílím svou Wi-Fi nebo zjistím rychlost svého připojení?

To vše najdete v části o [sítích](35-networking.md).

### Jak zjistím, jak rychlý je můj disk?

_Trigger > Speed Test > Disk Speed Test_ měří aktuální rychlost čtení a zápisu na vašem disku, případně použijte `omarchy disk speedtest` z terminálu.

### Jak přidám tiskárnu?

Tisk je nastavený a běží hned po instalaci a každou tiskárnu si přidáte sami z _Print Settings_ ve spouštěči aplikací (`Super + Alt + Space`).

Zvolte _Add_ a dejte tomu chvilku na hledání: tiskárna připojená přes USB a většina síťových tiskáren se najdou za vás. Pokud ta vaše v seznamu není, zvolte _Network Printer > Internet Printing Protocol (ipp)_ a zadejte její adresu — řekne vám ji vlastní displej tiskárny nebo její webová stránka, obvykle něco jako `192.168.1.50` s frontou `ipp/print`. _Forward_ vám pak nabídne ovladač, přičemž moderní tiskárna funguje nejlépe na bezovladačovém profilu _IPP Everywhere_ a starší chce vlastní ovladač daného modelu.

Pravým tlačítkem klikněte na tiskárnu a zvolte _Set as Default_, abyste vybrali, po které vaše aplikace sáhnou jako první, a _Properties_ pro nastavení velikosti papíru, oboustranného tisku a kvality.

Automatické vyhledávání, kdy se tiskárny v síti objeví, aniž byste je přidávali, je dočasně vypnuté, zatímco se přepracovává, a proto je první krok výše na vás, a ne automatický. Tisk do souboru PDF funguje i úplně bez tiskárny.

### Jak změním, kam se ukládají snímky obrazovky nebo nahrávky obrazovky?

Uložené snímky obrazovky jdou ve výchozím nastavení do `~/Pictures/Screenshots`. Pokud chcete jiný adresář, přidejte toto do souboru pod `~/.config/uwsm/env.d/` (třeba `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Totéž můžete udělat pro nahrávky obrazovky pomocí `OMARCHY_SCREENRECORD_DIR`.

Omasnap si svůj adresář pro snímky obrazovky vytvoří automaticky. Adresář pro nahrávky obrazovky si vytvořte sami a pak Omarchy restartujte, aby se kterákoli ze změn prostředí projevila.

### Jak zprovozním reproduktory + webkameru na svém Apple Studio Display?

Člověk by si myslel, že to všechno bude fungovat stačí jen zapojit USB C, ale bohužel to tak není. Řešení, které jsem našel a díky kterému to spolehlivě funguje, je použití [kabelu WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Pak reproduktory a webkamera fungují jako po másle.

Pamatujte, že v Omarchy máte pro Apple displeje (jak Studio, tak XDR) vestavěné ovládání jasu pomocí běžných kláves pro jas na klávesnici.

### Jak se zbavím všeho toho softwaru navíc?

Pokud nechcete programy jako Obsidian nebo LibreOffice ani žádný další předinstalovaný balast, můžete je velmi snadno odstranit.

Spusťte _Remove > Package_ a uvidíte každý nainstalovaný balíček. Pak můžete klávesou tab vybrat libovolný balíček, který chcete odstranit, a klávesou return začít odstraňovat vše, co jste vybrali.

A pomocí _Remove > Web App_ z nabídky Omarchy můžete odstranit libovolnou z předinstalovaných webových aplikací, které nechcete.

Nebo spusťte _Remove > Preinstalls_ a vymetete všechny předinstalované doplňky — webové aplikace, TUI a volitelné aplikace — najednou. Klávesové zkratky, které je spouštěly, zmizí s nimi, takže vám zůstane čistý štít vazeb, které si můžete zaplnit vlastními v `~/.config/hypr/bindings.lua`.

---

Chyby a rozbité věci najdete v [části Řešení problémů](45-troubleshooting.md).
