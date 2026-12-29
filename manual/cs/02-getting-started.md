# Začínáme

Omarchy se instaluje pomocí ISO. Můžete si vybrat mezi instalací na celý disk, která převezme celý disk, nebo instalací do volného místa, která Omarchy umístí do nepřiděleného místa na disku — takto provedete dual boot vedle Windows nebo jiného OS (viz [instalace dual bootu](50-dual-boot-install.md) — nezapomeňte, že nejdřív budete muset ve Windows vypnout BitLocker). Tak či tak je instalace vždy plně šifrovaná a varianta pro celý disk vybraný disk smaže, takže pokud použijete stávající disk, nezapomeňte si nejdřív udělat zálohu!

Na Macu s Apple Silicon instalujete místo toho z macOS, bez ISO i USB disku. Viz [Omarchy pro Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Nejdřív si [stáhněte ISO Omarchy](https://omarchy.org/), nahrajte ho na USB disk (ve Windows použijte [Rufus](https://rufus.ie/), na Macu [balenaEtcher](https://etcher.balena.io/) nebo na Linuxu [caligula](https://github.com/ifd3f/caligula)) a ze disku nabootujte.

Existují tři ISO, takže si vyberte to pro váš stroj:

- **x86** pro PC s procesorem Intel nebo AMD.
- **ARM** pro NVIDIA DGX Spark, laptopy RTX Spark od ASUS a Dell a Raspberry Pi 4.
- **Snapdragon** pro laptopy s procesorem Qualcomm Snapdragon.

V pevninské Číně si místo toho stáhněte ISO edice pro Čínu z [omarchy.cn](https://omarchy.cn/).

Omarchy podporuje Secure Boot a [nastavíte ho](48-security.md#secure-boot), jakmile bude Omarchy nainstalované. Samotný USB disk s ním zatím spuštění nezvládne, takže před spuštěním ze disku vypněte **Secure Boot** v nastavení UEFI, ale **TPM 2.0** nechte zapnuté.

Nejste připraveni instalovat? Stiskněte `Space` na uvítací obrazovce instalátoru a vyzkoušejte si celou plochu Omarchy, aniž byste se dotkli svých disků. Hardware a ovladače vašeho stroje jsou pro relaci nastavené, takže si můžete doopravdy otestovat Wi-Fi, zvuk, motivy i aplikace.

Pak odpovězte na konfigurační otázky a potvrďte je takto:

 ![install-config](images/install-config.webp)

Pak vyberte disk pro instalaci, pohodlně se usaďte a sledujte, jak instalace běží. Na nejrychlejších moderních strojích může být hotová za méně než minutu, ale ani na starším počítači by neměla trvat déle než 5 minut.

 ![install-done](images/install-done.webp)

Teď už můžete na Omarchy!

### Použijte kabelovou klávesnici nebo klávesnici s 2.4ghz!

Šifrování celého disku vám při spuštění nedovolí zadat heslo z Bluetooth klávesnice. Stejně jako na PC nemůžete použít Bluetooth klávesnici k tomu, abyste se dostali do BIOSu. Budete potřebovat klávesnici, která používá buď 2.4ghz dongle, nebo kabel (což je pro latenci stejně mnohem příjemnější!). Osobně miluju [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalace pro jiného majitele

Pokud chystáte stroj pro někoho jiného — člena rodiny, nového zaměstnance, kupujícího — neměli byste osobní otázky zodpovídat za něj. Stiskněte `Ctrl + C` na úplně první obrazovce instalátoru (výběr klávesnice) a Omarchy místo toho nabídne přípravu stroje pro jiného majitele. Systém se nainstaluje hned, ale veškeré osobní nastavení — rozložení klávesnice, uživatelské jméno, heslo — se odloží až na první spuštění stroje. Disk je nadále šifrovaný a heslo, které si nový majitel zvolí při tomto prvním spuštění, se stane i šifrovacím heslem. (Stroj, který už jste používali, můžete předat i bez přeinstalace — viz [resetování počítače](48-security.md).)

### Bezobslužné instalace

ISO se umí nainstalovat i úplně samo — bez klávesnice, bez průvodce — když dostane svou konfiguraci na druhém disku. Takto můžete Omarchy považovat za základní obraz pro VM a flotily strojů. Viz [bezobslužné instalace](51-unattended-installs.md).

### Šifrování

Omarchy se vždy instaluje se šifrováním. Je to bezpečná a zodpovědná volba pro každý počítač, který může být ztracen nebo ukraden. Nechcete, aby se kdokoli s přístupem k vašemu hardwaru mohl dostat k vašim datům!

U stroje, který se musí spustit, aniž by byl někdo u něj a mohl zadat heslo k disku, jako je vzdálený stroj nebo stroj, který jste předali agentovi, místo toho zapněte [Přihlášení bez hesla](48-security.md#passwordless-login).

### Jazyk

Omarchy mluví 50 jazyky — stejnou sadou jako omarchy.org — a výchozí je angličtina. Chcete-li jazyk přepnout, otevřete nabídku Omarchy a přejděte do _Nastavení > Oblast > Jazyk_, nebo v terminálu spusťte `omarchy language <code>` (`omarchy language list` zobrazí kódy). Nabídka, plocha i vlastní oznámení Omarchy se změní okamžitě a každá aplikace, kterou poté otevřete, je bude následovat. Aplikace, které už byly otevřené, se přepnou, jakmile je restartujete.

Chcete-li si jazyk nechat, ale data, časy, čísla, peníze, jednotky a formáty papíru psát tak, jak to dělá jiná oblast (třeba angličtinu s evropskými daty a 24hodinovými hodinami), vyberte oblast v _Nastavení > Oblast > Formáty_, kde každá volba zobrazuje ukázku, nebo spusťte `omarchy region formats <code>` (`omarchy region formats list` zobrazí kódy). _Stejné jako jazyk_ se vrátí k formátům vlastního jazyka. Stejně jako přepnutí jazyka se i toto týká aplikací, které otevřete poté.

Omarchy má dvě edice. Edice pro Čínu obsahuje čínská zrcadla Omarchy a aplikace, které v pevninské Číně fungují místo těch blokovaných, včetně jejich klávesových zkratek; globální edice je vše ostatní. Instalátor vybere edici pro Čínu podle časového pásma pevninské Číny. Chcete-li edici přepnout, vyberte _Čína_ nebo _Globální_ v _Nastavení > Oblast > Edice_, nebo spusťte `omarchy region set cn` nebo `omarchy region set global`. Okamžitě přidá aplikace a klávesové zkratky dané edice a aktualizuje systém z jejích zrcadel; vývojářské nástroje jako npm, pip a Go budou následovat po vašem dalším restartu.

### Pomoc, když se zaseknete

Pokud se zaseknete, obvykle najdete někoho ochotného pomoci v kanálu _#omarchy-help_ na [komunitním Discordu](https://omarchy.org/discord).
