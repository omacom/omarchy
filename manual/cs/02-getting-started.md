# Začínáme

Omarchy se instaluje pomocí ISO. Můžete si vybrat mezi instalací na celý disk, která převezme celý disk, nebo instalací do volného místa, která Omarchy umístí do nepřiděleného místa na disku — takhle dual bootujete vedle Windows nebo jiného OS (viz [instalace dual bootu](50-dual-boot-install.md) — nezapomeňte, že ve Windows musíte nejdřív vypnout BitLocker). Ať zvolíte cokoli, instalace ve výchozím nastavení používá plné šifrování a varianta na celý disk vybraný disk smaže, takže pokud používáte stávající disk, určitě si předem udělejte zálohu!

Na Macu s Apple Silicon instalujete místo toho z macOS, bez ISO a USB flešky. Viz [Omarchy pro Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Nejprve si [stáhněte Omarchy ISO](https://omarchy.org/), dejte ho na USB flešku (ve Windows použijte [Rufus](https://rufus.ie/), na Macu [balenaEtcher](https://etcher.balena.io/) nebo na Linuxu [caligula](https://github.com/ifd3f/caligula)) a z flešky nabootujte.

_V BIOSu musíte vypnout Secure Boot a/nebo TPM. Bez toho Omarchy nenainstalujete. Jsou to bezpečnostní schémata Microsoftu určená pro Windows a linuxové distribuce přidružené k Microsoftu._

Pak odpovězte na konfigurační otázky a potvrďte je takhle:

 ![install-config](images/install-config.webp)

Pak vyberte disk pro instalaci, pohodlně se usaďte a sledujte, jak instalační show běží. Na nejrychlejších moderních strojích to může být hotové za méně než minutu, ale ani na starším počítači by to nemělo trvat víc než 5 minut.

 ![install-done](images/install-done.webp)

Teď jste připraveni na Omarchy!

### Použijte kabelovou klávesnici nebo klávesnici na 2.4ghz!

Plné šifrování disku vám při spuštění nedovolí zadat heslo z Bluetooth klávesnice. Stejně jako se s Bluetooth klávesnicí nedostanete do BIOSu na PC. Budete potřebovat klávesnici, která používá buď 2.4ghz dongle, nebo kabel (což je pro latenci stejně mnohem lepší!). Osobně miluju [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalace pro jiného majitele

Pokud stroj připravujete pro někoho jiného — člena rodiny, nového zaměstnance, kupujícího — neměli byste osobní otázky odpovídat za něj. Na úplně první obrazovce instalátoru (výběr klávesnice) stiskněte `Ctrl + C` a Omarchy místo toho nabídne přípravu stroje pro jiného majitele. Systém se nainstaluje hned, ale veškeré osobní nastavení — rozložení klávesnice, uživatelské jméno, heslo — se odloží až na první spuštění stroje. Disk je pořád šifrovaný a heslo, které si nový majitel zvolí při tom prvním spuštění, se stane i šifrovacím heslem. (Stroj, který už jste používali, můžete předat i bez přeinstalace — viz [resetování počítače](48-security.md).)

### Bezobslužné instalace

ISO se umí nainstalovat i úplně samo — bez klávesnice, bez průvodce — když mu předáte konfiguraci na druhém disku. Takhle se s Omarchy zachází jako se základní imagí pro VM a flotily strojů. Viz [bezobslužné instalace](51-unattended-installs.md).

### Šifrování

Omarchy se vždy instaluje se šifrováním. Je to bezpečná a zodpovědná volba pro každý počítač, který se může ztratit nebo být ukraden. Nechcete, aby se kdokoli s přístupem k vašemu hardwaru mohl dostat k vašim datům!

U stroje, který musí nabootovat, aniž by tam někdo zadával heslo k disku, třeba vzdáleného stroje nebo stroje, který jste předali agentovi, místo toho zapněte [přihlášení bez hesla](48-security.md#passwordless-login).

### Jazyk

Omarchy mluví 50 jazyky — stejnou sadou jako omarchy.org — a výchozí je angličtina. Pro přepnutí otevřete nabídku Omarchy a přejděte do _Nastavení > Oblast > Jazyk_, nebo v terminálu spusťte `omarchy language <code>` (`omarchy language list` zobrazí kódy). Nabídka, plocha a vlastní oznámení Omarchy změní jazyk okamžitě a každá aplikace, kterou poté otevřete, se přidá taky. Aplikace, které už byly otevřené, se přepnou, jakmile je restartujete.

Pokud si chcete jazyk nechat, ale data, časy, čísla, peněžní částky, jednotky a velikosti papíru psát způsobem jiné oblasti (třeba angličtinu s evropskými daty a 24hodinovými hodinami), vyberte oblast v _Nastavení > Oblast > Formáty_, kde každá volba ukazuje ukázku, nebo spusťte `omarchy region formats <code>` (`omarchy region formats list` zobrazí kódy). _Stejné jako jazyk_ vás vrátí k vlastním formátům jazyka. Stejně jako přepnutí jazyka se to projeví v aplikacích, které poté otevřete.

Omarchy existuje ve dvou edicích. Čínská edice má čínské mirrory Omarchy a aplikace, které v pevninské Číně fungují místo těch blokovaných, včetně jejich klávesových zkratek; globální edice je všechno ostatní. Instalátor čínskou edici vybere podle časového pásma pevninské Číny. Pro přepnutí vyberte _Čína_ nebo _Globální_ v _Nastavení > Oblast > Edice_, nebo spusťte `omarchy region set cn` nebo `omarchy region set global`. Okamžitě to přidá aplikace a klávesové zkratky dané edice a aktualizuje systém z jejích mirrorů; vývojářské nástroje jako npm, pip a Go se přidají po vašem příštím restartu.

### Pomoc, když se zaseknete

Pokud se zaseknete, obvykle najdete někoho ochotného pomoct v kanálu _#omarchy-help_ na [komunitním Discordu](https://omarchy.org/discord).
