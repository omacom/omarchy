# Bezpečnost

Omarchy bere bezpečnost nesmírně vážně. Má to být operační systém, který můžete používat ke _Skutečné Práci_ ve _Skutečném Světě_, kde ztráta notebooku nesmí vést k bezpečnostní nouzi. Hned po instalaci, aniž byste museli cokoli nastavovat:

- **Aktuální ISO Omarchy šifruje váš systém i soubory.** Používá LUKS, standardní linuxové šifrování disku. Heslo k disku chrání vaše soubory, pokud počítač ztratíte nebo vám ho ukradnou. Starší instalace mohly být nastaveny bez šifrování.
- **Firewall je zapnutý.** Veškerý příchozí provoz je blokován kromě toho mála, které domácí síť potřebuje. Viz [firewall](#the-firewall).
- **Opravy zabezpečení přicházejí rychle.** Arch, distribuce, na které je Omarchy postavené, je průběžně aktualizovaná distribuce, takže oprava jakékoli zranitelnosti je k dispozici, jakmile je zabalena do balíčku. Spusťte `omarchy update` a máte ji.
- **Váš software pochází z krátkého seznamu zdrojů.** Viz [odkud pochází váš software](#where-your-software-comes-from).

Zbytek této kapitoly je o tom, co můžete změnit: svá hesla, kdy si je počítač vyžádá, jak počítač předat dál a Secure Boot. Přihlašování otiskem prstu a FIDO2 najdete v části [hardwarové ověřování](38-hardware-authentication.md).

## Změna hesel

Šifrovaná instalace má dvě hesla: jedno odemyká disk při startu, druhé slouží k přihlášení a pro `sudo`. Při nastavení se nastaví stejná a _Update > Password_ v nabídce Omarchy (`Super + Space`) mění obě najednou, takže stejná zůstanou. Zeptá se na aktuální heslo k disku, potom na nové, změní heslo disku a následně nastaví vaše přihlašovací heslo tak, aby se shodovalo.

- Na počítači bez šifrování disku změní jen vaše přihlašovací heslo.
- Pokud se změna přeruší, spusťte _Update > Password_ znovu. Zeptá se na heslo, které disk odemyká nyní, změnu dokončí a nastaví podle něj vaše přihlašovací heslo.
- Heslo jiného šifrovaného disku změníte spuštěním `omarchy drive password` v terminálu.

## Sudo bez hesla

Někdy chcete, aby se `sudo` přestalo ptát, nejčastěji když za vás AI agent dělá dlouhý kus práce na systému. _Setup > Security > Passwordless Sudo_ se zeptá, jak dlouho má přístup platit: **15 minut**, **1 hodina**, **1 den** nebo **trvale**. Zatímco je přístup aktivní, vedle ostatních indikátorů v horní liště se zobrazí červená varovná ikona. Kliknutím na ni nebo opětovným spuštěním příkazu přístup vypnete. Můžete také zadat vlastní počet minut (od 1 do 1440) pomocí `omarchy security passwordless sudo 30`, nebo použít `omarchy security passwordless sudo permanent`.

Časově omezený přístup vyprší automaticky, a to i ihned po probuzení z uspání, které překročilo termín. Restart počítače jej ukončí předčasně. Trvalý přístup přežije restarty a zůstává zapnutý, dokud jej nevypnete.

Aktualizace Omarchy může časově omezený přístup ukončit předčasně. A pokud příkaz nahlásí chybu autorizace nebo čištění, vyřešte ji, než to zkusíte znovu: chyba neznamená, že je přístup bez hesla vypnutý.

U tohoto si nedělejte iluze: dokud je zapnutý, cokoli běžící pod vaším uživatelem může bez dotazu dělat cokoli jako root. To je celý jeho smysl a zároveň celé jeho riziko.

## Přihlášení bez hesla

Některé počítače se musí spustit, aniž by u nich někdo zadával heslo k disku: vzdálený počítač, domácí server nebo počítač, který jste předali agentovi. _Setup > Security > Passwordless Login_ vloží do startovacího obrazu klíč, který odemyká disk, takže počítač naběhne rovnou na vaši plochu, pro **příští start**, **příští 3 starty** nebo **vždy**. Probuzení ze spánku se také přestane ptát na vaše heslo. Opětovným spuštěním jej vypnete, čímž se klíč z disku odstraní.

Dokud je zapnuté, šifrování už počítač nechrání před někým, kdo se ho zmocní: klíč cestuje s ním. Zapínejte jej jen na tak dlouho, jak potřebujete. (Bezobslužné instalace takových počítačů najdete v části [bezobslužné instalace](06-unattended-installs.md).)

## Agent SSH

Pokud má váš klíč SSH heslovou frázi, jste na ni dotazováni pokaždé, když použijete `ssh` nebo `git push`. Agent SSH za vás podrží odemčený klíč, takže heslovou frázi zadáte jednou. Omarchy žádný hned po instalaci nespouští, ale zapnutí je na jeden krok:

1. V nabídce Omarchy vyberte _Setup > Security > SSH Agent_.
2. Odhlaste se a znovu přihlaste, aby o něm věděly všechny aplikace.

Při prvním použití klíče s heslovou frází se zobrazí dialog, který se na ni zeptá, s možností zapamatovat si ji ve vaší klíčence, abyste na ni už nebyli dotazováni.

Vypnete jej výběrem _Remove > Services > SSH Agent_ a odhlášením a opětovným přihlášením.

Pokud pro své klíče SSH používáte 1Password, toto nepotřebujete. 1Password má vlastního agenta.

## Firewall

Firewall je ve výchozím nastavení zapnutý a blokuje veškerý příchozí provoz, s několika výjimkami:

| Povoleno příchozí | Proč |
| --- | --- |
| Port 53317 | Sdílení souborů [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tiskárnám a dalším zařízením ve vaší síti, aby se navzájem našly. Oznamuje tam také název vašeho počítače. |
| Ping, DHCP a vyhledávání UPnP | Standardní povolení UFW, včetně získání adresy od vašeho routeru |
| Dotazy DNS z kontejnerů Dockeru | Přijímány pouze na adrese mostu Dockeru (172.17.0.1), vlastním resolveru počítače, z rozsahů privátních adres, které Docker dává svým kontejnerům |

Další dvě věci jsou uzamčené, u kterých byste možná čekali, že budou otevřené:

- **SSH je vypnuté**, dokud jej nezapnete přes _Setup > Security > SSHD_, což autorizuje váš klíč SSH, vypne přihlašování heslem a teprve potom otevře port 22 (s omezením rychlosti proti útokům hrubou silou).
- **Docker nemůže omylem otevřít porty do světa.** Omarchy používá nastavení [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontejnery nebyly vystavené.

## Odkud pochází váš software

Ve výchozím nastavení Omarchy spoléhá pouze na balíčky z vlastních repozitářů Archu core/extra/multilib (na počítačích ARM z repozitářů Arch Linux ARM) a na vlastní Omarchy Package Repository. Software z AUR instalovat můžete, ale základní instalace to nedělá. Jen několik volitelných instalací, například prohlížeče třetích stran, čerpá z AUR.

Distribuční infrastruktura Omarchy (ISO, balíčky Omarchy, mirror Archu) je hostována na CDN Cloudflare za její ochranou proti DDoS, což ji udržuje dostupnou. Vše je podepsané, viz [podpisové klíče](#signing-keys).

## Předání počítače, který jste už používali

Pokud svůj počítač předáváte někomu jinému, nemusíte jej přeinstalovávat. Spusťte _Remove > Factory Reset_ v nabídce Omarchy, pro potvrzení napište `reset`, na výzvu zadejte heslo šifrování disku a restartujte.

Tím se smaže každý uživatelský účet a vše v `/home`, zahodí se všechny balíčky a systémové změny provedené od instalace a vymaže se identita počítače: síťová připojení, hostitelské klíče a všechno ostatní. To, co naběhne, je průvodce nastavením z prvního startu, připravený pro nového majitele, aby zadal své vlastní jméno a heslo, které také odemkne disk, pokud je šifrovaný.

Nejdřív vězte tři věci:

- Funguje to obnovením základního [snímku](48-system-snapshots.md), který instalační program pořídí, takže je k dispozici pouze na počítačích nainstalovaných z ISO Omarchy.
- Obnovení do továrního nastavení není bezpečné vymazání. Na nešifrovaném disku smaže vaše soubory a na šifrovaném změní heslo bez přešifrování toho, co tam bylo. Pokud byla data citlivá, před přeinstalací a předáním počítače použijte postup bezpečného vymazání od výrobce disku.
- Pokud jste zapnuli Secure Boot, před resetem jej [vypněte](#turn-off-secure-boot). Počítač, který byl kvůli Secure Boot přesunut na systemd-boot, se vrátí ke svému původnímu zavaděči, takže jeho příští majitel si Secure Boot nastaví od začátku.

## Podpisové klíče

Každé ISO a balíček Omarchy jsou podepsané, takže si můžete ověřit, že to, co jste stáhli, je to, co Omarchy zveřejnilo. Veřejný klíč pro všechny podpisy ISO a balíčky repozitáře Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ověřit na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Obsahuje jej také balíček `omarchy/omarchy-keyring` a právě takto se k vašemu počítači dostane jakákoli budoucí změna klíče.

Podpis pro jakékoli vydání ISO najdete přidáním `.sig` k jeho URL, například `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` nebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínské edice místo toho začínají na `omarchy-cn`, například `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zajistí, že počítač před spuštěním zkontroluje, zda jsou zavaděč (malý program, který spouští Omarchy) a kernel podepsané, takže se při startu nemůže načíst nic pozměněného. Pro každodenní použití jej nepotřebujete, ale některé hry ano, například [Fortnite](23-gaming.md#fortnite).

Funguje na většině počítačů Intel a AMD a na počítačích UEFI ARM64 s TPM 2.0, ARM SMMU a podepsaným kernelem ARM64 (`linux-omarchy-efi-signed`, například podporované notebooky Snapdragon). Není k dispozici na počítačích Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ani na počítačích ARM bez TPM 2.0 nebo správy klíčů UEFI Secure Boot. ZBook potřebuje řešení pro spánek, které je v konfliktu se Secure Boot.

Nejjednodušší způsob nastavení je _Setup > Security > Secure Boot_ v nabídce Omarchy (`Super + Space`), které vás provede vším níže a po každém restartu se znovu otevře. Pokud tam tato položka nabídky není, Secure Boot není v této instalaci k dispozici. Kroky níže jsou totéž provedené ručně.

Několik kroků probíhá v nastavení UEFI, na obrazovce nastavení firmwaru, které se dříve říkalo BIOS. `systemctl reboot --firmware-setup` restartuje přímo do něj.

### Než začnete

Vězte, o co přijdete:

- Hibernace nefunguje, dokud je Secure Boot zapnutý.
- Některé starší snímky nelze obnovit.

Potom zkontrolujte každou z těchto věcí:

- **Windows s BitLocker?** Před změnou čehokoli v nastavení UEFI [pozastavte BitLocker](#windows-and-bitlocker).
- **Aktuální?** Spusťte `omarchy update` a restartujte, pokud vás k tomu vyzve.
- **TPM 2.0 a IOMMU zapnuté?** V nastavení UEFI zapněte **TPM 2.0**, bezpečnostní čip ve vašem počítači (často nazývaný Intel PTT nebo AMD fTPM), a **IOMMU**, které ohraničuje, kam mohou zařízení v paměti sahat (Intel VT-d nebo AMD-Vi).
- **Můžete vymazat klíče Secure Boot?** Nastavení UEFI vám to musí umožnit. Některé notebooky, například mnoho modelů Razer Blade, to neumí a Secure Boot zatím používat nemohou.
- **Který zavaděč?** Spusťte `omarchy boot backend`. Pokud řekne `limine`, musíte použít nabídku místo kroků níže, protože nejprve přesune váš počítač na systemd-boot, zavaděč, který Secure Boot potřebuje. To vyžaduje dva restarty a nelze to vrátit zpět. Přesun smaže vaše starší snímky a Windows mohou zmizet ze startovací nabídky, takže se před začátkem ujistěte, že vlastní startovací nabídka vašeho počítače umí Windows spustit.

### Zapnutí Secure Boot

1. Zkontrolujte, zda je váš počítač připravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Pokud nic nevypíše, jste připraveni. Pokud nahlásí problém, opravte jej (viz [Řešení potíží](#troubleshooting)) a spusťte kontrolu znovu.

2. Pokud jste už nastavili Omarchy Secure Boot a ponechali si jeho klíče, nebo své klíče spravujete pomocí `sbctl`, přejděte ke kroku 3. Pokud spoléháte na jiné vlastní klíče Secure Boot, zde se zastavte a poraďte se s tím, kdo tyto klíče spravuje. Jejich vymazání může zabránit startu jiného operačního systému. Jinak restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup`, vymažte všechny klíče Secure Boot, jak ukazuje tabulka níže, potom uložte a ukončete.

3. Zpět v Omarchy zaregistrujte klíče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 restartujte přímo do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a před spuštěním Omarchy nastavte **Secure Boot** na **Enabled**. Při prvním startu bezprostředně po **Clear All Secure Boot Keys** může firmware HP nově zaregistrované klíče jednou vymazat (i při přímém vstupu do UEFI); pokud UEFI stále zobrazuje **Platform Key: Not Enrolled**, ukončete bez uložení, zaregistrujte klíče ještě jednou a potom v UEFI povolte **Secure Boot**. U ostatních modelů restartujte normálně.

4. Většina počítačů po tomto kroku Secure Boot zapne sama. Pokud ten váš ne, zapněte jej v nastavení UEFI. Na deskách ASUS také nastavte **OS Type** na **Windows UEFI Mode**.

5. Zkontrolujte, že funguje. Každý řádek by měl říkat `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Pokud jste pozastavili BitLocker, spusťte Windows a [znovu jej zapněte](#windows-and-bitlocker).

### Vymazání klíčů Secure Boot

Vyberte možnost, která vymaže **všechny** klíče. Nevybírejte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy nabídek se mezi modely liší, takže pokud svou možnost nemůžete najít, podívejte se do příručky k počítači.

| Značka | Kde to najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: povolte **Custom Mode**, potom **Delete All Keys**. Nechte Custom Mode zapnutý. Pokud potom obrazovka při startu na stolním počítači s grafickou kartou zůstane černá, zapojte monitor místo toho do základní desky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. U některých modelů **Reset to Setup Mode** nevymaže všechny. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypněte **Provision Factory Default Keys**, potom _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Reset to Setup Mode_. Odpovězte ne, pokud nabídne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nebo _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, potom při restartu potvrďte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Nechte **Enforce Secure Boot** zapnuté. |

### Windows a BitLocker

BitLocker je šifrování disku ve Windows a při změně nastavení startu může vyžadovat svůj obnovovací klíč. Pokud tedy používáte také Windows s BitLocker, během nastavování Secure Boot jej pozastavte. (Pozastavení zde stačí. Instalace Omarchy vedle Windows je jiná: pro tu musí být BitLocker [úplně vypnutý](04-dual-boot-install.md#bitlocker).)

Nejprve si 48místný obnovovací klíč uložte někam jinam než do tohoto počítače. Potom, před změnou jakéhokoli nastavení UEFI, otevřete ve Windows terminál jako správce a spusťte:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Až budete připraveni BitLocker znovu zapnout, spusťte Windows z vlastní startovací nabídky počítače a spusťte toto v terminálu správce.

```powershell
manage-bde -protectors -enable C:
```

### Vypnutí Secure Boot

1. Pokud používáte Windows s BitLocker, nejprve jej [pozastavte](#windows-and-bitlocker).
2. Restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Disabled**.
3. Zpět v Omarchy spusťte:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Pokud jste pozastavili BitLocker, spusťte Windows a [znovu jej zapněte](#windows-and-bitlocker).

### Řešení potíží

| Problém | Řešení |
|---|---|
| Kontrola zmiňuje moduly DKMS | Moduly DKMS jsou ovladače, které si váš počítač sestavil sám, a Secure Boot je nemůže načíst. Odstraňte balíček `-dkms`, který uvádí, a jeho zbylou složku v `/var/lib/dkms`, nebo jej nahraďte podepsanou verzí Omarchy, například `linux-omarchy-nvidia-open` pro `nvidia-open-dkms`. Pro ovladače Xbox spusťte `omarchy install gaming xbox-controllers`. Podepsané ovladače potřebují, aby `linux-omarchy` byl vaším jediným kernelem a nebyl zadržován před aktualizacemi. |
| Chybí TPM 2.0 | Zapněte **TPM 2.0** (Intel PTT nebo AMD fTPM) v nastavení UEFI. Pokud existuje nastavení banky PCR, zvolte **SHA-256**. |
| IOMMU není k dispozici | Zapněte **Intel VT-d** nebo **AMD-Vi** v nastavení UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spusťte `sudo omarchy boot rebuild` a restartujte. |
| Chyba `immutable` klíče během registrace | Váš firmware možná vymazal pouze jeden klíč. Pokud nastavujete s novými klíči, použijte možnost, která vymaže **všechny** klíče Secure Boot. |
| `SecureBoot=0` po restartu | Zapněte **Secure Boot** v nastavení UEFI. Na deskách ASUS také nastavte **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Jiný nástroj, například `sbctl sign`, znovu podepsal startovací soubory Omarchy. Spusťte `sudo omarchy boot secure status` a použijte `sudo sbctl remove-file <path>` pro každou cestu uvedenou na řádku `sbctl tracking`. Pokud chyba uvádí kernel, přeinstalujte jej pomocí `sudo pacman -S linux-omarchy`. Pokud uvádí zavaděč, spusťte `sudo pacman -S systemd-boot-omarchy-signed`. Potom spusťte `sudo omarchy boot rebuild`. Nepoužívejte `sbctl sign` na soubory Omarchy. |
| Obnovení do továrního nastavení nebo obnova snímku odmítá běžet | Nejprve [vypněte Secure Boot](#turn-off-secure-boot). |
