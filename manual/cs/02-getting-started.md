# Začínáme

Omarchy se instaluje pomocí ISO. Můžete si vybrat mezi instalací na celý disk, která převezme celý disk, nebo instalací do volného místa, která Omarchy umístí do nepřiděleného místa na disku — takto spouštíte dual boot vedle Windows nebo jiného OS (viz [instalace dual boot](50-dual-boot-install.md) — upozorňujeme, že ve Windows budete nejprve muset vypnout BitLocker). V obou případech instalace standardně používá úplné šifrování a volba celého disku vybraný disk smaže, takže si před použitím stávajícího disku nezapomeňte udělat zálohu!

Na Macu s Apple Silicon instalujete místo toho z macOS, bez ISO nebo USB flash disku. Viz [Omarchy pro Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Nejprve si [stáhněte ISO Omarchy](https://omarchy.org/), umístěte ho na USB flash disk (ve Windows použijte [Rufus](https://rufus.ie/), na Macu [balenaEtcher](https://etcher.balena.io/) nebo na Linuxu [caligula](https://github.com/ifd3f/caligula)) a nabootujte z něj.

Před nabootováním z USB flash disku vypněte v nastavení UEFI **Secure Boot**, ale **TPM 2.0** nechte zapnuté. [Secure Boot si můžete nastavit](48-security.md#secure-boot), jakmile bude Omarchy nainstalované.

Poté odpovězte na konfigurační otázky a potvrďte je takto:

 ![install-config](images/install-config.webp)

Poté vyberte disk pro instalaci, usaďte se a sledujte instalační show. Na nejrychlejších moderních počítačích to může být hotové za méně než minutu, ale ani na starším počítači by to nemělo trvat déle než 5 minut.

 ![install-done](images/install-done.webp)

Teď jste připraveni na Omarchy!

### Používejte kabelovou klávesnici nebo klávesnici s 2.4ghz!

Šifrování celého disku vám při spuštění nedovolí zadat heslo z Bluetooth klávesnice. Stejně jako nemůžete Bluetooth klávesnici použít pro vstup do BIOS na PC. Budete potřebovat klávesnici, která používá buď 2.4ghz dongle, nebo kabel (což je stejně mnohem příjemnější kvůli latenci!). Osobně miluji [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalace pro jiného vlastníka

Pokud počítač připravujete pro někoho jiného — člena rodiny, nového zaměstnance, kupujícího — neměli byste za něj odpovídat na osobní otázky. Stiskněte `Ctrl + C` hned na úplně první obrazovce instalátoru (výběr klávesnice) a Omarchy místo toho nabídne přípravu počítače pro jiného vlastníka. Systém se nainstaluje hned, ale veškeré osobní nastavení — rozložení klávesnice, uživatelské jméno, heslo — se odloží až do prvního spuštění počítače. Disk je stále šifrovaný a heslo, které si nový vlastník při tom prvním spuštění zvolí, se stane i šifrovacím heslem. (Počítač, který už používáte, můžete předat i bez přeinstalace — viz [resetování počítače](48-security.md).)

### Bezobslužné instalace

ISO se umí nainstalovat i úplně samo — bez klávesnice, bez průvodce — když mu předáte jeho konfiguraci na druhém disku. Takto se Omarchy používá jako základní obraz pro VM a flotily počítačů. Viz [bezobslužné instalace](51-unattended-installs.md).

### Šifrování

Omarchy se vždy instaluje se šifrováním. Je to bezpečná a zodpovědná volba pro každý počítač, který se může ztratit nebo být ukraden. Nechcete, aby se kdokoli s přístupem k vašemu hardwaru mohl dostat k vašim datům!

U počítače, který se musí spustit bez toho, aby u něj někdo zadával heslo k disku, jako je vzdálený počítač nebo počítač, který jste předali agentovi, místo toho zapněte [Přihlášení bez hesla](48-security.md#passwordless-login).

### Jazyk

Omarchy mluví 50 jazyky — stejnou sadou jako omarchy.org — a výchozí je angličtina. Chcete-li jazyk změnit, otevřete nabídku Omarchy a přejděte do _Nastavení > Oblast > Jazyk_, nebo v terminálu spusťte `omarchy language <code>` (`omarchy language list` zobrazí kódy). Nabídka, plocha a vlastní oznámení Omarchy změní jazyk okamžitě a každá aplikace, kterou poté otevřete, se také přizpůsobí. Aplikace, které už byly otevřené, se přepnou, jakmile je restartujete.

Chcete-li si jazyk ponechat, ale psát data, časy, čísla, peníze, jednotky a velikosti papíru tak, jak to dělá jiná oblast (řekněme angličtina s evropským formátem data a 24hodinovým časem), vyberte oblast v _Nastavení > Oblast > Formáty_, kde se u každé volby zobrazí ukázka, nebo spusťte `omarchy region formats <code>` (`omarchy region formats list` zobrazí kódy). Volba _Stejné jako jazyk_ se vrátí k vlastním formátům daného jazyka. Stejně jako přepnutí jazyka se to projeví u aplikací, které poté otevřete.

Omarchy je k dispozici ve dvou edicích. Čínská edice má zrcadla Omarchy pro Čínu a aplikace, které fungují v pevninské Číně místo těch blokovaných, včetně jejich klávesových zkratek; globální edice je všechno ostatní. Instalátor čínskou edici vybere podle časového pásma pevninské Číny. Chcete-li edici změnit, vyberte _Čína_ nebo _Globální_ v _Nastavení > Oblast > Edice_, nebo spusťte `omarchy region set cn` nebo `omarchy region set global`. Okamžitě to přidá aplikace a klávesové zkratky dané edice a zaktualizuje systém z jejích zrcadel; vývojářské nástroje, jako jsou npm, pip a Go, se přizpůsobí po příštím restartu.

### Pomoc, když se zaseknete

Pokud se zaseknete, obvykle najdete někoho, kdo vám ochotně pomůže, v kanálu _#omarchy-help_ na [komunitním Discordu](https://omarchy.org/discord).
