# Začínáme

Omarchy se instaluje pomocí ISO. Můžete si vybrat mezi instalací na celý disk, která převezme celý disk, nebo instalací do volného místa, která Omarchy umístí do nepřiděleného místa na disku — takto provedete dual boot vedle Windows nebo jiného OS (viz [instalace s dual bootem](50-dual-boot-install.md) — upozorňujeme, že nejprve budete muset ve Windows vypnout BitLocker). V obou případech instalace ve výchozím nastavení používá plné šifrování a možnost instalace na celý disk vymaže vybraný disk, takže si před použitím existujícího disku určitě udělejte zálohu!

Na Macu s Apple Silicon instalujete místo toho z macOS, bez ISO a USB disku. Viz [Omarchy pro Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Nejprve si [stáhněte ISO Omarchy](https://omarchy.org/), umístěte ho na USB disk (ve Windows použijte [Rufus](https://rufus.ie/), na Macu [balenaEtcher](https://etcher.balena.io/) nebo na Linuxu [caligula](https://github.com/ifd3f/caligula)) a z disku nabootujte.

_V BIOSu musíte vypnout Secure Boot a/nebo TPM. Abyste mohli Omarchy nainstalovat, musíte je vypnout. Jsou to bezpečnostní schémata Microsoftu určená pro Windows a linuxové distribuce přidružené k Microsoftu._

Poté odpovězte na konfigurační otázky a potvrďte je takto:

 ![install-config](images/install-config.webp)

Poté vyberte disk pro instalaci a pohodlně se usaďte a sledujte instalační show. Na nejrychlejších moderních počítačích to může být hotové za méně než minutu, ale ani na starším počítači by to nemělo trvat déle než 5 minut.

 ![install-done](images/install-done.webp)

Teď jste připraveni na Omarchy!

### Použijte drátovou klávesnici nebo klávesnici s 2.4ghz!

Šifrování celého disku vám neumožní zadat heslo při spuštění z Bluetooth klávesnice. Stejně jako nemůžete Bluetooth klávesnici použít pro vstup do BIOSu na PC. Budete potřebovat klávesnici, která buď používá 2.4ghz dongle, nebo kabel (což je stejně mnohem lepší kvůli latenci!). Osobně miluji [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalace pro jiného majitele

Pokud nastavujete počítač pro někoho jiného — člena rodiny, nového zaměstnance, kupujícího — neměli byste za něj odpovídat na osobní otázky. Na úplně první obrazovce instalátoru (výběr klávesnice) stiskněte `Ctrl + C` a Omarchy místo toho nabídne přípravu počítače pro jiného majitele. Systém se nainstaluje hned, ale veškeré osobní nastavení — rozložení klávesnice, uživatelské jméno, heslo — se odloží až do prvního spuštění počítače. Disk je stále ve výchozím nastavení šifrovaný a heslo, které si nový majitel při prvním spuštění zvolí, se stane také šifrovacím heslem. (Počítač, který už jste používali, můžete předat i bez přeinstalace — viz [resetování počítače](48-security.md).)

### Bezobslužné instalace

ISO se také dokáže nainstalovat zcela samo — bez klávesnice, bez průvodce — když mu předáte konfiguraci na druhém disku. Takto můžete Omarchy používat jako základní image pro VM a flotily počítačů. Viz [bezobslužné instalace](51-unattended-installs.md).

### Šifrování

Omarchy se vždy instaluje se šifrováním. Je to bezpečná a zodpovědná volba pro každý počítač, který by mohl být ztracen nebo ukraden. Nechcete, aby kdokoli s přístupem k vašemu hardwaru mohl získat vaše data!

U počítače, který se musí spustit, aniž by tam někdo byl a mohl zadat heslo k disku, jako je vzdálený počítač nebo počítač, který jste předali agentovi, místo toho zapněte [přihlášení bez hesla](48-security.md#passwordless-login).

### Jazyk

Omarchy mluví 50 jazyky — stejnou sadou jako omarchy.org — a výchozím jazykem je angličtina. Chcete-li jazyk změnit, otevřete menu Omarchy a přejděte do _Nastavení > Region > Jazyk_, nebo v terminálu spusťte `omarchy language <code>` (`omarchy language list` zobrazí kódy). Menu, plocha a vlastní oznámení Omarchy změní jazyk okamžitě a každá aplikace, kterou poté otevřete, se přizpůsobí také. Aplikace, které už byly otevřené, se přepnou, jakmile je restartujete.

Chcete-li si jazyk ponechat, ale psát data, časy, čísla, peníze, jednotky a formáty papíru tak, jak se píší v jiném regionu (třeba angličtinu s evropskými daty a 24hodinovým formátem času), vyberte region v _Nastavení > Region > Formáty_, kde každá volba zobrazuje ukázku, nebo spusťte `omarchy region formats <code>` (`omarchy region formats list` zobrazí kódy). _Stejné jako jazyk_ se vrátí k vlastním formátům daného jazyka. Stejně jako přepnutí jazyka se změna projeví v aplikacích, které otevřete poté.

### Pomoc, když se zaseknete

Když se zaseknete, obvykle najdete někoho ochotného pomoci v kanálu _#omarchy-help_ na [komunitním Discordu](https://omarchy.org/discord).
