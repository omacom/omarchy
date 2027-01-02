# Installera Omarchy

På en Apple Silicon Mac installerar du från macOS istället, utan ISO eller USB-minne. Se [Omarchy för Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

På andra maskiner som stöds installeras Omarchy från ett USB-minne på så lite som några sekunder på de snabbaste moderna maskinerna och högst 30 sekunder även på en äldre dator. Installationen är alltid helt krypterad, och en installation på hela disken raderar den valda enheten, så se till att ta en säkerhetskopia innan du använder en befintlig enhet!

1. [Ladda ner Omarchy ISO](https://omarchy.org/) för din maskin (se [vilken ISO](#which-iso) nedan).
2. Lägg den på ett USB-minne. Använd [Rufus](https://rufus.ie/) i Windows, [balenaEtcher](https://etcher.balena.io/) på Mac eller [caligula](https://github.com/ifd3f/caligula) på Linux.
3. Stäng av **Secure Boot** i dina UEFI-inställningar (den firmware-skärm som äldre PC-datorer kallar BIOS), men låt **TPM 2.0** vara på. Omarchy stöder Secure Boot, men själva USB-minnet kan inte starta med den påslagen ännu, så du [ställer in den](49-security.md#secure-boot) när Omarchy väl är installerat.
4. Starta från minnet.
5. Svara på konfigurationsfrågorna och bekräfta dem så här:

   ![Installationsprogrammets granskningstabell över dina svar, med Yes och "No, change it" nedan](images/install-config.webp)

6. Välj en enhet för din installation och luta dig tillbaka och titta på installationsshowen.

   ![Installationsprogrammet som rapporterar att Omarchy installerades på 2.51 sekunder, med en Reboot Now-knapp](images/install-done.webp)

Nu är du redo för Omarchy!

Inte redo att installera? Tryck på `Space` på installationsprogrammets välkomstskärm för att prova hela Omarchy-skrivbordet utan att röra dina diskar. Din maskins hårdvara och drivrutiner ställs in för sessionen, så du kan testa Wi-Fi, ljud, teman och appar på riktigt.

### Vilken ISO

Det finns tre ISO:er, så välj den för din maskin:

- **x86** för PC-datorer med en Intel- eller AMD-processor.
- **ARM** för NVIDIA DGX Spark, RTX Spark-laptoppar från ASUS och Dell samt Raspberry Pi 4.
- **Snapdragon** för laptoppar med en Qualcomm Snapdragon-processor.

I Fastlandskina laddar du istället ner Kinautgåvans ISO:er från [omarchy.cn](https://omarchy.cn/).

### Hel disk eller dual boot

Installationsprogrammet erbjuder två slags installationer:

- En **installation på hela disken** tar över hela enheten och raderar den.
- En **installation i ledigt utrymme** lägger Omarchy i det oallokerade utrymmet på en enhet. Så dual-bootar du bredvid Windows eller ett annat OS. Du måste stänga av BitLocker i Windows först. Se [dual-boot-installation](04-dual-boot-install.md).

### Använd ett trådbundet tangentbord eller ett med 2.4ghz!

Krypteringen av hela disken låter dig inte ange lösenordet från ett Bluetooth-tangentbord vid start, precis som du inte kan använda ett Bluetooth-tangentbord för att gå in i BIOS på en PC. Du behöver ett tangentbord som antingen använder en 2.4ghz-dongel eller en kabel (vilket ändå är mycket trevligare för latensen!). Jag älskar personligen [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installera för en annan ägare

Om du ställer in en maskin för någon annan (en familjemedlem, en nyanställd, en köpare) ska du inte svara på de personliga frågorna åt dem. Tryck `Ctrl + C` på installationsprogrammets allra första skärm (tangentbordsvalet), så erbjuder Omarchy att förbereda maskinen för en annan ägare istället.

Systemet installeras direkt, men all personlig konfiguration (tangentbordslayout, användarnamn, lösenord) skjuts upp tills maskinen startar för första gången. Enheten är fortfarande krypterad, och lösenordet som den nya ägaren väljer vid den första starten blir också krypteringslösenordet.

En maskin som du redan har använt kan också överlämnas utan en ominstallation. Se [återställa datorn](49-security.md).

### Obevakade installationer

ISO:n kan också installeras helt på egen hand, utan tangentbord och utan guide, när den får sin konfiguration på en andra enhet. Det är sättet att behandla Omarchy som en basavbildning för VMs och maskinparker. Se [obevakade installationer](06-unattended-installs.md).

### Kryptering

Det finns inget alternativ för att installera utan kryptering. Det är det säkra, ansvarsfulla valet för varje dator som över huvud taget kan tappas bort eller bli stulen. Du vill inte att någon med tillgång till din hårdvara ska kunna komma åt dina data!

För en maskin som måste starta utan att någon är där och skriver disklösenordet, som en fjärrmaskin eller en som du har lämnat över till en agent, slår du istället på [Passwordless login](49-security.md#passwordless-login).

### Hjälp om du kör fast

Om du kör fast kan du vanligtvis hitta någon som vill hjälpa till i kanalen _#omarchy-help_ på [gemenskapens Discord](https://omarchy.org/discord).
