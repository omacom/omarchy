# Začínáme

Omarchy se instaluje pomocí ISO. Můžete si vybrat mezi instalací na celý disk, která převezme celý disk, nebo instalací do volného místa, která Omarchy umístí do nepřiděleného místa na disku — takhle provedete dual boot vedle Windows nebo jiného OS (viz [instalace pro dual boot](50-dual-boot-install.md) — nezapomeňte, že ve Windows nejprve musíte vypnout BitLocker). Tak či onak je instalace ve výchozím nastavení plně šifrovaná a volba instalace na celý disk vybraný disk smaže, takže si před použitím stávajícího disku rozhodně udělejte zálohu!

Na Macu s Apple Silicon instalujete místo toho z macOS, bez ISO nebo USB flash disku. Viz [Omarchy pro Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Nejprve si [stáhněte ISO Omarchy](https://omarchy.org/), nahrajte ho na USB flash disk (ve Windows použijte [Rufus](https://rufus.ie/), na Macu [balenaEtcher](https://etcher.balena.io/) nebo v Linuxu [caligula](https://github.com/ifd3f/caligula)) a z flash disku nabootujte.

_Musíte v BIOSu vypnout Secure Boot a/nebo TPM. Abyste mohli Omarchy nainstalovat, musíte je vypnout. Jsou to bezpečnostní schémata Microsoftu určená pro Windows a linuxové distribuce spřízněné s Microsoftem._

Poté odpovězte na konfigurační otázky a potvrďte je takto:

 ![install-config](images/install-config.webp)

Poté vyberte disk pro instalaci, pohodlně se usaďte a sledujte instalační show. Na nejrychlejších moderních strojích to může být hotové za méně než minutu, ale ani na starším počítači by to nemělo trvat déle než 5 minut.

 ![install-done](images/install-done.webp)

Teď jste připraveni na Omarchy!

### Použijte kabelovou nebo 2.4ghz klávesnici!

Šifrování celého disku vám při spuštění nedovolí zadat heslo z Bluetooth klávesnice. Stejně jako nemůžete použít Bluetooth klávesnici ke vstupu do BIOSu na PC. Budete potřebovat klávesnici, která používá buď 2.4ghz dongle, nebo kabel (což je pro latenci stejně mnohem příjemnější!). Osobně miluji [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalace pro jiného majitele

Pokud nastavujete počítač pro někoho jiného — člena rodiny, nového zaměstnance, kupujícího — neměli byste osobní otázky zodpovídat jejich jménem. Stiskněte `Ctrl + C` na úplně první obrazovce instalátoru (výběr klávesnice) a Omarchy nabídne, že místo toho připraví počítač pro jiného majitele. Systém se nainstaluje hned, ale veškeré osobní nastavení — rozložení klávesnice, uživatelské jméno, heslo — se odloží až do prvního spuštění počítače. Disk je stále ve výchozím nastavení šifrovaný a heslo, které si nový majitel při tomto prvním spuštění zvolí, se stane také šifrovacím heslem. (Počítač, který už jste používali, můžete předat i bez přeinstalace — viz [resetování počítače](48-security.md).)

### Bezobslužné instalace

ISO se může nainstalovat i zcela samo — bez klávesnice, bez průvodce — když dostane svou konfiguraci na druhém disku. Takhle můžete s Omarchy zacházet jako se základním obrazem pro VM a flotily počítačů. Viz [bezobslužné instalace](51-unattended-installs.md).

### Šifrování

Omarchy se vždy instaluje se šifrováním. Je to bezpečná a zodpovědná volba pro každý počítač, který se může ztratit nebo být ukraden. Nechcete, aby se kdokoli s přístupem k vašemu hardwaru mohl dostat k vašim datům!

U počítače, který musí nabootovat, aniž by tam někdo byl a zadal heslo k disku, jako je vzdálený počítač nebo počítač, který jste předali agentovi, místo toho zapněte [přihlášení bez hesla](48-security.md#passwordless-login).

### Jazyk

Omarchy mluví 50 jazyky — stejnou sadou jako omarchy.org — a výchozím jazykem je angličtina. Chcete-li jazyk přepnout, otevřete nabídku Omarchy a přejděte do _Nastavení > Region > Jazyk_, nebo v terminálu spusťte `omarchy language <code>` (`omarchy language list` zobrazí kódy). Nabídka, plocha a vlastní oznámení Omarchy změní jazyk okamžitě a každá aplikace, kterou poté otevřete, bude následovat. Aplikace, které už byly otevřené, se přepnou, jakmile je restartujete.

Chcete-li si jazyk ponechat, ale data, časy, čísla, peníze, jednotky a velikosti papíru psát tak, jak to dělá jiný region (třeba angličtinu s evropskými daty a 24hodinovými hodinami), vyberte region v _Nastavení > Region > Formáty_, kde u každé volby uvidíte ukázku, nebo spusťte `omarchy region formats <code>` (`omarchy region formats list` zobrazí kódy). Volba _Stejné jako jazyk_ vrátí formáty vlastního jazyka. Stejně jako přepnutí jazyka se to projeví v aplikacích, které otevřete poté.

Omarchy existuje ve dvou edicích. Edice China má čínská zrcadla Omarchy a aplikace, které v pevninské Číně fungují namísto blokovaných, včetně jejich klávesových zkratek; globální edice je všechno ostatní. Instalátor vybere edici China podle časového pásma pevninské Číny. Chcete-li edici přepnout, vyberte _China_ nebo _Global_ v _Nastavení > Region > Edice_, nebo spusťte `omarchy region set cn` nebo `omarchy region set global`. Okamžitě to přidá aplikace a klávesové zkratky dané edice a aktualizuje systém z jejích zrcadel; vývojářské nástroje jako npm, pip a Go budou následovat po vašem příštím restartu. Na strojích ARM systémové balíčky nadále přicházejí z globálních zrcadel, protože čínská zatím obsahují pouze balíčky x86.

### Pomoc, když se zaseknete

Pokud se zaseknete, obvykle najdete někoho ochotného pomoct v kanálu _#omarchy-help_ na [komunitním Discordu](https://omarchy.org/discord).
