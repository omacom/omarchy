# Bezpečnost

Omarchy bere bezpečnost nesmírně vážně. Toto má být operační systém, který můžete používat k _Skutečné práci_ v _Skutečném světě_, kde ztráta notebooku nemůže vést k bezpečnostní nouzi. Hned po instalaci, aniž byste museli cokoli nastavovat:

- **Aktuální ISO Omarchy šifruje váš systém a soubory.** Používá LUKS, standardní linuxové šifrování disku. Heslo k disku chrání vaše soubory, pokud se počítač ztratí nebo je ukraden. Starší instalace mohly být nastaveny bez šifrování.
- **Firewall je zapnutý.** Veškerý příchozí provoz je blokován kromě toho mála, které domácí síť potřebuje. Viz [firewall](#the-firewall).
- **Opravy zabezpečení přicházejí rychle.** Arch, distribuce, na níž je Omarchy postavené, je průběžně aktualizovaná distribuce, takže oprava jakékoli zranitelnosti je k dispozici, jakmile je zabalená. Spusťte `omarchy update` a máte ji.
- **Váš software pochází z krátkého seznamu zdrojů.** Viz [odkud váš software pochází](#where-your-software-comes-from).

Zbytek této kapitoly je o tom, co můžete změnit: vaše hesla, kdy si je stroj vyžádá, jak stroj předat dál a Secure Boot. Otisk prstu a přihlášení pomocí FIDO2 viz [hardwarové ověřování](38-hardware-authentication.md).

## Změna vašich hesel

Šifrovaná instalace má dvě hesla: jedno odemyká disk při spuštění, druhé slouží k přihlášení a `sudo`. Nastavení je nastaví na stejnou hodnotu a _Update > Password_ v menu Omarchy (`Super + Space`) mění obě společně, takže zůstanou stejná. Vyžádá si aktuální heslo disku, poté nové, změní heslo disku a poté nastaví vaše přihlašovací heslo tak, aby se shodovalo.

- Na stroji bez šifrování disku změní pouze vaše přihlašovací heslo.
- Pokud je změna přerušena, spusťte _Update > Password_ znovu. Vyžádá si heslo, které nyní disk odemyká, dokončí změnu a nastaví na ně vaše přihlašovací heslo.
- Chcete-li změnit heslo jiného šifrovaného disku, spusťte v terminálu `omarchy drive password`.

## Sudo bez hesla

Někdy chcete, aby `sudo` přestalo žádat o heslo, nejčastěji když za vás AI agent provádí dlouhý úsek systémové práce. _Setup > Security > Passwordless Sudo_ to zapne a zůstane to zapnuté, i po restartech, dokud to nevypnete. Po celou dobu sedí vedle ostatních indikátorů v horní liště červená varovná ikona. Kliknutím na ni, nebo opětovným spuštěním příkazu, sudo bez hesla vypnete. Z terminálu je to `omarchy security passwordless sudo`.

Pokud příkaz nahlásí chybu autorizace nebo čištění, vyřešte ji, než to zkusíte znovu: chyba neznamená, že je sudo bez hesla vypnuté.

Buďte v tomhle střízliví: zatímco je to zapnuté, cokoli běžící pod vaším uživatelem může dělat cokoli jako root, aniž by se ptalo. To je celý smysl a také celé riziko.

## Zámek disku

Na počítači s bezpečnostním čipem TPM 2.0 váže _Setup > Security > Disk Lock_ váš šifrovaný disk k tomuto počítači. Při spuštění stále zadáváte stejné heslo disku, ale funguje pouze společně s čipem, takže někdo, kdo disk vyjme nebo zkopíruje, ho nemůže otevřít pouze heslem. Nová instalace to obvykle zapne sama, když to počítač podporuje, ale nechá to vypnuté na šifrovaném disku, který jste si připravili sami.

Zapnutím získáte obnovovací klíč, pokud disk již jeden nemá. Uložte si ho do správce hesel: otevře disk, pokud bude čip někdy resetován nebo vyměněn. Opětovným výběrem Disk Lock to vypnete, což byste měli udělat před přesunutím disku do jiného počítače nebo výměnou základní desky. V terminálu dělá totéž `omarchy security tpm`.

## Přihlášení bez hesla

Některé stroje musí startovat, aniž by tam někdo zadával heslo disku: vzdálený stroj, domácí server nebo stroj, který jste předali agentovi. _Setup > Security > Passwordless Login_ vloží klíč, který odemyká disk, do zaváděcího obrazu, takže stroj nabootuje rovnou na plochu. Probuzení ze spánku také přestane žádat o vaše heslo. Zůstává zapnuté, s červenou varovnou ikonou v horní liště, dokud na tuto ikonu nekliknete nebo to znovu nespustíte a nevypnete, což klíč z disku odstraní.

Zatímco je to zapnuté, šifrování už stroj nechrání před někým, kdo si ho vezme: klíč cestuje s ním. Zapínejte to jen na tak dlouho, jak to potřebujete. (Bezobslužné instalace takových strojů viz [bezobslužné instalace](06-unattended-installs.md).)

## Klíče SSH

Každý počítač s TPM, bezpečnostním čipem vestavěným do většiny notebooků od roku 2016, může mít vlastní klíč SSH vázaný na tento čip. Mezi vašimi počítači se nikdy nekopíruje nic tajného a ztráta notebooku znamená odstranění jednoho klíče. Spusťte `omarchy security ssh key`, abyste viděli veřejný klíč tohoto počítače. Při prvním spuštění jeden vytvoří.

Klíč funguje bez přístupové fráze nebo výzvy a jeho soubor je na jakémkoli jiném stroji k ničemu, takže ho nelze odkopírovat a použít jinde. Program běžící jako vy na tomto počítači ho může přesto používat, když běží. Klíče TPM jsou ECDSA, nikoli Ed25519, což GitHub i OpenSSH akceptují.

Počítač bez TPM, například Mac s Apple Silicon, od Omarchy žádný klíč nedostane. Přineste si vlastní, s přístupovou frází.

Chcete-li klíč používat mezi svými počítači, přihlaste se pomocí `gh auth login`, aby se v menu SSH zobrazily položky Publish a Revoke.

1. Vyberte _Setup > Security > SSH > Publish SSH Key to GitHub_ na každém počítači, nebo spusťte `omarchy security ssh publish`. Vytvoří klíč, pokud ještě žádný neexistuje, zkopíruje ho a otevře stránku GitHub pro jeho přidání. Pojmenujte ho názvem počítače, abyste je od sebe rozeznali. To vám také umožní `git push` přes SSH.
2. Na počítači, na který se chcete přihlašovat, vyberte _Setup > Security > SSH > Allow SSH Logins_ a zvolte načtení svých klíčů z GitHub.
3. Když přidáte nebo vyřadíte počítač, vyberte _Setup > Security > SSH > Sync SSH Keys from GitHub_ (nebo spusťte `omarchy security ssh sync`) na těch, na které se přihlašujete. Přidá klíče zveřejněné od té doby a odstraní ty, které jste z GitHub smazali. Klíče, které jste přidali ručně, nechá na pokoji. Každý účet je připnutý ke svému ID účtu GitHub, takže pokud někdo jiný někdy převezme vaše uživatelské jméno, synchronizace odmítne pustit jeho klíče dovnitř, místo aby je pustila. Po přejmenování vlastního účtu synchronizujte nové jméno.

Chcete-li vyřadit počítač, nebo odříznout počítač, který jste ztratili, vyberte _Setup > Security > SSH > Revoke SSH Key on GitHub_ (nebo spusťte `omarchy security ssh revoke`). Otevře stránku GitHub s vašimi klíči a zobrazí otisk tohoto počítače, abyste mohli smazat ten správný, a poté synchronizujte jako v kroku 3. Pokud smažete poslední klíč na svém účtu GitHub, synchronizace odmítne, místo aby vás zamkla venku, takže odstraňte jeho řádek `github:` z `~/.ssh/authorized_keys` ručně.

Pokud každý klíč na synchronizovaném účtu již má místní omezení SSH, synchronizace zaznamená jeho ID účtu GitHub do komentáře `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstraněním tohoto komentáře zastavíte synchronizaci a zároveň si ponecháte své omezené klíče.

GitHub odstraňuje klíče, které s ním nebyly použity po dobu jednoho roku. Počítač, který se přihlašuje pouze na vaše ostatní počítače, tímto způsobem odpadne a další synchronizace mu odstraní přístup.

## Agent SSH

Na počítači s TPM běží v Omarchy agent SSH hned po instalaci: agent TPM, který drží klíč tohoto počítače. Další klíče, které přidáte pomocí `ssh-add`, jdou do vlastního agenta OpenSSH za ním, takže jeden agent obslouží oba a přístupovou frázi klíče zadáte jednou za přihlášení.

Pokud jste dříve nastavili staršího agenta gcr, Omarchy ho nechalo na pokoji. Vyberte _Setup > Security > SSH > Switch SSH to TPM_, abyste přešli, a poté se odhlaste a znovu přihlaste. Vytvoří klíč tohoto počítače, a pokud `~/.ssh/config` posílá ssh do gcr, nasměruje tento řádek na agenta TPM a ponechá starý soubor jako `~/.ssh/config.bak`. Po každém přihlášení spusťte `ssh-add path/to/private-key`, abyste odemkli klíč, který gcr dříve odemykal z vaší klíčenky.

Pokud pro SSH používáte 1Password, jeho řádek `IdentityAgent` v `~/.ssh/config` posílá ssh mimo klíč tohoto počítače a `omarchy security ssh key` to říká. Odstraňte tento řádek, abyste používali klíč TPM, nebo si ponechte oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` ukazuje, jak umožnit agentovi TPM dosáhnout i na klíče 1Password.

## Firewall

Firewall je ve výchozím nastavení zapnutý a blokuje veškerý příchozí provoz, s několika výjimkami:

| Povolený příchozí provoz | Důvod |
| --- | --- |
| Port 53317 | Sdílení souborů [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tiskárnám a dalším zařízením ve vaší síti najít se navzájem. Také tam oznamuje název vašeho počítače. |
| Ping, DHCP a vyhledávání UPnP | Standardní povolení UFW, včetně získání adresy z vašeho routeru |
| Dotazy DNS z kontejnerů Docker | Přijímány pouze na adrese mostu Docker (172.17.0.1), vlastním resolveru počítače, z rozsahů soukromých adres, které Docker dává svým kontejnerům |

Další dvě věci jsou uzamčeny, u kterých byste možná očekávali, že budou otevřené:

- **SSH je vypnuté**, dokud ho nezapnete přes _Setup > Security > SSH > Allow SSH Logins_, což autorizuje váš klíč SSH, vypne přihlašování heslem a teprve poté otevře port 22 (s omezením rychlosti proti brute force). _Stop SSH Logins_ ve stejném menu ho znovu vypne.
- **Docker nemůže omylem otevřít porty do světa.** Omarchy používá nastavení [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontejnery nebyly vystaveny.

## Odkud váš software pochází

Ve výchozím nastavení Omarchy spoléhá pouze na balíčky z vlastních repozitářů Arch core/extra/multilib (na strojích ARM z Arch Linux ARM) a z vlastního repozitáře balíčků Omarchy. Software můžete instalovat z AUR, ale základní instalace to nedělá. Pouze několik volitelných instalací, jako prohlížeče třetích stran, čerpá z AUR.

Distribuční infrastruktura Omarchy (ISO, balíčky Omarchy, zrcadlo Arch) je hostována na CDN Cloudflare, za jeho ochranou proti DDoS, což ji udržuje dostupnou. Vše je podepsáno, viz [podpisové klíče](#signing-keys).

## Předání stroje, který jste již používali

Pokud předáváte svůj stroj někomu jinému, nemusíte ho přeinstalovat. Spusťte _Remove > Factory Reset_ v menu Omarchy, pro potvrzení zadejte `reset`, zadejte heslo šifrování disku, budete-li vyzváni, a restartujte.

To smaže každý uživatelský účet a vše v `/home`, zahodí všechny balíčky a systémové změny, které jste provedli od instalace, a vymaže identitu stroje: síťová připojení, hostitelské klíče a vše ostatní. Co se vrátí, je průvodce nastavením z prvního spuštění, připravený pro nového vlastníka, aby zadal své vlastní jméno a heslo, které také odemkne disk, pokud je šifrovaný.

Tři věci, které je třeba vědět předem:

- Funguje to obnovením výchozího [snímku](48-system-snapshots.md), který instalátor pořídí, takže je to k dispozici pouze na strojích nainstalovaných z ISO Omarchy.
- Obnovení do továrního nastavení není bezpečné vymazání. Na nešifrovaném disku smaže vaše soubory a na šifrovaném změní heslo bez přešifrování toho, co tam bylo. Pokud byla data citlivá, použijte před přeinstalací a předáním stroje postup bezpečného vymazání od výrobce disku.
- Pokud jste zapnuli Secure Boot, [vypněte ho](#turn-off-secure-boot) před resetem. Stroj, který byl kvůli Secure Boot přesunut na systemd-boot, se vrátí ke svému původnímu zavaděči, takže jeho další vlastník nastavuje Secure Boot od začátku.

## Podpisové klíče

Každé ISO a balíček Omarchy je podepsáno, abyste mohli ověřit, že to, co jste stáhli, je to, co Omarchy zveřejnilo. Veřejný klíč pro všechny podpisy ISO a balíčky repozitáře Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ověřit na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Balíček `omarchy/omarchy-keyring` ho také obsahuje a je to způsob, jak se jakákoli budoucí změna klíče dostane na váš stroj.

Podpis pro jakékoli vydání ISO najdete přidáním `.sig` k jeho URL, jako `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` nebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínské edice místo toho začínají `omarchy-cn`, jako `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zajistí, že počítač před spuštěním zkontroluje, zda jsou zavaděč (malý program, který spouští Omarchy) a jádro podepsané, takže se při spuštění nemůže načíst nic pozměněného. Pro každodenní použití ho nepotřebujete, ale některé hry ano, například [Fortnite](23-gaming.md#fortnite).

Funguje na většině PC s Intel a AMD a na strojích UEFI ARM64 s TPM 2.0, ARM SMMU a podepsaným jádrem ARM64 (`linux-omarchy-efi-signed`, například podporované notebooky Snapdragon). Není k dispozici na počítačích Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ani na strojích ARM bez TPM 2.0 nebo správy klíčů UEFI Secure Boot. ZBook potřebuje náhradní řešení pro spánek, které je v konfliktu se Secure Boot.

Nejjednodušší způsob, jak to nastavit, je _Setup > Security > Secure Boot_ v menu Omarchy (`Super + Space`), které vás provede nastavením a po každém restartu se znovu otevře. Pokud tam tato položka menu není, Secure Boot není na této instalaci k dispozici. Níže uvedené kroky jsou totéž provedené ručně. Na deskách MSI zkontrolujte také předvolbu firmwaru v kroku 4 části [Zapnutí Secure Boot](#turn-on-secure-boot).

Několik kroků probíhá v nastavení UEFI, obrazovce nastavení firmwaru, která se dříve nazývala BIOS. `systemctl reboot --firmware-setup` restartuje přímo do ní.

### Než začnete

Vězte, čeho se vzdáváte:

- Hibernace nefunguje, zatímco je Secure Boot zapnutý.
- Některé starší snímky nelze obnovit.

Poté zkontrolujte každou z těchto věcí:

- **Windows s BitLocker?** Před změnou čehokoli v nastavení UEFI [pozastavte BitLocker](#windows-and-bitlocker).
- **Aktuální?** Spusťte `omarchy update` a restartujte, pokud vás k tomu vyzve.
- **TPM 2.0 a IOMMU zapnuté?** V nastavení UEFI zapněte **TPM 2.0**, bezpečnostní čip ve vašem počítači (často nazývaný Intel PTT nebo AMD fTPM), a **IOMMU**, které ohraničuje, kam mohou zařízení v paměti dosáhnout (Intel VT-d nebo AMD-Vi).
- **Můžete vymazat klíče Secure Boot?** Nastavení UEFI vám to musí umožnit. Některé notebooky, například mnoho Razer Blade, to neumožňují a Secure Boot zatím nemohou používat.
- **Stále na Limine s diskem MBR?** Než může Omarchy pro Secure Boot přepnout na systemd-boot, disk obsahující váš systémový oddíl EFI musí používat GPT. Přepnutí se zastaví před provedením změn, pokud najde MBR (`dos`).
- **Který zavaděč?** Spusťte `omarchy boot backend`. Pokud říká `limine`, musíte použít menu místo níže uvedených kroků, protože nejprve přesune váš počítač na systemd-boot, zavaděč, který Secure Boot potřebuje. To vyžaduje dva restarty a nelze to vrátit zpět. Přesun smaže vaše starší snímky a Windows mohou zmizet z nabídky spouštění, takže se před začátkem ujistěte, že vlastní nabídka spouštění vašeho počítače dokáže spustit Windows.

### Zapnutí Secure Boot

1. Zkontrolujte, zda je váš počítač připravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Pokud nic nevypíše, jste připraveni. Pokud nahlásí problém, opravte ho (viz [Odstraňování problémů](#troubleshooting)) a spusťte kontrolu znovu.

2. Pokud jste již nastavili Omarchy Secure Boot a ponechali si jeho klíče, nebo spravujete své klíče pomocí `sbctl`, přejděte ke kroku 3. Pokud spoléháte na jiné vlastní klíče Secure Boot, zastavte se zde a poraďte se s tím, kdo tyto klíče spravuje. Jejich vymazání může zastavit spouštění jiného operačního systému. Jinak restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup`, vymažte všechny klíče Secure Boot, jak je uvedeno v tabulce níže, poté uložte a ukončete.

3. Zpět v Omarchy zaregistrujte klíče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 restartujte přímo do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a před spuštěním Omarchy nastavte **Secure Boot** na **Enabled**. Při prvním spuštění bezprostředně po **Clear All Secure Boot Keys** může firmware HP jednou vymazat nově zaregistrované klíče (i když vstoupíte přímo do UEFI); pokud UEFI stále zobrazuje **Platform Key: Not Enrolled**, ukončete bez uložení, zaregistrujte ještě jednou a poté povolte **Secure Boot** v UEFI. U ostatních modelů restartujte normálně.

4. Většina počítačů po tom Secure Boot zapne sama. Pokud váš ne, zapněte ho v nastavení UEFI. Na deskách ASUS nastavte také **OS Type** na **Windows UEFI Mode**.

   Na deskách MSI, pokud má vaše nastavení UEFI možnost **Secure Boot Preset**, ujistěte se, že je nastavena na **Maximum Security**, i když se Secure Boot zapnul automaticky. Udělejte to před obnovením BitLocker, pokud jste ho pozastavili. Předvolba **Hardware/OS Compatibility** může povolit spouštěcí komponenty, které neprojdou kontrolami podpisu.

5. Zkontrolujte, zda to funguje. Každý řádek by měl říkat `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Pokud jste pozastavili BitLocker, nabootujte do Windows a [znovu ho zapněte](#windows-and-bitlocker).

### Vymazání klíčů Secure Boot

Vyberte možnost, která vymaže **všechny** klíče. Nevybírejte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy menu se mezi modely liší, takže pokud ji nemůžete najít, podívejte se do příručky k vašemu počítači.

| Značka | Kde to najít |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: povolte **Custom Mode**, poté **Delete All Keys**. Nechte Custom Mode zapnutý. U modelů s menu _Security_ InsydeH2O (například XPS 13 DX13260) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, poté pod _Expert Key Management_ povolte **Custom Mode** a nastavte **Delete all Keys** na **YES**; přijměte jakýkoli potvrzovací kód zobrazený při restartu. Viz [Odstraňování problémů](#troubleshooting). Pokud poté při spuštění na stolním počítači s grafickou kartou zůstane obrazovka černá, zapojte monitor místo toho do základní desky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. U některých modelů **Reset to Setup Mode** nevymaže všechny. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, poté _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypněte **Provision Factory Default Keys**, poté _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, poté _Key Management > Reset to Setup Mode_. Odpovězte ne, pokud nabídne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, poté _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nebo _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, poté při restartu potvrďte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Nechte **Enforce Secure Boot** zapnutý. |

### Windows a BitLocker

BitLocker je šifrování disku Windows a může vyžadovat svůj obnovovací klíč, když se změní nastavení spouštění. Takže pokud používáte také Windows s BitLocker, pozastavte ho, zatímco nastavujete Secure Boot. (Pozastavení zde stačí. Instalace Omarchy vedle Windows je jiná: pro ni musí být BitLocker [zcela vypnutý](04-dual-boot-install.md#bitlocker).)

Nejprve uložte svůj 48místný obnovovací klíč někam jinam než do tohoto počítače. Poté, před změnou jakéhokoli nastavení UEFI, otevřete terminál jako správce ve Windows a spusťte:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Když jste připraveni BitLocker znovu zapnout, spusťte Windows z vlastní nabídky spouštění vašeho počítače a spusťte toto v terminálu správce.

```powershell
manage-bde -protectors -enable C:
```

### Vypnutí Secure Boot

1. Pokud používáte Windows s BitLocker, nejprve ho [pozastavte](#windows-and-bitlocker).
2. Restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Disabled**.
3. Zpět v Omarchy spusťte:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Pokud jste pozastavili BitLocker, nabootujte do Windows a [znovu ho zapněte](#windows-and-bitlocker).

### Odstraňování problémů

| Problém | Oprava |
|---|---|
| Kontrola zmiňuje moduly DKMS | Moduly DKMS jsou ovladače, které si váš počítač sám sestavil, a Secure Boot je nemůže načíst. Odstraňte balíček `-dkms`, který jmenuje, a jeho zbylou složku v `/var/lib/dkms`, nebo ho nahraďte podepsanou verzí Omarchy, například `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Pro ovladače Xbox spusťte `omarchy install gaming xbox-controllers`. Podepsané ovladače vyžadují, aby `linux-omarchy` bylo vaším jediným jádrem a nebylo pozdrženo před aktualizacemi. |
| Chybí TPM 2.0 | Zapněte **TPM 2.0** (Intel PTT nebo AMD fTPM) v nastavení UEFI. Pokud existuje nastavení banky PCR, zvolte **SHA-256**. |
| IOMMU není k dispozici | Zapněte **Intel VT-d** nebo **AMD-Vi** v nastavení UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spusťte `sudo omarchy boot rebuild` a restartujte. |
| Chyba `immutable` klíče během registrace | Váš firmware možná vymazal pouze jeden klíč. Pokud nastavujete s novými klíči, použijte možnost, která vymaže **všechny** klíče Secure Boot. |
| Nastavení stále žádá o vymazání klíčů, nebo UEFI nabízí pouze **Audit Mode** | Na postiženém firmwaru Dell vymažte všechny klíče Secure Boot a vyberte **Audit Mode** v UEFI. Na firmwaru XPS 13 DX13260 InsydeH2O (karta _Security_) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, poté pod _Expert Key Management_ nastavte **Custom Mode** na **Enabled** a **Delete all Keys** na **YES** a přijměte potvrzovací kód zobrazený při restartu. Vynucování Secure Boot zůstává vypnuté, dokud je firmware v režimu Audit Mode. Nabootujte Omarchy a otevřete _Setup > Security > Secure Boot_. Vyberte **Re-enroll Secure Boot keys**, pokud je nabízeno, poté potvrďte **Enable Secure Boot now?** a postupujte podle pokynů průvodce k restartu. |
| `SecureBoot=0` po restartu | Zapněte **Secure Boot** v nastavení UEFI. Na deskách ASUS nastavte také **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Jiný nástroj, například `sbctl sign`, znovu podepsal spouštěcí soubory Omarchy. Spusťte `sudo omarchy boot secure status` a použijte `sudo sbctl remove-file <path>` pro každou cestu uvedenou na řádku `sbctl tracking`. Pokud chyba jmenuje jádro, přeinstalujte ho pomocí `sudo pacman -S linux-omarchy`. Pokud jmenuje zavaděč, spusťte `sudo pacman -S systemd-boot-omarchy-signed`. Poté spusťte `sudo omarchy boot rebuild`. Nepoužívejte `sbctl sign` na soubory Omarchy. |
| Obnovení do továrního nastavení nebo obnova snímku odmítá spuštění | Nejprve [vypněte Secure Boot](#turn-off-secure-boot). |
