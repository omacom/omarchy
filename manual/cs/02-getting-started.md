# Instalace Omarchy

Na Macu s Apple Silicon instalujete místo toho z macOS, bez ISO a bez USB disku. Viz [Omarchy pro Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Na ostatních podporovaných strojích se Omarchy instaluje z USB disku za méně než minutu na nejrychlejších moderních strojích a maximálně za 5 minut i na starším počítači. Instalace je vždy plně šifrovaná a instalace na celý disk vybraný disk smaže, takže si před použitím stávajícího disku určitě udělejte zálohu!

1. [Stáhněte si ISO Omarchy](https://omarchy.org/) pro svůj stroj (viz [které ISO](#which-iso) níže).
2. Nahrajte ho na USB disk. Ve Windows použijte [Rufus](https://rufus.ie/), na Macu [balenaEtcher](https://etcher.balena.io/), nebo na Linuxu [caligula](https://github.com/ifd3f/caligula).
3. Vypněte **Secure Boot** v nastavení UEFI (na obrazovce firmwaru, které starší PC říkají BIOS), ale **TPM 2.0** nechte zapnuté. Omarchy Secure Boot podporuje, ale samotný USB disk s ním zatím nelze spustit, takže si ho [nastavíte](49-security.md#secure-boot), jakmile bude Omarchy nainstalované.
4. Nabootujte z disku.
5. Odpovězte na konfigurační otázky a potvrďte je takto:

![Tabulka instalátoru s přehledem vašich odpovědí, s Yes a „No, change it“ pod ní](images/install-config.webp)

6. Vyberte disk pro instalaci, pohodlně se usaďte a sledujte instalační show.

![Instalátor hlásící, že Omarchy bylo nainstalováno za 2.51 sekundy, s tlačítkem Reboot Now](images/install-done.webp)

Teď jste připraveni na Omarchy!

Nejste připraveni instalovat? Stiskněte `Space` na uvítací obrazovce instalátoru a vyzkoušejte si kompletní desktop Omarchy, aniž byste se dotkli svých disků. Hardware a ovladače vašeho stroje se pro relaci nastaví, takže si můžete doopravdy otestovat Wi-Fi, zvuk, motivy i aplikace.

### Které ISO

K dispozici jsou tři ISO, takže si vyberte to pro svůj stroj:

- **x86** pro PC s procesorem Intel nebo AMD.
- **ARM** pro NVIDIA DGX Spark, notebooky RTX Spark od ASUS a Dell a Raspberry Pi 4.
- **Snapdragon** pro notebooky s procesorem Qualcomm Snapdragon.

V pevninské Číně si místo toho stáhněte ISO čínské edice z [omarchy.cn](https://omarchy.cn/).

### Instalace na celý disk, nebo dual boot

Instalátor nabízí dva druhy instalace:

- **Instalace na celý disk** převezme celý disk a smaže ho.
- **Instalace do volného místa** umístí Omarchy do nepřiděleného místa na disku. Tak můžete mít dual boot vedle Windows nebo jiného OS. Ve Windows budete muset nejprve vypnout BitLocker. Viz [instalace dual boot](04-dual-boot-install.md).

### Použijte drátovou klávesnici, nebo klávesnici s 2.4ghz!

Šifrování celého disku vám při startu nedovolí zadat heslo z Bluetooth klávesnice, stejně jako na PC nemůžete Bluetooth klávesnici použít ke vstupu do BIOSu. Budete potřebovat klávesnici, která používá buď 2.4ghz dongle, nebo kabel (což je pro latenci stejně mnohem lepší!). Já osobně miluju [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalace pro jiného vlastníka

Pokud nastavujete stroj pro někoho jiného (člena rodiny, nového zaměstnance, kupujícího), neměli byste osobní otázky zodpovídat za něj. Stiskněte `Ctrl + C` na úplně první obrazovce instalátoru (výběr klávesnice) a Omarchy místo toho nabídne přípravu stroje pro jiného vlastníka.

Systém se nainstaluje hned, ale veškeré osobní nastavení (rozložení klávesnice, uživatelské jméno, heslo) se odloží, dokud se stroj poprvé nespustí. Disk je stále šifrovaný a heslo, které si nový vlastník při tom prvním spuštění zvolí, se stane i šifrovacím heslem.

Stroj, který už jste používali, lze předat i bez přeinstalace. Viz [resetování počítače](49-security.md).

### Bezobslužné instalace

ISO se umí nainstalovat i úplně samo, bez klávesnice a bez průvodce, když dostane svou konfiguraci na druhém disku. Tak se Omarchy používá jako základní obraz pro VM a flotily strojů. Viz [bezobslužné instalace](06-unattended-installs.md).

### Šifrování

Bez šifrování nainstalovat nelze. Je to bezpečná a zodpovědná volba pro každý počítač, který se může ztratit nebo být ukraden. Nechcete, aby se kdokoli s přístupem k vašemu hardwaru dostal k vašim datům!

U stroje, který se musí spustit, aniž by tam někdo byl a zadal heslo k disku, například vzdáleného stroje nebo stroje, který jste předali agentovi, místo toho zapněte [Přihlášení bez hesla](49-security.md#passwordless-login).

### Jazyk

Omarchy mluví 50 jazyky, stejnou sadou jako omarchy.org, a výchozí je angličtina. Pro přepnutí otevřete menu Omarchy a přejděte do _Nastavení > Oblast > Jazyk_, nebo v terminálu spusťte `omarchy language <code>` (`omarchy language list` zobrazí kódy). Menu, desktop a vlastní oznámení Omarchy změní jazyk okamžitě a každá aplikace, kterou poté otevřete, ho následuje taky. Aplikace, které už byly otevřené, se přepnou, jakmile je restartujete.

![Menu Omarchy přepínající mezi angličtinou, katalánštinou, řečtinou, polštinou a sinhálštinou](images/language-menu.webp)

Pokud si chcete jazyk ponechat, ale psát data, časy, čísla, peníze, jednotky a velikosti papíru tak, jak to dělá jiná oblast (třeba angličtinu s evropskými daty a 24hodinovými hodinami), vyberte oblast v _Nastavení > Oblast > Formáty_, kde každá volba zobrazuje ukázku, nebo spusťte `omarchy region formats <code>` (`omarchy region formats list` zobrazí kódy). _Stejné jako jazyk_ se vrátí k formátům vlastního jazyka. Stejně jako přepnutí jazyka se to projeví v aplikacích, které poté otevřete.

Omarchy je ve dvou edicích. Čínská edice má čínská zrcadla Omarchy (servery, ze kterých se stahují aktualizace), a aplikace, které v pevninské Číně fungují místo blokovaných, včetně jejich klávesových zkratek. Globální edice je všechno ostatní. Instalátor vybere čínskou edici podle časového pásma pevninské Číny.

Pro přepnutí vyberte _Čína_ nebo _Globální_ v _Nastavení > Oblast > Edice_, nebo spusťte `omarchy region set cn` nebo `omarchy region set global`. Okamžitě to přidá aplikace a klávesové zkratky edice a aktualizuje systém z jejích zrcadel; vývojářské nástroje jako npm, pip a Go se přepnou po vašem příštím restartu.

### Pomoc, když se zaseknete

Pokud se zaseknete, obvykle najdete někoho ochotného pomoct v kanálu _#omarchy-help_ na [komunitním Discordu](https://omarchy.org/discord).
