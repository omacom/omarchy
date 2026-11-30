# Začínáme

Omarchy se instaluje pomocí ISO. Můžete si vybrat mezi instalací na celý disk, která převezme celý disk, nebo instalací do volného místa, která Omarchy umístí do nepřiděleného místa na disku — tak můžete dual bootovat vedle Windows nebo jiného OS (viz [instalace s dual bootem](50-dual-boot-install.md) — upozorňujeme, že ve Windows budete muset nejprve vypnout BitLocker). Ať tak či onak, instalace ve výchozím nastavení používá úplné šifrování a možnost instalace na celý disk vymaže vybraný disk, takže si před použitím stávajícího disku nezapomeňte vytvořit zálohu!

Na Macu s Apple Silicon instalujete místo toho z macOS, bez ISO nebo USB disku. Viz [Omarchy pro Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Nejprve si [stáhněte Omarchy ISO](https://omarchy.org/), nahrajte ho na USB disk (ve Windows použijte [Rufus](https://rufus.ie/), na Macu [balenaEtcher](https://etcher.balena.io/) nebo na Linuxu [caligula](https://github.com/ifd3f/caligula)) a nabootujte z tohoto disku.

_V BIOSu musíte vypnout Secure Boot a/nebo TPM. Abyste mohli Omarchy nainstalovat, musíte je vypnout. Jsou to bezpečnostní schémata Microsoftu určená pro Windows a linuxové distribuce přidružené k Microsoftu._

Pak odpovězte na konfigurační otázky a potvrďte je takto:

 ![install-config](images/install-config.webp)

Pak vyberte disk pro instalaci a pohodlně sledujte instalační show. Na nejrychlejších moderních počítačích to může být hotové za méně než minutu, ale ani na starším počítači by to nemělo trvat déle než 5 minut.

 ![install-done](images/install-done.webp)

Teď jste připraveni na Omarchy!

### Použijte kabelovou nebo 2.4ghz klávesnici!

Šifrování celého disku vám při spuštění neumožní zadat heslo z Bluetooth klávesnice. Stejně jako na PC nemůžete Bluetooth klávesnici použít pro vstup do BIOSu. Budete potřebovat klávesnici, která používá buď 2.4ghz dongle, nebo kabel (což je stejně mnohem příjemnější kvůli latenci!). Osobně miluji [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalace pro jiného vlastníka

Pokud nastavujete počítač pro někoho jiného — člena rodiny, nového zaměstnance, kupujícího — neměli byste osobní otázky zodpovídat za něj. Na úplně první obrazovce instalátoru (výběr klávesnice) stiskněte `Ctrl + C` a Omarchy místo toho nabídne přípravu počítače pro jiného vlastníka. Systém se nainstaluje okamžitě, ale veškeré osobní nastavení — rozložení klávesnice, uživatelské jméno, heslo — se odloží až na první spuštění počítače. Disk je ve výchozím nastavení stále šifrovaný a heslo, které si nový vlastník při tomto prvním spuštění zvolí, se stane také šifrovacím heslem. (Počítač, který už jste používali, lze předat i bez přeinstalace — viz [resetování počítače](48-security.md).)

### Bezobslužné instalace

ISO se také může nainstalovat zcela samo — bez klávesnice, bez průvodce — když mu předáte jeho konfiguraci na druhém disku. Takto můžete Omarchy považovat za základní obraz pro VM a flotily počítačů. Viz [bezobslužné instalace](51-unattended-installs.md).

### Šifrování

Omarchy se vždy instaluje se šifrováním. Je to bezpečná a zodpovědná volba pro každý počítač, který může být ztracen nebo ukraden. Nechcete, aby kdokoli s přístupem k vašemu hardwaru mohl získat vaše data!

U počítače, který se musí spustit, aniž by tam někdo byl a zadal heslo k disku, jako je vzdálený počítač nebo počítač, který jste předali agentovi, místo toho zapněte [přihlášení bez hesla](48-security.md#passwordless-login).

### Jazyk

Omarchy mluví 50 jazyky — stejnou sadou jako omarchy.org — a výchozím jazykem je angličtina. Chcete-li jazyk přepnout, otevřete nabídku Omarchy a přejděte do _Nastavení > Oblast > Jazyk_, nebo v terminálu spusťte `omarchy language <code>` (`omarchy language list` zobrazí kódy). Nabídka, plocha a vlastní oznámení Omarchy okamžitě změní jazyk a každá aplikace, kterou poté otevřete, se také přizpůsobí. Aplikace, které už byly otevřené, se přepnou po jejich restartování.

Chcete-li si jazyk ponechat, ale psát data, časy, čísla, peníze, jednotky a velikosti papíru tak, jak to dělá jiná oblast (třeba angličtinu s evropskými daty a 24hodinovým formátem času), vyberte oblast v _Nastavení > Oblast > Formáty_, kde každá volba zobrazuje ukázku, nebo spusťte `omarchy region formats <code>` (`omarchy region formats list` zobrazí kódy). _Stejné jako jazyk_ se vrátí k vlastním formátům jazyka. Stejně jako přepnutí jazyka se to projeví v aplikacích, které otevřete poté.

Omarchy je k dispozici ve dvou edicích. Čínská edice obsahuje čínské mirrory Omarchy a aplikace, které v pevninské Číně fungují místo blokovaných, včetně jejich klávesových zkratek; globální edice je vše ostatní. Instalátor vybere čínskou edici podle časového pásma pevninské Číny. Chcete-li edici přepnout, vyberte _Čína_ nebo _Globální_ v _Nastavení > Oblast > Edice_, nebo spusťte `omarchy region set cn` nebo `omarchy region set global`. Okamžitě přidá aplikace a klávesové zkratky dané edice a aktualizuje systém z jejích mirrorů; vývojářské nástroje jako npm, pip a Go se přizpůsobí po příštím restartu. Na Apple Silicon balíčky Asahi stále pocházejí z GitHubu, takže aktualizace tam vyžaduje, aby byl GitHub dostupný.

### Pomoc, když uvíznete

Pokud uvíznete, obvykle najdete někoho ochotného pomoci v kanálu _#omarchy-help_ na [komunitním Discordu](https://omarchy.org/discord).
