# Bezpečnost

Omarchy bere bezpečnost nesmírně vážně. Toto má být operační systém, který můžete používat na _Skutečnou práci_ ve _Skutečném světě_, kde ztráta laptopu nemůže vést k bezpečnostní nouzi. Rovnou po instalaci, aniž byste museli cokoli nastavovat:

- **Současné ISO Omarchy šifruje váš systém i soubory.** Používá LUKS, standardní linuxové šifrování disku. Heslo k disku chrání vaše soubory, pokud počítač ztratíte nebo vám ho ukradnou. Starší instalace mohly být nastaveny bez šifrování.
- **Firewall je zapnutý.** Veškerý příchozí provoz je blokován kromě toho mála, co domácí síť potřebuje. Viz [firewall](#the-firewall).
- **Bezpečnostní opravy přicházejí rychle.** Arch, distribuce, na které je Omarchy postavené, je průběžně aktualizovaná distribuce, takže oprava jakékoli zranitelnosti je dostupná, jakmile je zabalená. Spusťte `omarchy update` a máte ji.
- **Váš software pochází z krátkého seznamu zdrojů.** Viz [odkud váš software pochází](#where-your-software-comes-from).

Zbytek této kapitoly je o tom, co můžete změnit: svá hesla, kdy je počítač vyžaduje, jak počítač předat dál a Secure Boot. K přihlašování otiskem prstu a FIDO2 viz [hardwarová autentizace](38-hardware-authentication.md).

## Změna hesel

Zašifrovaná instalace má dvě hesla: jedno odemyká disk při startu, druhé slouží k přihlášení a `sudo`. Instalace je nastaví stejně a _Update > Password_ v nabídce Omarchy (`Super + Space`) mění obě společně, takže zůstanou stejná. Zeptá se na aktuální heslo k disku, pak na nové, změní heslo disku a pak nastaví vaše přihlašovací heslo tak, aby odpovídalo.

- Na počítači bez šifrování disku změní jen vaše přihlašovací heslo.
- Pokud je změna přerušena, spusťte _Update > Password_ znovu. Zeptá se na heslo, které nyní disk odemyká, dokončí změnu a nastaví podle něj vaše přihlašovací heslo.
- Chcete-li změnit heslo jiného zašifrovaného disku, spusťte v terminálu `omarchy drive password`.

## Sudo bez hesla

Někdy chcete, aby `sudo` přestalo žádat o heslo, nejčastěji když za vás AI agent dělá dlouhý kus práce se systémem. _Setup > Security > Passwordless Sudo_ to zapne a zůstane to zapnuté, i po restartech, dokud to nevypnete. Po celou dobu sedí vedle ostatních indikátorů v horní liště varovná ikona, ve většině témat červená. Klikněte na ni, nebo spusťte příkaz znovu, abyste sudo bez hesla vypnuli. Z terminálu je to `omarchy security passwordless sudo`.

Pokud příkaz nahlásí chybu autorizace nebo čištění, vyřešte ji, než to zkusíte znovu: chyba neznamená, že je sudo bez hesla vypnuté.

Buďte v tomhle střízliví: dokud je to zapnuté, cokoli spuštěné pod vaším uživatelem může bez ptaní udělat cokoli jako root. To je celý smysl a zároveň celé riziko.

## Zámek disku

Na počítači s bezpečnostním čipem TPM 2.0 sváže _Setup > Security > Disk Lock_ váš zašifrovaný disk s tímto počítačem. Při startu stále zadáváte stejné heslo k disku, ale funguje jen společně s čipem, takže někdo, kdo disk vyjme nebo zkopíruje, ho samotným heslem neotevře. Nová instalace to obvykle zapne sama, když to počítač podporuje, ale na zašifrovaném disku, který jste si připravili sami, to nechá vypnuté.

Zapnutí vám dá obnovovací klíč, pokud ho disk už nemá. Uložte si ho do správce hesel: otevře disk, pokud čip někdy resetujete nebo vyměníte. Zvolte Disk Lock znovu pro vypnutí, což byste měli udělat před přesunem disku do jiného počítače nebo výměnou základní desky. V terminálu dělá totéž `omarchy security tpm`.

## Přihlášení bez hesla

Některé počítače musí nastartovat, aniž by tam někdo zadával heslo k disku: vzdálený počítač, domácí server nebo počítač, který jste předali agentovi. _Setup > Security > Passwordless Login_ vloží do spouštěcího obrazu klíč, který disk odemkne, takže počítač nabootuje rovnou na plochu. Při probuzení ze spánku nebo z nečinné obrazovky po vás přestane chtít heslo také, takže ho zadáváte jen tehdy, když jste obrazovku zamkli sami. Zůstane zapnuté, s varovnou ikonou v horní liště, dokud na ikonu nekliknete nebo to nespustíte znovu pro vypnutí, což klíč z disku odstraní.

Dokud je to zapnuté, šifrování už počítač nechrání před někým, kdo si ho vezme: klíč cestuje s ním. Zapínejte to jen na tak dlouho, jak potřebujete. (Pro instalace takových počítačů bez obsluhy viz [instalace bez obsluhy](06-unattended-installs.md).)

## Klíče SSH

Každý počítač s TPM, bezpečnostním čipem zabudovaným do většiny laptopů od roku 2016, může mít vlastní klíč SSH vázaný na ten čip. Mezi vašimi počítači se nikdy nekopíruje nic tajného a ztráta laptopu znamená odstranění jednoho klíče. Spusťte `omarchy security ssh key` pro zobrazení veřejného klíče tohoto počítače. Poprvé jeden vytvoří.

Klíč funguje bez přístupové fráze i bez výzvy a jeho soubor je na jakémkoli jiném počítači k ničemu, takže ho nelze zkopírovat a použít jinde. Program spuštěný pod vámi na tomto počítači ho za svého běhu stále může použít. Klíče TPM jsou ECDSA, ne Ed25519, což GitHub i OpenSSH přijímají.

Počítač bez TPM, například Mac s Apple Silicon, žádný klíč od Omarchy nedostane. Přineste si vlastní, s přístupovou frází.

Abyste klíč mohli používat mezi svými počítači, přihlaste se pomocí `gh auth login`, čímž v nabídce SSH zobrazíte Publish a Revoke.

1. Na každém počítači zvolte _Setup > Security > SSH > Publish Key to GitHub_ nebo spusťte `omarchy security ssh publish`. Vytvoří klíč, pokud ještě žádný není, zkopíruje ho a otevře stránku GitHubu pro jeho přidání. Pojmenujte ho názvem počítače, abyste je od sebe rozeznali. Právě to vám také umožní `git push` přes SSH.
2. Na počítači, na který se chcete přihlašovat, zvolte _Setup > Security > SSH > Allow Logins_ a vyberte, že chcete získat své klíče z GitHubu.
3. Když přidáte nebo vyřadíte počítač, zvolte na těch, na které se přihlašujete, _Setup > Security > SSH > Sync Keys from GitHub_ (nebo spusťte `omarchy security ssh sync`). Přidá klíče zveřejněné od té doby a odstraní ty, které jste z GitHubu smazali. Klíče, které jste přidali ručně, nechá být. Každý účet je připnut ke svému ID účtu na GitHubu, takže pokud vaše uživatelské jméno někdy převezme někdo jiný, synchronizace odmítne, místo aby pustila dovnitř jeho klíče. Po přejmenování vlastního účtu synchronizujte nové jméno.

Chcete-li počítač vyřadit nebo odříznout ztracený, zvolte _Setup > Security > SSH > Revoke Key on GitHub_ (nebo spusťte `omarchy security ssh revoke`). Otevře stránku GitHubu s vašimi klíči a ukáže otisk tohoto počítače, abyste mohli smazat ten správný, a pak synchronizujte jako v kroku 3. Pokud smažete poslední klíč na svém účtu GitHub, synchronizace odmítne, místo aby vás zamkla venku, takže odeberte jeho řádek `github:` z `~/.ssh/authorized_keys` ručně.

Pokud už má každý klíč na synchronizovaném účtu místní omezení SSH, synchronizace zapíše jeho ID účtu na GitHubu do komentáře `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstraňte tento komentář, abyste synchronizaci zastavili a své omezené klíče si ponechali.

GitHub odstraňuje klíče, které s ním nebyly použity rok. Počítač, který se přihlašuje jen na vaše ostatní počítače, takhle odpadne a další synchronizace mu odebere přístup.

## Agent SSH

Na počítači s TPM běží v Omarchy agent SSH rovnou po instalaci: agent TPM, který drží klíč tohoto počítače. Další klíče, které přidáte pomocí `ssh-add`, jdou dál do vlastního agenta OpenSSH za ním, takže jeden agent obsluhuje obojí a přístupovou frázi klíče zadáváte jednou za přihlášení.

Pokud jste si dříve nastavili staršího agenta gcr, Omarchy ho nechalo být. Zvolte _Setup > Security > SSH > Switch to TPM_ pro přechod a pak se odhlaste a znovu přihlaste. Vytvoří klíč tohoto počítače, a pokud `~/.ssh/config` posílá ssh do gcr, nasměruje ten řádek na agenta TPM a ponechá starý soubor jako `~/.ssh/config.bak`. Po každém přihlášení spusťte `ssh-add path/to/private-key`, abyste odemkli klíč, který gcr dříve odemykal z vaší klíčenky.

Pokud pro SSH používáte 1Password, jeho řádek `IdentityAgent` v `~/.ssh/config` posílá ssh mimo klíč tohoto počítače a `omarchy security ssh key` to říká. Odstraňte ten řádek, abyste používali klíč TPM, nebo si nechte obojí: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` ukazuje, jak nechat agenta TPM dosáhnout i na klíče 1Password.

## Firewall

Firewall je ve výchozím nastavení zapnutý a blokuje veškerý příchozí provoz, s několika výjimkami:

| Povolený příchozí | Proč |
| --- | --- |
| Port 53317 | Sdílení souborů [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tiskárnám a dalším zařízením ve vaší síti, aby se navzájem našly. Oznamuje tam také název vašeho počítače. |
| Ping, DHCP a zjišťování UPnP | Standardní povolení UFW, včetně získání adresy od vašeho routeru |
| Dotazy DNS z kontejnerů Dockeru | Přijímáno pouze na adrese přemostění Dockeru (172.17.0.1), vlastním resolveru počítače, z privátních rozsahů adres, které Docker dává svým kontejnerům |

Dvě další věci jsou uzamčené, u kterých byste možná čekali, že budou otevřené:

- **SSH je vypnuté**, dokud ho nezapnete přes _Setup > Security > SSH > Allow Logins_, což autorizuje váš klíč SSH, vypne přihlašování heslem a teprve pak otevře port 22 (s omezením rychlosti proti útokům hrubou silou). _Stop Logins_ ve stejné nabídce ho zase vypne.
- **Docker nemůže omylem otevřít porty do světa.** Omarchy používá nastavení [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontejnery nebyly vystavené.

## Odkud váš software pochází

Ve výchozím nastavení Omarchy spoléhá pouze na balíčky z vlastních repozitářů Archu core/extra/multilib (na strojích ARM z repozitářů Arch Linux ARM) a z vlastního repozitáře Omarchy Package Repository. Vestavěné instalátory prohlížeče a editoru také používají tyto repozitáře. Software z AUR si stále můžete nainstalovat pomocí _Install > AUR_.

Distribuční infrastruktura Omarchy (ISO, balíčky Omarchy, zrcadlo Archu) je hostována na CDN Cloudflare za její ochranou proti DDoS, která ji udržuje dostupnou. Vše je podepsané, viz [podpisové klíče](#signing-keys).

## Předání počítače, který jste už používali

Pokud svůj počítač předáváte někomu jinému, nemusíte ho přeinstalovávat. Spusťte _Remove > Factory Reset_ v nabídce Omarchy, pro potvrzení zadejte `reset`, v případě výzvy zadejte heslo k šifrování disku a restartujte.

To smaže každý uživatelský účet a vše v `/home`, zahodí všechny balíčky a změny systému, které jste od instalace provedli, a vymaže identitu počítače: síťová připojení, klíče hostitele a všechno. Po restartu naběhne průvodce nastavením z prvního spuštění, připravený, aby jeho nový majitel zadal své vlastní jméno a heslo, které také odemkne disk, pokud je zašifrovaný.

Tři věci, které byste měli vědět předem:

- Funguje tak, že obnoví základní [snímek](48-system-snapshots.md), který instalátor pořídí, takže je dostupné pouze na počítačích nainstalovaných z ISO Omarchy.
- Obnovení do továrního nastavení není bezpečné vymazání. Na nezašifrovaném disku smaže vaše soubory a na zašifrovaném změní heslo, aniž by přešifrovalo to, co tam bylo. Pokud byla data citlivá, použijte před přeinstalací a předáním počítače proceduru bezpečného vymazání od výrobce disku.
- Pokud jste zapnuli Secure Boot, [vypněte ho](#turn-off-secure-boot) před obnovením. Počítač, který byl kvůli Secure Boot přesunut na systemd-boot, se vrátí k původnímu zavaděči, takže jeho další majitel si Secure Boot nastaví od začátku.

## Podpisové klíče

Každé ISO a balíček Omarchy je podepsané, takže si můžete ověřit, že to, co jste stáhli, je to, co Omarchy zveřejnila. Veřejný klíč pro všechny podpisy ISO a balíčky repozitáře Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ověřit na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Balíček `omarchy/omarchy-keyring` ho také obsahuje a právě tak se k vašemu počítači dostane jakákoli budoucí změna klíče.

Podpis pro jakékoli vydání ISO najdete přidáním `.sig` k jeho URL, například `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` nebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínské edice místo toho začínají na `omarchy-cn`, například `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot nechá váš počítač před spuštěním zkontrolovat, že zavaděč (malý program, který spouští Omarchy) a jádro jsou podepsané, takže se při startu nemůže načíst nic, s čím někdo manipuloval. Pro každodenní použití ho nepotřebujete, ale některé hry ano, například [Fortnite](23-gaming.md#fortnite).

Funguje na většině PC s Intel a AMD a na strojích UEFI ARM64 s TPM 2.0, ARM SMMU a podepsaným jádrem ARM64 (`linux-omarchy-efi-signed`, jako jsou podporované laptopy Snapdragon). Není dostupný na Macích, Raspberry Pi, Steam Decku ani na strojích ARM bez TPM 2.0 nebo bez správy klíčů UEFI Secure Boot.

Nejsnazší způsob nastavení je _Setup > Security > Secure Boot_ v nabídce Omarchy (`Super + Space`), která vás provede nastavením a po každém restartu se znovu otevře. Pokud tam tato položka nabídky není, Secure Boot na této instalaci není dostupný. Kroky níže jsou totéž provedené ručně. Na deskách MSI zkontrolujte také předvolbu firmwaru v kroku 4 v části [Zapnutí Secure Boot](#turn-on-secure-boot).

Několik kroků se odehrává v nastavení UEFI, obrazovce nastavení firmwaru, které se dříve říkalo BIOS. `systemctl reboot --firmware-setup` restartuje rovnou do něj.

### Než začnete

Vězte, o co přijdete:

- Hibernace nefunguje, dokud je Secure Boot zapnutý.
- Některé starší snímky nelze obnovit.

Pak zkontrolujte každou z těchto věcí:

- **Windows s BitLockerem?** Než cokoli změníte v nastavení UEFI, [pozastavte BitLocker](#windows-and-bitlocker).
- **Aktuální?** Spusťte `omarchy update` a restartujte, pokud vás k tomu vyzve.
- **Zapnuté TPM 2.0 a IOMMU?** V nastavení UEFI zapněte **TPM 2.0**, bezpečnostní čip ve vašem počítači (často nazývaný Intel PTT nebo AMD fTPM), a **IOMMU**, které ohraničuje, kam mohou zařízení v paměti dosáhnout (Intel VT-d nebo AMD-Vi).
- **Můžete vymazat klíče Secure Boot?** Nastavení UEFI vám to musí umožnit. Některé laptopy, jako mnoho Razer Blade, to neumožňují a Secure Boot zatím nemohou používat.
- **Stále na Limine s diskem MBR?** Než může Omarchy pro Secure Boot přepnout na systemd-boot, disk obsahující váš systémový oddíl EFI musí používat GPT. Přepnutí se zastaví před provedením změn, pokud najde MBR (`dos`).
- **Který zavaděč?** Spusťte `omarchy boot backend`. Pokud řekne `limine`, musíte místo kroků níže použít nabídku, protože nejprve přesune váš počítač na systemd-boot, zavaděč, který Secure Boot potřebuje. To zabere dva restarty a nelze to vrátit zpět. Přesun smaže vaše starší snímky a Windows mohou vypadnout ze spouštěcí nabídky, takže se před začátkem ujistěte, že vlastní spouštěcí nabídka vašeho počítače dokáže Windows spustit.

### Zapnutí Secure Boot

1. Zkontrolujte, zda je váš počítač připravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Pokud nevypíše nic, jste připraveni. Pokud nahlásí problém, opravte ho (viz [Řešení problémů](#troubleshooting)) a spusťte kontrolu znovu.

2. Pokud jste už nastavili Secure Boot Omarchy a ponechali si jeho klíče, nebo své klíče spravujete pomocí `sbctl`, přejděte ke kroku 3. Pokud spoléháte na jiné vlastní klíče Secure Boot, zastavte se zde a poraďte se s tím, kdo tyto klíče spravuje. Jejich změna může jinému operačnímu systému zabránit v nabootování. Jinak restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a podle kroků pro váš firmware níže přejděte do Setup Mode. Uložte své konečné změny a nabootujte Omarchy.

3. Zpět v Omarchy zaregistrujte klíče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 restartujte rovnou do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a před nabootováním Omarchy nastavte **Secure Boot** na **Enabled**. Při prvním spuštění bezprostředně po **Clear All Secure Boot Keys** může firmware HP jednou vymazat nově zaregistrované klíče (i při přímém vstupu do UEFI); pokud UEFI stále ukazuje **Platform Key: Not Enrolled**, ukončete bez uložení, zaregistrujte ještě jednou a pak v UEFI povolte **Secure Boot**. Na ostatních modelech restartujte normálně.

4. Většina počítačů si po tomto Secure Boot zapne sama. Pokud váš ne, zapněte ho v nastavení UEFI. Na deskách ASUS nastavte také **OS Type** na **Windows UEFI Mode**.

   Na deskách MSI, pokud má vaše nastavení UEFI možnost **Secure Boot Preset**, ujistěte se, že je nastavená na **Maximum Security**, i když se Secure Boot zapnul automaticky. Udělejte to před obnovením BitLockeru, pokud jste ho pozastavili. Předvolba **Hardware/OS Compatibility** může povolit spouštěcí komponenty, které neprojdou kontrolou podpisu.

5. Zkontrolujte, že funguje. Každý řádek by měl říkat `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Pokud jste pozastavili BitLocker, nabootujte do Windows a [zapněte ho zpět](#windows-and-bitlocker).

### Vymazání klíčů Secure Boot

Pomocí kroků pro váš firmware přejděte do Setup Mode. U ostatních značek zvolte možnost, která vymaže **všechny** klíče Secure Boot. **Restore Factory Keys** zvolte pouze tehdy, když to tyto kroky vyžadují. Vyhněte se **Reset All Keys** a **Reset BIOS Defaults**. Názvy nabídek se mezi modely liší, takže pokud možnost nemůžete najít, podívejte se do příručky k vašemu počítači.

| Značka | Kde to najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: povolte **Custom Mode**, pak **Delete All Keys**. Nechte Custom Mode zapnutý. Na modelech s nabídkou _Security_ InsydeH2O (například XPS 13 DX13260) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, pak v části _Expert Key Management_ povolte **Custom Mode** a nastavte **Delete all Keys** na **YES**; přijměte jakýkoli potvrzovací kód zobrazený při restartu. Viz [Řešení problémů](#troubleshooting). Pokud poté na stolním počítači s grafickou kartou zůstane obrazovka při startu černá, zapojte monitor místo toho do základní desky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na některých modelech **Reset to Setup Mode** nevymaže všechny. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, pak _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypněte **Provision Factory Default Keys**, pak _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, pak _Key Management > Reset to Setup Mode_. Odpovězte ne, pokud nabídne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, pak _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nebo _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, pak při restartu potvrďte. |
| **Framework** | _Security > Secure Boot > PK Options_: smažte pouze **Platform Key (PK)**. Při mazání PK nechte **Enforce Secure Boot** tak, jak je. Vyhněte se **Erase all Secure Boot Settings**, které může na postiženém firmwaru před Linuxem skrýt stav Secure Boot. Pokud jste už klíče vymazali, vypněte **Enforce Secure Boot**, zvolte **Restore Secure Boot to Factory Settings**, pak uložte a jednou nabootujte Omarchy. Vraťte se do firmwaru, smažte PK a nechte **Enforce Secure Boot** vypnutý, dokud Omarchy nezaregistruje své klíče. Po registraci a restartu zapněte v UEFI **Enforce Secure Boot** zpět, pokud Secure Boot zůstane vypnutý. |

### Windows a BitLocker

BitLocker je šifrování disku ve Windows a může vyžadovat obnovovací klíč, když se změní nastavení spouštění. Pokud tedy používáte i Windows s BitLockerem, pozastavte ho, zatímco nastavujete Secure Boot. (Pozastavení zde stačí. Instalace Omarchy vedle Windows je jiná: pro ni musí být BitLocker [zcela vypnutý](04-dual-boot-install.md#bitlocker).)

Nejprve si uložte svůj 48místný obnovovací klíč někam jinam než do tohoto počítače. Pak, než změníte jakékoli nastavení UEFI, otevřete ve Windows terminál jako správce a spusťte:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Až budete připraveni BitLocker znovu zapnout, spusťte Windows z vlastní spouštěcí nabídky vašeho počítače a spusťte toto v terminálu správce.

```powershell
manage-bde -protectors -enable C:
```

### Vypnutí Secure Boot

1. Pokud používáte Windows s BitLockerem, nejprve ho [pozastavte](#windows-and-bitlocker).
2. Restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Disabled**.
3. Zpět v Omarchy spusťte:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Pokud jste pozastavili BitLocker, nabootujte do Windows a [zapněte ho zpět](#windows-and-bitlocker).

### Řešení problémů

| Problém | Oprava |
|---|---|
| Kontrola zmiňuje moduly DKMS | Moduly DKMS jsou ovladače, které si váš počítač sestavil sám, a Secure Boot je nemůže načíst. Odstraňte balíček `-dkms`, který jmenuje, a jeho zbylou složku ve `/var/lib/dkms`, nebo ho nahraďte podepsanou verzí Omarchy, například `linux-omarchy-nvidia-open` místo `nvidia-open-dkms`. Pro ovladače Xbox spusťte `omarchy install gaming xbox-controllers`. Podepsané ovladače vyžadují, aby `linux-omarchy` bylo vaším jediným jádrem a nebylo pozdržováno před aktualizacemi. |
| Chybí TPM 2.0 | Zapněte **TPM 2.0** (Intel PTT nebo AMD fTPM) v nastavení UEFI. Pokud tam je nastavení banky PCR, zvolte **SHA-256**. |
| IOMMU není dostupné | Zapněte **Intel VT-d** nebo **AMD-Vi** v nastavení UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spusťte `sudo omarchy boot rebuild` a restartujte. |
| Chyba `immutable` klíče během registrace | Stávající klíč firmwaru může registraci blokovat. Pokud nastavujete s novými klíči, postupujte podle [pokynů pro váš firmware](#clearing-secure-boot-keys) pro vstup do Setup Mode. |
| Nastavení vás stále žádá o vymazání klíčů, nebo UEFI nabízí pouze **Audit Mode** | Na postiženém firmwaru Dell vymažte všechny klíče Secure Boot a v UEFI vyberte **Audit Mode**. Na firmwaru XPS 13 DX13260 InsydeH2O (karta _Security_) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, pak v části _Expert Key Management_ nastavte **Custom Mode** na **Enabled** a **Delete all Keys** na **YES** a přijměte potvrzovací kód zobrazený při restartu. Vynucování Secure Boot zůstane vypnuté, dokud je firmware v režimu Audit Mode. Nabootujte Omarchy a otevřete _Setup > Security > Secure Boot_. Pokud je nabídnuto, zvolte **Re-enroll Secure Boot keys**, pak potvrďte **Enable Secure Boot now?** a postupujte podle pokynů průvodce k restartu. |
| `SecureBoot=0` po restartu | Zapněte **Secure Boot** v nastavení UEFI. Na deskách ASUS nastavte také **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Jiný nástroj, například `sbctl sign`, znovu podepsal spouštěcí soubory Omarchy. Spusťte `sudo omarchy boot secure status` a pro každou cestu uvedenou na řádku `sbctl tracking` použijte `sudo sbctl remove-file <path>`. Pokud chyba jmenuje jádro, přeinstalujte ho pomocí `sudo pacman -S linux-omarchy`. Pokud jmenuje zavaděč, spusťte `sudo pacman -S systemd-boot-omarchy-signed`. Pak spusťte `sudo omarchy boot rebuild`. Nepoužívejte `sbctl sign` na soubory Omarchy. |
| Obnovení do továrního nastavení nebo obnovení snímku odmítá běžet | Nejprve [vypněte Secure Boot](#turn-off-secure-boot). |
