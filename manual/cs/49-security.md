# Zabezpečení

Omarchy bere zabezpečení nesmírně vážně. Má to být operační systém, který můžete používat na _skutečnou práci_ ve _skutečném světě_, kde ztráta notebooku nesmí vést k bezpečnostní havárii. Hned po instalaci, aniž byste museli cokoli nastavovat:

- **Aktuální ISO Omarchy šifruje váš systém i soubory.** Používá LUKS, standardní linuxové šifrování disku. Pokud počítač ztratíte nebo vám ho ukradnou, heslo k disku vaše soubory ochrání. Starší instalace mohly být nastaveny bez šifrování.
- **Firewall je zapnutý.** Veškerý příchozí provoz je blokován kromě toho mála, které domácí síť potřebuje. Viz [firewall](#the-firewall).
- **Bezpečnostní opravy přicházejí rychle.** Arch, distribuce, na které Omarchy stojí, je průběžně aktualizovaná distribuce, takže oprava jakékoli zranitelnosti je k dispozici, jakmile je zabalena. Spusťte `omarchy update` a máte ji.
- **Váš software pochází z krátkého seznamu zdrojů.** Viz [odkud pochází váš software](#where-your-software-comes-from).

Zbytek této kapitoly je o tom, co můžete změnit: svá hesla, kdy si je počítač vyžádá, jak počítač předat dál a Secure Boot. Přihlašování otiskem prstu a pomocí FIDO2 najdete v části [hardwarové ověřování](38-hardware-authentication.md).

## Změna hesel

Šifrovaná instalace má dvě hesla: jedno odemyká disk při startu, druhé slouží k přihlášení a pro `sudo`. Při nastavení se nastaví stejná a _Update > Password_ v nabídce Omarchy (`Super + Space`) mění obě společně, takže stejná zůstanou. Vyžádá si aktuální heslo k disku, potom nové, změní heslo disku a pak nastaví vaše přihlašovací heslo tak, aby odpovídalo.

- Na počítači bez šifrování disku změní jen vaše přihlašovací heslo.
- Pokud je změna přerušena, spusťte _Update > Password_ znovu. Vyžádá si heslo, které nyní disk odemyká, změnu dokončí a nastaví podle něj vaše přihlašovací heslo.
- Heslo jiného šifrovaného disku změníte spuštěním `omarchy drive password` v terminálu.

## Sudo bez hesla

Někdy chcete, aby `sudo` přestalo žádat o heslo, nejčastěji když za vás agent AI dělá dlouhý úsek systémové práce. Zapíná se to přes _Setup > Security > Passwordless Sudo_ a zůstává to zapnuté, i přes restarty, dokud to nevypnete. Po celou dobu sedí vedle ostatních indikátorů v horní liště červená varovná ikona. Kliknutím na ni, nebo opětovným spuštěním příkazu, sudo bez hesla vypnete. V terminálu je to `omarchy security passwordless sudo`.

Pokud příkaz ohlásí chybu autorizace nebo čištění, vyřešte ji, než to zkusíte znovu: chyba neznamená, že je sudo bez hesla vypnuté.

Mějte v tomhle jasno: dokud je to zapnuté, může cokoli běžící pod vaším uživatelem dělat cokoli jako root, aniž by se to zeptalo. To je celý smysl a zároveň celé riziko.

## Zámek disku

Na počítači s bezpečnostním čipem TPM 2.0 váže _Setup > Security > Disk Lock_ váš šifrovaný disk k tomuto počítači. Při spuštění stále zadáváte stejné heslo k disku, ale funguje jen společně s čipem, takže kdo disk vyjme nebo zkopíruje, nemůže ho otevřít jen heslem. Nová instalace si to obvykle zapne sama, když to počítač podporuje, ale na šifrovaném disku, který jste si připravili sami, to nechává vypnuté.

Zapnutím získáte obnovovací klíč, pokud už disk nějaký nemá. Uložte si ho do správce hesel: otevře disk, pokud čip někdy resetujete nebo vyměníte. Funkci vypnete opětovným zvolením Disk Lock, což byste měli udělat před přesunutím disku do jiného počítače nebo výměnou základní desky. V terminálu dělá totéž `omarchy security tpm`.

## Přihlášení bez hesla

Některé počítače se musí spustit, aniž by u nich někdo zadával heslo k disku: vzdálený počítač, domácí server nebo počítač, který jste předali agentovi. _Setup > Security > Passwordless Login_ vloží do zaváděcího obrazu klíč, který odemyká disk, takže se počítač spustí rovnou na plochu. Při probuzení ze spánku po vás také přestane chtít heslo. Zůstává to zapnuté, s červenou varovnou ikonou v horní liště, dokud na ikonu nekliknete nebo to znovu nespustíte a nevypnete, což klíč z disku odstraní.

Dokud je to zapnuté, šifrování už počítač nechrání proti někomu, kdo se ho zmocní: klíč cestuje s ním. Zapínejte to jen na tak dlouho, jak to potřebujete. (Bezkontaktní instalace takových počítačů najdete v části [bezobslužné instalace](06-unattended-installs.md).)

## Klíče SSH

Každý počítač s TPM, bezpečnostním čipem zabudovaným do většiny notebooků od roku 2016, může mít vlastní klíč SSH vázaný na tento čip. Mezi vašimi počítači se nikdy nekopíruje nic tajného a ztráta notebooku znamená odstranění jednoho klíče. Spuštěním `omarchy security ssh key` zobrazíte veřejný klíč tohoto počítače. Při prvním spuštění jeden vytvoří.

Klíč funguje bez přístupové fráze i bez výzvy a jeho soubor je na jakémkoli jiném počítači k ničemu, takže ho nelze zkopírovat a použít jinde. Program běžící na tomto počítači pod vaším uživatelem ho přesto může během svého běhu použít. Klíče TPM jsou ECDSA, nikoli Ed25519, a GitHub i OpenSSH je přijímají.

Počítač bez TPM, například Mac s Apple Silicon, žádný klíč od Omarchy nedostane. Přineste si vlastní, s přístupovou frází.

Pokud chcete klíč používat mezi svými počítači, přihlaste se pomocí `gh auth login`, aby se v nabídce SSH zobrazily možnosti Publish a Revoke.

1. Na každém počítači zvolte _Setup > Security > SSH > Publish Key to GitHub_, nebo spusťte `omarchy security ssh publish`. Pokud ještě žádný klíč neexistuje, vytvoří ho, zkopíruje ho a otevře stránku GitHubu pro jeho přidání. Pojmenujte ho podle názvu počítače, abyste je od sebe rozeznali. Právě to vám také umožní `git push` přes SSH.
2. Na počítači, ke kterému se chcete přihlašovat, zvolte _Setup > Security > SSH > Allow Logins_ a vyberte možnost stáhnout si klíče z GitHubu.
3. Když přidáte nebo vyřadíte počítač, zvolte na počítačích, ke kterým se přihlašujete, _Setup > Security > SSH > Sync Keys from GitHub_ (nebo spusťte `omarchy security ssh sync`). Přidá mezitím publikované klíče a odstraní ty, které jste z GitHubu smazali. Klíče přidané ručně nechá na pokoji. Každý účet je připnutý ke svému ID účtu GitHub, takže pokud vaše uživatelské jméno někdy převezme někdo jiný, synchronizace to odmítne, místo aby pustila dovnitř jeho klíče. Po přejmenování vlastního účtu synchronizujte nové jméno.

Počítač vyřadíte, nebo odříznete ztracený počítač, zvolením _Setup > Security > SSH > Revoke Key on GitHub_ (nebo spuštěním `omarchy security ssh revoke`). Otevře stránku GitHubu s vašimi klíči a zobrazí otisk tohoto počítače, abyste mohli smazat ten správný, a pak proveďte synchronizaci jako v kroku 3. Pokud smažete poslední klíč na svém účtu GitHub, synchronizace to odmítne, místo aby vás uzamkla venku, takže jeho řádek `github:` odstraňte z `~/.ssh/authorized_keys` ručně.

Pokud už má každý klíč na synchronizovaném účtu místní omezení SSH, zaznamená synchronizace jeho ID účtu GitHub do komentáře `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstraněním tohoto komentáře synchronizaci zastavíte a své omezené klíče si ponecháte.

GitHub odstraňuje klíče, které s ním nebyly rok použity. Počítač, který se přihlašuje jen k vašim ostatním počítačům, tímto způsobem zmizí a příští synchronizace mu odebere přístup.

## Agent SSH

Na počítači s TPM běží v Omarchy hned po instalaci agent SSH: agent TPM, který drží klíč tohoto počítače. Další klíče, které přidáte pomocí `ssh-add`, jdou dál do vlastního agenta OpenSSH za ním, takže jeden agent obslouží oba a přístupovou frázi klíče zadáte jednou za přihlášení.

Pokud jste si dříve nastavili staršího agenta gcr, Omarchy ho nechal na pokoji. Přesunete se zvolením _Setup > Security > SSH > Switch to TPM_ a následným odhlášením a opětovným přihlášením. Vytvoří klíč tohoto počítače, a pokud `~/.ssh/config` posílá ssh do gcr, namíří příslušný řádek na agenta TPM a starý soubor ponechá jako `~/.ssh/config.bak`. Po každém přihlášení spusťte `ssh-add path/to/private-key`, abyste odemkli klíč, který gcr dříve odemykal z vaší klíčenky.

Pokud pro SSH používáte 1Password, jeho řádek `IdentityAgent` v `~/.ssh/config` posílá ssh mimo klíč tohoto počítače a `omarchy security ssh key` vám to řekne. Odstraňte tento řádek, abyste používali klíč TPM, nebo si ponechte oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` ukazuje, jak umožnit agentovi TPM dostat se i ke klíčům 1Password.

## Firewall

Firewall je ve výchozím nastavení zapnutý a blokuje veškerý příchozí provoz, s několika výjimkami:

| Povoleno dovnitř | Důvod |
| --- | --- |
| Port 53317 | Sdílení souborů přes [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tiskárnám a dalším zařízením ve vaší síti, aby se navzájem našly. Oznamuje tam také název vašeho počítače. |
| Ping, DHCP a vyhledávání UPnP | Standardní povolení UFW, včetně získání adresy od vašeho routeru |
| Dotazy DNS z kontejnerů Dockeru | Přijímány pouze na adrese přemostění Dockeru (172.17.0.1), vlastním překladači počítače, z rozsahů soukromých adres, které Docker přiděluje svým kontejnerům |

Ještě dvě věci jsou zamčené, u kterých byste možná čekali, že budou otevřené:

- **SSH je vypnuté**, dokud ho nezapnete přes _Setup > Security > SSH > Allow Logins_, což autorizuje váš klíč SSH, vypne přihlašování heslem a teprve potom otevře port 22 (s omezením rychlosti proti útokům hrubou silou). _Stop Logins_ ve stejné nabídce ho znovu vypne.
- **Docker nemůže omylem otevřít porty do světa.** Omarchy používá nastavení [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontejnery nebyly vystaveny.

## Odkud pochází váš software

Ve výchozím nastavení Omarchy spoléhá pouze na balíčky z vlastních repozitářů Archu core/extra/multilib (na počítačích ARM z repozitářů Arch Linux ARM) a na vlastní Omarchy Package Repository. Software z AUR instalovat můžete, ale základní instalace to nedělá. Z AUR stahuje jen několik volitelných instalací, například prohlížeče třetích stran.

Distribuční infrastruktura Omarchy (ISO, balíčky Omarchy, zrcadlo Archu) je hostována na CDN Cloudflare, za její ochranou proti DDoS, která ji udržuje dostupnou. Vše je podepsané, viz [podpisové klíče](#signing-keys).

## Předání počítače, který jste už používali

Pokud počítač předáváte někomu jinému, nemusíte ho přeinstalovávat. Spusťte _Remove > Factory Reset_ v nabídce Omarchy, potvrďte zadáním `reset`, na požádání zadejte heslo pro šifrování disku a restartujte.

To smaže každý uživatelský účet a vše v `/home`, vyhodí všechny balíčky a systémové změny, které jste od instalace provedli, a vymaže identitu počítače: síťová připojení, klíče hostitele, prostě vše. Zpět naběhne průvodce nastavením z prvního spuštění, připravený, aby jeho nový vlastník zadal své vlastní jméno a heslo, které také odemkne disk, pokud je šifrovaný.

Nejprve je dobré vědět tři věci:

- Funguje to obnovením základního [snímku](48-system-snapshots.md), který instalátor pořídí, takže je to k dispozici pouze na počítačích nainstalovaných z ISO Omarchy.
- Obnovení do továrního nastavení není bezpečné vymazání. Na nešifrovaném disku vaše soubory smaže a na šifrovaném změní heslo bez přešifrování toho, co tam bylo. Pokud byla data citlivá, použijte před přeinstalací a předáním počítače postup bezpečného vymazání od výrobce disku.
- Pokud jste zapnuli Secure Boot, [vypněte ho](#turn-off-secure-boot) před obnovením. Počítač, který byl kvůli Secure Bootu přesunut na systemd-boot, se vrátí ke svému původnímu zavaděči, takže jeho další vlastník si Secure Boot nastaví od začátku.

## Podpisové klíče

Každé ISO a balíček Omarchy je podepsané, takže si můžete ověřit, že to, co jste stáhli, je to, co Omarchy vydalo. Veřejný klíč pro všechny podpisy ISO a balíčky repozitáře Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ověřit na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Obsahuje ho také balíček `omarchy/omarchy-keyring`, a právě tudy se k vašemu počítači dostane jakákoli budoucí změna klíče.

Podpis pro jakoukoli verzi ISO najdete přidáním `.sig` k její URL, například `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` nebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínské edice začínají místo toho `omarchy-cn`, například `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zajišťuje, že počítač před spuštěním zkontroluje, zda jsou zavaděč (malý program, který spouští Omarchy) a jádro podepsané, takže se při startu nemůže načíst nic pozměněného. Pro každodenní používání ho nepotřebujete, ale některé hry ano, například [Fortnite](23-gaming.md#fortnite).

Funguje na většině počítačů Intel a AMD a na počítačích UEFI ARM64 s TPM 2.0, ARM SMMU a podepsaným jádrem ARM64 (`linux-omarchy-efi-signed`, například podporované notebooky Snapdragon). Není k dispozici na počítačích Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ani na počítačích ARM bez TPM 2.0 nebo bez správy klíčů UEFI Secure Boot. ZBook potřebuje náhradní řešení pro spánek, které je v rozporu se Secure Bootem.

Nejsnadněji ho nastavíte přes _Setup > Security > Secure Boot_ v nabídce Omarchy (`Super + Space`), které vás nastavením provede a po každém restartu se znovu otevře. Pokud tam tato položka nabídky není, Secure Boot na této instalaci není k dispozici. Níže uvedené kroky jsou totéž provedené ručně. Na deskách MSI zkontrolujte také předvolbu firmwaru v kroku 4 části [Zapnutí Secure Bootu](#turn-on-secure-boot).

Několik kroků probíhá v nastavení UEFI, na obrazovce nastavení firmwaru, která se dříve nazývala BIOS. `systemctl reboot --firmware-setup` restartuje rovnou do ní.

### Než začnete

Vězte, o co přijdete:

- Hibernace při zapnutém Secure Bootu nefunguje.
- Některé starší snímky nelze obnovit.

Potom zkontrolujte každou z těchto věcí:

- **Windows s BitLockerem?** Než cokoli změníte v nastavení UEFI, [pozastavte BitLocker](#windows-and-bitlocker).
- **Máte vše aktuální?** Spusťte `omarchy update` a restartujte, pokud vás k tomu vyzve.
- **Je zapnuté TPM 2.0 a IOMMU?** V nastavení UEFI zapněte **TPM 2.0**, bezpečnostní čip ve vašem počítači (často nazývaný Intel PTT nebo AMD fTPM), a **IOMMU**, které ohraničuje, k čemu v paměti mohou zařízení přistupovat (Intel VT-d nebo AMD-Vi).
- **Můžete vymazat klíče Secure Bootu?** Vaše nastavení UEFI vám to musí umožnit. Některé notebooky, například mnoho modelů Razer Blade, to neumožňují a Secure Boot zatím nemohou používat.
- **Jste stále na Limine s diskem MBR?** Než může Omarchy přepnout kvůli Secure Bootu na systemd-boot, musí disk s vaším systémovým oddílem EFI používat GPT. Přepnutí se zastaví před provedením změn, pokud najde MBR (`dos`).
- **Jaký zavaděč?** Spusťte `omarchy boot backend`. Pokud řekne `limine`, musíte místo níže uvedených kroků použít nabídku, protože nejprve přesune váš počítač na systemd-boot, zavaděč, který Secure Boot potřebuje. To vyžaduje dva restarty a nelze to vzít zpět. Přesun smaže vaše starší snímky a Windows může zmizet z nabídky spouštění, takže se před začátkem ujistěte, že vlastní nabídka spouštění vašeho počítače dokáže spustit Windows.

### Zapnutí Secure Bootu

1. Zkontrolujte, zda je váš počítač připravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Pokud nic nevypíše, jste připraveni. Pokud ohlásí problém, opravte ho (viz [Řešení potíží](#troubleshooting)) a kontrolu spusťte znovu.

2. Pokud jste už Omarchy Secure Boot nastavili a ponechali si jeho klíče, nebo své klíče spravujete pomocí `sbctl`, přeskočte ke kroku 3. Pokud spoléháte na jiné vlastní klíče Secure Bootu, zastavte se zde a poraďte se s tím, kdo tyto klíče spravuje. Jejich vymazání může zastavit spouštění jiného operačního systému. Jinak restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup`, vymažte všechny klíče Secure Bootu, jak ukazuje tabulka níže, a pak uložte a ukončete.

3. Zpět v Omarchy zaregistrujte klíče Secure Bootu:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na modelu Snapdragon X2 HP OmniBook Ultra 14 restartujte rovnou do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a před spuštěním Omarchy nastavte **Secure Boot** na **Enabled**. Při prvním spuštění bezprostředně po **Clear All Secure Boot Keys** může firmware HP nově zaregistrované klíče jednou vymazat (i při přímém vstupu do UEFI); pokud UEFI stále ukazuje **Platform Key: Not Enrolled**, ukončete bez uložení, zaregistrujte je ještě jednou a pak v UEFI povolte **Secure Boot**. Na ostatních modelech restartujte normálně.

4. Většina počítačů si po tomto kroku Secure Boot zapne sama. Pokud váš ne, zapněte ho v nastavení UEFI. Na deskách ASUS nastavte také **OS Type** na **Windows UEFI Mode**.

   Na deskách MSI, pokud vaše nastavení UEFI obsahuje možnost **Secure Boot Preset**, ujistěte se, že je nastavená na **Maximum Security**, i když se Secure Boot zapnul automaticky. Udělejte to před obnovením BitLockeru, pokud jste ho pozastavili. Předvolba **Hardware/OS Compatibility** může povolit součásti spouštění, které neprojdou kontrolou podpisu.

5. Zkontrolujte, že to funguje. Na každém řádku by mělo být `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Pokud jste pozastavili BitLocker, nabootujte do Windows a [znovu ho zapněte](#windows-and-bitlocker).

### Vymazání klíčů Secure Bootu

Zvolte možnost, která vymaže **všechny** klíče. Nevolte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy nabídek se mezi modely liší, takže pokud to nemůžete najít, podívejte se do příručky ke svému počítači.

| Značka | Kde to najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: povolte **Custom Mode**, potom **Delete All Keys**. Custom Mode nechte zapnutý. Na modelech s nabídkou _Security_ InsydeH2O (například XPS 13 DX13260) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom v _Expert Key Management_ povolte **Custom Mode** a nastavte **Delete all Keys** na **YES**; přijměte případný potvrzovací kód zobrazený při restartu. Viz [Řešení potíží](#troubleshooting). Pokud potom na stolním počítači s grafickou kartou zůstane při spuštění černá obrazovka, zapojte monitor místo toho do základní desky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na některých modelech **Reset to Setup Mode** všechny nevymaže. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypněte **Provision Factory Default Keys**, potom _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Reset to Setup Mode_. Odpovězte ne, pokud nabídne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nebo _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, potom při restartu potvrďte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** nechte zapnuté. |

### Windows a BitLocker

BitLocker je šifrování disku ve Windows a při změně nastavení spouštění může vyžadovat svůj obnovovací klíč. Pokud tedy používáte Windows s BitLockerem, při nastavování Secure Bootu ho pozastavte. (Pozastavení zde stačí. Instalace Omarchy vedle Windows je jiná: tam musí být BitLocker [zcela vypnutý](04-dual-boot-install.md#bitlocker).)

Nejprve si uložte svůj 48místný obnovovací klíč někam jinam než do tohoto počítače. Potom, než změníte jakékoli nastavení UEFI, otevřete ve Windows terminál jako správce a spusťte:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Až budete připraveni BitLocker znovu zapnout, spusťte Windows z vlastní nabídky spouštění svého počítače a v terminálu správce spusťte toto.

```powershell
manage-bde -protectors -enable C:
```

### Vypnutí Secure Bootu

1. Pokud používáte Windows s BitLockerem, [nejprve ho pozastavte](#windows-and-bitlocker).
2. Restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Disabled**.
3. Zpět v Omarchy spusťte:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Pokud jste pozastavili BitLocker, nabootujte do Windows a [znovu ho zapněte](#windows-and-bitlocker).

### Řešení potíží

| Problém | Řešení |
|---|---|
| Kontrola zmiňuje moduly DKMS | Moduly DKMS jsou ovladače, které si váš počítač sestavil sám, a Secure Boot je nemůže načíst. Odstraňte balíček `-dkms`, který uvádí, a jeho zbylou složku v `/var/lib/dkms`, nebo ho nahraďte podepsanou verzí od Omarchy, například `linux-omarchy-nvidia-open` místo `nvidia-open-dkms`. Pro ovladače Xbox spusťte `omarchy install gaming xbox-controllers`. Podepsané ovladače potřebují, aby `linux-omarchy` bylo vaše jediné jádro a aby nebylo zadržováno před aktualizacemi. |
| Chybí TPM 2.0 | Zapněte **TPM 2.0** (Intel PTT nebo AMD fTPM) v nastavení UEFI. Pokud existuje nastavení banky PCR, zvolte **SHA-256**. |
| IOMMU není k dispozici | Zapněte **Intel VT-d** nebo **AMD-Vi** v nastavení UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spusťte `sudo omarchy boot rebuild` a restartujte. |
| Chyba klíče `immutable` při registraci | Váš firmware mohl vymazat pouze jeden klíč. Pokud provádíte nastavení s novými klíči, použijte možnost, která vymaže **všechny** klíče Secure Bootu. |
| Nastavení pořád vyžaduje vymazání klíčů, nebo UEFI nabízí pouze **Audit Mode** | Na postiženém firmwaru Dell vymažte všechny klíče Secure Bootu a v UEFI zvolte **Audit Mode**. Na firmwaru XPS 13 DX13260 InsydeH2O (karta _Security_) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom v _Expert Key Management_ nastavte **Custom Mode** na **Enabled** a **Delete all Keys** na **YES** a přijměte potvrzovací kód zobrazený při restartu. Vynucování Secure Bootu zůstává vypnuté, dokud je firmware v Audit Mode. Spusťte Omarchy a otevřete _Setup > Security > Secure Boot_. Zvolte **Re-enroll Secure Boot keys**, pokud se nabízí, potom potvrďte **Enable Secure Boot now?** a postupujte podle pokynů průvodce pro restart. |
| `SecureBoot=0` po restartu | Zapněte **Secure Boot** v nastavení UEFI. Na deskách ASUS nastavte také **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Jiný nástroj, například `sbctl sign`, znovu podepsal spouštěcí soubory Omarchy. Spusťte `sudo omarchy boot secure status` a pro každou cestu uvedenou na řádku `sbctl tracking` použijte `sudo sbctl remove-file <path>`. Pokud chyba jmenuje jádro, přeinstalujte ho pomocí `sudo pacman -S linux-omarchy`. Pokud jmenuje zavaděč, spusťte `sudo pacman -S systemd-boot-omarchy-signed`. Potom spusťte `sudo omarchy boot rebuild`. Na soubory Omarchy nepoužívejte `sbctl sign`. |
| Obnovení do továrního nastavení nebo obnova snímku se odmítne spustit | Nejprve [vypněte Secure Boot](#turn-off-secure-boot). |
