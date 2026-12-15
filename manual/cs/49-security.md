# Zabezpečení

Omarchy bere zabezpečení nesmírně vážně. Toto má být operační systém, který můžete používat pro _skutečnou práci_ ve _skutečném světě_, kde ztráta notebooku nemůže vést k bezpečnostní nouzi. Hned po instalaci, aniž byste museli cokoli nastavovat:

- **Aktuální ISO Omarchy šifruje váš systém a soubory.** Používá LUKS, standardní linuxové šifrování disku. Heslo disku chrání vaše soubory, pokud se váš počítač ztratí nebo je ukraden. Starší instalace mohly být nastaveny bez šifrování.
- **Firewall je zapnutý.** Veškerý příchozí provoz je blokován kromě toho mála, které domácí síť potřebuje. Viz [firewall](#the-firewall).
- **Opravy zabezpečení přicházejí rychle.** Arch, distribuce, na které je Omarchy postavené, je průběžně aktualizovaná distribuce, takže oprava jakékoli zranitelnosti je k dispozici, jakmile je zabalena. Spusťte `omarchy update` a máte ji.
- **Váš software pochází z krátkého seznamu zdrojů.** Viz [odkud pochází váš software](#where-your-software-comes-from).

Zbytek této kapitoly je o tom, co můžete změnit: vaše hesla, kdy si je počítač vyžádá, jak počítač předat dál a Secure Boot. Otisky prstů a přihlašování pomocí FIDO2 viz [hardwarové ověřování](38-hardware-authentication.md).

## Změna hesel

Šifrovaná instalace má dvě hesla: jedno odemyká disk při startu, druhé slouží k přihlášení a pro `sudo`. Nastavení je vytvoří stejná a _Aktualizace > Heslo_ v nabídce Omarchy (`Super + Space`) mění obě společně, takže zůstanou stejná. Zeptá se na aktuální heslo disku, potom na nové, změní heslo disku a potom nastaví vaše přihlašovací heslo tak, aby tomu odpovídalo.

- Na počítači bez šifrování disku změní jen vaše přihlašovací heslo.
- Pokud je změna přerušena, spusťte znovu _Aktualizace > Heslo_. Zeptá se na heslo, které nyní odemyká disk, dokončí změnu a nastaví vaše přihlašovací heslo na toto heslo.
- Chcete-li změnit heslo jiného šifrovaného disku, spusťte v terminálu `omarchy drive password`.

## Sudo bez hesla

Někdy chcete, aby `sudo` přestalo žádat o heslo, nejčastěji když za vás agent AI dělá dlouhý úsek systémové práce. _Nastavení > Zabezpečení > Sudo bez hesla_ se zeptá, jak dlouho má být přístup povolen: **15 minut**, **1 hodina**, **1 den** nebo **Trvale**. Červená varovná ikona se objeví vedle ostatních indikátorů v horní liště, dokud je přístup aktivní. Kliknutím na ni nebo opětovným spuštěním příkazu přístup vypnete. Můžete také předat vlastní počet minut (od 1 do 1440) pomocí `omarchy security passwordless sudo 30` nebo použít `omarchy security passwordless sudo permanent`.

Časovaný přístup automaticky vyprší, a to i okamžitě po probuzení z uspání, které překročilo termín. Restartování počítače jej ukončí předčasně. Trvalý přístup přežije restarty a zůstane povolený, dokud jej nevypnete.

Aktualizace Omarchy může časovaný přístup ukončit předčasně. A pokud příkaz nahlásí chybu autorizace nebo čištění, vyřešte ji před dalším pokusem: chyba neznamená, že je přístup bez hesla vypnutý.

U tohoto mějte oči otevřené: dokud je zapnutý, cokoli spuštěné pod vaším uživatelem může dělat cokoli jako root, aniž by se ptalo. To je celý smysl a také celé riziko.

## Přihlášení bez hesla

Některé počítače musí nastartovat, aniž by tam někdo zadával heslo disku: vzdálený počítač, domácí server nebo počítač, který jste předali agentovi. _Nastavení > Zabezpečení > Přihlášení bez hesla_ vloží klíč, který odemyká disk, do zaváděcího obrazu, takže počítač nabootuje rovnou na plochu, pro **Příští start**, **Příští 3 starty** nebo **Vždy**. Probouzení ze spánku také přestane žádat o vaše heslo. Opětovným spuštěním jej vypnete, čímž se klíč z disku odstraní.

Dokud je zapnuté, šifrování již počítač nechrání před někým, kdo jej získá: klíč cestuje s ním. Zapínejte jej pouze na dobu, po kterou jej potřebujete. (Pro instalace takových počítačů bez obsluhy viz [instalace bez obsluhy](06-unattended-installs.md).)

## Klíče SSH

Každý počítač s TPM, bezpečnostním čipem zabudovaným do většiny notebooků od roku 2016, může mít svůj vlastní klíč SSH vázaný na tento čip. Mezi vašimi počítači se nikdy nekopíruje nic tajného a ztráta notebooku znamená odstranění jednoho klíče. Spusťte `omarchy security ssh key` a zobrazí se veřejný klíč tohoto počítače. Poprvé jeden vytvoří.

Klíč funguje bez přístupové fráze nebo výzvy a jeho soubor je na jakémkoli jiném počítači k ničemu, takže jej nelze zkopírovat a použít jinde. Program spuštěný pod vaším uživatelem na tomto počítači jej přesto může používat, dokud běží. Klíče TPM jsou ECDSA, nikoli Ed25519, což GitHub i OpenSSH přijímají.

Počítač bez TPM, například Mac s Apple Silicon, od Omarchy žádný klíč nedostane. Přineste si vlastní, s přístupovou frází.

Chcete-li klíč používat mezi svými počítači, přihlaste se pomocí `gh auth login`, aby se v nabídce SSH zobrazily možnosti Publish a Revoke.

1. Na každém počítači vyberte _Nastavení > Zabezpečení > SSH > Zveřejnit klíč SSH na GitHubu_ nebo spusťte `omarchy security ssh publish`. Vytvoří klíč, pokud ještě žádný není, zkopíruje jej a otevře stránku GitHubu pro jeho přidání. Pojmenujte jej názvem počítače, abyste je od sebe odlišili. To vám také umožní `git push` přes SSH.
2. Na počítači, ke kterému se chcete přihlašovat, vyberte _Nastavení > Zabezpečení > SSH > Povolit přihlašování SSH_ a zvolte načtení vašich klíčů z GitHubu.
3. Když přidáte nebo vyřadíte počítač, vyberte _Nastavení > Zabezpečení > SSH > Synchronizovat klíče SSH z GitHubu_ (nebo spusťte `omarchy security ssh sync`) na těch, ke kterým se přihlašujete. Přidá klíče zveřejněné od té doby a odstraní ty, které jste z GitHubu smazali. Klíče, které jste přidali ručně, ponechá na pokoji. Každý účet je připnutý ke svému ID účtu GitHub, takže pokud někdo jiný někdy převezme vaše uživatelské jméno, synchronizace odmítne, místo aby pustila dovnitř jeho klíče. Po přejmenování vlastního účtu synchronizujte nový název.

Chcete-li vyřadit počítač nebo odříznout ztracený, vyberte _Nastavení > Zabezpečení > SSH > Zrušit klíč SSH na GitHubu_ (nebo spusťte `omarchy security ssh revoke`). Otevře stránku GitHubu s vašimi klíči a ukáže otisk tohoto počítače, abyste mohli smazat ten správný, a potom synchronizujte podle kroku 3. Pokud smažete poslední klíč na svém účtu GitHub, synchronizace odmítne, místo aby vás uzamkla venku, takže odstraňte jeho řádek `github:` z `~/.ssh/authorized_keys` ručně.

Pokud již každý klíč na synchronizovaném účtu má místní omezení SSH, synchronizace zaznamená jeho ID účtu GitHub do komentáře `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstraněním tohoto komentáře zastavíte synchronizaci a zároveň si zachováte své omezené klíče.

GitHub odstraňuje klíče, které s ním nebyly použity po dobu jednoho roku. Počítač, který se přihlašuje pouze na vaše ostatní počítače, tímto způsobem odpadne a příští synchronizace mu odstraní přístup.

## Agent SSH

Na počítači s TPM běží v Omarchy agent SSH hned od začátku: agent TPM, který drží klíč tohoto počítače. Další klíče, které přidáte pomocí `ssh-add`, jdou do vlastního agenta OpenSSH za ním, takže jeden agent obslouží oba a přístupovou frázi klíče zadáte jednou za přihlášení.

Pokud jste dříve nastavili starší agent gcr, Omarchy jej ponechalo na pokoji. Vyberte _Nastavení > Zabezpečení > SSH > Přepnout SSH na TPM_ a přejděte na něj, potom se odhlaste a znovu přihlaste. Vytvoří klíč tohoto počítače, a pokud `~/.ssh/config` odesílá ssh do gcr, nasměruje tento řádek na agenta TPM a ponechá starý soubor jako `~/.ssh/config.bak`. Po každém přihlášení spusťte `ssh-add path/to/private-key` a odemkněte klíč, který gcr odemykal z vaší klíčenky.

Pokud používáte 1Password pro SSH, jeho řádek `IdentityAgent` v `~/.ssh/config` odesílá ssh mimo klíč tohoto počítače a `omarchy security ssh key` vám to řekne. Tento řádek odstraňte, chcete-li používat klíč TPM, nebo si ponechte oba: soubor `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` ukazuje, jak umožnit agentovi TPM dostat se i ke klíčům 1Password.

## Firewall

Firewall je ve výchozím nastavení zapnutý a blokuje veškerý příchozí provoz, s několika výjimkami:

| Povoleno dovnitř | Důvod |
| --- | --- |
| Port 53317 | Sdílení souborů [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tiskárnám a dalším zařízením ve vaší síti najít se navzájem. Také tam oznamuje název vašeho počítače. |
| Ping, DHCP a vyhledávání UPnP | Standardní povolení UFW, včetně získání adresy od vašeho routeru |
| Dotazy DNS z kontejnerů Docker | Přijímány pouze na adrese mostu Docker (172.17.0.1), vlastním resolveru počítače, z rozsahů privátních adres, které Docker dává svým kontejnerům |

Dvě další věci jsou uzamčeny, u kterých byste možná očekávali, že budou otevřené:

- **SSH je vypnuté** dokud jej nezapnete přes _Nastavení > Zabezpečení > SSH > Povolit přihlašování SSH_, což autorizuje váš klíč SSH, vypne přihlašování heslem a teprve potom otevře port 22 (s omezením rychlosti proti útoku hrubou silou). _Zastavit přihlašování SSH_ ve stejné nabídce jej opět vypne.
- **Docker nemůže omylem otevřít porty do světa.** Omarchy používá nastavení [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontejnery nebyly vystaveny.

## Odkud pochází váš software

Ve výchozím nastavení se Omarchy spoléhá pouze na balíčky z vlastních repozitářů Arch core/extra/multilib (na počítačích ARM z repozitářů Arch Linux ARM) a na svůj vlastní Omarchy Package Repository. Software z AUR instalovat můžete, ale základní instalace to nedělá. Pouze několik volitelných instalací, například prohlížeče třetích stran, čerpá z AUR.

Distribuční infrastruktura Omarchy (ISO, balíčky Omarchy, zrcadlo Arch) je hostována na CDN Cloudflare za její ochranou proti DDoS, což ji udržuje dostupnou. Vše je podepsáno, viz [podpisové klíče](#signing-keys).

## Předání počítače, který jste již používali

Pokud počítač předáváte někomu jinému, nemusíte jej přeinstalovat. Spusťte _Odebrat > Obnovení do továrního nastavení_ v nabídce Omarchy, pro potvrzení napište `reset`, na požádání zadejte heslo šifrování disku a restartujte.

Tím se vymažou všechny uživatelské účty a vše v `/home`, zahodí všechny balíčky a systémové změny, které jste od instalace provedli, a vymaže identita počítače: síťová připojení, klíče hostitele a tak dále. Co se vrátí, je průvodce nastavením z prvního startu, připravený pro nového vlastníka, aby zadal své vlastní jméno a heslo, které také odemkne disk, pokud je šifrovaný.

Tři věci, které je třeba vědět předem:

- Funguje to obnovením základního [snímku](48-system-snapshots.md), který instalátor pořídí, takže je k dispozici pouze na počítačích nainstalovaných z ISO Omarchy.
- Obnovení do továrního nastavení není bezpečné vymazání. Na nešifrovaném disku smaže vaše soubory a na šifrovaném změní heslo, aniž by přešifrovalo to, co tam bylo. Pokud byla data citlivá, před přeinstalací a předáním počítače použijte postup bezpečného vymazání od výrobce disku.
- Pokud jste zapnuli Secure Boot, před resetem jej [vypněte](#turn-off-secure-boot). Počítač, který byl pro Secure Boot přesunut na systemd-boot, se vrátí ke svému původnímu zavaděči, takže jeho další vlastník nastaví Secure Boot od začátku.

## Podpisové klíče

Každé ISO a balíček Omarchy je podepsané, takže můžete zkontrolovat, že to, co jste stáhli, je to, co Omarchy zveřejnilo. Veřejný klíč pro všechny podpisy ISO a balíčky repozitáře Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ověřit na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Obsahuje jej také balíček `omarchy/omarchy-keyring` a právě tak se případná budoucí změna klíče dostane na váš počítač.

Podpis pro jakékoli vydání ISO najdete přidáním `.sig` k jeho URL, například `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` nebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO edice pro Čínu místo toho začínají na `omarchy-cn`, například `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zajistí, že váš počítač před spuštěním zkontroluje, zda jsou zavaděč (malý program, který spouští Omarchy) a jádro podepsané, takže se při startu nemůže načíst nic pozměněného. Pro každodenní používání jej nepotřebujete, ale některé hry ano, například [Fortnite](23-gaming.md#fortnite).

Funguje na většině počítačů Intel a AMD a na počítačích UEFI ARM64 s TPM 2.0, ARM SMMU a podepsaným jádrem ARM64 (`linux-omarchy-efi-signed`, například podporované notebooky Snapdragon). Není k dispozici na Macích, Raspberry Pi, Steam Decku, HP ZBook Ultra G3a 16 ani na počítačích ARM bez TPM 2.0 nebo správy klíčů UEFI Secure Boot. ZBook potřebuje řešení pro spánek, které je v konfliktu se Secure Boot.

Nejjednodušší způsob nastavení je _Nastavení > Zabezpečení > Secure Boot_ v nabídce Omarchy (`Super + Space`), který vás provede vším níže a po každém restartu se znovu otevře. Pokud tam tato položka nabídky není, Secure Boot na této instalaci není k dispozici. Kroky níže jsou totéž provedené ručně.

Několik kroků probíhá ve vašem nastavení UEFI, obrazovce nastavení firmwaru, které se dříve říkalo BIOS. Příkaz `systemctl reboot --firmware-setup` restartuje přímo do něj.

### Než začnete

Vězte, čeho se vzdáte:

- Hibernace nefunguje, dokud je Secure Boot zapnutý.
- Některé starší snímky nelze obnovit.

Potom zkontrolujte každou z těchto věcí:

- **Windows s BitLockerem?** Před změnou čehokoli v nastavení UEFI [pozastavte BitLocker](#windows-and-bitlocker).
- **Aktuální?** Spusťte `omarchy update` a restartujte, pokud vás k tomu vyzve.
- **TPM 2.0 a IOMMU zapnuté?** V nastavení UEFI zapněte **TPM 2.0**, bezpečnostní čip ve vašem počítači (často nazývaný Intel PTT nebo AMD fTPM), a **IOMMU**, které ohraničuje, kam mohou zařízení v paměti (Intel VT-d nebo AMD-Vi).
- **Můžete vymazat klíče Secure Boot?** Vaše nastavení UEFI vám to musí umožnit. Některé notebooky, například mnoho Razer Blades, to neumí a Secure Boot zatím nemohou používat.
- **Stále používáte Limine s diskem MBR?** Než může Omarchy pro Secure Boot přepnout na systemd-boot, musí disk obsahující váš systémový oddíl EFI používat GPT. Přepnutí se zastaví před provedením změn, pokud najde MBR (`dos`).
- **Který zavaděč?** Spusťte `omarchy boot backend`. Pokud řekne `limine`, musíte použít nabídku místo kroků níže, protože nejprve přesune váš počítač na systemd-boot, zavaděč, který Secure Boot potřebuje. To vyžaduje dva restarty a nelze to vrátit zpět. Přesun smaže vaše starší snímky a Windows může zmizet z nabídky startu, takže se před začátkem ujistěte, že vlastní nabídka startu vašeho počítače umí spustit Windows.

### Zapnutí Secure Boot

1. Zkontrolujte, zda je váš počítač připravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Pokud nic nevypíše, jste připraveni. Pokud nahlásí problém, opravte jej (viz [Řešení potíží](#troubleshooting)) a spusťte kontrolu znovu.

2. Pokud jste již nastavili Omarchy Secure Boot a ponechali si jeho klíče, nebo své klíče spravujete pomocí `sbctl`, přejděte ke kroku 3. Pokud spoléháte na jiné vlastní klíče Secure Boot, zde se zastavte a poraďte se s tím, kdo tyto klíče spravuje. Jejich vymazání může zastavit start jiného operačního systému. Jinak restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup`, vymažte všechny klíče Secure Boot, jak je uvedeno v tabulce níže, potom uložte a ukončete.

3. Zpět v Omarchy zapište klíče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 restartujte přímo do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a před startem Omarchy nastavte **Secure Boot** na **Enabled**. Při prvním startu bezprostředně po **Clear All Secure Boot Keys** může firmware HP nově zapsané klíče jednou vymazat (i při přímém vstupu do UEFI); pokud UEFI stále ukazuje **Platform Key: Not Enrolled**, ukončete bez uložení, zapište klíče ještě jednou a potom v UEFI povolte **Secure Boot**. Na ostatních modelech restartujte normálně.

4. Většina počítačů po tomto kroku Secure Boot zapne sama. Pokud ten váš ne, zapněte jej v nastavení UEFI. Na deskách ASUS také nastavte **OS Type** na **Windows UEFI Mode**.

5. Zkontrolujte, že funguje. Každý řádek by měl říkat `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Pokud jste pozastavili BitLocker, nastartujte do Windows a [znovu jej zapněte](#windows-and-bitlocker).

### Vymazání klíčů Secure Boot

Vyberte možnost, která vymaže **všechny** klíče. Nevybírejte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy nabídek se mezi modely liší, takže pokud ji nemůžete najít, podívejte se do příručky k počítači.

| Značka | Kde to najít |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: zapněte **Custom Mode**, potom **Delete All Keys**. Ponechte Custom Mode zapnutý. Na modelech s nabídkou _Security_ od InsydeH2O (například XPS 13 DX13260) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom v části _Expert Key Management_ zapněte **Custom Mode** a nastavte **Delete all Keys** na **YES**; při restartu přijměte jakýkoli zobrazený potvrzovací kód. Viz [Řešení potíží](#troubleshooting). Pokud potom na stolním počítači s grafickou kartou zůstane obrazovka při startu černá, zapojte monitor místo toho do základní desky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na některých modelech **Reset to Setup Mode** je všechny nevymaže. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypněte **Provision Factory Default Keys**, potom _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Reset to Setup Mode_. Odpovězte ne, pokud nabídne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nebo _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, potom při restartu potvrďte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Ponechte **Enforce Secure Boot** zapnuté. |

### Windows a BitLocker

BitLocker je šifrování disku Windows a může vyžadovat svůj obnovovací klíč, když se změní nastavení startu. Takže pokud používáte také Windows s BitLockerem, pozastavte jej, zatímco nastavujete Secure Boot. (Pozastavení zde stačí. Instalace Omarchy vedle Windows je jiná: pro ni musí být BitLocker [úplně vypnutý](04-dual-boot-install.md#bitlocker).)

Nejprve si uložte svůj 48místný obnovovací klíč jinam než do tohoto počítače. Potom před změnou jakéhokoli nastavení UEFI otevřete terminál jako správce ve Windows a spusťte:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Až budete připraveni BitLocker znovu zapnout, spusťte Windows z vlastní nabídky startu vašeho počítače a spusťte toto v terminálu správce.

```powershell
manage-bde -protectors -enable C:
```

### Vypnutí Secure Boot

1. Pokud používáte Windows s BitLockerem, nejprve jej [pozastavte](#windows-and-bitlocker).
2. Restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Disabled**.
3. Zpět v Omarchy spusťte:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Pokud jste pozastavili BitLocker, nastartujte do Windows a [znovu jej zapněte](#windows-and-bitlocker).

### Řešení potíží

| Potíž | Oprava |
|---|---|
| Kontrola zmiňuje moduly DKMS | Moduly DKMS jsou ovladače, které si váš počítač sám sestavil, a Secure Boot je nemůže načíst. Odeberte balíček `-dkms`, který uvádí, a jeho zbylou složku v `/var/lib/dkms`, nebo jej nahraďte podepsanou verzí Omarchy, například `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Pro ovladače Xbox spusťte `omarchy install gaming xbox-controllers`. Podepsané ovladače potřebují, aby `linux-omarchy` bylo vaším jediným jádrem a nebylo pozdržováno před aktualizacemi. |
| Chybí TPM 2.0 | Zapněte **TPM 2.0** (Intel PTT nebo AMD fTPM) v nastavení UEFI. Pokud existuje nastavení banky PCR, zvolte **SHA-256**. |
| IOMMU není k dispozici | Zapněte **Intel VT-d** nebo **AMD-Vi** v nastavení UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spusťte `sudo omarchy boot rebuild` a restartujte. |
| Chyba `immutable` klíče během zápisu | Váš firmware možná vymazal pouze jeden klíč. Pokud nastavujete s novými klíči, použijte možnost, která vymaže **všechny** klíče Secure Boot. |
| Nastavení vás stále žádá o vymazání klíčů, nebo UEFI nabízí pouze **Audit Mode** | Na dotčeném firmwaru Dell vymažte všechny klíče Secure Boot a v UEFI zvolte **Audit Mode**. Na firmwaru InsydeH2O u XPS 13 DX13260 (karta _Security_) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom v části _Expert Key Management_ nastavte **Custom Mode** na **Enabled** a **Delete all Keys** na **YES** a při restartu přijměte zobrazený potvrzovací kód. Vynucování Secure Boot zůstává vypnuté, dokud je firmware v režimu Audit Mode. Spusťte Omarchy a otevřete _Nastavení > Zabezpečení > Secure Boot_. Zvolte **Znovu zapsat klíče Secure Boot**, pokud je nabídnuto, potom potvrďte **Povolit Secure Boot nyní?** a postupujte podle pokynů průvodce k restartu. |
| `SecureBoot=0` po restartu | Zapněte **Secure Boot** v nastavení UEFI. Na deskách ASUS také nastavte **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Jiný nástroj, například `sbctl sign`, znovu podepsal zaváděcí soubory Omarchy. Spusťte `sudo omarchy boot secure status` a pro každou cestu uvedenou na řádku `sbctl tracking` použijte `sudo sbctl remove-file <path>`. Pokud chyba uvádí jádro, přeinstalujte jej pomocí `sudo pacman -S linux-omarchy`. Pokud uvádí zavaděč, spusťte `sudo pacman -S systemd-boot-omarchy-signed`. Potom spusťte `sudo omarchy boot rebuild`. Nepoužívejte `sbctl sign` na soubory Omarchy. |
| Obnovení do továrního nastavení nebo obnovení snímku odmítne běžet | Nejprve [vypněte Secure Boot](#turn-off-secure-boot). |
