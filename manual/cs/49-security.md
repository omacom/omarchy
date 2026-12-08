# Bezpečnost

Omarchy bere bezpečnost mimořádně vážně. Má to být operační systém, se kterým můžete dělat _Skutečnou práci_ ve _Skutečném světě_, kde ztráta notebooku nemůže vést k bezpečnostní nouzi. Hned po instalaci, aniž byste museli cokoli nastavovat:

- **Aktuální ISO Omarchy šifruje váš systém i soubory.** Používá LUKS, standardní linuxové šifrování disku. Vaše heslo k disku chrání vaše soubory, pokud počítač ztratíte nebo vám ho ukradnou. Starší instalace mohly být nastaveny bez šifrování.
- **Firewall je zapnutý.** Veškerý příchozí provoz je blokován kromě toho mála, které domácí síť potřebuje. Viz [firewall](#the-firewall).
- **Bezpečnostní opravy přicházejí rychle.** Arch, distribuce, na které je Omarchy postavené, je průběžně aktualizovaná distribuce, takže oprava jakékoli zranitelnosti je k dispozici, jakmile je zabalená. Spusťte `omarchy update` a máte ji.
- **Váš software pochází z krátkého seznamu zdrojů.** Viz [odkud váš software pochází](#where-your-software-comes-from).

Zbytek této kapitoly je o tom, co můžete změnit: vaše hesla, kdy si je počítač vyžádá, jak počítač předat dál a Secure Boot. Přihlášení otiskem prstu a pomocí FIDO2 viz [hardwarové ověřování](38-hardware-authentication.md).

## Změna hesel

Šifrovaná instalace má dvě hesla: jedno odemyká disk při spuštění, druhé slouží k přihlášení a pro `sudo`. Nastavení je vytvoří stejná a _Aktualizace > Heslo_ v nabídce Omarchy (`Super + Space`) mění obě společně, takže stejná zůstanou. Vyžádá si aktuální heslo k disku, potom nové, změní heslo disku a poté nastaví vaše přihlašovací heslo tak, aby se shodovalo.

- Na počítači bez šifrování disku změní pouze vaše přihlašovací heslo.
- Pokud se změna přeruší, spusťte _Aktualizace > Heslo_ znovu. Vyžádá si heslo, které nyní disk odemyká, dokončí změnu a nastaví podle něj vaše přihlašovací heslo.
- Chcete-li změnit heslo jiného šifrovaného disku, spusťte v terminálu `omarchy drive password`.

## Sudo bez hesla

Někdy chcete, aby `sudo` přestalo žádat o heslo, nejčastěji když za vás agent AI vykonává dlouhý úsek systémové práce. _Nastavení > Zabezpečení > Sudo bez hesla_ se zeptá, na jak dlouho chcete přístup povolit: **15 minut**, **1 hodina**, **1 den** nebo **Trvale**. Dokud je přístup aktivní, zobrazuje se v horní liště vedle ostatních indikátorů červená varovná ikona. Kliknutím na ni nebo opětovným spuštěním příkazu přístup vypnete. Můžete také zadat vlastní počet minut (od 1 do 1440) příkazem `omarchy security passwordless sudo 30` nebo použít `omarchy security passwordless sudo permanent`.

Časově omezený přístup vyprší automaticky, včetně okamžitě po probuzení z režimu spánku, který překročil termín. Restartování počítače ho ukončí předčasně. Trvalý přístup přežije restarty a zůstává zapnutý, dokud ho nevypnete.

Aktualizace Omarchy může časově omezený přístup ukončit předčasně. A pokud příkaz ohlásí chybu autorizace nebo čištění, vyřešte ji, než to zkusíte znovu: chyba neznamená, že je přístup bez hesla vypnutý.

Buďte v tomto ohledu střízliví: dokud je to zapnuté, cokoli běžící pod vaším uživatelem může bez dotazu dělat cokoli jako root. To je celý smysl a zároveň celé riziko.

## Přihlášení bez hesla

Některé počítače se musí spustit, aniž by u nich někdo zadával heslo k disku: vzdálený počítač, domácí server nebo počítač, který jste předali agentovi. _Nastavení > Zabezpečení > Přihlášení bez hesla_ vloží klíč, který odemyká disk, do spouštěcího obrazu, takže se počítač spustí rovnou na plochu, pro **Další spuštění**, **Další 3 spuštění** nebo **Vždy**. Také probuzení ze spánku přestane žádat o vaše heslo. Opětovným spuštěním to vypnete, čímž se klíč z disku odstraní.

Dokud je to zapnuté, šifrování už počítač nechrání před někým, kdo si ho vezme: klíč cestuje s ním. Zapínejte to jen na tak dlouho, jak potřebujete. (Bezobslužné instalace takových počítačů viz [bezobslužné instalace](06-unattended-installs.md).)

## Klíče SSH

Každý počítač s TPM, bezpečnostním čipem zabudovaným do většiny notebooků od roku 2016, může mít vlastní klíč SSH vázaný na tento čip. Mezi vašimi počítači se nikdy nekopíruje nic tajného a ztráta notebooku znamená odstranění jednoho klíče. Spuštěním `omarchy security ssh key` zobrazíte veřejný klíč tohoto počítače. Poprvé se jeden vytvoří.

Klíč funguje bez přístupové fráze i bez výzvy a jeho soubor je na jakémkoli jiném počítači k ničemu, takže ho nelze zkopírovat a použít jinde. Program běžící pod vaším uživatelem na tomto počítači ho přesto může používat, dokud běží. Klíče TPM jsou ECDSA, nikoli Ed25519, což GitHub i OpenSSH přijímají.

Počítač bez TPM, například Mac s Apple Silicon, žádný klíč od Omarchy nedostane. Přineste si vlastní, s přístupovou frází.

Chcete-li klíč používat mezi svými počítači, přihlaste se pomocí `gh auth login`, aby se v nabídce SSH zobrazily možnosti Publish a Revoke.

1. Na každém počítači vyberte _Nastavení > Zabezpečení > SSH > Publikovat klíč SSH na GitHub_ nebo spusťte `omarchy security ssh publish`. Klíč vytvoří, pokud ještě žádný není, zkopíruje ho a otevře stránku GitHubu pro jeho přidání. Pojmenujte ho názvem počítače, abyste je od sebe rozeznali. Právě to vám také umožňuje `git push` přes SSH.
2. Na počítači, ke kterému se chcete přihlašovat, vyberte _Nastavení > Zabezpečení > SSH > Povolit přihlášení přes SSH_ a zvolte načtení svých klíčů z GitHubu.
3. Když přidáte nebo vyřadíte počítač, vyberte _Nastavení > Zabezpečení > SSH > Synchronizovat klíče SSH z GitHubu_ (nebo spusťte `omarchy security ssh sync`) na počítačích, ke kterým se přihlašujete. Přidá od té doby publikované klíče a odstraní ty, které jste z GitHubu smazali. Klíče, které jste přidali ručně, ponechá bez povšimnutí. Každý účet je připnutý ke svému ID účtu GitHub, takže pokud vaše uživatelské jméno někdy převezme někdo jiný, synchronizace odmítne jeho klíče pustit dovnitř, místo aby je vpustila. Po přejmenování vlastního účtu synchronizujte nové jméno.

Chcete-li počítač vyřadit nebo odříznout ztracený počítač, vyberte _Nastavení > Zabezpečení > SSH > Revokovat klíč SSH na GitHubu_ (nebo spusťte `omarchy security ssh revoke`). Otevře stránku GitHubu s vašimi klíči a zobrazí otisk tohoto počítače, abyste mohli smazat ten správný, a poté proveďte synchronizaci jako v kroku 3. Pokud smažete poslední klíč na svém účtu GitHub, synchronizace odmítne provést změnu, místo aby vás uzamkla venku, takže odeberte jeho řádek `github:` z `~/.ssh/authorized_keys` ručně.

Pokud už má každý klíč na synchronizovaném účtu místní omezení SSH, synchronizace zaznamená jeho ID účtu GitHub do komentáře `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstraněním tohoto komentáře synchronizaci zastavíte a své omezené klíče si ponecháte.

GitHub odstraňuje klíče, které u něj nebyly použity rok. Počítač, který se přihlašuje pouze k vašim ostatním počítačům, takto zmizí a příští synchronizace mu odstraní přístup.

## Agent SSH

Na počítači s TPM provozuje Omarchy hned po instalaci agenta SSH: agenta TPM, který drží klíč tohoto počítače. Ostatní klíče, které přidáte pomocí `ssh-add`, jdou dál do vlastního agenta OpenSSH za ním, takže jeden agent obslouží oba a přístupovou frázi klíče zadáváte jednou za přihlášení.

Pokud jste si dříve nastavili staršího agenta gcr, Omarchy ho ponechalo bez povšimnutí. Přechod provedete výběrem _Nastavení > Zabezpečení > SSH > Přepnout SSH na TPM_ a poté se odhlaste a znovu přihlaste. Vytvoří klíč tohoto počítače, a pokud `~/.ssh/config` posílá ssh do gcr, nasměruje tento řádek na agenta TPM a ponechá starý soubor jako `~/.ssh/config.bak`. Po každém přihlášení spusťte `ssh-add path/to/private-key`, abyste odemkli klíč, který gcr dříve odemykal z vaší klíčenky.

Pokud pro SSH používáte 1Password, jeho řádek `IdentityAgent` v `~/.ssh/config` posílá ssh mimo klíč tohoto počítače a `omarchy security ssh key` to říká. Odeberte tento řádek, abyste používali klíč TPM, nebo si ponechte oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` ukazuje, jak umožnit agentovi TPM dosáhnout i na klíče 1Password.

## Firewall

Firewall je ve výchozím nastavení zapnutý a blokuje veškerý příchozí provoz, s několika výjimkami:

| Povolený příchozí provoz | Důvod |
| --- | --- |
| Port 53317 | Sdílení souborů [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tiskárnám a dalším zařízením ve vaší síti najít se navzájem. Oznamuje tam také název vašeho počítače. |
| Ping, DHCP a UPnP discovery | Standardní povolené položky UFW, včetně získání adresy od vašeho routeru |
| Dotazy DNS z kontejnerů Dockeru | Přijímány pouze na adrese přemostění Dockeru (172.17.0.1), vlastním resolveru počítače, z rozsahů soukromých adres, které Docker přiděluje svým kontejnerům |

Další dvě věci jsou uzamčeny, i když byste možná čekali, že budou otevřené:

- **SSH je vypnuté**, dokud ho nezapnete přes _Nastavení > Zabezpečení > SSH > Povolit přihlášení přes SSH_, což autorizuje váš klíč SSH, vypne přihlašování heslem a teprve poté otevře port 22 (s omezením rychlosti proti útokům hrubou silou). _Zastavit přihlášení přes SSH_ ve stejné nabídce ho zase vypne.
- **Docker nemůže omylem otevřít porty světu.** Omarchy používá nastavení [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontejnery nebyly vystaveny.

## Odkud pochází váš software

Ve výchozím nastavení se Omarchy spoléhá pouze na balíčky z vlastních repozitářů Archu core/extra/multilib (na počítačích ARM z repozitářů Arch Linux ARM) a z vlastního Omarchy Package Repository. Software z AUR instalovat můžete, ale základní instalace to nedělá. Z AUR čerpá jen několik volitelných instalací, například prohlížeče třetích stran.

Distribuční infrastruktura Omarchy (ISO, balíčky Omarchy, zrcadlo Archu) je hostována na CDN Cloudflare za jeho ochranou proti DDoS, která ji udržuje dostupnou. Vše je podepsáno, viz [podpisové klíče](#signing-keys).

## Předání počítače, který jste už používali

Pokud svůj počítač předáváte někomu jinému, nemusíte ho přeinstalovávat. Spusťte _Odebrat > Obnovení do továrního nastavení_ v nabídce Omarchy, potvrďte zadáním `reset`, na výzvu zadejte heslo pro šifrování disku a restartujte počítač.

Tím se smaže každý uživatelský účet a vše v `/home`, zahodí se všechny balíčky a systémové změny, které jste od instalace provedli, a vymaže se identita počítače: síťová připojení, klíče hostitele a všechno ostatní. Zpět se spustí průvodce nastavením z prvního spuštění, připravený, aby nový majitel zadal své vlastní jméno a heslo, které také odemkne disk, pokud je šifrovaný.

Nejprve byste měli vědět tři věci:

- Funguje to obnovením základního [snímku](48-system-snapshots.md), který instalátor pořídí, takže je to dostupné pouze na počítačích nainstalovaných z ISO Omarchy.
- Obnovení do továrního nastavení není bezpečné vymazání. Na nešifrovaném disku smaže vaše soubory a na šifrovaném změní heslo, aniž by přešifrovalo to, co tam bylo. Pokud byla data citlivá, použijte před přeinstalací a předáním počítače postup bezpečného vymazání od výrobce disku.
- Pokud jste zapnuli Secure Boot, před obnovením ho [vypněte](#turn-off-secure-boot). Počítač, který byl kvůli Secure Boot převeden na systemd-boot, se vrátí k původnímu zavaděči, takže si jeho další majitel nastaví Secure Boot od začátku.

## Podpisové klíče

Každé ISO a balíček Omarchy je podepsáno, takže si můžete ověřit, že to, co jste stáhli, je to, co Omarchy zveřejnilo. Veřejný klíč pro všechny podpisy ISO a balíčky repozitáře Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ověřit na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Obsahuje ho také balíček `omarchy/omarchy-keyring` a právě tak se k vašemu počítači dostane jakákoli budoucí změna klíče.

Podpis pro jakékoli vydání ISO najdete přidáním `.sig` k jeho URL, například `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` nebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínské edice místo toho začínají na `omarchy-cn`, například `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zajistí, že počítač před spuštěním zkontroluje, zda jsou zavaděč (malý program, který spouští Omarchy) a jádro podepsané, takže se při spuštění nemůže načíst nic pozměněného. Pro každodenní používání ho nepotřebujete, ale některé hry ano, například [Fortnite](23-gaming.md#fortnite).

Funguje na většině počítačů Intel a AMD a na počítačích UEFI ARM64 s TPM 2.0, ARM SMMU a podepsaným jádrem ARM64 (`linux-omarchy-efi-signed`, například podporované notebooky Snapdragon). Není k dispozici na počítačích Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ani na počítačích ARM bez TPM 2.0 nebo správy klíčů UEFI Secure Boot. ZBook potřebuje náhradní řešení pro spánek, které je v rozporu se Secure Boot.

Nejjednodušší způsob nastavení je _Nastavení > Zabezpečení > Secure Boot_ v nabídce Omarchy (`Super + Space`), které vás provede vším níže a po každém restartu se znovu otevře. Pokud tam tato položka nabídky není, Secure Boot není na této instalaci k dispozici. Níže uvedené kroky jsou totéž provedené ručně.

Několik kroků se odehrává v nastavení UEFI, obrazovce nastavení firmwaru, které se dříve říkalo BIOS. `systemctl reboot --firmware-setup` restartuje počítač přímo do ní.

### Než začnete

Vězte, o co přijdete:

- Hibernace nefunguje, dokud je Secure Boot zapnutý.
- Některé starší snímky nelze obnovit.

Poté zkontrolujte každou z těchto věcí:

- **Windows s BitLockerem?** Před změnou čehokoli v nastavení UEFI [pozastavte BitLocker](#windows-and-bitlocker).
- **Máte vše aktuální?** Spusťte `omarchy update` a restartujte počítač, pokud vás k tomu vyzve.
- **Je zapnuté TPM 2.0 a IOMMU?** V nastavení UEFI zapněte **TPM 2.0**, bezpečnostní čip ve vašem počítači (často nazývaný Intel PTT nebo AMD fTPM), a **IOMMU**, které ohraničuje, kam mohou zařízení v paměti dosáhnout (Intel VT-d nebo AMD-Vi).
- **Můžete vymazat klíče Secure Boot?** Vaše nastavení UEFI to musí umožňovat. Některé notebooky, například mnohé Razer Blades, to neumí a Secure Boot zatím nemohou používat.
- **Stále používáte Limine s diskem MBR?** Než může Omarchy kvůli Secure Boot přepnout na systemd-boot, musí disk obsahující systémový oddíl EFI používat GPT. Přepnutí se zastaví před provedením změn, pokud najde MBR (`dos`).
- **Který zavaděč?** Spusťte `omarchy boot backend`. Pokud řekne `limine`, musíte místo níže uvedených kroků použít nabídku, protože nejprve převede váš počítač na systemd-boot, zavaděč, který Secure Boot potřebuje. To vyžaduje dva restarty a nelze to vrátit zpět. Přesun smaže vaše starší snímky a Windows mohou zmizet ze spouštěcí nabídky, takže se před začátkem ujistěte, že vlastní spouštěcí nabídka počítače umí Windows spustit.

### Zapnutí Secure Boot

1. Zkontrolujte, zda je váš počítač připravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Pokud nic nevypíše, jste připraveni. Pokud ohlásí problém, opravte ho (viz [řešení potíží](#troubleshooting)) a spusťte kontrolu znovu.

2. Pokud jste už Omarchy Secure Boot nastavili a ponechali si jeho klíče, nebo své klíče spravujete pomocí `sbctl`, přeskočte na krok 3. Pokud se spoléháte na jiné vlastní klíče Secure Boot, zastavte se zde a poraďte se s tím, kdo tyto klíče spravuje. Jejich vymazání může zastavit spouštění jiného operačního systému. Jinak restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup`, vymažte všechny klíče Secure Boot, jak je uvedeno v tabulce níže, poté nastavení uložte a ukončete.

3. Zpět v Omarchy zaregistrujte klíče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 restartujte přímo do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a před spuštěním Omarchy nastavte **Secure Boot** na **Enabled**. Při prvním spuštění bezprostředně po **Clear All Secure Boot Keys** může firmware HP nově zaregistrované klíče jednou vymazat (i při přímém vstupu do UEFI); pokud UEFI stále zobrazuje **Platform Key: Not Enrolled**, ukončete ho bez uložení, zaregistrujte klíče ještě jednou a poté v UEFI povolte **Secure Boot**. Na ostatních modelech restartujte obvyklým způsobem.

4. Většina počítačů po tomto kroku Secure Boot zapne sama. Pokud váš ne, zapněte ho v nastavení UEFI. Na deskách ASUS také nastavte **OS Type** na **Windows UEFI Mode**.

5. Zkontrolujte, že to funguje. Každý řádek by měl říkat `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Pokud jste pozastavili BitLocker, spusťte Windows a [znovu ho zapněte](#windows-and-bitlocker).

### Vymazání klíčů Secure Boot

Zvolte možnost, která vymaže **všechny** klíče. Nevolte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy nabídek se mezi modely liší, takže pokud položku nemůžete najít, podívejte se do příručky k vašemu počítači.

| Značka | Kde to najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: zapněte **Custom Mode**, poté **Delete All Keys**. Ponechte Custom Mode zapnutý. Pokud poté obrazovka stolního počítače s grafickou kartou zůstane při spuštění černá, zapojte místo toho monitor do základní desky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. U některých modelů **Reset to Setup Mode** nevymaže všechny. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, poté _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypněte **Provision Factory Default Keys**, poté _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, poté _Key Management > Reset to Setup Mode_. Pokud nabídne **Reset without saving**, odpovězte ne. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, poté _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nebo _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, poté při restartu potvrďte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Ponechte **Enforce Secure Boot** zapnuté. |

### Windows a BitLocker

BitLocker je šifrování disku ve Windows a může vyžadovat obnovovací klíč, když se změní nastavení spouštění. Pokud tedy používáte také Windows s BitLockerem, během nastavování Secure Boot ho pozastavte. (Pozastavení zde stačí. Instalace Omarchy vedle Windows je jiná: pro ni musí být BitLocker [úplně vypnutý](04-dual-boot-install.md#bitlocker).)

Nejprve si uložte svůj 48místný obnovovací klíč někam jinam než na tento počítač. Poté, než změníte jakékoli nastavení UEFI, otevřete ve Windows terminál jako správce a spusťte:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Až budete připraveni BitLocker znovu zapnout, spusťte Windows z vlastní spouštěcí nabídky počítače a spusťte toto v terminálu správce.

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

4. Pokud jste pozastavili BitLocker, spusťte Windows a [znovu ho zapněte](#windows-and-bitlocker).

### Řešení potíží

| Problém | Řešení |
|---|---|
| Kontrola zmiňuje moduly DKMS | Moduly DKMS jsou ovladače, které si váš počítač sestavil sám, a Secure Boot je nemůže načíst. Odeberte balíček `-dkms`, který uvádí, a jeho zbylou složku ve `/var/lib/dkms`, nebo ho nahraďte podepsanou verzí Omarchy, například `linux-omarchy-nvidia-open` místo `nvidia-open-dkms`. Pro ovladače Xbox spusťte `omarchy install gaming xbox-controllers`. Podepsané ovladače potřebují, aby `linux-omarchy` bylo vaším jediným jádrem a nebylo pozastaveno před aktualizacemi. |
| Chybí TPM 2.0 | V nastavení UEFI zapněte **TPM 2.0** (Intel PTT nebo AMD fTPM). Pokud existuje nastavení banky PCR, zvolte **SHA-256**. |
| IOMMU není k dispozici | V nastavení UEFI zapněte **Intel VT-d** nebo **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Spusťte `sudo omarchy boot rebuild` a restartujte počítač. |
| Chyba klíče `immutable` během registrace | Váš firmware mohl vymazat pouze jeden klíč. Pokud nastavujete nové klíče, použijte možnost, která vymaže **všechny** klíče Secure Boot. |
| `SecureBoot=0` po restartu | V nastavení UEFI zapněte **Secure Boot**. Na deskách ASUS také nastavte **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Jiný nástroj, například `sbctl sign`, znovu podepsal spouštěcí soubory Omarchy. Spusťte `sudo omarchy boot secure status` a pro každou cestu uvedenou na řádku `sbctl tracking` použijte `sudo sbctl remove-file <path>`. Pokud chyba uvádí jádro, přeinstalujte ho pomocí `sudo pacman -S linux-omarchy`. Pokud uvádí zavaděč, spusťte `sudo pacman -S systemd-boot-omarchy-signed`. Poté spusťte `sudo omarchy boot rebuild`. Nepoužívejte `sbctl sign` na soubory Omarchy. |
| Obnovení do továrního nastavení nebo obnovení snímku odmítne spuštění | Nejprve [vypněte Secure Boot](#turn-off-secure-boot). |
