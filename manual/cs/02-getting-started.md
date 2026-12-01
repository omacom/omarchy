# Začínáme

Omarchy se instaluje pomocí ISO. Můžete si vybrat mezi instalací na celý disk, která převezme celý disk, nebo instalací do volného místa, která Omarchy umístí do nepřiděleného místa na disku — takto můžete mít dual boot vedle Windows nebo jiného OS (viz [instalace pro dual boot](50-dual-boot-install.md) — upozorňujeme, že ve Windows budete nejprve muset vypnout BitLocker). V obou případech je instalace ve výchozím nastavení plně šifrovaná a možnost instalace na celý disk vymaže vybraný disk, takže si před použitím stávajícího disku určitě udělejte zálohu!

Na Macu s Apple Silicon instalujete místo toho z macOS, bez ISO nebo USB disku. Viz [Omarchy pro Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Nejprve si [stáhněte ISO Omarchy](https://omarchy.org/), dejte ho na USB disk (použijte [Rufus](https://rufus.ie/) ve Windows, [balenaEtcher](https://etcher.balena.io/) na Macu nebo [caligula](https://github.com/ifd3f/caligula) v Linuxu) a nabootujte z disku.

_V BIOSu musíte vypnout Secure Boot a/nebo TPM. Musíte je vypnout, abyste mohli Omarchy nainstalovat. Jsou to bezpečnostní schémata Microsoftu určená pro Windows a Linuxové distribuce přidružené k Microsoftu._

Pak odpovězte na konfigurační otázky a potvrďte je takto:

 ![install-config](images/install-config.webp)

Pak vyberte disk pro instalaci a pohodlně se usaďte a sledujte instalační show. Na nejrychlejších moderních strojích to může být hotové za méně než minutu, ale ani na starším počítači by to nemělo trvat déle než 5 minut.

 ![install-done](images/install-done.webp)

Teď jste připraveni na Omarchy!

### Používejte kabelovou klávesnici nebo klávesnici s 2.4ghz donglem!

Šifrování celého disku vám při spuštění neumožní zadat heslo z Bluetooth klávesnice. Stejně jako nemůžete použít Bluetooth klávesnici pro vstup do BIOSu na PC. Budete potřebovat klávesnici, která buď používá 2.4ghz dongle, nebo kabel (což je stejně mnohem lepší kvůli latenci!). Osobně miluji [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalace pro jiného majitele

Pokud nastavujete stroj pro někoho jiného — člena rodiny, nového zaměstnance, kupujícího — neměli byste za ně odpovídat na osobní otázky. Na úplně první obrazovce instalátoru (výběr klávesnice) stiskněte `Ctrl + C` a Omarchy místo toho nabídne přípravu stroje pro jiného majitele. Systém se nainstaluje hned, ale veškeré osobní nastavení — rozložení klávesnice, uživatelské jméno, heslo — se odloží až do prvního spuštění stroje. Disk je stále ve výchozím nastavení šifrovaný a heslo, které si nový majitel zvolí při tomto prvním spuštění, se stane také šifrovacím heslem. (Stroj, který jste už používali, lze předat i bez přeinstalace — viz [resetování počítače](48-security.md).)

### Bezobslužné instalace

ISO se také může nainstalovat zcela samo — bez klávesnice, bez průvodce — když dostane svou konfiguraci na druhém disku. Takto můžete Omarchy používat jako základní obraz pro VM a flotily strojů. Viz [bezobslužné instalace](51-unattended-installs.md).

### Šifrování

Omarchy se vždy instaluje se šifrováním. Je to bezpečná a zodpovědná volba pro každý počítač, který může být případně ztracen nebo ukraden. Nechcete, aby kdokoli s přístupem k vašemu hardwaru mohl získat vaše data!

U stroje, který se musí spustit, aniž by tam byl někdo, kdo zadá heslo k disku, jako je vzdálený stroj nebo stroj, který jste předali agentovi, místo toho zapněte [Přihlášení bez hesla](48-security.md#passwordless-login).

### Jazyk

Omarchy mluví 50 jazyky — stejnou sadou jako omarchy.org — a výchozí je angličtina. Pro přepnutí otevřete nabídku Omarchy a přejděte do _Nastavení > Region > Jazyk_, nebo v terminálu spusťte `omarchy language <code>` (`omarchy language list` zobrazí kódy). Nabídka, plocha a vlastní oznámení Omarchy okamžitě změní jazyk a každá aplikace, kterou poté otevřete, bude také následovat. Aplikace, které již byly otevřené, se přepnou po jejich restartování.

Chcete-li si jazyk ponechat, ale psát data, časy, čísla, peníze, jednotky a formáty papíru tak, jak to dělá jiný region (například angličtinu s evropskými daty a 24hodinovými hodinami), vyberte region v _Nastavení > Region > Formáty_, kde každá volba zobrazuje ukázku, nebo spusťte `omarchy region formats <code>` (`omarchy region formats list` zobrazí kódy). _Stejné jako jazyk_ se vrátí k formátům vlastního jazyka. Stejně jako přepnutí jazyka se to projeví v aplikacích, které poté otevřete.

Omarchy přichází ve dvou edicích. Čínská edice obsahuje čínská zrcadla Omarchy a aplikace, které fungují v pevninské Číně namísto blokovaných, včetně jejich klávesových zkratek; globální edice je vše ostatní. Instalátor vybere čínskou edici podle časového pásma pevninské Číny. Pro přepnutí vyberte _Čína_ nebo _Globální_ v _Nastavení > Region > Edice_, nebo spusťte `omarchy region set cn` nebo `omarchy region set global`. Okamžitě přidá aplikace a klávesové zkratky dané edice a aktualizuje systém z jejích zrcadel; vývojářské nástroje jako npm, pip a Go budou následovat po vašem dalším restartu.

### Pomoc, když se zaseknete

Pokud se zaseknete, obvykle najdete někoho ochotného pomoci v kanálu _#omarchy-help_ na [komunitním Discordu](https://omarchy.org/discord).
