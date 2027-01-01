# Instalace Omarchy

Na Macu s Apple Silicon se instaluje místo toho z macOS, bez ISO a USB disku. Viz [Omarchy pro Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Na ostatních podporovaných počítačích se Omarchy instaluje z USB disku na nejrychlejších moderních počítačích už za pár sekund a i na starším počítači maximálně za 30 sekund. Instalace je vždy plně šifrovaná a instalace na celý disk vybraný disk smaže, takže pokud používáte stávající disk, určitě si nejdřív udělejte zálohu!

1. [Stáhněte si ISO Omarchy](https://omarchy.org/) pro svůj počítač (viz [které ISO](#which-iso) níže).
2. Nahrajte ho na USB disk. Ve Windows použijte [Rufus](https://rufus.ie/), na Macu [balenaEtcher](https://etcher.balena.io/) nebo v Linuxu [caligula](https://github.com/ifd3f/caligula).
3. Vypněte **Secure Boot** v nastavení UEFI (obrazovka firmwaru, které starší PC říkají BIOS), ale **TPM 2.0** nechte zapnuté. Omarchy Secure Boot podporuje, ale samotný USB disk s ním zatím nejde spustit, takže si ho [nastavíte](49-security.md#secure-boot), až bude Omarchy nainstalované.
4. Spusťte počítač z USB disku.
5. Odpovězte na konfigurační otázky a potvrďte je takto:

   ![Tabulka instalátoru s přehledem vašich odpovědí, s možnostmi Yes a "No, change it" níže](images/install-config.webp)

6. Vyberte disk pro instalaci a pohodlně se usaďte a sledujte instalační show.

   ![Instalátor oznamující, že Omarchy bylo nainstalováno za 2.51 sekundy, s tlačítkem Reboot Now](images/install-done.webp)

Teď jste připraveni na Omarchy!

Nejste připraveni instalovat? Stiskněte `Space` na uvítací obrazovce instalátoru a vyzkoušejte si celou plochu Omarchy, aniž byste se dotkli svých disků. Hardware a ovladače vašeho počítače se pro relaci nastaví, takže si můžete doopravdy otestovat Wi-Fi, zvuk, motivy a aplikace.

### Které ISO

Existují tři ISO, takže si vyberte to pro svůj počítač:

- **x86** pro PC s procesorem Intel nebo AMD.
- **ARM** pro NVIDIA DGX Spark, laptopy RTX Spark od ASUS a Dell a Raspberry Pi 4.
- **Snapdragon** pro laptopy s procesorem Qualcomm Snapdragon.

V pevninské Číně si místo toho stáhněte ISO čínské edice z [omarchy.cn](https://omarchy.cn/).

### Instalace na celý disk, nebo dual boot

Instalátor nabízí dva druhy instalace:

- **Instalace na celý disk** převezme celý disk a smaže ho.
- **Instalace do volného místa** umístí Omarchy do nepřiděleného místa na disku. Tak můžete mít dual boot vedle Windows nebo jiného OS. Nejdřív budete muset ve Windows vypnout BitLocker. Viz [instalace dual boot](04-dual-boot-install.md).

### Použijte kabelovou klávesnici, nebo klávesnici s 2.4ghz!

Šifrování celého disku vám při spuštění nedovolí zadat heslo z Bluetooth klávesnice, stejně jako nemůžete Bluetooth klávesnici použít pro vstup do BIOS na PC. Budete potřebovat klávesnici, která používá buď 2.4ghz dongle, nebo kabel (což je stejně mnohem příjemnější kvůli latenci!). Osobně miluji [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalace pro jiného vlastníka

Pokud připravujete počítač pro někoho jiného (člena rodiny, nového zaměstnance, kupujícího), neměli byste osobní otázky zodpovídat za něj. Stiskněte `Ctrl + C` hned na úplně první obrazovce instalátoru (výběr klávesnice) a Omarchy místo toho nabídne přípravu počítače pro jiného vlastníka.

Systém se nainstaluje hned, ale veškeré osobní nastavení (rozložení klávesnice, uživatelské jméno, heslo) se odloží, dokud se počítač poprvé nespustí. Disk je stále šifrovaný a heslo, které si nový vlastník při prvním spuštění zvolí, se stane i šifrovacím heslem.

Počítač, který už jste používali, můžete předat i bez přeinstalace. Viz [resetování počítače](49-security.md).

### Bezobslužné instalace

ISO se umí nainstalovat i zcela samo, bez klávesnice a bez průvodce, když mu předáte jeho konfiguraci na druhém disku. Tak se s Omarchy zachází jako se základním obrazem pro VMs a flotily počítačů. Viz [bezobslužné instalace](06-unattended-installs.md).

### Šifrování

Instalace bez šifrování není na výběr. Je to bezpečná a zodpovědná volba pro jakýkoli počítač, který může být případně ztracen nebo ukraden. Nechcete, aby se kdokoli s přístupem k vašemu hardwaru mohl dostat k vašim datům!

U počítače, který se musí spustit, aniž by u něj někdo zadával heslo k disku, například vzdálený počítač nebo počítač předaný agentovi, místo toho zapněte [Přihlášení bez hesla](49-security.md#passwordless-login).

### Pomoc, když se zaseknete

Když se zaseknete, obvykle najdete někoho ochotného pomoct v kanálu _#omarchy-help_ na [komunitním Discordu](https://omarchy.org/discord).
