# Aktualizace

Jedna položka v menu udrží vše aktuální: _Aktualizace > Omarchy_ v menu Omarchy (`Super + Space`), nebo `omarchy update` v terminálu. Aktualizuje samotné Omarchy i každý balíček v systému a nejdřív pořídí [snímek](48-system-snapshots.md), takže špatnou aktualizaci vždycky zrušíte pouhým restartem.

Když je venku nové vydání, objeví se napravo od hodin ikona kruhové šipky. Klikněte na ni a proces aktualizace se spustí.

![Ikona aktualizace vedle hodin v horní liště](images/update-available.webp)

### Co aktualizace dělá

Samotné Omarchy se instaluje jako běžné balíčky pacman (pacman je správce balíčků Archu) z [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs). Aktualizace:

1. Pořídí snímek systému v jeho aktuálním stavu.
2. Nainstaluje [nejnovější vydání Omarchy](https://github.com/omacom/omarchy/releases) a aktualizuje všechny systémové balíčky z [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror).
3. Spustí všechny čekající migrace, malé skripty, které uvedou vaše stávající nastavení do souladu s novým vydáním.
4. Aktualizuje balíčky z [AUR](https://aur.archlinux.org/), pokud jste si nějaké nainstalovali.

### Neaktualizujte přímo přes pacman nebo yay

Pokud už Arch znáte, možná vás láká prostě spustit `pacman -Syu` nebo `yay -Syu` sami. Jenže byste přišli o snímek, migrace a aktualizace konfigurace, které Omarchy spouští spolu s novými balíčky. Proto Omarchy přímou aktualizaci systému zastaví a místo toho vás odkáže na `omarchy update`. (Pokud opravdu víte, co děláte, ochrana vám řekne, jak ji pro jednu transakci obejít.)

### Vrácení špatných aktualizací

Pokud máte po aktualizaci problém, vraťte systém zpět ke snímku pořízenému těsně před ní. Vyberte _Systém > Snímky_ v menu Omarchy, nebo podržte `Space`, zatímco se počítač spouští, a vyberte snímek z doby před aktualizací. Na starších instalacích, které se spouštějí přes Limine, stiskněte při startu Limine libovolnou klávesu a snímek vyberte tam. Úplný postup najdete v [systémových snímcích](48-system-snapshots.md), včetně toho, co dělat, když se počítač vůbec nespustí.

Pokud jsou rozbité vaše konfigurační soubory, a ne aktualizace, podívejte se na [resetování do výchozího nastavení](44-dotfiles.md#resetting-to-the-defaults).

### Aktualizace firmwaru

Nezastarávají jen vaše balíčky. Mnoho notebooků a periferií dodává firmware pro BIOS, SSD a dokovací stanice přes Linux Vendor Firmware Service a _Aktualizace > Firmware_ v menu Omarchy stáhne a nainstaluje vše, co pro váš hardware čeká. Při prvním spuštění nainstaluje `fwupd`. Spoustu firmwaru lze zapsat jen během restartu, takže se nedivte, když o něj budete požádáni.

Když potřebujete změnit nastavení v samotném BIOSu, podržte `Alt` v systémovém menu (`Super + Escape`) a _Restartovat_ se změní na _Restartovat do BIOSu_, což restartuje přímo do nastavení firmwaru, aniž byste museli při spouštění trefit tu správnou klávesu. Z terminálu je to `omarchy system firmware`.

### Čtyři kanály

Kanál rozhoduje o tom, jak čerstvé budou vaše aktualizace. Většina lidí by měla zůstat na stable.

| Kanál | Co dostanete | Pro koho je |
| --- | --- | --- |
| stable | [Oficiální vydání](https://github.com/omacom/omarchy/releases/) plus [stabilní Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror), který je o měsíc pozadu za nejnovějšími balíčky Archu, takže nové nekompatibility se zachytí dřív, než vám způsobí problémy | Všichni. Nové instalace začínají tady (na Apple Silicon edge, kde si můžete vybrat stable v _Aktualizace > Kanál_). |
| RC | Kandidát na vydání příštího hlavního vydání pro finální ověření | Každý, kdo chce pomoct s finálním doladěním. Přijďte si popovídat do #omarchy-release-candidates na Discordu. |
| edge | Nejnovější vývojová sestavení Omarchy a nejnovější balíčky Archu, jakmile jsou k dispozici | Zkušení uživatelé Linuxu, kteří umějí obnovit systém, jenž má problémy, a chtějí pomoct zachytit problémy včas. |
| dev | Omarchy napojené přímo na git checkout zdrojového kódu v `~/omarchy`, zkombinované s balíčky edge | Zkušení uživatelé Linuxu, kteří pracují přímo na Omarchy a jsou ochotni snášet rozbití. |

Mezi kanály přepínejte pomocí _Aktualizace > Kanál_ z menu Omarchy, nebo `omarchy channel set <stable|rc|edge|dev>` v terminálu, přičemž `omarchy channel current` vám ukáže, kde právě jste.

### Přepínání kernelů

Kernel je jádro Linuxu, část, která komunikuje s vaším hardwarem. Omarchy spouští vlastní kernel `linux-omarchy`, ale vedle něj si můžete nechat nainstalované i další, například standardní kernel `linux` z Archu nebo experimentální sestavení, které testujete.

Když jich je víc než jeden, _Aktualizace > Kernel_ v menu Omarchy je vypíše se zaškrtnutím u toho, který se spouští ve výchozím nastavení. Vyberte jiný, jednou zadejte heslo a po příštím restartu se spustí. Ostatní kernely zůstanou v bootovacím menu, takže si jeden stále můžete vybrat ručně, pokud vám nový výchozí bude dělat problémy.

V terminálu:

- `omarchy kernel` ukáže aktuální výchozí kernel.
- `omarchy kernel list` ukáže, co je nainstalované.
- `omarchy kernel set <kernel>` přepne.
