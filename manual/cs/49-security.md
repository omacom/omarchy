# Zabezpečení

Omarchy bere zabezpečení nesmírně vážně. Má to být operační systém, který můžete používat na _Skutečnou práci_ ve _Skutečném světě_, kde ztráta notebooku nesmí vést k bezpečnostní nouzi. Hned po instalaci, aniž byste museli cokoli nastavovat:

- **Aktuální ISO systému Omarchy šifruje váš systém i soubory.** Používá LUKS, standardní linuxové šifrování disku. Heslo k disku chrání vaše soubory, pokud počítač ztratíte nebo vám ho někdo ukradne. Starší instalace mohly být nastaveny bez šifrování.
- **Firewall je zapnutý.** Veškerý příchozí provoz je blokován kromě toho mála, které domácí síť potřebuje. Viz [firewall](#the-firewall).
- **Opravy zabezpečení přicházejí rychle.** Arch, distribuce, na které je Omarchy postavený, je průběžně aktualizovaná distribuce, takže oprava jakékoli zranitelnosti je dostupná, jakmile je zabalena do balíčku. Spusťte `omarchy update` a máte ji.
- **Váš software pochází z krátkého seznamu zdrojů.** Viz [odkud pochází váš software](#where-your-software-comes-from).

Zbytek této kapitoly je o tom, co můžete změnit: svá hesla, kdy je po vás počítač požaduje, jak počítač předat dál a Secure Boot. Přihlašování otiskem prstu a FIDO2 najdete v části [hardwarové ověřování](38-hardware-authentication.md).

## Změna hesel

Šifrovaná instalace má dvě hesla: jedno odemyká disk při spuštění, druhé slouží k přihlášení a pro `sudo`. Instalační nastavení je nastaví stejně a položka _Aktualizace > Heslo_ v nabídce Omarchy (`Super + Space`) mění obě najednou, takže zůstanou stejná. Zeptá se na aktuální heslo k disku, potom na nové, změní heslo disku a poté nastaví vaše přihlašovací heslo tak, aby se shodovalo.

- Na počítači bez šifrování disku změní jen vaše přihlašovací heslo.
- Pokud je změna přerušena, spusťte _Aktualizace > Heslo_ znovu. Zeptá se na heslo, které disk odemyká nyní, dokončí změnu a nastaví podle něj vaše přihlašovací heslo.
- Chcete-li změnit heslo jiného šifrovaného disku, spusťte v terminálu `omarchy drive password`.

## Sudo bez hesla

Někdy chcete, aby `sudo` přestalo žádat o heslo, nejčastěji když za vás agent AI dělá dlouhý kus systémové práce. Položka _Nastavení > Zabezpečení > Sudo bez hesla_ se zeptá, na jak dlouho má být přístup povolen: **15 minut**, **1 hodina**, **1 den** nebo **Trvale**. Dokud je přístup aktivní, zobrazuje se vedle ostatních indikátorů v horní liště červená varovná ikona. Kliknutím na ni nebo opětovným spuštěním příkazu přístup vypnete. Pomocí `omarchy security passwordless sudo 30` můžete také zadat vlastní počet minut (od 1 do 1440), nebo použít `omarchy security passwordless sudo permanent`.

Časově omezený přístup vyprší automaticky, a to i bezprostředně po probuzení z uspání, při kterém lhůta uplynula. Restart počítače ho ukončí předčasně. Trvalý přístup přežije restarty a zůstane zapnutý, dokud ho nevypnete.

Aktualizace systému Omarchy může časově omezený přístup ukončit předčasně. A pokud příkaz nahlásí chybu autorizace nebo čištění, vyřešte ji, než to zkusíte znovu: chyba neznamená, že je přístup bez hesla vypnutý.

U tohoto si nic nenalhávejte: dokud je zapnutý, cokoli spuštěné pod vaším uživatelem může bez dotazování dělat cokoli jako root. To je celý smysl této funkce a zároveň celé její riziko.

## Přihlášení bez hesla

Některé počítače se musí spustit, aniž by u nich někdo zadával heslo k disku: vzdálený počítač, domácí server nebo počítač, který jste svěřili agentovi. Položka _Nastavení > Zabezpečení > Přihlášení bez hesla_ vloží do spouštěcího obrazu klíč, který odemyká disk, takže se počítač spustí rovnou na vaši plochu, a to pro **Příští spuštění**, **Příští 3 spuštění** nebo **Vždy**. Také probuzení ze spánku přestane žádat o vaše heslo. Opětovným spuštěním funkci vypnete, čímž se klíč z disku odstraní.

Dokud je zapnutá, šifrování už počítač nechrání před někým, kdo se ho zmocní: klíč cestuje spolu s ním. Zapínejte ji jen na tak dlouho, jak potřebujete. (Bezobslužné instalace takových počítačů najdete v části [bezobslužné instalace](06-unattended-installs.md).)

## Klíče SSH

Každý počítač s TPM, bezpečnostním čipem vestavěným do většiny notebooků od roku 2016, může mít vlastní klíč SSH vázaný na tento čip. Mezi vašimi počítači se nikdy nekopíruje nic tajného a ztráta notebooku znamená odstranění jednoho klíče. Spuštěním `omarchy security ssh key` zobrazíte veřejný klíč tohoto počítače. Při prvním spuštění jeden vytvoří.

Klíč funguje bez přístupové fráze i bez výzvy a jeho soubor je na jakémkoli jiném počítači k ničemu, takže ho nelze zkopírovat a použít jinde. Program spuštěný pod vaším uživatelem na tomto počítači ho přesto může používat, dokud běží. Klíče TPM jsou ECDSA, nikoli Ed25519, což GitHub i OpenSSH přijímají.

Počítač bez TPM, například Mac s Apple Silicon, od Omarchy žádný klíč nedostane. Přineste si vlastní, s přístupovou frází.

Chcete-li klíč používat mezi svými počítači, přihlaste se pomocí `gh auth login`, aby se v nabídce SSH zobrazily položky Zveřejnit a Zrušit.

1. Na každém počítači vyberte _Nastavení > Zabezpečení > SSH > Zveřejnit klíč SSH na GitHubu_, nebo spusťte `omarchy security ssh publish`. Pokud klíč ještě neexistuje, vytvoří ho, zkopíruje ho a otevře stránku GitHubu pro jeho přidání. Pojmenujte ho názvem počítače, abyste je od sebe rozeznali. Právě to vám také umožňuje `git push` přes SSH.
2. Na počítači, ke kterému se chcete přihlašovat, vyberte _Nastavení > Zabezpečení > SSH > Povolit přihlášení přes SSH_ a zvolte načtení svých klíčů z GitHubu.
3. Když přidáte nebo vyřadíte počítač, vyberte na počítačích, ke kterým se přihlašujete, _Nastavení > Zabezpečení > SSH > Synchronizovat klíče SSH z GitHubu_ (nebo spusťte `omarchy security ssh sync`). Přidá mezitím zveřejněné klíče a odstraní ty, které jste z GitHubu smazali. Klíče, které jste přidali ručně, nechá na pokoji. Každý účet je připnutý ke svému ID účtu na GitHubu, takže pokud vaše uživatelské jméno někdy převezme někdo jiný, synchronizace se odmítne provést, místo aby pustila dovnitř jeho klíče. Po přejmenování vlastního účtu synchronizujte nový název.

Chcete-li počítač vyřadit nebo odříznout ztracený počítač, vyberte _Nastavení > Zabezpečení > SSH > Zrušit klíč SSH na GitHubu_ (nebo spusťte `omarchy security ssh revoke`). Otevře stránku GitHubu s vašimi klíči a zobrazí otisk tohoto počítače, abyste mohli smazat ten správný, a poté proveďte synchronizaci jako v kroku 3. Pokud smažete poslední klíč na svém účtu GitHub, synchronizace se odmítne provést, místo aby vás uzamkla venku, takže jeho řádek `github:` odstraňte z `~/.ssh/authorized_keys` ručně.

Pokud už mají všechny klíče synchronizovaného účtu místní omezení SSH, synchronizace zaznamená jeho ID účtu na GitHubu do komentáře `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstraněním tohoto komentáře synchronizaci zastavíte a své omezené klíče si ponecháte.

GitHub odstraňuje klíče, které u něj nebyly rok použity. Počítač, který se přihlašuje pouze k vašim ostatním počítačům, tímto způsobem odpadne a příští synchronizace mu odebere přístup.

## Agent SSH

Na počítači s TPM spouští Omarchy hned po instalaci agenta SSH: agenta TPM, který drží klíč tohoto počítače. Další klíče, které přidáte pomocí `ssh-add`, jdou dál do vlastního agenta OpenSSH za ním, takže jeden agent obslouží oba a přístupovou frázi klíče zadáváte jednou za přihlášení.

Pokud jste si dříve nastavili staršího agenta gcr, Omarchy ho nechal na pokoji. Chcete-li přejít, vyberte _Nastavení > Zabezpečení > SSH > Přepnout SSH na TPM_, poté se odhlaste a znovu přihlaste. Vytvoří klíč tohoto počítače, a pokud `~/.ssh/config` posílá ssh do gcr, nasměruje tento řádek na agenta TPM a ponechá starý soubor jako `~/.ssh/config.bak`. Po každém přihlášení spusťte `ssh-add path/to/private-key`, abyste odemkli klíč, který gcr dříve odemykal z vaší klíčenky.

Pokud pro SSH používáte 1Password, jeho řádek `IdentityAgent` v `~/.ssh/config` posílá ssh mimo klíč tohoto počítače a `omarchy security ssh key` vám to řekne. Tento řádek odstraňte, chcete-li používat klíč TPM, nebo si ponechte oba: soubor `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` ukazuje, jak agentovi TPM umožnit dosáhnout i na klíče z 1Password.

## Firewall

Firewall je ve výchozím nastavení zapnutý a blokuje veškerý příchozí provoz, s několika výjimkami:

| Povolený příchozí provoz | Proč |
| --- | --- |
| Port 53317 | Sdílení souborů přes [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tiskárnám a dalším zařízením ve vaší síti, aby se navzájem našly. Také tam oznamuje název vašeho počítače. |
| Ping, DHCP a vyhledávání UPnP | Standardní povolení UFW, včetně získání adresy z vašeho routeru |
| Dotazy DNS z kontejnerů Dockeru | Přijímány pouze na adrese mostu Dockeru (172.17.0.1), vlastním resolveru počítače, z rozsahů privátních adres, které Docker dává svým kontejnerům |

Další dvě věci jsou uzamčeny, i když byste možná čekali, že budou otevřené:

- **SSH je vypnuté**, dokud ho nezapnete přes _Nastavení > Zabezpečení > SSH > Povolit přihlášení přes SSH_, což autorizuje váš klíč SSH, vypne přihlašování heslem a teprve poté otevře port 22 (s omezením rychlosti proti útokům hrubou silou). Položka _Zastavit přihlášení přes SSH_ ve stejné nabídce ho zase vypne.
- **Docker nemůže omylem otevřít porty do světa.** Omarchy používá nastavení [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontejnery nebyly vystaveny ven.

## Odkud pochází váš software

Ve výchozím nastavení se Omarchy spoléhá pouze na balíčky z vlastních repozitářů Archu core/extra/multilib (na počítačích ARM z repozitářů Arch Linux ARM) a na vlastní Omarchy Package Repository. Software z AUR instalovat můžete, ale základní instalace to nedělá. Z AUR čerpá jen pár volitelných instalací, například prohlížeče třetích stran.

Distribuční infrastruktura Omarchy (ISO, balíčky Omarchy, zrcadlo Archu) je hostována na CDN Cloudflare za její ochranou proti DDoS, která ji udržuje dostupnou. Vše je podepsané, viz [podpisové klíče](#signing-keys).

## Předání počítače, který jste už používali

Pokud svůj počítač předáváte někomu jinému, nemusíte ho přeinstalovávat. Spusťte v nabídce Omarchy _Odebrat > Obnovení do továrního nastavení_, potvrďte zadáním `reset`, na výzvu zadejte heslo k šifrování disku a restartujte.

Tím se smažou všechny uživatelské účty a vše v `/home`, zahodí všechny balíčky a systémové změny, které jste od instalace provedli, a vymaže identita počítače: síťová připojení, klíče hostitele a všechno ostatní. Po spuštění se objeví průvodce nastavením z prvního spuštění, připravený, aby nový majitel zadal své vlastní jméno a heslo, které také odemkne disk, pokud je šifrovaný.

Nejprve tři věci, které byste měli vědět:

- Funguje to obnovením základního [snímku](48-system-snapshots.md), který instalační program pořídí, takže je k dispozici pouze na počítačích nainstalovaných z ISO systému Omarchy.
- Obnovení do továrního nastavení není bezpečné vymazání. Na nešifrovaném disku vaše soubory smaže a na šifrovaném změní heslo, aniž by znovu zašifrovalo to, co tam bylo. Pokud byla data citlivá, použijte před přeinstalací a předáním počítače postup bezpečného vymazání od výrobce disku.
- Pokud jste zapnuli Secure Boot, před obnovením ho [vypněte](#turn-off-secure-boot). Počítač, který byl kvůli Secure Boot převeden na systemd-boot, se vrátí ke svému původnímu zavaděči, takže jeho další majitel nastaví Secure Boot od začátku.

## Podpisové klíče

Každé ISO a balíček Omarchy je podepsaný, takže si můžete ověřit, že to, co jste stáhli, je to, co Omarchy zveřejnil. Veřejný klíč pro všechny podpisy ISO a balíčky repozitáře Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ověřit na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Obsahuje ho také balíček `omarchy/omarchy-keyring` a právě přes něj se k vašemu počítači dostane jakákoli budoucí změna klíče.

Podpis libovolné verze ISO najdete přidáním `.sig` k její URL, například `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` nebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínské edice začínají místo toho `omarchy-cn`, například `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot nechává váš počítač před spuštěním zkontrolovat, že zavaděč (malý program, který spouští Omarchy) a jádro jsou podepsané, takže se při spuštění nemůže načíst nic pozměněného. Pro každodenní používání ho nepotřebujete, ale některé hry ano, například [Fortnite](23-gaming.md#fortnite).

Funguje na většině počítačů PC s Intel a AMD a na počítačích UEFI ARM64 s TPM 2.0, ARM SMMU a podepsaným jádrem ARM64 (`linux-omarchy-efi-signed`, například podporované notebooky Snapdragon). Není k dispozici na počítačích Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ani na počítačích ARM bez TPM 2.0 nebo správy klíčů UEFI Secure Boot. ZBook potřebuje náhradní řešení pro spánek, které je v konfliktu se Secure Boot.

Nejjednodušší způsob nastavení je _Nastavení > Zabezpečení > Secure Boot_ v nabídce Omarchy (`Super + Space`), která vás provede nastavením a po každém restartu se znovu otevře. Pokud tam tato položka nabídky není, Secure Boot není v této instalaci k dispozici. Kroky níže jsou totéž provedené ručně. Na deskách MSI zkontrolujte také předvolbu firmwaru v kroku 4 části [Zapnutí Secure Boot](#turn-on-secure-boot).

Několik kroků probíhá v nastavení UEFI, obrazovce nastavení firmwaru, které se dříve říkalo BIOS. Příkaz `systemctl reboot --firmware-setup` restartuje rovnou do něj.

### Než začnete

Uvědomte si, čeho se vzdáváte:

- Hibernace nefunguje, dokud je Secure Boot zapnutý.
- Některé starší snímky nelze obnovit.

Poté zkontrolujte každou z těchto věcí:

- **Windows s BitLocker?** Před jakoukoli změnou nastavení UEFI [pozastavte BitLocker](#windows-and-bitlocker).
- **Máte vše aktuální?** Spusťte `omarchy update` a restartujte, pokud vás k tomu vyzve.
- **Jsou TPM 2.0 a IOMMU zapnuté?** V nastavení UEFI zapněte **TPM 2.0**, bezpečnostní čip ve vašem počítači (často nazývaný Intel PTT nebo AMD fTPM), a **IOMMU**, které ohraničuje, k čemu mohou zařízení v paměti přistupovat (Intel VT-d nebo AMD-Vi).
- **Můžete vymazat klíče Secure Boot?** Vaše nastavení UEFI vám to musí umožnit. Některé notebooky, například mnoho modelů Razer Blade, to neumožňují a Secure Boot zatím používat nemohou.
- **Stále používáte Limine s diskem MBR?** Než může Omarchy kvůli Secure Boot přepnout na systemd-boot, musí disk, který obsahuje váš systémový oddíl EFI, používat GPT. Pokud přepnutí najde MBR (`dos`), zastaví se před provedením změn.
- **Který zavaděč?** Spusťte `omarchy boot backend`. Pokud řekne `limine`, musíte použít nabídku místo kroků níže, protože nejprve převede váš počítač na systemd-boot, zavaděč, který Secure Boot potřebuje. To vyžaduje dva restarty a nelze to vrátit zpět. Převod smaže vaše starší snímky a Windows může vypadnout ze spouštěcí nabídky, takže se před začátkem ujistěte, že vlastní spouštěcí nabídka vašeho počítače dokáže Windows spustit.

### Zapnutí Secure Boot

1. Zkontrolujte, zda je váš počítač připravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Pokud nic nevypíše, jste připraveni. Pokud nahlásí problém, opravte ho (viz [Řešení potíží](#troubleshooting)) a spusťte kontrolu znovu.

2. Pokud jste již Omarchy Secure Boot nastavili a ponechali si jeho klíče, nebo své klíče spravujete pomocí `sbctl`, přeskočte ke kroku 3. Pokud se spoléháte na jiné vlastní klíče Secure Boot, tady se zastavte a poraďte se s tím, kdo tyto klíče spravuje. Jejich vymazání může jinému operačnímu systému zabránit ve spuštění. Jinak restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup`, vymažte všechny klíče Secure Boot, jak ukazuje tabulka níže, poté uložte a ukončete.

3. Zpět v Omarchy zaregistrujte klíče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 restartujte rovnou do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a před spuštěním Omarchy nastavte **Secure Boot** na **Enabled**. Při prvním spuštění bezprostředně po **Clear All Secure Boot Keys** může firmware HP nově zaregistrované klíče jednou smazat (i při přímém vstupu do UEFI); pokud UEFI stále zobrazuje **Platform Key: Not Enrolled**, ukončete bez uložení, zaregistrujte klíče ještě jednou a poté v UEFI zapněte **Secure Boot**. U ostatních modelů restartujte normálně.

4. Většina počítačů si po tomto kroku Secure Boot zapne sama. Pokud váš ne, zapněte ho v nastavení UEFI. Na deskách ASUS nastavte také **OS Type** na **Windows UEFI Mode**.

   Na deskách MSI, pokud má vaše nastavení UEFI možnost **Secure Boot Preset**, ujistěte se, že je nastavená na **Maximum Security**, i když se Secure Boot zapnul automaticky. Udělejte to před obnovením BitLockeru, pokud jste ho pozastavili. Předvolba **Hardware/OS Compatibility** může povolit spouštěcí komponenty, které neprojdou kontrolou podpisu.

5. Zkontrolujte, že funguje. Každý řádek by měl říkat `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Pokud jste pozastavili BitLocker, spusťte Windows a [znovu ho zapněte](#windows-and-bitlocker).

### Vymazání klíčů Secure Boot

Vyberte možnost, která vymaže **všechny** klíče. Nevybírejte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy nabídek se mezi modely liší, takže pokud ji nemůžete najít, podívejte se do příručky ke svému počítači.

| Značka | Kde to najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: zapněte **Custom Mode**, poté **Delete All Keys**. Nechte Custom Mode zapnutý. U modelů s nabídkou _Security_ InsydeH2O (například XPS 13 DX13260) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, poté v _Expert Key Management_ zapněte **Custom Mode** a nastavte **Delete all Keys** na **YES**; při restartu přijměte jakýkoli zobrazený potvrzovací kód. Viz [Řešení potíží](#troubleshooting). Pokud poté na stolním počítači s grafickou kartou zůstane při spuštění černá obrazovka, zapojte místo toho monitor do základní desky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. U některých modelů **Reset to Setup Mode** nevymaže všechny. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, poté _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypněte **Provision Factory Default Keys**, poté _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, poté _Key Management > Reset to Setup Mode_. Odpovězte ne, pokud nabídne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, poté _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nebo _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, poté při restartu potvrďte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Nechte **Enforce Secure Boot** zapnutý. |

### Windows a BitLocker

BitLocker je šifrování disku ve Windows a při změně nastavení spouštění může vyžadovat klíč pro obnovení. Pokud tedy používáte také Windows s BitLockerem, během nastavování Secure Boot ho pozastavte. (Tady stačí pozastavení. Instalace Omarchy vedle Windows je jiná: pro tu musí být BitLocker [zcela vypnutý](04-dual-boot-install.md#bitlocker).)

Nejprve si svůj 48místný klíč pro obnovení uložte někam jinam než do tohoto počítače. Poté, před změnou jakéhokoli nastavení UEFI, otevřete ve Windows terminál jako správce a spusťte:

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

4. Pokud jste BitLocker pozastavili, spusťte Windows a [znovu ho zapněte](#windows-and-bitlocker).

### Řešení potíží

| Problém | Řešení |
|---|---|
| Kontrola zmiňuje moduly DKMS | Moduly DKMS jsou ovladače, které si váš počítač sestavil sám, a Secure Boot je nemůže načíst. Odstraňte balíček `-dkms`, který jmenuje, a jeho zbylou složku v `/var/lib/dkms`, nebo ho nahraďte podepsanou verzí Omarchy, například `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Pro ovladače Xbox spusťte `omarchy install gaming xbox-controllers`. Podepsané ovladače vyžadují, aby `linux-omarchy` bylo vaším jediným jádrem a nebylo pozdržováno před aktualizacemi. |
| Chybí TPM 2.0 | Zapněte **TPM 2.0** (Intel PTT nebo AMD fTPM) v nastavení UEFI. Pokud je k dispozici nastavení banky PCR, zvolte **SHA-256**. |
| IOMMU není k dispozici | Zapněte **Intel VT-d** nebo **AMD-Vi** v nastavení UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spusťte `sudo omarchy boot rebuild` a restartujte. |
| Chyba `immutable` klíče během registrace | Váš firmware mohl vymazat pouze jeden klíč. Pokud nastavujete nové klíče, použijte možnost, která vymaže **všechny** klíče Secure Boot. |
| Nastavení vás stále žádá o vymazání klíčů, nebo UEFI nabízí pouze **Audit Mode** | V dotčeném firmwaru Dell vymažte všechny klíče Secure Boot a v UEFI vyberte **Audit Mode**. Ve firmwaru InsydeH2O pro XPS 13 DX13260 (karta _Security_) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, poté v _Expert Key Management_ nastavte **Custom Mode** na **Enabled** a **Delete all Keys** na **YES** a při restartu přijměte zobrazený potvrzovací kód. Vynucování Secure Boot zůstává vypnuté, dokud je firmware v režimu Audit Mode. Spusťte Omarchy a otevřete _Nastavení > Zabezpečení > Secure Boot_. Pokud je nabídnuta, zvolte možnost **Re-enroll Secure Boot keys**, poté potvrďte **Enable Secure Boot now?** a postupujte podle pokynů průvodce k restartu. |
| `SecureBoot=0` po restartu | Zapněte **Secure Boot** v nastavení UEFI. Na deskách ASUS nastavte také **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Jiný nástroj, například `sbctl sign`, znovu podepsal spouštěcí soubory Omarchy. Spusťte `sudo omarchy boot secure status` a pro každou cestu uvedenou v řádku `sbctl tracking` použijte `sudo sbctl remove-file <path>`. Pokud chyba jmenuje jádro, přeinstalujte ho pomocí `sudo pacman -S linux-omarchy`. Pokud jmenuje zavaděč, spusťte `sudo pacman -S systemd-boot-omarchy-signed`. Poté spusťte `sudo omarchy boot rebuild`. Nepoužívejte na soubory Omarchy `sbctl sign`. |
| Obnovení do továrního nastavení nebo obnovení snímku se odmítne spustit | Nejprve [vypněte Secure Boot](#turn-off-secure-boot). |
