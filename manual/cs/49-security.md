# Zabezpečení

Omarchy bere zabezpečení nesmírně vážně. Má to být operační systém, který můžete používat k _skutečné práci_ ve _skutečném světě_, kde ztráta notebooku nemůže vést k bezpečnostní nouzi. Hned po instalaci, aniž byste museli cokoli nastavovat:

- **Aktuální ISO Omarchy šifruje váš systém a soubory.** Používá LUKS, standardní linuxové šifrování disku. Vaše heslo k disku chrání vaše soubory, pokud počítač ztratíte nebo vám ho ukradnou. Starší instalace mohly být nastaveny bez šifrování.
- **Firewall je zapnutý.** Veškerý příchozí provoz je blokován kromě toho mála, které domácí síť potřebuje. Viz [firewall](#the-firewall).
- **Opravy zabezpečení přicházejí rychle.** Arch, distribuce, na které je Omarchy postavené, je průběžně aktualizovaná distribuce, takže oprava jakékoli zranitelnosti je k dispozici, jakmile je zabalena. Spusťte `omarchy update` a máte ji.
- **Váš software pochází z krátkého seznamu zdrojů.** Viz [odkud pochází váš software](#where-your-software-comes-from).

Zbytek této kapitoly je o tom, co můžete změnit: vaše hesla, kdy si o ně počítač říká, jak počítač předat dál a Secure Boot. Přihlašování otiskem prstu a FIDO2 viz [hardwarové ověřování](38-hardware-authentication.md).

## Změna hesel

Šifrovaná instalace má dvě hesla: jedno odemyká disk při spuštění, druhé slouží k přihlášení a `sudo`. Nastavení je nastaví stejná a _Aktualizace > Heslo_ v nabídce Omarchy (`Super + Space`) mění obě společně, takže stejná zůstanou. Zeptá se na aktuální heslo k disku, pak na nové, změní heslo disku a poté k němu přizpůsobí vaše přihlašovací heslo.

- Na počítači bez šifrování disku změní jen vaše přihlašovací heslo.
- Pokud změnu přerušíte, spusťte _Aktualizace > Heslo_ znovu. Zeptá se na heslo, které disk nyní odemyká, změnu dokončí a nastaví k němu vaše přihlašovací heslo.
- Chcete-li změnit heslo jiného šifrovaného disku, spusťte v terminálu `omarchy drive password`.

## Sudo bez hesla

Někdy chcete, aby `sudo` přestalo žádat o heslo, nejčastěji když za vás AI agent dělá dlouhý kus práce se systémem. _Nastavení > Zabezpečení > Sudo bez hesla_ to zapne a zůstane to zapnuté, i po restartech, dokud to nevypnete. Po celou dobu sedí vedle ostatních indikátorů v horní liště červená varovná ikona. Kliknutím na ni, nebo opětovným spuštěním příkazu, sudo bez hesla vypnete. Z terminálu je to `omarchy security passwordless sudo`.

Pokud příkaz nahlásí chybu autorizace nebo čištění, vyřešte ji, než to zkusíte znovu: chyba neznamená, že je sudo bez hesla vypnuté.

Buďte v tomhle střízliví: dokud je to zapnuté, cokoli běžící pod vaším uživatelem může bez dotazu dělat cokoli jako root. To je celý smysl a zároveň celé riziko.

## Přihlášení bez hesla

Některé počítače se musí spustit, aniž by u nich někdo zadával heslo k disku: vzdálený počítač, domácí server nebo počítač, který jste předali agentovi. _Nastavení > Zabezpečení > Přihlášení bez hesla_ vloží klíč, který disk odemyká, do zaváděcího obrazu, takže se počítač spustí rovnou na vaši plochu. Při probuzení ze spánku po vás přestane chtít heslo také. Zůstane zapnuté, s červenou varovnou ikonou v horní liště, dokud na tu ikonu nekliknete nebo to znovu nespustíte, abyste to vypnuli, což klíč z disku odstraní.

Dokud je to zapnuté, šifrování už počítač nechrání před někým, kdo si ho vezme: klíč cestuje s ním. Zapínejte to jen na tak dlouho, jak to potřebujete. (Bezdotykové instalace takových počítačů viz [instalace bez obsluhy](06-unattended-installs.md).)

## Klíče SSH

Každý počítač s TPM, bezpečnostním čipem vestavěným do většiny notebooků od roku 2016, může mít svůj vlastní klíč SSH, vázaný na ten čip. Mezi vašimi počítači se nikdy nekopíruje nic tajného a ztráta notebooku znamená odebrání jednoho klíče. Spuštěním `omarchy security ssh key` zobrazíte veřejný klíč tohoto počítače. Poprvé jeden vytvoří.

Klíč funguje bez přístupové fráze i bez výzvy a jeho soubor je na jakémkoli jiném počítači k ničemu, takže ho nelze zkopírovat a použít jinde. Program běžící pod vámi na tomto počítači ho za svého běhu stále může používat. Klíče TPM jsou ECDSA, nikoli Ed25519, což GitHub i OpenSSH přijímají.

Počítač bez TPM, například Mac s Apple Silicon, od Omarchy žádný klíč nedostane. Přineste si vlastní, s přístupovou frází.

Chcete-li klíč používat mezi svými počítači, přihlaste se pomocí `gh auth login`, aby se v nabídce SSH zobrazily možnosti Zveřejnit a Zrušit.

1. Na každém počítači vyberte _Nastavení > Zabezpečení > SSH > Zveřejnit klíč SSH na GitHubu_, nebo spusťte `omarchy security ssh publish`. Vytvoří klíč, pokud ještě žádný není, zkopíruje ho a otevře stránku GitHubu pro jeho přidání. Pojmenujte ho názvem počítače, abyste je od sebe rozeznali. To vám také umožní `git push` přes SSH.
2. Na počítači, ke kterému se chcete přihlašovat, vyberte _Nastavení > Zabezpečení > SSH > Povolit přihlašování přes SSH_ a zvolte, že si klíče stáhnete z GitHubu.
3. Když počítač přidáte nebo vyřadíte, vyberte na těch, ke kterým se přihlašujete, _Nastavení > Zabezpečení > SSH > Synchronizovat klíče SSH z GitHubu_ (nebo spusťte `omarchy security ssh sync`). Přidá klíče zveřejněné od té doby a odebere ty, které jste z GitHubu smazali. Klíče, které jste přidali ručně, nechá být. Každý účet je přišpendlený ke svému ID účtu na GitHubu, takže pokud vaše uživatelské jméno někdy převezme někdo jiný, synchronizace to odmítne, místo aby pustila dovnitř jeho klíče. Po přejmenování vlastního účtu synchronizujte nové jméno.

Chcete-li počítač vyřadit nebo odříznout ten, který jste ztratili, vyberte _Nastavení > Zabezpečení > SSH > Zrušit klíč SSH na GitHubu_ (nebo spusťte `omarchy security ssh revoke`). Otevře stránku GitHubu s vašimi klíči a ukáže otisk tohoto počítače, abyste mohli smazat ten správný, a pak synchronizujte jako v kroku 3. Pokud smažete poslední klíč na svém účtu GitHub, synchronizace to odmítne, místo aby vás zamkla venku, takže odeberte jeho řádek `github:` z `~/.ssh/authorized_keys` ručně.

Pokud už všechny klíče na synchronizovaném účtu mají místní omezení SSH, synchronizace zaznamená jeho ID účtu na GitHubu do komentáře `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odebráním tohoto komentáře synchronizaci zastavíte a své omezené klíče si ponecháte.

GitHub odstraňuje klíče, které u něj nebyly použity rok. Počítač, který se přihlašuje jen k vašim ostatním počítačům, takto odpadne a příští synchronizace mu odebere přístup.

## Agent SSH

Na počítači s TPM běží v Omarchy hned po instalaci agent SSH: agent TPM, který drží klíč tohoto počítače. Ostatní klíče, které přidáte pomocí `ssh-add`, jdou dál do vlastního agenta OpenSSH za ním, takže jeden agent obslouží oba a přístupovou frázi klíče zadáte jednou za přihlášení.

Pokud jste si dříve nastavili staršího agenta gcr, Omarchy ho nechalo být. Vyberte _Nastavení > Zabezpečení > SSH > Přepnout SSH na TPM_, abyste přešli, a pak se odhlaste a znovu přihlaste. Vytvoří klíč tohoto počítače, a pokud `~/.ssh/config` posílá ssh do gcr, nasměruje ten řádek na agenta TPM a starý soubor ponechá jako `~/.ssh/config.bak`. Po každém přihlášení spusťte `ssh-add path/to/private-key`, abyste odemkli klíč, který gcr dříve odemykal z vaší klíčenky.

Pokud pro SSH používáte 1Password, jeho řádek `IdentityAgent` v `~/.ssh/config` posílá ssh mimo klíč tohoto počítače a `omarchy security ssh key` to říká. Odeberte ten řádek, chcete-li používat klíč TPM, nebo si nechte oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` ukazuje, jak agentovi TPM umožnit dosáhnout i na klíče 1Password.

## Firewall

Firewall je ve výchozím nastavení zapnutý a blokuje veškerý příchozí provoz, s několika výjimkami:

| Povoleno dovnitř | Proč |
| --- | --- |
| Port 53317 | Sdílení souborů [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tiskárnám a dalším zařízením ve vaší síti najít se navzájem. Oznamuje tam také název vašeho počítače. |
| Ping, DHCP a vyhledávání UPnP | Standardní povolení UFW, včetně získání adresy od vašeho routeru |
| Dotazy DNS z kontejnerů Dockeru | Přijímány pouze na adrese mostu Dockeru (172.17.0.1), vlastním resolveru počítače, z rozsahů soukromých adres, které Docker dává svým kontejnerům |

Dvě další věci jsou uzamčeny, u kterých byste možná čekali, že budou otevřené:

- **SSH je vypnuté**, dokud ho nezapnete přes _Nastavení > Zabezpečení > SSH > Povolit přihlašování přes SSH_, což autorizuje váš klíč SSH, vypne přihlašování heslem a teprve poté otevře port 22 (s omezením rychlosti proti útoku hrubou silou). _Zastavit přihlašování přes SSH_ ve stejné nabídce ho zase vypne.
- **Docker nemůže omylem otevřít porty do světa.** Omarchy používá nastavení [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontejnery nebyly vystaveny.

## Odkud pochází váš software

Ve výchozím nastavení Omarchy spoléhá pouze na balíčky z vlastních repozitářů Archu core/extra/multilib (na počítačích ARM z repozitářů Arch Linux ARM) a na vlastní repozitář balíčků Omarchy. Software si můžete nainstalovat z AUR, ale základní instalace to nedělá. Jen několik volitelných instalací, jako prohlížeče třetích stran, čerpá z AUR.

Distribuční infrastruktura Omarchy (ISO, balíčky Omarchy, zrcadlo Archu) je hostována na CDN Cloudflare, za její ochranou proti DDoS, která ji udržuje dostupnou. Vše je podepsané, viz [podpisové klíče](#signing-keys).

## Předání počítače, který jste už používali

Pokud svůj počítač předáváte někomu jinému, nemusíte ho přeinstalovávat. Spusťte _Odebrat > Obnovení do továrního nastavení_ v nabídce Omarchy, pro potvrzení napište `reset`, na vyzvání zadejte heslo pro šifrování disku a restartujte.

To smaže každý uživatelský účet a vše v `/home`, zahodí všechny balíčky a změny systému, které jste od instalace provedli, a vymaže identitu počítače: síťová připojení, klíče hostitele a všechno. Co naběhne zpět, je průvodce nastavením z prvního spuštění, připravený, aby jeho nový majitel zadal své vlastní jméno a heslo, které také odemkne disk, pokud je šifrovaný.

Tři věci, které byste měli vědět předem:

- Funguje to obnovením výchozího [snímku](48-system-snapshots.md), který instalační program pořídí, takže je to dostupné pouze na počítačích nainstalovaných z ISO Omarchy.
- Obnovení do továrního nastavení není bezpečné vymazání. Na nešifrovaném disku smaže vaše soubory a na šifrovaném změní heslo, aniž by znovu zašifrovalo to, co tam bylo. Pokud byla data citlivá, před přeinstalací a předáním počítače použijte postup bezpečného vymazání od výrobce disku.
- Pokud jste zapnuli Secure Boot, [vypněte ho](#turn-off-secure-boot) před obnovením. Počítač, který byl kvůli Secure Boot přesunut na systemd-boot, se vrátí ke svému původnímu zavaděči, takže jeho další majitel si Secure Boot nastaví od začátku.

## Podpisové klíče

Každé ISO a balíček Omarchy je podepsané, takže si můžete ověřit, že to, co jste stáhli, je to, co Omarchy zveřejnilo. Veřejný klíč pro všechny podpisy ISO a balíčky z repozitáře Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ověřit na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Obsahuje ho také balíček `omarchy/omarchy-keyring` a právě tak se k vašemu počítači dostane jakákoli budoucí změna klíče.

Podpis pro jakékoli vydání ISO najdete přidáním `.sig` k jeho URL, například `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` nebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínské edice začínají místo toho na `omarchy-cn`, například `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zajišťuje, že počítač před spuštěním zkontroluje, zda jsou zavaděč (malý program, který spouští Omarchy) a jádro podepsané, takže se při spuštění nemůže načíst nic pozměněného. Pro každodenní použití ho nepotřebujete, ale některé hry ano, například [Fortnite](23-gaming.md#fortnite).

Funguje na většině počítačů Intel a AMD a na počítačích UEFI ARM64 s TPM 2.0, ARM SMMU a podepsaným jádrem ARM64 (`linux-omarchy-efi-signed`, například podporované notebooky Snapdragon). Není dostupný na počítačích Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ani na počítačích ARM bez TPM 2.0 nebo správy klíčů UEFI Secure Boot. ZBook potřebuje řešení pro spánek, které je v konfliktu se Secure Boot.

Nejjednodušší způsob nastavení je _Nastavení > Zabezpečení > Secure Boot_ v nabídce Omarchy (`Super + Space`), který vás provede nastavením a po každém restartu se znovu otevře. Pokud tam ta položka nabídky není, Secure Boot není na této instalaci dostupný. Kroky níže jsou totéž provedené ručně. U desek MSI také zkontrolujte předvolbu firmwaru v kroku 4 části [Zapnutí Secure Boot](#turn-on-secure-boot).

Několik kroků probíhá v nastavení UEFI, na obrazovce nastavení firmwaru, které se dříve říkalo BIOS. `systemctl reboot --firmware-setup` restartuje rovnou do něj.

### Než začnete

Vězte, o co přijdete:

- Hibernace nefunguje, dokud je Secure Boot zapnutý.
- Některé starší snímky nelze obnovit.

Poté zkontrolujte každou z těchto věcí:

- **Windows s BitLockerem?** Než cokoli změníte v nastavení UEFI, [pozastavte BitLocker](#windows-and-bitlocker).
- **Máte vše aktuální?** Spusťte `omarchy update` a restartujte, pokud vás k tomu vyzve.
- **Jsou TPM 2.0 a IOMMU zapnuté?** V nastavení UEFI zapněte **TPM 2.0**, bezpečnostní čip ve vašem počítači (často nazývaný Intel PTT nebo AMD fTPM), a **IOMMU**, které ohraničuje, kam mohou zařízení v paměti dosáhnout (Intel VT-d nebo AMD-Vi).
- **Můžete vymazat klíče Secure Boot?** Vaše nastavení UEFI to musí umožňovat. Některé notebooky, například mnohé Razer Blade, to neumožňují a Secure Boot zatím nemohou používat.
- **Stále používáte Limine s diskem MBR?** Než Omarchy může kvůli Secure Boot přepnout na systemd-boot, disk obsahující váš systémový oddíl EFI musí používat GPT. Přepnutí se zastaví před provedením změn, pokud najde MBR (`dos`).
- **Který zavaděč?** Spusťte `omarchy boot backend`. Pokud řekne `limine`, musíte místo kroků níže použít nabídku, protože nejprve přesune váš počítač na systemd-boot, zavaděč, který Secure Boot potřebuje. To zabere dva restarty a nelze to vrátit zpět. Přesun smaže vaše starší snímky a Windows může zmizet z nabídky spouštění, takže se před začátkem ujistěte, že vlastní nabídka spouštění vašeho počítače dokáže Windows spustit.

### Zapnutí Secure Boot

1. Zkontrolujte, zda je váš počítač připravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Pokud nic nevypíše, jste připraveni. Pokud nahlásí problém, opravte ho (viz [Řešení potíží](#troubleshooting)) a spusťte kontrolu znovu.

2. Pokud jste už nastavili Secure Boot Omarchy a ponechali si jeho klíče, nebo své klíče spravujete pomocí `sbctl`, přeskočte ke kroku 3. Pokud spoléháte na jiné vlastní klíče Secure Boot, zastavte se zde a poraďte se s tím, kdo tyto klíče spravuje. Jejich vymazání může zabránit spuštění jiného operačního systému. Jinak restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup`, vymažte všechny klíče Secure Boot, jak ukazuje tabulka níže, a poté uložte a ukončete.

3. Zpět v Omarchy zapište klíče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na počítači Snapdragon X2 HP OmniBook Ultra 14 restartujte rovnou do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a před spuštěním Omarchy nastavte **Secure Boot** na **Enabled**. Při prvním spuštění bezprostředně po **Clear All Secure Boot Keys** může firmware HP nově zapsané klíče jednou smazat (i při přímém vstupu do UEFI); pokud UEFI stále ukazuje **Platform Key: Not Enrolled**, ukončete bez uložení, zapište klíče ještě jednou a poté v UEFI zapněte **Secure Boot**. U ostatních modelů restartujte normálně.

4. Většina počítačů po tomto kroku Secure Boot zapne sama. Pokud váš ne, zapněte ho v nastavení UEFI. Na deskách ASUS nastavte také **OS Type** na **Windows UEFI Mode**.

   Na deskách MSI, pokud má vaše nastavení UEFI možnost **Secure Boot Preset**, ujistěte se, že je nastavena na **Maximum Security**, i když se Secure Boot zapnul automaticky. Udělejte to před obnovením BitLockeru, pokud jste ho pozastavili. Předvolba **Hardware/OS Compatibility** může povolit spouštěcí součásti, které neprojdou kontrolou podpisu.

5. Zkontrolujte, že to funguje. Každý řádek by měl říkat `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Pokud jste pozastavili BitLocker, spusťte Windows a [znovu ho zapněte](#windows-and-bitlocker).

### Mazání klíčů Secure Boot

Vyberte možnost, která vymaže **všechny** klíče. Nevybírejte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy nabídek se mezi modely liší, takže pokud to nemůžete najít, podívejte se do příručky k vašemu počítači.

| Značka | Kde to najít |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: zapněte **Custom Mode**, poté **Delete All Keys**. Nechte Custom Mode zapnutý. U modelů s nabídkou _Security_ od InsydeH2O (například XPS 13 DX13260) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, poté v části _Expert Key Management_ zapněte **Custom Mode** a nastavte **Delete all Keys** na **YES**; při restartu přijměte jakýkoli zobrazený potvrzovací kód. Viz [Řešení potíží](#troubleshooting). Pokud poté na stolním počítači s grafickou kartou zůstane obrazovka při spuštění černá, zapojte monitor místo toho do základní desky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. U některých modelů **Reset to Setup Mode** je všechny nevymaže. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, poté _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypněte **Provision Factory Default Keys**, poté _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, poté _Key Management > Reset to Setup Mode_. Odpovězte ne, pokud nabídne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, poté _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nebo _Boot Options_ u OmniBook): **Clear All Secure Boot Keys**, poté při restartu potvrďte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Nechte **Enforce Secure Boot** zapnuté. |

### Windows a BitLocker

BitLocker je šifrování disku ve Windows a při změně nastavení spouštění může vyžadovat svůj obnovovací klíč. Takže pokud používáte také Windows s BitLockerem, pozastavte ho, zatímco nastavujete Secure Boot. (Pozastavení zde stačí. Instalace Omarchy vedle Windows je jiná: pro ni musí být BitLocker [úplně vypnutý](04-dual-boot-install.md#bitlocker).)

Nejprve si uložte svůj 48místný obnovovací klíč někam jinam než do tohoto počítače. Poté, než změníte jakékoli nastavení UEFI, otevřete ve Windows terminál jako správce a spusťte:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Až budete připraveni BitLocker znovu zapnout, spusťte Windows z vlastní spouštěcí nabídky vašeho počítače a spusťte toto v terminálu správce.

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
| Kontrola zmiňuje moduly DKMS | Moduly DKMS jsou ovladače, které si váš počítač sestavil sám, a Secure Boot je nemůže načíst. Odeberte balíček `-dkms`, který jmenuje, a jeho zbylou složku v `/var/lib/dkms`, nebo ho nahraďte podepsanou verzí od Omarchy, například `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Pro ovladače Xbox spusťte `omarchy install gaming xbox-controllers`. Podepsané ovladače potřebují, aby `linux-omarchy` bylo vaším jediným jádrem a nebylo pozastaveno před aktualizacemi. |
| Chybí TPM 2.0 | Zapněte **TPM 2.0** (Intel PTT nebo AMD fTPM) v nastavení UEFI. Pokud je tam nastavení banky PCR, zvolte **SHA-256**. |
| IOMMU není k dispozici | Zapněte **Intel VT-d** nebo **AMD-Vi** v nastavení UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spusťte `sudo omarchy boot rebuild` a restartujte. |
| Chyba `immutable` klíče při zápisu | Váš firmware možná vymazal jen jeden klíč. Pokud nastavujete s novými klíči, použijte možnost, která vymaže **všechny** klíče Secure Boot. |
| Nastavení vás stále žádá o vymazání klíčů nebo UEFI nabízí pouze **Audit Mode** | U postiženého firmwaru Dell vymažte všechny klíče Secure Boot a vyberte v UEFI **Audit Mode**. U firmwaru InsydeH2O na XPS 13 DX13260 (karta _Security_) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, poté v části _Expert Key Management_ nastavte **Custom Mode** na **Enabled** a **Delete all Keys** na **YES** a přijměte potvrzovací kód zobrazený při restartu. Vynucování Secure Boot zůstává vypnuté, dokud je firmware v režimu Audit Mode. Spusťte Omarchy a otevřete _Nastavení > Zabezpečení > Secure Boot_. Vyberte **Re-enroll Secure Boot keys**, pokud je nabízeno, poté potvrďte **Enable Secure Boot now?** a postupujte podle pokynů průvodce k restartu. |
| `SecureBoot=0` po restartu | Zapněte **Secure Boot** v nastavení UEFI. Na deskách ASUS nastavte také **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Jiný nástroj, například `sbctl sign`, znovu podepsal spouštěcí soubory Omarchy. Spusťte `sudo omarchy boot secure status` a pro každou cestu uvedenou na řádku `sbctl tracking` použijte `sudo sbctl remove-file <path>`. Pokud chyba jmenuje jádro, přeinstalujte ho pomocí `sudo pacman -S linux-omarchy`. Pokud jmenuje zavaděč, spusťte `sudo pacman -S systemd-boot-omarchy-signed`. Poté spusťte `sudo omarchy boot rebuild`. Nepoužívejte `sbctl sign` na soubory Omarchy. |
| Obnovení do továrního nastavení nebo obnova snímku odmítá běh | Nejprve [vypněte Secure Boot](#turn-off-secure-boot). |
