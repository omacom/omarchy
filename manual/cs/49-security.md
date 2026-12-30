# Zabezpečení

Omarchy bere zabezpečení nesmírně vážně. Má to být operační systém, který můžete používat k *skutečné práci* ve *skutečném světě*, kde ztráta notebooku nemůže vést k bezpečnostní havárii. Hned po instalaci, aniž byste museli cokoli nastavovat:

- **Aktuální ISO Omarchy šifruje váš systém a soubory.** Používá LUKS, standardní linuxové šifrování disku. Heslo k disku chrání vaše soubory, pokud počítač ztratíte nebo vám ho ukradnou. Starší instalace mohly být nastaveny bez šifrování.
- **Firewall je zapnutý.** Veškerý příchozí provoz je blokován kromě toho mála, které domácí síť potřebuje. Viz [firewall](#the-firewall).
- **Bezpečnostní opravy přicházejí rychle.** Arch, distribuce, na které je Omarchy postavené, je průběžně aktualizovaná distribuce, takže oprava jakékoli zranitelnosti je k dispozici, jakmile je zabalená. Spusťte `omarchy update` a máte ji.
- **Váš software pochází z krátkého seznamu zdrojů.** Viz [odkud pochází váš software](#where-your-software-comes-from).

Zbytek této kapitoly je o tom, co můžete změnit: svá hesla, kdy si o ně počítač říká, jak počítač předat dál a Secure Boot. K přihlašování otiskem prstu a FIDO2 viz [hardwarové ověřování](38-hardware-authentication.md).

## Změna hesel

Šifrovaná instalace má dvě hesla: jedno odemyká jednotku při spuštění, druhé slouží k přihlášení a `sudo`. Nastavení je vytvoří stejná a _Update > Password_ v nabídce Omarchy (`Super + Space`) mění obě společně, takže stejná zůstanou. Zeptá se na aktuální heslo k jednotce, pak na nové, změní heslo jednotky a poté nastaví vaše přihlašovací heslo tak, aby odpovídalo.

- Na počítači bez šifrování jednotky změní jen vaše přihlašovací heslo.
- Pokud se změna přeruší, spusťte _Update > Password_ znovu. Zeptá se na heslo, které nyní jednotku odemyká, změnu dokončí a nastaví podle něj vaše přihlašovací heslo.
- Chcete-li změnit heslo jiné šifrované jednotky, spusťte v terminálu `omarchy drive password`.

## Sudo bez hesla

Někdy chcete, aby `sudo` přestalo žádat o heslo, nejčastěji když za vás agent AI dělá dlouhý úsek systémové práce. _Setup > Security > Passwordless Sudo_ to zapne a zůstane to zapnuté, i po restartech, dokud to nevypnete. Po celou dobu sedí vedle ostatních indikátorů v horní liště varovná ikona, ve většině motivů červená. Kliknutím na ni, nebo opětovným spuštěním příkazu, sudo bez hesla vypnete. Z terminálu je to `omarchy security passwordless sudo`.

Pokud příkaz ohlásí chybu autorizace nebo úklidu, vyřešte ji, než to zkusíte znovu: chyba neznamená, že je sudo bez hesla vypnuté.

Buďte v tomhle střízliví: dokud je to zapnuté, cokoli běžící pod vaším uživatelem může bez dotazování dělat cokoli jako root. To je celý smysl a zároveň celé riziko.

## Zámek disku

Na počítači s bezpečnostním čipem TPM 2.0 sváže _Setup > Security > Disk Lock_ váš šifrovaný disk s tímto počítačem. Při spuštění stále zadáváte stejné heslo k disku, ale funguje pouze společně s čipem, takže někdo, kdo disk vyjme nebo zkopíruje, ho samotným heslem neotevře. Nová instalace to obvykle zapne sama, když to počítač podporuje, ale na šifrovaném disku, který jste si připravili sami, to nechá vypnuté.

Zapnutím získáte klíč pro obnovení, pokud ho disk už nemá. Uložte si ho do správce hesel: otevře disk, pokud čip někdy resetujete nebo vyměníte. Opětovnou volbou Disk Lock to vypnete, což byste měli udělat před přesunutím disku do jiného počítače nebo výměnou základní desky. V terminálu dělá totéž `omarchy security tpm`.

## Přihlášení bez hesla

Některé počítače se musí spustit, aniž by u nich někdo zadával heslo k disku: vzdálený počítač, domácí server nebo počítač, který jste předali agentovi. _Setup > Security > Passwordless Login_ vloží do spouštěcího obrazu klíč, který disk odemkne, takže se počítač spustí rovnou na vaši plochu. Při probuzení ze spánku se vás přestane ptát i na heslo. Zůstane to zapnuté, s varovnou ikonou v horní liště, dokud na ikonu nekliknete nebo to znovu nespustíte a nevypnete, čímž se klíč z disku odstraní.

Dokud je to zapnuté, šifrování už počítač před někým, kdo si ho vezme, nechrání: klíč cestuje s ním. Zapínejte to jen na tak dlouho, jak potřebujete. (K bezobslužným instalacím takových počítačů viz [bezobslužné instalace](06-unattended-installs.md).)

## Klíče SSH

Každý počítač s TPM, bezpečnostním čipem zabudovaným do většiny notebooků od roku 2016, může mít svůj vlastní klíč SSH, svázaný s tímto čipem. Mezi vašimi počítači se nikdy nekopíruje nic tajného a ztráta notebooku znamená odstranění jednoho klíče. Spuštěním `omarchy security ssh key` zobrazíte veřejný klíč tohoto počítače. Při prvním spuštění jeden vytvoří.

Klíč funguje bez přístupové fráze i bez výzvy a jeho soubor je na jakémkoli jiném počítači k ničemu, takže ho nelze zkopírovat a použít jinde. Program běžící pod vámi na tomto počítači ho za svého běhu stále může použít. Klíče TPM jsou ECDSA, nikoli Ed25519, což GitHub i OpenSSH přijímají.

Počítač bez TPM, například Mac s Apple Silicon, žádný klíč od Omarchy nedostane. Přineste si vlastní, s přístupovou frází.

Chcete-li klíč používat mezi svými počítači, přihlaste se pomocí `gh auth login`, aby se v nabídce SSH zobrazily Publish a Revoke.

1. Na každém počítači vyberte _Setup > Security > SSH > Publish Key to GitHub_, nebo spusťte `omarchy security ssh publish`. Vytvoří klíč, pokud ještě žádný není, zkopíruje ho a otevře stránku GitHubu pro jeho přidání. Pojmenujte ho podle názvu počítače, abyste je od sebe rozeznali. To vám také umožní `git push` přes SSH.
2. Na počítači, ke kterému se chcete přihlašovat, vyberte _Setup > Security > SSH > Allow Logins_ a zvolte stažení svých klíčů z GitHubu.
3. Když počítač přidáváte nebo vyřazujete, vyberte na počítačích, ke kterým se přihlašujete, _Setup > Security > SSH > Sync Keys from GitHub_ (nebo spusťte `omarchy security ssh sync`). Přidá klíče od té doby zveřejněné a odstraní ty, které jste z GitHubu smazali. Klíče, které jste přidali ručně, nechá být. Každý účet je přišpendlený ke svému ID účtu na GitHubu, takže pokud vaše uživatelské jméno někdy převezme někdo jiný, synchronizace odmítne, místo aby pustila dovnitř jeho klíče. Po přejmenování vlastního účtu synchronizujte nové jméno.

Chcete-li počítač vyřadit nebo odříznout ztracený, vyberte _Setup > Security > SSH > Revoke Key on GitHub_ (nebo spusťte `omarchy security ssh revoke`). Otevře stránku GitHubu s vašimi klíči a zobrazí otisk tohoto počítače, abyste mohli smazat ten správný, a pak synchronizujte jako v kroku 3. Pokud smažete poslední klíč na svém účtu GitHub, synchronizace odmítne, místo aby vás uzamkla venku, takže jeho řádek `github:` odstraňte z `~/.ssh/authorized_keys` ručně.

Pokud už každý klíč na synchronizovaném účtu má místní omezení SSH, synchronizace zaznamená jeho ID účtu na GitHubu do komentáře `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstraněním tohoto komentáře synchronizaci zastavíte a svá omezená klíče si ponecháte.

GitHub odstraňuje klíče, které se u něj rok nepoužily. Počítač, který se přihlašuje jen k vašim ostatním počítačům, takto odpadne a příští synchronizace mu přístup odstraní.

## Agent SSH

Na počítači s TPM běží v Omarchy agent SSH hned po instalaci: agent TPM, který drží klíč tohoto počítače. Ostatní klíče, které přidáte pomocí `ssh-add`, jdou dál do vlastního agenta OpenSSH za ním, takže jeden agent obslouží oba a přístupovou frázi klíče zadáte jednou za přihlášení.

Pokud jste si dříve nastavili staršího agenta gcr, Omarchy ho nechalo být. Vyberte _Setup > Security > SSH > Switch to TPM_ pro přechod, pak se odhlašte a znovu přihlašte. Vytvoří klíč tohoto počítače, a pokud `~/.ssh/config` posílá ssh do gcr, nasměruje tento řádek na agenta TPM a ponechá starý soubor jako `~/.ssh/config.bak`. Po každém přihlášení spusťte `ssh-add path/to/private-key`, abyste odemkli klíč, který gcr odemykal z vaší klíčenky.

Pokud pro SSH používáte 1Password, jeho řádek `IdentityAgent` v `~/.ssh/config` posílá ssh mimo klíč tohoto počítače a `omarchy security ssh key` to říká. Odstraňte tento řádek, abyste používali klíč TPM, nebo si ponechte obojí: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` ukazuje, jak agentovi TPM umožnit dosáhnout i na klíče 1Password.

## Firewall

Firewall je ve výchozím nastavení zapnutý a blokuje veškerý příchozí provoz, jen s několika výjimkami:

| Povoleno dovnitř | Proč |
| --- | --- |
| Port 53317 | Sdílení souborů [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tiskárnám a dalším zařízením ve vaší síti se navzájem najít. Oznamuje tam také název vašeho počítače. |
| Ping, DHCP a vyhledávání UPnP | Standardní povolené položky UFW, včetně získání adresy od vašeho routeru |
| Dotazy DNS z kontejnerů Docker | Přijímány pouze na adrese mostu Docker (172.17.0.1), vlastním resolveru počítače, z rozsahů soukromých adres, které Docker přiděluje svým kontejnerům |

Další dvě věci jsou uzamčeny, ačkoli byste možná čekali, že budou otevřené:

- **SSH je vypnuté**, dokud ho nezapnete přes _Setup > Security > SSH > Allow Logins_, což autorizuje váš klíč SSH, vypne přihlašování heslem a teprve poté otevře port 22 (s omezením rychlosti proti útokům hrubou silou). _Stop Logins_ ve stejné nabídce ho znovu vypne.
- **Docker nemůže omylem otevřít porty do světa.** Omarchy používá nastavení [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontejnery nebyly vystaveny.

## Odkud pochází váš software

Ve výchozím nastavení Omarchy spoléhá pouze na balíčky z vlastních repozitářů Arch core/extra/multilib (na počítačích ARM z repozitářů Arch Linux ARM) a z vlastního repozitáře balíčků Omarchy. Software můžete instalovat z AUR, ale základní instalace to nedělá. Z AUR stahuje jen několik volitelných instalací, jako prohlížeče třetích stran.

Distribuční infrastruktura Omarchy (ISO, balíčky Omarchy, zrcadlo Arch) je hostována na CDN Cloudflare, za její ochranou proti DDoS, která ji udržuje dostupnou. Vše je podepsané, viz [podpisové klíče](#signing-keys).

## Předání počítače, který jste už používali

Pokud svůj počítač předáváte někomu jinému, nemusíte ho přeinstalovávat. Spusťte _Remove > Factory Reset_ v nabídce Omarchy, pro potvrzení napište `reset`, na požádání zadejte heslo k šifrování jednotky a restartujte.

Tím se smaže každý uživatelský účet a vše v `/home`, zahodí se všechny balíčky a systémové změny, které jste od instalace provedli, a vymaže se identita počítače: síťová připojení, klíče hostitelů a všechno. Nahoru naběhne průvodce nastavením z prvního spuštění, připravený, aby jeho nový vlastník zadal vlastní jméno a heslo, které zároveň odemkne jednotku, pokud je šifrovaná.

Předem je třeba vědět tři věci:

- Funguje to obnovením základního [snímku](48-system-snapshots.md), který instalátor pořídí, takže je to dostupné pouze na počítačích nainstalovaných z ISO Omarchy.
- Obnovení do továrního nastavení není bezpečné vymazání. Na nešifrované jednotce vaše soubory smaže a na šifrované změní heslo, aniž by přešifrovalo to, co tam bylo. Pokud byla data citlivá, použijte před přeinstalováním a předáním počítače postup bezpečného vymazání od výrobce jednotky.
- Pokud jste zapnuli Secure Boot, před resetem ho [vypněte](#turn-off-secure-boot). Počítač, který byl pro Secure Boot přesunut na systemd-boot, se vrátí k původnímu zavaděči, takže jeho další vlastník si Secure Boot nastaví od začátku.

## Podpisové klíče

Každé ISO a balíček Omarchy je podepsané, abyste si mohli ověřit, že to, co jste si stáhli, je to, co Omarchy zveřejnilo. Veřejný klíč pro všechny podpisy ISO a balíčky v repozitáři Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ověřit na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Obsahuje ho také balíček `omarchy/omarchy-keyring`, a právě tak se případná budoucí změna klíče dostane do vašeho počítače.

Podpis pro jakoukoli verzi ISO najdete přidáním `.sig` k její URL, například `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` nebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínské edice místo toho začínají `omarchy-cn`, například `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot nechá váš počítač před spuštěním zkontrolovat, zda jsou zavaděč (malý program, který spouští Omarchy) a jádro podepsané, takže se při spuštění nemůže načíst nic pozměněného. Pro běžné používání ho nepotřebujete, ale některé hry ano, například [Fortnite](23-gaming.md#fortnite).

Funguje na většině PC s Intel a AMD a na počítačích UEFI ARM64 s TPM 2.0, ARM SMMU a podepsaným jádrem ARM64 (`linux-omarchy-efi-signed`, například podporované notebooky Snapdragon). Není dostupný na Macích, Raspberry Pi, Steam Decku ani na počítačích ARM bez TPM 2.0 nebo bez správy klíčů UEFI Secure Boot.

Nejjednodušší způsob nastavení je _Setup > Security > Secure Boot_ v nabídce Omarchy (`Super + Space`), které vás nastavením provede a po každém restartu se znovu otevře. Pokud tam tato položka nabídky není, Secure Boot na této instalaci není dostupný. Níže uvedené kroky dělají totéž ručně. Na deskách MSI také zkontrolujte předvolbu firmwaru v kroku 4 v [Zapnutí Secure Boot](#turn-on-secure-boot).

Několik kroků probíhá v nastavení UEFI, na obrazovce nastavení firmwaru, které se dříve říkalo BIOS. `systemctl reboot --firmware-setup` restartuje rovnou do něj.

### Než začnete

Vězte, čeho se vzdáte:

- Hibernace nefunguje, dokud je Secure Boot zapnutý.
- Některé starší snímky nelze obnovit.

Pak zkontrolujte každou z těchto věcí:

- **Windows s BitLocker?** Než cokoli změníte v nastavení UEFI, [pozastavte BitLocker](#windows-and-bitlocker).
- **Aktuální?** Spusťte `omarchy update` a restartujte, pokud vás o to požádá.
- **TPM 2.0 a IOMMU zapnuté?** V nastavení UEFI zapněte **TPM 2.0**, bezpečnostní čip ve vašem počítači (často nazývaný Intel PTT nebo AMD fTPM), a **IOMMU**, které ohraničuje, kam mohou zařízení sáhnout v paměti (Intel VT-d nebo AMD-Vi).
- **Můžete vymazat klíče Secure Boot?** Vaše nastavení UEFI to musí umožňovat. Některé notebooky, například mnoho Razer Blade, to neumožňují a Secure Boot zatím používat nemohou.
- **Stále na Limine s diskem MBR?** Než může Omarchy pro Secure Boot přepnout na systemd-boot, musí disk obsahující váš systémový oddíl EFI používat GPT. Přepnutí se zastaví před provedením změn, pokud najde MBR (`dos`).
- **Který zavaděč?** Spusťte `omarchy boot backend`. Pokud říká `limine`, musíte místo níže uvedených kroků použít nabídku, protože nejprve přesune váš počítač na systemd-boot, zavaděč, který Secure Boot potřebuje. To zabere dva restarty a nelze to vrátit zpět. Přesun smaže vaše starší snímky a Windows může vypadnout ze spouštěcí nabídky, takže se před začátkem ujistěte, že vlastní spouštěcí nabídka vašeho počítače dokáže Windows spustit.

### Zapnutí Secure Boot

1. Zkontrolujte, zda je váš počítač připraven.

   ```bash
   sudo omarchy boot secure --check
   ```

   Pokud nevypíše nic, jste připraveni. Pokud ohlásí problém, opravte ho (viz [Řešení potíží](#troubleshooting)) a spusťte kontrolu znovu.

2. Pokud jste již Omarchy Secure Boot nastavili a ponechali si jeho klíče, nebo své klíče spravujete pomocí `sbctl`, přeskočte ke kroku 3. Pokud spoléháte na jiné vlastní klíče Secure Boot, zde se zastavte a poraďte se s tím, kdo tyto klíče spravuje. Jejich změna může zabránit spuštění jiného operačního systému. Jinak restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a podle níže uvedených kroků pro váš firmware přejděte do režimu Setup Mode. Uložte konečné změny a spusťte Omarchy.

3. Zpět v Omarchy zapojte klíče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 restartujte rovnou do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a před spuštěním Omarchy nastavte **Secure Boot** na **Enabled**. Při prvním spuštění bezprostředně po **Clear All Secure Boot Keys** může firmware HP nově zapojené klíče jednou vymazat (i při přímém vstupu do UEFI); pokud UEFI stále zobrazuje **Platform Key: Not Enrolled**, ukončete bez uložení, zapojte klíče ještě jednou a poté v UEFI zapněte **Secure Boot**. U ostatních modelů restartujte normálně.

4. Většina počítačů si po tomhle Secure Boot zapne sama. Pokud váš ne, zapněte ho v nastavení UEFI. Na deskách ASUS také nastavte **OS Type** na **Windows UEFI Mode**.

   Na deskách MSI, pokud má vaše nastavení UEFI možnost **Secure Boot Preset**, ujistěte se, že je nastavená na **Maximum Security**, i když se Secure Boot zapnul automaticky. Udělejte to před obnovením BitLocker, pokud jste ho pozastavili. Předvolba **Hardware/OS Compatibility** může povolit spouštěcí komponenty, které neprojdou kontrolou podpisu.

5. Zkontrolujte, že to funguje. Každý řádek by měl říkat `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Pokud jste pozastavili BitLocker, spusťte Windows a [znovu ho zapněte](#windows-and-bitlocker).

### Vymazání klíčů Secure Boot

Pomocí kroků pro váš firmware přejděte do režimu Setup Mode. U jiných značek zvolte možnost, která vymaže **všechny** klíče Secure Boot. **Restore Factory Keys** volte pouze tehdy, když to tyto kroky vyžadují. Vyhněte se **Reset All Keys** a **Reset BIOS Defaults**. Názvy nabídek se mezi modely liší, takže si projděte příručku ke svému počítači, pokud možnost nemůžete najít.

| Značka | Kde to najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: zapněte **Custom Mode**, pak **Delete All Keys**. Nechte Custom Mode zapnutý. U modelů s nabídkou _Security_ InsydeH2O (například XPS 13 DX13260) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, poté pod _Expert Key Management_ zapněte **Custom Mode** a nastavte **Delete all Keys** na **YES**; přijměte jakýkoli potvrzovací kód zobrazený při restartu. Viz [Řešení potíží](#troubleshooting). Pokud poté na stolním počítači s grafickou kartou zůstane obrazovka při spuštění černá, zapojte monitor místo toho do základní desky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. U některých modelů **Reset to Setup Mode** nevymaže všechny. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, pak _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypněte **Provision Factory Default Keys**, pak _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, pak _Key Management > Reset to Setup Mode_. Odpovězte ne, pokud nabízí **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, pak _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nebo _Boot Options_ u OmniBook): **Clear All Secure Boot Keys**, pak při restartu potvrďte. |
| **Framework** | _Security > Secure Boot > PK Options_: smažte pouze **Platform Key (PK)**. Při mazání PK nechte **Enforce Secure Boot** tak, jak je. Vyhněte se **Erase all Secure Boot Settings**, které může na postiženém firmwaru skrýt stav Secure Boot před Linuxem. Pokud jste klíče již vymazali, vypněte **Enforce Secure Boot**, zvolte **Restore Secure Boot to Factory Settings**, pak uložte a jednou spusťte Omarchy. Vraťte se do firmwaru, smažte PK a nechte **Enforce Secure Boot** vypnutý, dokud Omarchy nezapojí své klíče. Po zapojení a restartu, pokud Secure Boot zůstane vypnutý, v UEFI znovu zapněte **Enforce Secure Boot**. |

### Windows a BitLocker

BitLocker je šifrování disku od Windows a může vyžadovat svůj klíč pro obnovení, když se změní nastavení spuštění. Takže pokud také používáte Windows s BitLocker, pozastavte ho, zatímco nastavujete Secure Boot. (Pozastavení zde stačí. Instalace Omarchy vedle Windows je jiná: pro ni musí být BitLocker [zcela vypnutý](04-dual-boot-install.md#bitlocker).)

Nejprve si uložte svůj 48místný klíč pro obnovení někam jinam než do tohoto počítače. Poté, než změníte jakékoli nastavení UEFI, otevřete ve Windows terminál jako správce a spusťte:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Až budete připraveni BitLocker znovu zapnout, spusťte Windows z vlastní spouštěcí nabídky vašeho počítače a spusťte tohle v terminálu správce.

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

4. Pokud jste pozastavili BitLocker, spusťte Windows a [znovu ho zapněte](#windows-and-bitlocker).

### Řešení potíží

| Problém | Oprava |
|---|---|
| Kontrola zmiňuje moduly DKMS | Moduly DKMS jsou ovladače, které si váš počítač sestavil sám, a Secure Boot je nemůže načíst. Odstraňte balíček `-dkms`, který jmenuje, a jeho zbylou složku v `/var/lib/dkms`, nebo ho nahraďte podepsanou verzí od Omarchy, například `linux-omarchy-nvidia-open` místo `nvidia-open-dkms`. Pro ovladače Xbox spusťte `omarchy install gaming xbox-controllers`. Podepsané ovladače potřebují, aby `linux-omarchy` bylo vaše jediné jádro a nebylo zdržováno od aktualizací. |
| Chybí TPM 2.0 | V nastavení UEFI zapněte **TPM 2.0** (Intel PTT nebo AMD fTPM). Pokud je k dispozici nastavení banky PCR, zvolte **SHA-256**. |
| IOMMU není k dispozici | V nastavení UEFI zapněte **Intel VT-d** nebo **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Spusťte `sudo omarchy boot rebuild` a restartujte. |
| Chyba `immutable` u klíče během zapojení | Zapojení může blokovat existující klíč firmwaru. Pokud nastavujete s novými klíči, přejděte podle [pokynů pro váš firmware](#clearing-secure-boot-keys) do režimu Setup Mode. |
| Nastavení vás stále žádá o vymazání klíčů, nebo UEFI nabízí pouze **Audit Mode** | Na postiženém firmwaru Dell vymažte všechny klíče Secure Boot a v UEFI vyberte **Audit Mode**. Ve firmwaru InsydeH2O u XPS 13 DX13260 (karta _Security_) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, poté pod _Expert Key Management_ nastavte **Custom Mode** na **Enabled** a **Delete all Keys** na **YES** a přijměte potvrzovací kód zobrazený při restartu. Vynucování Secure Boot zůstává vypnuté, dokud je firmware v režimu Audit Mode. Spusťte Omarchy a otevřete _Setup > Security > Secure Boot_. Zvolte **Re-enroll Secure Boot keys**, pokud se nabízí, poté potvrďte **Enable Secure Boot now?** a postupujte podle pokynů průvodce k restartu. |
| `SecureBoot=0` po restartu | V nastavení UEFI zapněte **Secure Boot**. Na deskách ASUS také nastavte **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Jiný nástroj, například `sbctl sign`, znovu podepsal spouštěcí soubory Omarchy. Spusťte `sudo omarchy boot secure status` a pro každou cestu uvedenou na řádku `sbctl tracking` použijte `sudo sbctl remove-file <path>`. Pokud chyba jmenuje jádro, přeinstalujte ho pomocí `sudo pacman -S linux-omarchy`. Pokud jmenuje zavaděč, spusťte `sudo pacman -S systemd-boot-omarchy-signed`. Poté spusťte `sudo omarchy boot rebuild`. Nepoužívejte `sbctl sign` na soubory Omarchy. |
| Obnovení do továrního nastavení nebo obnova snímku odmítá běžet | Nejprve [vypněte Secure Boot](#turn-off-secure-boot). |
