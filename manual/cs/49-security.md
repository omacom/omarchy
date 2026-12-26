# Bezpečnost

Omarchy bere bezpečnost nesmírně vážně. Má to být operační systém, se kterým můžete dělat _Skutečnou práci_ ve _Skutečném světě_, kde ztráta notebooku nemůže vést k bezpečnostní nouzi. Hned po instalaci, aniž byste museli cokoli nastavovat:

- **Aktuální ISO Omarchy šifruje váš systém i soubory.** Používá LUKS, standardní linuxové šifrování disku. Heslo k disku chrání vaše soubory, pokud počítač ztratíte nebo vám ho ukradnou. Starší instalace mohly být nastaveny bez šifrování.
- **Firewall je zapnutý.** Veškerý příchozí provoz je blokován kromě toho mála, které domácí síť potřebuje. Viz [firewall](#the-firewall).
- **Opravy zabezpečení přicházejí rychle.** Arch, distribuce, na které je Omarchy postavené, je průběžně aktualizovaná distribuce, takže oprava jakékoli zranitelnosti je k dispozici, jakmile je zabalena. Spusťte `omarchy update` a máte ji.
- **Váš software pochází z krátkého seznamu zdrojů.** Viz [odkud pochází váš software](#where-your-software-comes-from).

Zbytek této kapitoly je o tom, co můžete změnit: svá hesla, kdy si o ně počítač říká, jak počítač předat dál a Secure Boot. K přihlašování otiskem prstu a FIDO2 viz [hardwarové ověřování](38-hardware-authentication.md).

## Změna hesel

Šifrovaná instalace má dvě hesla: jedno odemyká disk při spuštění, druhé slouží k přihlášení a pro `sudo`. Nastavení je nastaví jako stejná a _Update > Password_ v nabídce Omarchy (`Super + Space`) mění obě najednou, takže stejná zůstanou. Zeptá se na současné heslo k disku, potom na nové, změní heslo disku a poté nastaví vaše přihlašovací heslo tak, aby se shodovalo.

- Na počítači bez šifrování disku změní jen vaše přihlašovací heslo.
- Pokud je změna přerušena, spusťte _Update > Password_ znovu. Zeptá se na heslo, které nyní odemyká disk, změnu dokončí a nastaví podle něj vaše přihlašovací heslo.
- Chcete-li změnit heslo jiného šifrovaného disku, spusťte v terminálu `omarchy drive password`.

## sudo bez hesla

Někdy chcete, aby se `sudo` přestalo ptát, nejčastěji když za vás AI agent dělá dlouhý úsek systémové práce. Zapnete to přes _Setup > Security > Passwordless Sudo_ a zůstane to zapnuté, i po restartech, dokud to nevypnete. Po celou dobu sedí vedle ostatních indikátorů v horní liště červená varovná ikona. Kliknutím na ni, nebo opětovným spuštěním příkazu, sudo bez hesla vypnete. Z terminálu je to `omarchy security passwordless sudo`.

Pokud příkaz nahlásí chybu autorizace nebo úklidu, vyřešte ji, než to zkusíte znovu: chyba neznamená, že je sudo bez hesla vypnuté.

U tohoto si nedělejte iluze: když je to zapnuté, cokoli běžící pod vaším uživatelem může bez ptaní dělat cokoli jako root. To je celý smysl a zároveň celé riziko.

## Zámek disku

Na počítači s bezpečnostním čipem TPM 2.0 sváže _Setup > Security > Disk Lock_ váš šifrovaný disk s tímto počítačem. Při spuštění stále zadáváte stejné heslo k disku, ale funguje pouze společně s čipem, takže někdo, kdo disk vyjme nebo zkopíruje, ho neotevře jen se samotným heslem. Nová instalace to obvykle zapne sama, když to počítač podporuje, ale na šifrovaném disku, který jste si připravili sami, to nechá vypnuté.

Zapnutím získáte obnovovací klíč, pokud už disk nějaký nemá. Uložte si ho do správce hesel: otevře disk, pokud čip někdy resetujete nebo vyměníte. Opětovnou volbou Disk Lock to vypnete, což byste měli udělat před přesunem disku do jiného počítače nebo výměnou základní desky. V terminálu dělá totéž `omarchy security tpm`.

## Přihlášení bez hesla

Některé počítače se musí spustit, aniž by u nich někdo zadával heslo k disku: vzdálený počítač, domácí server nebo takový, který jste předali agentovi. _Setup > Security > Passwordless Login_ vloží do zaváděcího obrazu klíč, který odemyká disk, takže počítač nabootuje rovnou na vaši plochu. Přestane se ptát na heslo i při probuzení ze spánku. Zůstane zapnuté, s červenou varovnou ikonou v horní liště, dokud na ikonu nekliknete nebo to znovu nespustíte a nevypnete, čímž se klíč z disku odstraní.

Když je to zapnuté, šifrování už počítač nechrání před někým, kdo si ho vezme: klíč cestuje s ním. Zapínejte to jen na tak dlouho, jak potřebujete. (Pro bezobslužné instalace takových počítačů viz [bezobslužné instalace](06-unattended-installs.md).)

## SSH klíče

Každý počítač s TPM, bezpečnostním čipem vestavěným do většiny notebooků od roku 2016, může mít vlastní SSH klíč, vázaný na tento čip. Mezi vašimi počítači se nikdy nekopíruje nic tajného a ztráta notebooku znamená odstranění jednoho klíče. Spusťte `omarchy security ssh key`, abyste viděli veřejný klíč tohoto počítače. Poprvé jeden vytvoří.

Klíč funguje bez přístupové fráze i bez dotazu a jeho soubor je na jakémkoli jiném počítači k ničemu, takže ho nelze zkopírovat a použít jinde. Program běžící pod vámi na tomto počítači ho za svého běhu stále může používat. TPM klíče jsou ECDSA, ne Ed25519, což GitHub i OpenSSH akceptují.

Počítač bez TPM, například Apple Silicon Mac, od Omarchy žádný klíč nedostane. Přineste si vlastní, s přístupovou frází.

Chcete-li klíč používat mezi svými počítači, přihlaste se pomocí `gh auth login`, aby se v nabídce SSH zobrazily Publish a Revoke.

1. Na každém počítači vyberte _Setup > Security > SSH > Publish Key to GitHub_, nebo spusťte `omarchy security ssh publish`. Pokud ještě žádný klíč není, vytvoří ho, zkopíruje ho a otevře stránku GitHubu pro jeho přidání. Pojmenujte ho názvem počítače, abyste je od sebe rozeznali. To vám také umožní `git push` přes SSH.
2. Na počítači, na který se chcete přihlašovat, vyberte _Setup > Security > SSH > Allow Logins_ a zvolte stažení klíčů z GitHubu.
3. Když přidáte nebo vyřadíte počítač, vyberte na těch, na které se přihlašujete, _Setup > Security > SSH > Sync Keys from GitHub_ (nebo spusťte `omarchy security ssh sync`). Přidá od té doby zveřejněné klíče a odstraní ty, které jste z GitHubu smazali. Klíče přidané ručně nechá na pokoji. Každý účet je připnutý ke svému ID účtu GitHub, takže pokud někdo jiný někdy převezme vaše uživatelské jméno, synchronizace odmítne, místo aby pustila dovnitř jeho klíče. Po přejmenování vlastního účtu synchronizujte nové jméno.

Chcete-li vyřadit počítač, nebo odříznout ztracený, vyberte _Setup > Security > SSH > Revoke Key on GitHub_ (nebo spusťte `omarchy security ssh revoke`). Otevře stránku GitHubu s vašimi klíči a ukáže otisk tohoto počítače, abyste smazali ten správný, a pak synchronizujte jako v kroku 3. Pokud smažete poslední klíč na svém účtu GitHub, synchronizace odmítne, místo aby vás uzamkla venku, takže jeho řádek `github:` odstraňte z `~/.ssh/authorized_keys` ručně.

Pokud už má každý klíč na synchronizovaném účtu místní omezení SSH, zapíše synchronizace jeho ID účtu GitHub do komentáře `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstraněním tohoto komentáře synchronizaci zastavíte a omezené klíče si ponecháte.

GitHub odstraňuje klíče, které s ním nebyly rok použity. Počítač, který se přihlašuje jen na vaše ostatní počítače, takto vypadne a příští synchronizace mu odstraní přístup.

## SSH agent

Na počítači s TPM běží v Omarchy SSH agent hned po instalaci: TPM agent, který drží klíč tohoto počítače. Další klíče, které přidáte pomocí `ssh-add`, jdou dál do vlastního agenta OpenSSH za ním, takže jeden agent obslouží oba a přístupovou frázi klíče zadáváte jednou za přihlášení.

Pokud jste si dříve nastavili starší agent gcr, Omarchy ho nechalo na pokoji. Vyberte _Setup > Security > SSH > Switch to TPM_, abyste přešli, a pak se odhlaste a znovu přihlaste. Vytvoří klíč tohoto počítače, a pokud `~/.ssh/config` posílá ssh na gcr, nasměruje tento řádek na TPM agenta a starý soubor ponechá jako `~/.ssh/config.bak`. Po každém přihlášení spusťte `ssh-add path/to/private-key`, abyste odemkli klíč, který gcr dříve odemykal z vaší klíčenky.

Pokud pro SSH používáte 1Password, jeho řádek `IdentityAgent` v `~/.ssh/config` posílá ssh mimo klíč tohoto počítače a `omarchy security ssh key` to říká. Odstraňte tento řádek, abyste používali TPM klíč, nebo si ponechte oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` ukazuje, jak nechat TPM agenta dosáhnout i na klíče 1Password.

## Firewall

Firewall je ve výchozím nastavení zapnutý a blokuje veškerý příchozí provoz, s několika výjimkami:

| Povoleno dovnitř | Proč |
| --- | --- |
| Port 53317 | Sdílení souborů [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tiskárnám a dalším zařízením ve vaší síti najít se navzájem. Oznamuje tam také název vašeho počítače. |
| Ping, DHCP a zjišťování UPnP | Standardní povolení UFW, včetně získání adresy z vašeho routeru |
| Dotazy DNS z kontejnerů Dockeru | Přijímány pouze na adrese mostu Dockeru (172.17.0.1), vlastním resolveru počítače, z privátních rozsahů adres, které Docker dává svým kontejnerům |

Ještě dvě věci jsou uzamčené, u kterých byste možná čekali, že budou otevřené:

- **SSH je vypnuté**, dokud ho nezapnete přes _Setup > Security > SSH > Allow Logins_, což autorizuje váš SSH klíč, vypne přihlašování heslem a teprve potom otevře port 22 (s omezením rychlosti proti útokům hrubou silou). _Stop Logins_ ve stejné nabídce ho zase vypne.
- **Docker nemůže omylem otevřít porty do světa.** Omarchy používá nastavení [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontejnery nebyly vystavené.

## Odkud pochází váš software

Ve výchozím nastavení Omarchy spoléhá pouze na balíčky z vlastních repozitářů Archu core/extra/multilib (na počítačích ARM z repozitářů Arch Linux ARM) a z vlastního Omarchy Package Repository. Software z AUR instalovat můžete, ale základní instalace to nedělá. Jen několik volitelných instalací, například prohlížeče třetích stran, čerpá z AUR.

Distribuční infrastruktura Omarchy (ISO, balíčky Omarchy, zrcadlo Archu) je hostovaná na CDN Cloudflare, za její ochranou proti DDoS, která ji udržuje dostupnou. Vše je podepsané, viz [podpisové klíče](#signing-keys).

## Předání počítače, který jste už používali

Pokud svůj počítač předáváte někomu jinému, nemusíte ho přeinstalovávat. Spusťte _Remove > Factory Reset_ v nabídce Omarchy, pro potvrzení napište `reset`, na požádání zadejte heslo šifrování disku a restartujte.

Tím se smaže každý uživatelský účet a vše v `/home`, zahodí se všechny balíčky a systémové změny, které jste od instalace provedli, a vymaže se identita počítače: síťová připojení, klíče hostitele a všechno. Co naběhne, je průvodce nastavením z prvního spuštění, připravený pro nového majitele, aby zadal vlastní jméno a heslo, které také odemkne disk, pokud je šifrovaný.

Nejprve tři věci, které byste měli vědět:

- Funguje to obnovením výchozího [snímku](48-system-snapshots.md), který instalátor pořídí, takže je to dostupné pouze na počítačích nainstalovaných z ISO Omarchy.
- Obnovení do továrního nastavení není bezpečné vymazání. Na nešifrovaném disku smaže vaše soubory a na šifrovaném změní heslo, aniž by znovu zašifrovalo, co tam bylo. Pokud byla data citlivá, použijte před přeinstalací a předáním počítače postup bezpečného vymazání od výrobce disku.
- Pokud jste zapnuli Secure Boot, před obnovením ho [vypněte](#turn-off-secure-boot). Počítač, který byl kvůli Secure Boot přesunut na systemd-boot, se vrátí k původnímu zavaděči, takže jeho příští majitel si Secure Boot nastaví od začátku.

## Podpisové klíče

Každé ISO a balíček Omarchy je podepsaný, takže si můžete ověřit, že to, co jste stáhli, je to, co Omarchy zveřejnilo. Veřejný klíč pro všechny podpisy ISO a balíčky repozitáře Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ověřit na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Obsahuje ho také balíček `omarchy/omarchy-keyring`, kterým se k vašemu počítači dostane jakákoli budoucí změna klíče.

Podpis pro jakékoli vydání ISO najdete přidáním `.sig` k jeho URL, například `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` nebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínské edice místo toho začínají `omarchy-cn`, například `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zajistí, že počítač před spuštěním zkontroluje, zda jsou zavaděč (malý program, který spouští Omarchy) a jádro podepsané, takže se při spuštění nemůže načíst nic pozměněného. Pro každodenní použití ho nepotřebujete, ale některé hry ano, například [Fortnite](23-gaming.md#fortnite).

Funguje na většině počítačů Intel a AMD a na počítačích UEFI ARM64 s TPM 2.0, ARM SMMU a podepsaným jádrem ARM64 (`linux-omarchy-efi-signed`, například podporované notebooky Snapdragon). Není dostupný na počítačích Mac, Raspberry Pi, Steam Deck ani na počítačích ARM bez TPM 2.0 nebo správy klíčů UEFI Secure Boot.

Nejjednodušší způsob nastavení je _Setup > Security > Secure Boot_ v nabídce Omarchy (`Super + Space`), které vás provede nastavením a po každém restartu se znovu otevře. Pokud tam tato položka nabídky není, Secure Boot není v této instalaci dostupný. Níže uvedené kroky jsou totéž provedené ručně. Na deskách MSI zkontrolujte také předvolbu firmwaru v kroku 4 části [Zapnutí Secure Boot](#turn-on-secure-boot).

Několik kroků probíhá v nastavení UEFI, obrazovce nastavení firmwaru, které se dříve říkalo BIOS. `systemctl reboot --firmware-setup` restartuje rovnou do něj.

### Než začnete

Vězte, o co přijdete:

- Hibernace nefunguje, když je Secure Boot zapnutý.
- Některé starší snímky nelze obnovit.

Pak zkontrolujte každou z těchto věcí:

- **Windows s BitLockerem?** Před změnou čehokoli v nastavení UEFI [pozastavte BitLocker](#windows-and-bitlocker).
- **Aktuální?** Spusťte `omarchy update` a restartujte, pokud vás k tomu vyzve.
- **Zapnuté TPM 2.0 a IOMMU?** V nastavení UEFI zapněte **TPM 2.0**, bezpečnostní čip ve vašem počítači (často nazývaný Intel PTT nebo AMD fTPM), a **IOMMU**, které ohraničuje, k čemu mohou zařízení v paměti přistupovat (Intel VT-d nebo AMD-Vi).
- **Můžete vymazat klíče Secure Boot?** Vaše nastavení UEFI vám to musí umožnit. Některé notebooky, například mnoho Razer Blades, to neumí a Secure Boot zatím používat nemohou.
- **Stále na Limine s diskem MBR?** Než může Omarchy pro Secure Boot přepnout na systemd-boot, musí disk s vaším systémovým oddílem EFI používat GPT. Přepnutí se zastaví před provedením změn, pokud najde MBR (`dos`).
- **Jaký zavaděč?** Spusťte `omarchy boot backend`. Pokud řekne `limine`, musíte použít nabídku místo níže uvedených kroků, protože nejprve přesune váš počítač na systemd-boot, zavaděč, který Secure Boot potřebuje. To zabere dva restarty a nelze to vrátit zpět. Přesun smaže vaše starší snímky a Windows může vypadnout ze zaváděcí nabídky, takže se před začátkem ujistěte, že vlastní zaváděcí nabídka počítače umí Windows spustit.

### Zapnutí Secure Boot

1. Zkontrolujte, zda je váš počítač připravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Pokud nic nevypíše, jste připraveni. Pokud nahlásí problém, opravte ho (viz [Řešení potíží](#troubleshooting)) a spusťte kontrolu znovu.

2. Pokud jste už Secure Boot Omarchy nastavili a ponechali si jeho klíče, nebo své klíče spravujete pomocí `sbctl`, přeskočte ke kroku 3. Pokud spoléháte na jiné vlastní klíče Secure Boot, zastavte zde a poraďte se s tím, kdo tyto klíče spravuje. Jejich vymazání může zastavit spuštění jiného operačního systému. Jinak restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup`, vymažte všechny klíče Secure Boot, jak ukazuje tabulka níže, a pak uložte a ukončete.

3. Zpět v Omarchy zaregistrujte klíče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 restartujte rovnou do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a před spuštěním Omarchy nastavte **Secure Boot** na **Enabled**. Při prvním spuštění bezprostředně po **Clear All Secure Boot Keys** může firmware HP jednou vymazat nově zaregistrované klíče (i při přímém vstupu do UEFI); pokud UEFI stále ukazuje **Platform Key: Not Enrolled**, ukončete bez uložení, zaregistrujte ještě jednou a pak v UEFI povolte **Secure Boot**. U ostatních modelů restartujte normálně.

4. Většina počítačů si po tomto Secure Boot zapne sama. Pokud váš ne, zapněte ho v nastavení UEFI. Na deskách ASUS nastavte také **OS Type** na **Windows UEFI Mode**.

   Na deskách MSI, pokud má vaše nastavení UEFI možnost **Secure Boot Preset**, ujistěte se, že je nastavená na **Maximum Security**, i když se Secure Boot zapnul automaticky. Udělejte to před obnovením BitLockeru, pokud jste ho pozastavili. Předvolba **Hardware/OS Compatibility** může povolit zaváděcí komponenty, které neprojdou kontrolou podpisu.

5. Zkontrolujte, že to funguje. Každý řádek by měl říkat `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Pokud jste pozastavili BitLocker, nabootujte do Windows a [znovu ho zapněte](#windows-and-bitlocker).

### Vymazání klíčů Secure Boot

Zvolte možnost, která vymaže **všechny** klíče. Nevolte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy nabídek se mezi modely liší, takže pokud ji nemůžete najít, podívejte se do příručky k počítači.

| Značka | Kde to najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: povolte **Custom Mode** a pak **Delete All Keys**. Custom Mode nechte zapnutý. U modelů s nabídkou _Security_ InsydeH2O (například XPS 13 DX13260) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, pak pod _Expert Key Management_ povolte **Custom Mode** a nastavte **Delete all Keys** na **YES**; při restartu přijměte jakýkoli zobrazený potvrzovací kód. Viz [Řešení potíží](#troubleshooting). Pokud potom na stolním počítači s grafickou kartou zůstane při spuštění černá obrazovka, zapojte monitor místo toho do základní desky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. U některých modelů **Reset to Setup Mode** nevymaže všechny. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, pak _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypněte **Provision Factory Default Keys**, pak _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, pak _Key Management > Reset to Setup Mode_. Odpovězte ne, pokud nabídne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, pak _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nebo _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, a pak při restartu potvrďte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** nechte zapnuté. |

### Windows a BitLocker

BitLocker je šifrování disku Windows a může vyžadovat obnovovací klíč, když se změní nastavení zavádění. Takže pokud používáte také Windows s BitLockerem, pozastavte ho, zatímco nastavujete Secure Boot. (Pozastavení zde stačí. Instalace Omarchy vedle Windows je jiná: pro ni musí být BitLocker [zcela vypnutý](04-dual-boot-install.md#bitlocker).)

Nejprve si uložte svůj 48místný obnovovací klíč někam jinam než do tohoto počítače. Pak před změnou jakéhokoli nastavení UEFI otevřete ve Windows terminál jako správce a spusťte:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Až budete připraveni BitLocker znovu zapnout, spusťte Windows z vlastní zaváděcí nabídky počítače a spusťte toto v terminálu správce.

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

4. Pokud jste pozastavili BitLocker, nabootujte do Windows a [znovu ho zapněte](#windows-and-bitlocker).

### Řešení potíží

| Problém | Oprava |
|---|---|
| Kontrola zmiňuje moduly DKMS | Moduly DKMS jsou ovladače, které si váš počítač sestavil sám, a Secure Boot je nemůže načíst. Odstraňte balíček `-dkms`, který jmenuje, a jeho zbylou složku ve `/var/lib/dkms`, nebo ho nahraďte podepsanou verzí Omarchy, například `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Pro ovladače Xbox spusťte `omarchy install gaming xbox-controllers`. Podepsané ovladače vyžadují, aby `linux-omarchy` bylo vaše jediné jádro a nebylo zadržováno před aktualizacemi. |
| Chybí TPM 2.0 | Zapněte **TPM 2.0** (Intel PTT nebo AMD fTPM) v nastavení UEFI. Pokud je tam nastavení banky PCR, zvolte **SHA-256**. |
| IOMMU je nedostupné | Zapněte **Intel VT-d** nebo **AMD-Vi** v nastavení UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spusťte `sudo omarchy boot rebuild` a restartujte. |
| Chyba klíče `immutable` během registrace | Váš firmware možná vymazal jen jeden klíč. Pokud nastavujete s novými klíči, použijte možnost, která vymaže **všechny** klíče Secure Boot. |
| Nastavení vás stále žádá o vymazání klíčů, nebo UEFI nabízí pouze **Audit Mode** | U postiženého firmwaru Dell vymažte všechny klíče Secure Boot a v UEFI vyberte **Audit Mode**. U firmwaru XPS 13 DX13260 InsydeH2O (záložka _Security_) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, pak pod _Expert Key Management_ nastavte **Custom Mode** na **Enabled** a **Delete all Keys** na **YES** a při restartu přijměte zobrazený potvrzovací kód. Vynucování Secure Boot zůstává vypnuté, dokud je firmware v Audit Mode. Nabootujte Omarchy a otevřete _Setup > Security > Secure Boot_. Pokud se nabídne, zvolte **Re-enroll Secure Boot keys**, pak potvrďte **Enable Secure Boot now?** a postupujte podle pokynů průvodce k restartu. |
| `SecureBoot=0` po restartu | Zapněte **Secure Boot** v nastavení UEFI. Na deskách ASUS nastavte také **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Jiný nástroj, například `sbctl sign`, znovu podepsal zaváděcí soubory Omarchy. Spusťte `sudo omarchy boot secure status` a použijte `sudo sbctl remove-file <path>` pro každou cestu uvedenou na řádku `sbctl tracking`. Pokud chyba jmenuje jádro, přeinstalujte ho pomocí `sudo pacman -S linux-omarchy`. Pokud jmenuje zavaděč, spusťte `sudo pacman -S systemd-boot-omarchy-signed`. Pak spusťte `sudo omarchy boot rebuild`. Na soubory Omarchy nepoužívejte `sbctl sign`. |
| Obnovení do továrního nastavení nebo obnovení snímku se odmítne spustit | Nejprve [vypněte Secure Boot](#turn-off-secure-boot). |
