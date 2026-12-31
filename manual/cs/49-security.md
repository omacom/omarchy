# Zabezpečení

Omarchy bere zabezpečení nesmírně vážně. Má to být operační systém, který můžete používat k _Real Work_ v _Real World_, kde ztráta laptopu nemůže vést k bezpečnostní nouzi. Hned po instalaci, aniž byste museli cokoli nastavovat:

- **Aktuální ISO Omarchy šifruje váš systém a soubory.** Používá LUKS, standardní šifrování disku v Linuxu. Vaše heslo k disku chrání vaše soubory, pokud se počítač ztratí nebo je ukraden. Starší instalace mohly být nastaveny bez šifrování.
- **Firewall je zapnutý.** Veškerý příchozí provoz je blokován kromě toho mála, které domácí síť potřebuje. Viz [firewall](#the-firewall).
- **Opravy zabezpečení přicházejí rychle.** Arch, distribuce, na které je Omarchy postavené, je rolling distribuce, takže oprava jakékoli zranitelnosti je k dispozici, jakmile je zabalena. Spusťte `omarchy update` a máte ji.
- **Váš software pochází z krátkého seznamu zdrojů.** Viz [odkud pochází váš software](#where-your-software-comes-from).

Zbytek této kapitoly je o tom, co můžete změnit: vaše hesla, kdy si je stroj vyžádá, jak stroj předat dál a Secure Boot. Pro přihlašování otiskem prstu a FIDO2 viz [hardwarové ověřování](38-hardware-authentication.md).

## Změna hesel

Zašifrovaná instalace má dvě hesla: jedno odemyká disk při startu, druhé slouží k přihlášení a `sudo`. Nastavení je udělá stejná a _Update > Password_ v menu Omarchy (`Super + Space`) mění obě najednou, takže zůstanou stejná. Zeptá se na aktuální heslo k disku, pak na nové, změní heslo disku a potom nastaví vaše přihlašovací heslo tak, aby odpovídalo.

- Na stroji bez šifrování disku změní jen vaše přihlašovací heslo.
- Pokud je změna přerušena, spusťte _Update > Password_ znovu. Zeptá se na heslo, které nyní odemyká disk, dokončí změnu a nastaví vaše přihlašovací heslo na něj.
- Chcete-li změnit heslo jiného zašifrovaného disku, spusťte v terminálu `omarchy drive password`.

## sudo bez hesla

Někdy chcete, aby `sudo` přestalo žádat o heslo, nejčastěji když za vás AI agent dělá dlouhý úsek systémové práce. _Setup > Security > Passwordless Sudo_ to zapne a zůstane to zapnuté, i po restartech, dokud to nevypnete. Varovná ikona, ve většině témat červená, po celou dobu sedí vedle ostatních indikátorů v horní liště. Kliknutím na ni, nebo opětovným spuštěním příkazu, sudo bez hesla vypnete. Z terminálu je to `omarchy security passwordless sudo`.

Pokud příkaz nahlásí chybu autorizace nebo čištění, vyřešte ji před dalším pokusem: chyba neznamená, že je sudo bez hesla vypnuté.

Buďte v tomhle střízliví: dokud je to zapnuté, cokoli spuštěné pod vaším uživatelem může dělat cokoli jako root, aniž by se ptalo. To je celý smysl a zároveň celé riziko.

## Zámek disku

Na počítači s bezpečnostním čipem TPM 2.0 sváže _Setup > Security > Disk Lock_ váš zašifrovaný disk s tímto počítačem. Při spuštění stále zadáváte stejné heslo k disku, ale funguje pouze společně s čipem, takže někdo, kdo disk vyjme nebo zkopíruje, ho samotným heslem neotevře. Nová instalace to obvykle zapne sama, když to počítač podporuje, ale na zašifrovaném disku, který jste si připravili sami, to nechá vypnuté.

Zapnutím získáte klíč pro obnovení, pokud ho disk už nemá. Uložte si ho do správce hesel: otevře disk, pokud bude čip někdy resetován nebo vyměněn. Zvolte Disk Lock znovu pro vypnutí, což byste měli udělat před přesunem disku do jiného počítače nebo výměnou základní desky. V terminálu dělá totéž `omarchy security tpm`.

## Přihlášení bez hesla

Některé stroje se musí spustit, aniž by byl někdo u toho, kdo by zadal heslo k disku: vzdálený stroj, domácí server, nebo stroj, který jste předali agentovi. _Setup > Security > Passwordless Login_ vloží do spouštěcího obrazu klíč, který odemkne disk, takže se stroj spustí rovnou na vaši plochu. Probuzení ze spánku také přestane žádat o vaše heslo. Zůstane zapnuté, s varovnou ikonou v horní liště, dokud na tu ikonu nekliknete nebo to znovu nespustíte pro vypnutí, což odstraní klíč z disku.

Dokud je to zapnuté, šifrování už stroj nechrání před někým, kdo si ho vezme: klíč putuje s ním. Zapínejte to jen na tak dlouho, jak potřebujete. (Pro bezobslužné instalace takových strojů viz [bezobslužné instalace](06-unattended-installs.md).)

## Klíče SSH

Každý počítač s TPM, bezpečnostním čipem vestavěným do většiny laptopů od roku 2016, může mít vlastní klíč SSH, vázaný na ten čip. Mezi vašimi počítači se nikdy nekopíruje nic tajného a ztráta laptopu znamená odstranění jednoho klíče. Spusťte `omarchy security ssh key` pro zobrazení veřejného klíče tohoto počítače. Poprvé jeden vytvoří.

Klíč funguje bez přístupové fráze nebo dotazu a jeho soubor je na jakémkoli jiném stroji k ničemu, takže ho nelze zkopírovat a použít jinde. Program spuštěný pod vaším uživatelem na tomto počítači ho přitom stále může používat, dokud běží. Klíče TPM jsou ECDSA, ne Ed25519, což GitHub i OpenSSH přijímají.

Počítač bez TPM, například Mac s Apple Silicon, od Omarchy žádný klíč nedostane. Přineste si vlastní, s přístupovou frází.

Chcete-li klíč používat mezi svými počítači, přihlaste se pomocí `gh auth login`, aby se v menu SSH zobrazily položky Publish a Revoke.

1. Zvolte _Setup > Security > SSH > Publish Key to GitHub_ na každém počítači, nebo spusťte `omarchy security ssh publish`. Vytvoří klíč, pokud ještě žádný není, zkopíruje ho a otevře stránku GitHubu pro jeho přidání. Pojmenujte ho názvem počítače, abyste je od sebe rozeznali. To vám také umožní `git push` přes SSH.
2. Na počítači, na který se chcete přihlašovat, zvolte _Setup > Security > SSH > Allow Logins_ a zvolte načtení svých klíčů z GitHubu.
3. Když přidáte nebo vyřadíte počítač, zvolte _Setup > Security > SSH > Sync Keys from GitHub_ (nebo spusťte `omarchy security ssh sync`) na těch, na které se přihlašujete. Přidá klíče zveřejněné od té doby a odstraní ty, které jste z GitHubu smazali. Klíče, které jste přidali ručně, nechá být. Každý účet je připnutý ke svému ID účtu na GitHubu, takže pokud někdo jiný někdy převezme vaše uživatelské jméno, synchronizace odmítne, místo aby pustila dovnitř jeho klíče. Po přejmenování vlastního účtu synchronizujte nové jméno.

Chcete-li vyřadit počítač, nebo odříznout ten, který jste ztratili, zvolte _Setup > Security > SSH > Revoke Key on GitHub_ (nebo spusťte `omarchy security ssh revoke`). Otevře stránku GitHubu s vašimi klíči a zobrazí otisk tohoto počítače, abyste mohli smazat ten správný, a pak synchronizujte jako v kroku 3. Pokud smažete poslední klíč na svém účtu GitHub, synchronizace odmítne, místo aby vás uzamkla venku, takže odstraňte jeho řádek `github:` z `~/.ssh/authorized_keys` ručně.

Pokud už má každý klíč na synchronizovaném účtu místní omezení SSH, synchronizace zaznamená jeho ID účtu na GitHubu do komentáře `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstraňte ten komentář, abyste zastavili synchronizaci a přitom si ponechali omezené klíče.

GitHub odstraňuje klíče, které s ním nebyly použity po dobu jednoho roku. Počítač, který se přihlašuje pouze na vaše ostatní počítače, tímto způsobem odpadne a další synchronizace mu odebere přístup.

## Agent SSH

Na počítači s TPM běží v Omarchy hned po instalaci agent SSH: agent TPM, který drží klíč tohoto počítače. Další klíče, které přidáte pomocí `ssh-add`, jdou dál do vlastního agenta OpenSSH za ním, takže jeden agent obslouží oba a přístupovou frázi klíče zadáváte jednou za přihlášení.

Pokud jste si dříve nastavili staršího agenta gcr, Omarchy ho nechalo být. Zvolte _Setup > Security > SSH > Switch to TPM_ pro přechod, pak se odhlaste a znovu přihlaste. Vytvoří klíč tohoto počítače, a pokud `~/.ssh/config` posílá ssh na gcr, nasměruje ten řádek na agenta TPM a ponechá starý soubor jako `~/.ssh/config.bak`. Po každém přihlášení spusťte `ssh-add path/to/private-key` pro odemknutí klíče, který gcr dříve odemykal z vaší klíčenky.

Pokud používáte 1Password pro SSH, jeho řádek `IdentityAgent` v `~/.ssh/config` posílá ssh mimo klíč tohoto počítače a `omarchy security ssh key` to říká. Odstraňte ten řádek pro použití klíče TPM, nebo si ponechte oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` ukazuje, jak umožnit agentovi TPM dosáhnout i na klíče 1Password.

## Firewall

Firewall je ve výchozím nastavení zapnutý a blokuje veškerý příchozí provoz, s několika výjimkami:

| Povoleno dovnitř | Proč |
| --- | --- |
| Port 53317 | Sdílení souborů [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tiskárnám a dalším zařízením ve vaší síti najít se navzájem. Oznamuje tam také jméno vašeho počítače. |
| Ping, DHCP a vyhledávání UPnP | Standardní povolení UFW, včetně získání adresy z vašeho routeru |
| Dotazy DNS z kontejnerů Dockeru | Přijímány pouze na adrese mostu Dockeru (172.17.0.1), vlastním resolveru počítače, z privátních rozsahů adres, které Docker dává svým kontejnerům |

Další dvě věci jsou uzamčeny, u kterých byste možná čekali, že budou otevřené:

- **SSH je vypnuté**, dokud ho nezapnete přes _Setup > Security > SSH > Allow Logins_, což autorizuje váš klíč SSH, vypne přihlašování heslem a teprve potom otevře port 22 (s omezením rychlosti proti brute force). _Stop Logins_ ve stejném menu ho znovu vypne.
- **Docker nemůže omylem otevřít porty do světa.** Omarchy používá nastavení [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontejnery nebyly vystaveny.

## Odkud pochází váš software

Ve výchozím nastavení Omarchy spoléhá pouze na balíčky z vlastních repozitářů Archu core/extra/multilib (u strojů ARM z repozitářů Arch Linux ARM) a z vlastního Omarchy Package Repository. Vestavěné instalátory prohlížeče a editoru také používají tyto repozitáře. Stále můžete instalovat software z AUR pomocí _Install > AUR_.

Distribuční infrastruktura Omarchy (ISO, balíčky Omarchy, zrcadlo Archu) je hostována na CDN Cloudflare, za jeho ochranou proti DDoS, což ji udržuje dostupnou. Vše je podepsané, viz [podpisové klíče](#signing-keys).

## Předání stroje, který jste už používali

Pokud svůj stroj předáváte někomu jinému, nemusíte ho přeinstalovat. Spusťte _Remove > Factory Reset_ v menu Omarchy, zadejte `reset` pro potvrzení, v případě dotazu zadejte heslo šifrování disku a restartujte.

To vymaže každý uživatelský účet a vše v `/home`, zahodí všechny balíčky a systémové změny, které jste od instalace provedli, a vymaže identitu stroje: síťová připojení, hostitelské klíče a všechno. Co naběhne zpět, je průvodce nastavením z prvního spuštění, připravený pro nového vlastníka, aby zadal své vlastní jméno a heslo, které také odemkne disk, pokud je zašifrovaný.

Tři věci, které je dobré vědět předem:

- Funguje obnovením základního [snímku](48-system-snapshots.md), který instalátor pořídí, takže je dostupné pouze na strojích nainstalovaných z ISO Omarchy.
- Obnovení do továrního nastavení není bezpečné vymazání. Na nezašifrovaném disku smaže vaše soubory a na zašifrovaném změní heslo bez přešifrování toho, co tam bylo. Pokud byla data citlivá, použijte před přeinstalací a předáním stroje postup bezpečného vymazání od výrobce disku.
- Pokud jste zapnuli Secure Boot, [vypněte ho](#turn-off-secure-boot) před obnovením. Stroj, který byl kvůli Secure Boot přesunut na systemd-boot, se vrátí k původnímu zavaděči, takže jeho další vlastník nastaví Secure Boot od začátku.

## Podpisové klíče

Každé ISO a balíček Omarchy je podepsaný, takže si můžete ověřit, že to, co jste stáhli, je to, co Omarchy zveřejnilo. Veřejný klíč pro všechny podpisy ISO a balíčky repozitáře Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ověřit na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Balíček `omarchy/omarchy-keyring` ho také obsahuje a je způsobem, jakým se případná budoucí změna klíče dostane na váš stroj.

Podpis pro jakékoli vydání ISO najdete přidáním `.sig` k jeho URL, například `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` nebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínské edice začínají místo toho `omarchy-cn`, například `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zajistí, že váš počítač před spuštěním zkontroluje, že zavaděč (malý program, který spouští Omarchy) a jádro jsou podepsané, takže se při startu nemůže načíst nic pozměněného. Pro každodenní použití ho nepotřebujete, ale některé hry ano, například [Fortnite](23-gaming.md#fortnite).

Funguje na většině počítačů Intel a AMD a na strojích UEFI ARM64 s TPM 2.0, ARM SMMU a podepsaným jádrem ARM64 (`linux-omarchy-efi-signed`, například podporované laptopy Snapdragon). Není k dispozici na počítačích Mac, Raspberry Pi, Steam Deck ani na strojích ARM bez TPM 2.0 nebo bez správy klíčů UEFI Secure Boot.

Nejjednodušší způsob nastavení je _Setup > Security > Secure Boot_ v menu Omarchy (`Super + Space`), které vás provede nastavením a po každém restartu se znovu otevře. Pokud tam ta položka menu není, Secure Boot není na této instalaci dostupný. Kroky níže jsou totéž provedené ručně. Na deskách MSI zkontrolujte také předvolbu firmwaru v kroku 4 části [Zapnutí Secure Boot](#turn-on-secure-boot).

Několik kroků probíhá v nastavení UEFI, obrazovce nastavení firmwaru, které se dříve říkalo BIOS. `systemctl reboot --firmware-setup` restartuje rovnou do ní.

### Než začnete

Vězte, o co přijdete:

- Hibernace nefunguje, když je Secure Boot zapnutý.
- Některé starší snímky nelze obnovit.

Pak zkontrolujte každé z tohoto:

- **Windows s BitLockerem?** [Pozastavte BitLocker](#windows-and-bitlocker), než cokoli změníte v nastavení UEFI.
- **Aktuální?** Spusťte `omarchy update` a restartujte, pokud vás k tomu vyzve.
- **TPM 2.0 a IOMMU zapnuté?** V nastavení UEFI zapněte **TPM 2.0**, bezpečnostní čip ve vašem počítači (často nazývaný Intel PTT nebo AMD fTPM), a **IOMMU**, které ohraničuje, kam mohou zařízení dosáhnout v paměti (Intel VT-d nebo AMD-Vi).
- **Můžete vymazat klíče Secure Boot?** Nastavení UEFI vám to musí umožnit. Některé laptopy, například mnoho Razer Blades, to neumí a Secure Boot zatím nemohou používat.
- **Stále na Limine s diskem MBR?** Než může Omarchy přepnout na systemd-boot pro Secure Boot, disk obsahující váš systémový oddíl EFI musí používat GPT. Přepnutí se zastaví před provedením změn, pokud najde MBR (`dos`).
- **Který zavaděč?** Spusťte `omarchy boot backend`. Pokud řekne `limine`, musíte použít menu místo kroků níže, protože nejprve přesune váš počítač na systemd-boot, zavaděč, který Secure Boot potřebuje. To vyžaduje dva restarty a nelze to vrátit zpět. Přesun smaže vaše starší snímky a Windows může vypadnout ze spouštěcího menu, takže se před začátkem ujistěte, že vlastní spouštěcí menu vašeho počítače dokáže spustit Windows.

### Zapnutí Secure Boot

1. Zkontrolujte, zda je váš počítač připravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Pokud nic nevypíše, jste připraveni. Pokud nahlásí problém, opravte ho (viz [Řešení potíží](#troubleshooting)) a spusťte kontrolu znovu.

2. Pokud jste si už nastavili Omarchy Secure Boot a ponechali si jeho klíče, nebo své klíče spravujete pomocí `sbctl`, přeskočte na krok 3. Pokud spoléháte na jiné vlastní klíče Secure Boot, zastavte se zde a poraďte se s tím, kdo ty klíče spravuje. Jejich změna může zabránit spuštění jiného operačního systému. Jinak restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a postupujte podle kroků pro váš firmware níže, abyste vstoupili do Setup Mode. Uložte finální změny a spusťte Omarchy.

3. Zpět v Omarchy zaregistrujte klíče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 restartujte rovnou do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Enabled** před spuštěním Omarchy. Při prvním spuštění bezprostředně po **Clear All Secure Boot Keys** může firmware HP jednou vymazat nově zaregistrované klíče (i při přímém vstupu do UEFI); pokud UEFI stále zobrazuje **Platform Key: Not Enrolled**, ukončete bez uložení, zaregistrujte je ještě jednou a pak v UEFI povolte **Secure Boot**. Na ostatních modelech restartujte normálně.

4. Většina počítačů zapne Secure Boot po tomto kroku sama. Pokud ten váš ne, zapněte ho v nastavení UEFI. Na deskách ASUS nastavte také **OS Type** na **Windows UEFI Mode**.

   Na deskách MSI, pokud má nastavení UEFI možnost **Secure Boot Preset**, ujistěte se, že je nastavena na **Maximum Security**, i když se Secure Boot zapnul automaticky. Udělejte to před obnovením BitLockeru, pokud jste ho pozastavili. Předvolba **Hardware/OS Compatibility** může povolit spouštěcí komponenty, které neprojdou kontrolou podpisu.

5. Zkontrolujte, že to funguje. Každý řádek by měl říkat `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Pokud jste pozastavili BitLocker, spusťte Windows a [znovu ho zapněte](#windows-and-bitlocker).

### Vymazání klíčů Secure Boot

Použijte kroky pro váš firmware pro vstup do Setup Mode. U jiných značek zvolte možnost, která vymaže **všechny** klíče Secure Boot. Zvolte **Restore Factory Keys** pouze tehdy, když to tyto kroky vyžadují. Vyhněte se **Reset All Keys** a **Reset BIOS Defaults**. Názvy v menu se mezi modely liší, takže pokud možnost nemůžete najít, podívejte se do příručky k vašemu počítači.

| Značka | Kde to najít |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: povolte **Custom Mode**, pak **Delete All Keys**. Nechte Custom Mode zapnutý. U modelů s menu _Security_ od InsydeH2O (například XPS 13 DX13260) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, pak v _Expert Key Management_ povolte **Custom Mode** a nastavte **Delete all Keys** na **YES**; při restartu přijměte jakýkoli zobrazený potvrzovací kód. Viz [Řešení potíží](#troubleshooting). Pokud poté na stolním počítači s grafickou kartou zůstane obrazovka při spuštění černá, zapojte monitor místo toho do základní desky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. U některých modelů **Reset to Setup Mode** nevymaže všechny. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, pak _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypněte **Provision Factory Default Keys**, pak _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, pak _Key Management > Reset to Setup Mode_. Odpovězte ne, pokud nabídne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, pak _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nebo _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, pak při restartu potvrďte. |
| **Framework** | _Security > Secure Boot > PK Options_: smažte pouze **Platform Key (PK)**. Při mazání PK nechte **Enforce Secure Boot** tak, jak je. Vyhněte se **Erase all Secure Boot Settings**, které může na dotčeném firmwaru skrýt stav Secure Boot před Linuxem. Pokud jste klíče už vymazali, vypněte **Enforce Secure Boot**, zvolte **Restore Secure Boot to Factory Settings**, pak uložte a jednou spusťte Omarchy. Vraťte se do firmwaru, smažte PK a nechte **Enforce Secure Boot** vypnuté, dokud Omarchy nezaregistruje své klíče. Po zaregistrování a restartu znovu zapněte **Enforce Secure Boot** v UEFI, pokud Secure Boot zůstane vypnutý. |

### Windows a BitLocker

BitLocker je šifrování disku ve Windows a může vyžadovat klíč pro obnovení, když se změní nastavení spouštění. Takže pokud používáte i Windows s BitLockerem, pozastavte ho, zatímco nastavujete Secure Boot. (Pozastavení zde stačí. Instalace Omarchy vedle Windows je jiná: pro tu musí být BitLocker [zcela vypnutý](04-dual-boot-install.md#bitlocker).)

Nejprve si uložte svůj 48místný klíč pro obnovení někam jinam než do tohoto počítače. Pak, před změnou jakéhokoli nastavení UEFI, otevřete ve Windows terminál jako správce a spusťte:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Když jste připraveni BitLocker znovu zapnout, spusťte Windows z vlastního spouštěcího menu vašeho počítače a spusťte toto v terminálu správce.

```powershell
manage-bde -protectors -enable C:
```

### Vypnutí Secure Boot

1. Pokud používáte Windows s BitLockerem, [nejprve ho pozastavte](#windows-and-bitlocker).
2. Restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Disabled**.
3. Zpět v Omarchy spusťte:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Pokud jste pozastavili BitLocker, spusťte Windows a [znovu ho zapněte](#windows-and-bitlocker).

### Řešení potíží

| Problém | Oprava |
|---|---|
| Kontrola zmiňuje moduly DKMS | Moduly DKMS jsou ovladače, které si váš počítač sestavil sám, a Secure Boot je nemůže načíst. Odstraňte balíček `-dkms`, který jmenuje, a jeho zbylou složku v `/var/lib/dkms`, nebo ho nahraďte podepsanou verzí od Omarchy, například `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Pro ovladače Xbox spusťte `omarchy install gaming xbox-controllers`. Podepsané ovladače vyžadují, aby `linux-omarchy` bylo vaše jediné jádro a nebylo pozdržováno před aktualizacemi. |
| Chybí TPM 2.0 | Zapněte **TPM 2.0** (Intel PTT nebo AMD fTPM) v nastavení UEFI. Pokud existuje nastavení banky PCR, zvolte **SHA-256**. |
| IOMMU není k dispozici | Zapněte **Intel VT-d** nebo **AMD-Vi** v nastavení UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spusťte `sudo omarchy boot rebuild` a restartujte. |
| Chyba `immutable` klíče během registrace | Existující klíč firmwaru může blokovat registraci. Pokud nastavujete s novými klíči, postupujte podle [pokynů pro váš firmware](#clearing-secure-boot-keys) pro vstup do Setup Mode. |
| Nastavení stále žádá o vymazání klíčů, nebo UEFI nabízí pouze **Audit Mode** | Na dotčeném firmwaru Dell vymažte všechny klíče Secure Boot a vyberte **Audit Mode** v UEFI. Na firmwaru XPS 13 DX13260 InsydeH2O (karta _Security_) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, pak v _Expert Key Management_ nastavte **Custom Mode** na **Enabled** a **Delete all Keys** na **YES** a přijměte potvrzovací kód zobrazený při restartu. Vynucování Secure Boot zůstává vypnuté, dokud je firmware v Audit Mode. Spusťte Omarchy a otevřete _Setup > Security > Secure Boot_. Zvolte **Re-enroll Secure Boot keys**, pokud je nabídnuto, pak potvrďte **Enable Secure Boot now?** a postupujte podle pokynů průvodce k restartu. |
| `SecureBoot=0` po restartu | Zapněte **Secure Boot** v nastavení UEFI. Na deskách ASUS nastavte také **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Jiný nástroj, například `sbctl sign`, znovu podepsal spouštěcí soubory Omarchy. Spusťte `sudo omarchy boot secure status` a použijte `sudo sbctl remove-file <path>` pro každou cestu uvedenou na řádku `sbctl tracking`. Pokud chyba jmenuje jádro, přeinstalujte ho pomocí `sudo pacman -S linux-omarchy`. Pokud jmenuje zavaděč, spusťte `sudo pacman -S systemd-boot-omarchy-signed`. Pak spusťte `sudo omarchy boot rebuild`. Nepoužívejte `sbctl sign` na soubory Omarchy. |
| Obnovení do továrního nastavení nebo obnova snímku odmítá běžet | Nejprve [vypněte Secure Boot](#turn-off-secure-boot). |
