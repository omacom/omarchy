# Bezpečnost

Omarchy bere bezpečnost nesmírně vážně. Má to být operační systém, který můžete používat na _Skutečnou práci_ ve _Skutečném světě_, kde ztráta notebooku nemůže vést k bezpečnostní nouzové situaci. Hned po vybalení, bez toho, abyste cokoli nastavovali:

- **Aktuální ISO Omarchy šifruje váš systém i soubory.** Používá LUKS, standardní linuxové šifrování disku. Heslo k disku chrání vaše soubory, pokud počítač ztratíte nebo vám ho ukradnou. Starší instalace mohly být nastaveny bez šifrování.
- **Firewall je zapnutý.** Veškerý příchozí provoz je blokovaný kromě toho mála, které domácí síť potřebuje. Viz [firewall](#the-firewall).
- **Opravy zabezpečení přicházejí rychle.** Arch, distribuce, na které je Omarchy postavené, je průběžně aktualizovaná distribuce, takže oprava jakékoli zranitelnosti je k dispozici, jakmile je zabalená. Spusťte `omarchy update` a máte ji.
- **Váš software pochází z krátkého seznamu zdrojů.** Viz [odkud váš software pochází](#where-your-software-comes-from).

Zbytek této kapitoly je o tom, co můžete změnit: vaše hesla, kdy si je počítač vyžádá, jak počítač předat dál a Secure Boot. Přihlášení otiskem prstu a přes FIDO2 viz [hardwarová autentizace](38-hardware-authentication.md).

## Změna hesel

Šifrovaná instalace má dvě hesla: jedno odemyká disk při startu, druhé je pro přihlášení a `sudo`. Nastavení je vytvoří stejná a _Update > Password_ v nabídce Omarchy (`Super + Space`) je mění obě najednou, takže stejná zůstanou. Vyžádá si aktuální heslo k disku, pak nové, změní heslo disku a poté nastaví vaše přihlašovací heslo tak, aby odpovídalo.

- Na počítači bez šifrování disku změní jen vaše přihlašovací heslo.
- Pokud je změna přerušena, spusťte _Update > Password_ znovu. Vyžádá si heslo, které nyní odemyká disk, změnu dokončí a nastaví vaše přihlašovací heslo podle něj.
- Chcete-li změnit heslo jiného šifrovaného disku, spusťte v terminálu `omarchy drive password`.

## Sudo bez hesla

Někdy chcete, aby `sudo` přestalo žádat o heslo, nejčastěji když za vás AI agent dělá dlouhý úsek systémové práce. _Setup > Security > Passwordless Sudo_ to zapne a zůstane to zapnuté, i přes restarty, dokud to nevypnete. Po celou dobu sedí vedle ostatních indikátorů v horní liště varovná ikona, ve většině témat červená. Klikněte na ni, nebo příkaz spusťte znovu, a sudo bez hesla vypnete. Z terminálu je to `omarchy security passwordless sudo`.

Pokud příkaz hlásí chybu autorizace nebo čištění, vyřešte ji, než to zkusíte znovu: chyba neznamená, že je sudo bez hesla vypnuté.

Mějte v tom jasno: dokud je to zapnuté, cokoli, co běží pod vaším uživatelem, může bez ptaní dělat cokoli jako root. To je celý smysl a zároveň celé riziko.

## Zámek disku

Na počítači s bezpečnostním čipem TPM 2.0 váže _Setup > Security > Disk Lock_ váš šifrovaný disk k tomuto počítači. Při startu stále zadáváte stejné heslo k disku, ale funguje pouze společně s čipem, takže někdo, kdo disk vyjme nebo zkopíruje, ho samotným heslem neotevře. Nová instalace to obvykle zapne sama, když to počítač podporuje, ale u šifrovaného disku, který jste si připravili sami, to nechá vypnuté.

Zapnutím získáte klíč pro obnovení, pokud ho disk už nemá. Uložte si ho do správce hesel: otevře disk, pokud čip někdy resetujete nebo vyměníte. Vyberte Disk Lock znovu a vypnete to, což byste měli udělat před přesunem disku do jiného počítače nebo výměnou základní desky. V terminálu dělá totéž `omarchy security tpm`.

## Přihlášení bez hesla

Některé počítače se musí spustit, aniž by tam někdo zadával heslo k disku: vzdálený počítač, domácí server nebo počítač, který jste předali agentovi. _Setup > Security > Passwordless Login_ vloží klíč, který odemyká disk, do spouštěcího obrazu, takže počítač nabootuje rovnou na vaši plochu. Při probuzení ze spánku se vás také přestane ptát na heslo. Zůstane to zapnuté, s varovnou ikonou v horní liště, dokud na tu ikonu nekliknete nebo to nespustíte znovu a nevypnete, čímž se klíč z disku odstraní.

Dokud je to zapnuté, šifrování už počítač nechrání před někým, kdo si ho vezme: klíč cestuje s ním. Zapínejte to jen na tak dlouho, jak potřebujete. (Bezobslužné instalace takových počítačů viz [bezobslužné instalace](06-unattended-installs.md).)

## Klíče SSH

Každý počítač s TPM, bezpečnostním čipem vestavěným do většiny notebooků od roku 2016, může mít svůj vlastní klíč SSH, vázaný na tento čip. Mezi vašimi počítači se nikdy nekopíruje nic tajného a ztráta notebooku znamená odstranění jednoho klíče. Spusťte `omarchy security ssh key` a zobrazí se veřejný klíč tohoto počítače. Poprvé ho vytvoří.

Klíč funguje bez přístupové fráze i bez výzvy a jeho soubor je na jakémkoli jiném počítači k ničemu, takže ho nelze zkopírovat a použít jinde. Program běžící pod vaším uživatelem na tomto počítači ho za svého běhu stále může používat. Klíče TPM jsou ECDSA, nikoli Ed25519, což GitHub i OpenSSH přijímají.

Počítač bez TPM, jako je Mac s Apple Silicon, od Omarchy žádný klíč nedostane. Přineste si vlastní, s přístupovou frází.

Chcete-li klíč používat mezi svými počítači, přihlaste se pomocí `gh auth login`, aby se v nabídce SSH zobrazily možnosti Publish a Revoke.

1. Na každém počítači vyberte _Setup > Security > SSH > Publish Key to GitHub_, nebo spusťte `omarchy security ssh publish`. Vytvoří klíč, pokud ještě žádný není, zkopíruje ho a otevře stránku GitHubu pro jeho přidání. Pojmenujte ho názvem počítače, abyste je od sebe rozeznali. To vám také umožní `git push` přes SSH.
2. Na počítači, na který se chcete přihlašovat, vyberte _Setup > Security > SSH > Allow Logins_ a zvolte, že si klíče vezmete z GitHubu.
3. Když přidáte nebo vyřadíte počítač, vyberte _Setup > Security > SSH > Sync Keys from GitHub_ (nebo spusťte `omarchy security ssh sync`) na těch, na které se přihlašujete. Přidá klíče zveřejněné od té doby a odstraní ty, které jste z GitHubu smazali. Klíče, které jste přidali ručně, nechá být. Každý účet je připnutý ke svému ID účtu na GitHubu, takže pokud vaše uživatelské jméno někdy převezme někdo jiný, synchronizace to odmítne, místo aby pustila dovnitř jeho klíče. Po přejmenování vlastního účtu synchronizujte nové jméno.

Chcete-li počítač vyřadit nebo odříznout ztracený, vyberte _Setup > Security > SSH > Revoke Key on GitHub_ (nebo spusťte `omarchy security ssh revoke`). Otevře stránku GitHubu s vašimi klíči a zobrazí otisk tohoto počítače, abyste mohli smazat ten správný, a pak synchronizujte jako v kroku 3. Pokud smažete poslední klíč na svém účtu GitHub, synchronizace to odmítne, místo aby vás uzamkla venku, takže její řádek `github:` z `~/.ssh/authorized_keys` odstraňte ručně.

Pokud už má každý klíč na synchronizovaném účtu místní omezení SSH, synchronizace zapíše jeho ID účtu na GitHubu do komentáře `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstraňte tento komentář, abyste přestali synchronizovat a zároveň si ponechali omezené klíče.

GitHub odstraňuje klíče, které u něj nebyly rok použity. Počítač, který se přihlašuje pouze na vaše ostatní počítače, takto vypadne a příští synchronizace mu odstraní přístup.

## Agent SSH

Na počítači s TPM běží v Omarchy hned po vybalení agent SSH: agent TPM, který drží klíč tohoto počítače. Další klíče, které přidáte pomocí `ssh-add`, jdou dál do vlastního agenta OpenSSH za ním, takže jeden agent obslouží oba a přístupovou frázi klíče zadáváte jednou za přihlášení.

Pokud jste si dříve nastavili staršího agenta gcr, Omarchy ho nechalo být. Vyberte _Setup > Security > SSH > Switch to TPM_, abyste přešli, a pak se odhlaste a znovu přihlaste. Vytvoří klíč tohoto počítače, a pokud `~/.ssh/config` posílá ssh do gcr, namíří tento řádek na agenta TPM a starý soubor ponechá jako `~/.ssh/config.bak`. Po každém přihlášení spusťte `ssh-add path/to/private-key`, abyste odemkli klíč, který gcr odemykal z vaší klíčenky.

Pokud pro SSH používáte 1Password, jeho řádek `IdentityAgent` v `~/.ssh/config` posílá ssh mimo klíč tohoto počítače a `omarchy security ssh key` to říká. Odstraňte tento řádek, abyste používali klíč TPM, nebo si ponechte oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` ukazuje, jak nechat agenta TPM dosáhnout i na klíče 1Password.

## Firewall

Firewall je ve výchozím nastavení zapnutý a blokuje veškerý příchozí provoz, s několika výjimkami:

| Povoleno dovnitř | Proč |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) sdílení souborů |
| Multicast DNS (port 5353) | Umožňuje tiskárnám a dalším zařízením ve vaší síti, aby se navzájem našly. Oznamuje tam také název vašeho počítače. |
| Ping, DHCP a vyhledávání UPnP | Standardní povolenky UFW, včetně získání adresy z vašeho routeru |
| Dotazy DNS z kontejnerů Docker | Přijímány pouze na adrese bridge Dockeru (172.17.0.1), vlastním resolveru počítače, z rozsahů privátních adres, které Docker dává svým kontejnerům |

Uzamčené jsou ještě dvě další věci, u kterých byste možná čekali, že budou otevřené:

- **SSH je vypnuté**, dokud ho nezapnete přes _Setup > Security > SSH > Allow Logins_, což autorizuje váš klíč SSH, vypne přihlašování heslem a teprve poté otevře port 22 (s omezením rychlosti proti útokům hrubou silou). _Stop Logins_ ve stejné nabídce ho zase vypne.
- **Docker nemůže omylem otevřít porty do světa.** Omarchy používá nastavení [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontejnery nebyly vystavené.

## Odkud pochází váš software

Ve výchozím nastavení se Omarchy spoléhá pouze na balíčky z vlastních repozitářů Archu core/extra/multilib (na počítačích ARM z repozitářů Arch Linux ARM) a na vlastní Omarchy Package Repository. Software z AUR instalovat můžete, ale základní instalace to nedělá. Z AUR čerpá jen několik volitelných instalací, například prohlížeče třetích stran.

Distribuční infrastruktura Omarchy (ISO, balíčky Omarchy, mirror Archu) je hostována na CDN Cloudflare, za její ochranou proti DDoS, která ji udržuje dostupnou. Vše je podepsané, viz [podepisovací klíče](#signing-keys).

## Předání počítače, který jste už používali

Pokud svůj počítač předáváte někomu jinému, nemusíte ho přeinstalovávat. Spusťte _Remove > Factory Reset_ v nabídce Omarchy, pro potvrzení napište `reset`, na výzvu zadejte heslo pro šifrování disku a restartujte.

Tím se smaže každý uživatelský účet a vše v `/home`, zahodí se všechny balíčky a systémové změny, které jste od instalace provedli, a vymaže se identita počítače: síťová připojení, klíče hostitele a vše ostatní. Co se vrátí, je průvodce nastavením z prvního spuštění, připravený na to, aby jeho nový majitel zadal své vlastní jméno a heslo, které zároveň odemkne disk, pokud je šifrovaný.

Předtím vězte tři věci:

- Funguje to obnovením základního [snímku](48-system-snapshots.md), který instalátor pořídí, takže je to k dispozici pouze na počítačích nainstalovaných z ISO Omarchy.
- Obnovení do továrního nastavení není bezpečné vymazání. Na nešifrovaném disku smaže vaše soubory a na šifrovaném změní heslo bez opětovného šifrování toho, co tam bylo. Pokud byla data citlivá, použijte před přeinstalací a předáním počítače postup bezpečného vymazání od výrobce disku.
- Pokud jste zapnuli Secure Boot, [vypněte ho](#turn-off-secure-boot) před resetem. Počítač, který byl kvůli Secure Boot přesunut na systemd-boot, se vrátí ke svému původnímu zavaděči, takže jeho příští majitel si Secure Boot nastaví od začátku.

## Podepisovací klíče

Každé ISO a balíček Omarchy je podepsaný, takže si můžete ověřit, že to, co jste stáhli, je to, co Omarchy zveřejnila. Veřejný klíč pro všechny podpisy ISO a balíčky repozitáře Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ověřit na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Obsahuje ho také balíček `omarchy/omarchy-keyring` a právě takto se k vašemu počítači dostane jakákoli budoucí změna klíče.

Podpis pro jakoukoli verzi ISO najdete přidáním `.sig` k její URL, například `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` nebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínské edice začínají místo toho na `omarchy-cn`, například `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zajistí, že počítač před spuštěním zkontroluje, zda jsou zavaděč (malý program, který spouští Omarchy) a jádro podepsané, takže se při startu nemůže načíst nic pozměněného. Pro každodenní použití ho nepotřebujete, ale některé hry ano, například [Fortnite](23-gaming.md#fortnite).

Funguje na většině počítačů Intel a AMD a na počítačích UEFI ARM64 s TPM 2.0, ARM SMMU a podepsaným jádrem ARM64 (`linux-omarchy-efi-signed`, jako jsou podporované notebooky Snapdragon). Není k dispozici na počítačích Mac, Raspberry Pi, Steam Deck ani na počítačích ARM bez TPM 2.0 nebo správy klíčů UEFI Secure Boot.

Nejjednodušší způsob, jak ho nastavit, je _Setup > Security > Secure Boot_ v nabídce Omarchy (`Super + Space`), které vás provede nastavením a po každém restartu se znovu otevře. Pokud tam tato položka nabídky není, Secure Boot není na této instalaci k dispozici. Kroky níže dělají totéž ručně. Na deskách MSI zkontrolujte také předvolbu firmwaru v kroku 4 části [Zapnutí Secure Boot](#turn-on-secure-boot).

Několik kroků probíhá v nastavení UEFI, na obrazovce nastavení firmwaru, které se dříve říkalo BIOS. `systemctl reboot --firmware-setup` restartuje přímo do něj.

### Než začnete

Vězte, o co přijdete:

- Hibernace nefunguje, když je Secure Boot zapnutý.
- Některé starší snímky nelze obnovit.

Poté zkontrolujte každou z těchto věcí:

- **Windows s BitLockerem?** [Pozastavte BitLocker](#windows-and-bitlocker), než cokoli v nastavení UEFI změníte.
- **Aktuální?** Spusťte `omarchy update` a restartujte, pokud vás k tomu vyzve.
- **TPM 2.0 a IOMMU zapnuté?** V nastavení UEFI zapněte **TPM 2.0**, bezpečnostní čip ve vašem počítači (často nazývaný Intel PTT nebo AMD fTPM), a **IOMMU**, které ohraničuje, kam mohou zařízení sáhnout v paměti (Intel VT-d nebo AMD-Vi).
- **Můžete vymazat klíče Secure Boot?** Vaše nastavení UEFI vám to musí umožnit. Některé notebooky, jako mnoho Razer Blades, to neumí a Secure Boot zatím používat nemohou.
- **Stále na Limine s diskem MBR?** Než může Omarchy pro Secure Boot přepnout na systemd-boot, musí disk, který drží váš systémový oddíl EFI, používat GPT. Přepnutí se zastaví před provedením změn, pokud najde MBR (`dos`).
- **Který zavaděč?** Spusťte `omarchy boot backend`. Pokud říká `limine`, musíte místo kroků níže použít nabídku, protože nejprve přesune váš počítač na systemd-boot, zavaděč, který Secure Boot potřebuje. Vyžaduje to dva restarty a nelze to vrátit zpět. Přesun smaže vaše starší snímky a Windows může vypadnout z nabídky spouštění, takže se před začátkem ujistěte, že vlastní nabídka spouštění vašeho počítače dokáže spustit Windows.

### Zapnutí Secure Boot

1. Zkontrolujte, zda je váš počítač připravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Pokud nic nevypíše, jste připraveni. Pokud hlásí problém, opravte ho (viz [Řešení potíží](#troubleshooting)) a kontrolu spusťte znovu.

2. Pokud jste už Secure Boot Omarchy nastavili a ponechali si jeho klíče, nebo své klíče spravujete pomocí `sbctl`, přeskočte ke kroku 3. Pokud spoléháte na jiné vlastní klíče Secure Boot, zastavte zde a poraďte se s tím, kdo tyto klíče spravuje. Jejich vymazání může zastavit spouštění jiného operačního systému. Jinak restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup`, vymažte všechny klíče Secure Boot, jak ukazuje tabulka níže, a pak uložte a ukončete.

3. Zpět v Omarchy zaregistrujte klíče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 restartujte přímo do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a před spuštěním Omarchy nastavte **Secure Boot** na **Enabled**. Při prvním spuštění bezprostředně po **Clear All Secure Boot Keys** může firmware HP nově zaregistrované klíče jednou smazat (i při přímém vstupu do UEFI); pokud UEFI stále zobrazuje **Platform Key: Not Enrolled**, ukončete bez uložení, zaregistrujte ještě jednou a pak v UEFI povolte **Secure Boot**. Na ostatních modelech restartujte normálně.

4. Většina počítačů po tomto kroku zapne Secure Boot sama. Pokud váš ne, zapněte ho v nastavení UEFI. Na deskách ASUS nastavte také **OS Type** na **Windows UEFI Mode**.

   Na deskách MSI, pokud má vaše nastavení UEFI možnost **Secure Boot Preset**, ujistěte se, že je nastavená na **Maximum Security**, i když se Secure Boot zapnul automaticky. Udělejte to před obnovením BitLockeru, pokud jste ho pozastavili. Předvolba **Hardware/OS Compatibility** může povolit spouštěcí součásti, které neprojdou kontrolami podpisu.

5. Zkontrolujte, že to funguje. Každý řádek by měl říkat `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Pokud jste pozastavili BitLocker, nabootujte do Windows a [znovu ho zapněte](#windows-and-bitlocker).

### Vymazání klíčů Secure Boot

Vyberte možnost, která vymaže **všechny** klíče. Nevybírejte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy nabídek se mezi modely liší, takže pokud ji nemůžete najít, podívejte se do příručky k počítači.

| Značka | Kde to najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: povolte **Custom Mode**, pak **Delete All Keys**. Nechte Custom Mode zapnutý. Na modelech s nabídkou _Security_ InsydeH2O (jako je XPS 13 DX13260) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, pak v _Expert Key Management_ povolte **Custom Mode** a nastavte **Delete all Keys** na **YES**; při restartu přijměte jakýkoli zobrazený potvrzovací kód. Viz [Řešení potíží](#troubleshooting). Pokud poté na stolním počítači s grafickou kartou zůstane při startu černá obrazovka, zapojte monitor místo toho do základní desky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na některých modelech **Reset to Setup Mode** nevymaže všechny. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, pak _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypněte **Provision Factory Default Keys**, pak _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, pak _Key Management > Reset to Setup Mode_. Odpovězte ne, pokud nabízí **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, pak _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nebo _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, poté při restartu potvrďte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Nechte **Enforce Secure Boot** zapnuté. |

### Windows a BitLocker

BitLocker je šifrování disku ve Windows a když se změní nastavení spouštění, může požadovat svůj klíč pro obnovení. Takže pokud používáte i Windows s BitLockerem, pozastavte ho, zatímco nastavujete Secure Boot. (Pozastavení zde stačí. Instalace Omarchy vedle Windows je jiná: pro ni musí být BitLocker [zcela vypnutý](04-dual-boot-install.md#bitlocker).)

Nejprve si uložte svůj 48místný klíč pro obnovení někam jinam než na tento počítač. Poté, před změnou jakéhokoli nastavení UEFI, otevřete ve Windows terminál jako správce a spusťte:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Až budete připraveni BitLocker znovu zapnout, spusťte Windows z vlastní nabídky spouštění vašeho počítače a spusťte toto v terminálu správce.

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

4. Pokud jste pozastavili BitLocker, nabootujte do Windows a [znovu ho zapněte](#windows-and-bitlocker).

### Řešení potíží

| Problém | Oprava |
|---|---|
| Kontrola zmiňuje moduly DKMS | Moduly DKMS jsou ovladače, které si váš počítač sestavil sám, a Secure Boot je nemůže načíst. Odstraňte balíček `-dkms`, který jmenuje, a jeho zbylou složku v `/var/lib/dkms`, nebo ho nahraďte podepsanou verzí Omarchy, například `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Pro ovladače Xbox spusťte `omarchy install gaming xbox-controllers`. Podepsané ovladače potřebují, aby `linux-omarchy` bylo vaším jediným jádrem a nebylo pozdrženo z aktualizací. |
| Chybí TPM 2.0 | Zapněte **TPM 2.0** (Intel PTT nebo AMD fTPM) v nastavení UEFI. Pokud je tam nastavení banky PCR, zvolte **SHA-256**. |
| IOMMU není k dispozici | Zapněte **Intel VT-d** nebo **AMD-Vi** v nastavení UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spusťte `sudo omarchy boot rebuild` a restartujte. |
| Chyba `immutable` klíče během registrace | Váš firmware mohl vymazat pouze jeden klíč. Pokud nastavujete s novými klíči, použijte možnost, která vymaže **všechny** klíče Secure Boot. |
| Nastavení vás stále žádá o vymazání klíčů, nebo UEFI nabízí pouze **Audit Mode** | Na postiženém firmwaru Dell vymažte všechny klíče Secure Boot a v UEFI vyberte **Audit Mode**. Na firmwaru XPS 13 DX13260 InsydeH2O (karta _Security_) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, pak v _Expert Key Management_ nastavte **Custom Mode** na **Enabled** a **Delete all Keys** na **YES** a přijměte potvrzovací kód zobrazený při restartu. Vynucování Secure Boot zůstává vypnuté, dokud je firmware v Audit Mode. Nabootujte Omarchy a otevřete _Setup > Security > Secure Boot_. Vyberte **Re-enroll Secure Boot keys**, pokud je nabídnuto, pak potvrďte **Enable Secure Boot now?** a postupujte podle pokynů průvodce k restartu. |
| `SecureBoot=0` po restartu | Zapněte **Secure Boot** v nastavení UEFI. Na deskách ASUS nastavte také **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Jiný nástroj, například `sbctl sign`, znovu podepsal spouštěcí soubory Omarchy. Spusťte `sudo omarchy boot secure status` a použijte `sudo sbctl remove-file <path>` pro každou cestu uvedenou na řádku `sbctl tracking`. Pokud chyba jmenuje jádro, přeinstalujte ho pomocí `sudo pacman -S linux-omarchy`. Pokud jmenuje zavaděč, spusťte `sudo pacman -S systemd-boot-omarchy-signed`. Poté spusťte `sudo omarchy boot rebuild`. Nepoužívejte `sbctl sign` na soubory Omarchy. |
| Obnovení do továrního nastavení nebo obnova snímku se odmítá spustit | Nejprve [vypněte Secure Boot](#turn-off-secure-boot). |
