# Zabezpečení

Omarchy bere zabezpečení nesmírně vážně. Má to být operační systém, se kterým můžete dělat _Skutečnou práci_ ve _Skutečném světě_, kde ztráta notebooku nemůže vést k bezpečnostní nouzi. Hned po instalaci, bez čehokoli, co byste museli nastavovat:

- **Aktuální ISO Omarchy šifruje váš systém a soubory.** Používá LUKS, standardní linuxové šifrování disku. Heslo k disku chrání vaše soubory, když se počítač ztratí nebo vám ho ukradnou. Starší instalace mohly být nastavené bez šifrování.
- **Firewall je zapnutý.** Veškerý příchozí provoz je blokovaný kromě toho mála, které domácí síť potřebuje. Viz [firewall](#the-firewall).
- **Bezpečnostní opravy přicházejí rychle.** Arch, distribuce, na které Omarchy stojí, je průběžně aktualizovaná distribuce, takže oprava jakékoli zranitelnosti je k dispozici, jakmile je zabalená. Spusťte `omarchy update` a máte ji.
- **Váš software pochází z krátkého seznamu zdrojů.** Viz [odkud váš software pochází](#where-your-software-comes-from).

Zbytek této kapitoly je o tom, co můžete změnit: vaše hesla, kdy si je počítač vyžádá, jak počítač předat dál a Secure Boot. Otisky prstů a přihlašování přes FIDO2 najdete v [hardwarovém ověřování](38-hardware-authentication.md).

## Změna hesel

Šifrovaná instalace má dvě hesla: jedno odemyká disk při startu, druhé slouží k přihlášení a `sudo`. Nastavení je udělá stejná a _Update > Password_ v menu Omarchy (`Super + Space`) mění obě společně, takže stejná zůstanou. Zeptá se na aktuální heslo k disku, pak na nové, změní heslo disku a pak nastaví vaše přihlašovací heslo tak, aby odpovídalo.

- Na počítači bez šifrování disku změní jen vaše přihlašovací heslo.
- Pokud se změna přeruší, spusťte _Update > Password_ znovu. Zeptá se na heslo, které teď disk odemyká, dokončí změnu a nastaví k němu vaše přihlašovací heslo.
- Ke změně hesla jiného šifrovaného disku spusťte v terminálu `omarchy drive password`.

## sudo bez hesla

Někdy chcete, aby `sudo` přestalo žádat o heslo, nejčastěji když za vás AI agent dělá dlouhý kus systémové práce. _Setup > Security > Passwordless Sudo_ se zeptá, na jak dlouho přístup povolit: **15 minut**, **1 hodina**, **1 den** nebo **Trvale**. Dokud je přístup aktivní, vedle ostatních indikátorů v horní liště se objeví červená výstražná ikona. Kliknutím na ni nebo opětovným spuštěním příkazu přístup vypnete. Můžete také předat vlastní počet minut (od 1 do 1440) pomocí `omarchy security passwordless sudo 30` nebo použít `omarchy security passwordless sudo permanent`.

Časově omezený přístup automaticky vyprší, včetně okamžitě po probuzení z režimu spánku, který překročil lhůtu. Restart počítače ho ukončí předčasně. Trvalý přístup přežije restarty a zůstává zapnutý, dokud ho nevypnete.

Aktualizace Omarchy může časově omezený přístup ukončit předčasně. A pokud příkaz ohlásí chybu oprávnění nebo čištění, vyřešte ji, než to zkusíte znovu: chyba neznamená, že je přístup bez hesla vypnutý.

U tohoto mějte oči otevřené: dokud je to zapnuté, cokoli běžící pod vaším uživatelem může dělat cokoli jako root, aniž by se ptalo. To je celý smysl a zároveň celé riziko.

## Přihlášení bez hesla

Některé počítače se musí spustit, aniž by u nich někdo zadával heslo k disku: vzdálený počítač, domácí server nebo takový, který jste předali agentovi. _Setup > Security > Passwordless Login_ vloží klíč, který odemyká disk, do zaváděcího obrazu, takže počítač nabootuje rovnou na plochu, pro **Další start**, **Další 3 starty** nebo **Vždy**. Probouzení ze spánku se také přestane ptát na vaše heslo. Spuštěním znovu to vypnete, což klíč z disku odstraní.

Dokud je to zapnuté, šifrování už počítač nechrání před někým, kdo si ho vezme: klíč cestuje s ním. Zapínejte to jen na tak dlouho, jak potřebujete. (K instalacím takových počítačů bez obsluhy viz [instalace bez obsluhy](06-unattended-installs.md).)

## SSH agent

Pokud má váš klíč SSH přístupovou frázi, jste o ni požádáni pokaždé, když použijete `ssh` nebo `git push`. SSH agent za vás drží odemčený klíč, takže frázi zadáte jednou. Omarchy žádného hned po instalaci nespouští, ale zapnutí je na jeden krok:

1. V menu Omarchy vyberte _Setup > Security > SSH Agent_.
2. Odhlaste se a znovu přihlaste, aby o něm věděly všechny aplikace.

Při prvním použití klíče s přístupovou frází se objeví dialog, který si ji vyžádá, s možností zapamatovat si ji v klíčence, abyste nebyli žádáni znovu.

Vypnete to výběrem _Remove > Services > SSH Agent_ a odhlášením a opětovným přihlášením.

Pokud pro klíče SSH používáte 1Password, toto nepotřebujete. 1Password má vlastního agenta.

## Firewall

Firewall je ve výchozím nastavení zapnutý a blokuje veškerý příchozí provoz, s několika výjimkami:

| Povoleno dovnitř | Proč |
| --- | --- |
| Port 53317 | Sdílení souborů [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tiskárnám a dalším zařízením ve vaší síti, aby se navzájem našly. Oznamuje tam také název vašeho počítače. |
| Ping, DHCP a zjišťování UPnP | Standardní povolení UFW, včetně získání adresy od vašeho routeru |
| Dotazy DNS z kontejnerů Dockeru | Přijímány pouze na adrese přemostění Dockeru (172.17.0.1), vlastním resolveru počítače, ze soukromých rozsahů adres, které Docker svým kontejnerům přiděluje |

Další dvě věci jsou uzamčené, u kterých byste možná čekali, že budou otevřené:

- **SSH je vypnuté**, dokud ho nezapnete přes _Setup > Security > SSHD_, což autorizuje váš klíč SSH, vypne přihlašování heslem a teprve potom otevře port 22 (s omezením rychlosti proti útokům hrubou silou).
- **Docker nemůže omylem otevřít porty do světa.** Omarchy používá nastavení [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontejnery nebyly vystavené.

## Odkud pochází váš software

Ve výchozím nastavení Omarchy spoléhá pouze na balíčky z vlastních repozitářů Archu core/extra/multilib (na strojích ARM z repozitářů Arch Linux ARM) a z vlastního repozitáře Omarchy Package Repository. Software z AUR instalovat můžete, ale základní instalace to nedělá. Jen několik volitelných instalací, například prohlížeče třetích stran, čerpá z AUR.

Distribuční infrastruktura Omarchy (ISO, balíčky Omarchy, zrcadlo Archu) je hostovaná na CDN Cloudflare, za její ochranou proti DDoS, která ji udržuje dostupnou. Vše je podepsané, viz [podpisové klíče](#signing-keys).

## Předání počítače, který jste už používali

Pokud svůj počítač předáváte někomu jinému, nemusíte ho přeinstalovávat. Spusťte v menu Omarchy _Remove > Factory Reset_, potvrďte napsáním `reset`, na vyzvání zadejte heslo šifrování disku a restartujte.

To smaže každý uživatelský účet a vše v `/home`, zahodí všechny balíčky a systémové změny, které jste od instalace udělali, a vymaže identitu počítače: síťová připojení, klíče hostitele, prostě vše. Po restartu se objeví průvodce nastavením z prvního spuštění, připravený, aby nový vlastník zadal vlastní jméno a heslo, které také odemkne disk, pokud je šifrovaný.

Než to uděláte, vězte tři věci:

- Funguje to obnovením výchozího [snímku](48-system-snapshots.md), který instalátor pořídí, takže je to dostupné pouze na počítačích nainstalovaných z ISO Omarchy.
- Obnovení do továrního nastavení není bezpečné vymazání. Na nešifrovaném disku vaše soubory smaže a na šifrovaném změní heslo, aniž by přešifrovalo to, co tam bylo. Pokud byla data citlivá, použijte před přeinstalací a předáním počítače postup bezpečného vymazání od výrobce disku.
- Pokud jste zapnuli Secure Boot, před obnovením ho [vypněte](#turn-off-secure-boot). Počítač, který byl kvůli Secure Boot přesunut na systemd-boot, se vrátí k původnímu zavaděči, takže si jeho další vlastník Secure Boot nastaví od začátku.

## Podpisové klíče

Každé ISO a balíček Omarchy je podepsaný, takže si můžete ověřit, že to, co jste stáhli, je to, co Omarchy vydalo. Veřejný klíč pro všechny podpisy ISO a balíčky z repozitáře Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ověřit na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Obsahuje ho také balíček `omarchy/omarchy-keyring`, přes který se k vám dostane případná budoucí změna klíče.

Podpis pro jakoukoli verzi ISO najdete přidáním `.sig` k její URL, například `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` nebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínské edice začínají místo toho `omarchy-cn`, například `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zajistí, že váš počítač před spuštěním zkontroluje, zda jsou zavaděč (malý program, který spouští Omarchy) a jádro podepsané, takže se při startu nemůže načíst nic, s čím bylo manipulováno. Pro každodenní používání ho nepotřebujete, ale některé hry ano, například [Fortnite](23-gaming.md#fortnite).

Funguje na většině počítačů s Intel a AMD a na strojích UEFI ARM64 s TPM 2.0, ARM SMMU a podepsaným jádrem ARM64 (`linux-omarchy-efi-signed`, například podporované notebooky Snapdragon). Není dostupný na počítačích Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ani na strojích ARM bez TPM 2.0 nebo bez správy klíčů UEFI Secure Boot. ZBook potřebuje náhradní řešení pro spánek, které je v konfliktu se Secure Boot.

Nejjednodušší způsob nastavení je _Setup > Security > Secure Boot_ v menu Omarchy (`Super + Space`), které vás provede vším níže a po každém restartu se znovu otevře. Pokud tam tato položka menu není, Secure Boot na této instalaci není dostupný. Kroky níže dělají ručně totéž.

Několik kroků probíhá v nastavení UEFI, obrazovce nastavení firmwaru, která se dříve nazývala BIOS. Příkaz `systemctl reboot --firmware-setup` restartuje rovnou do ní.

### Než začnete

Vězte, o co přijdete:

- Hibernace nefunguje, když je Secure Boot zapnutý.
- Některé starší snímky nelze obnovit.

Pak zkontrolujte každou z těchto věcí:

- **Windows s BitLockerem?** Před změnou čehokoli v nastavení UEFI [pozastavte BitLocker](#windows-and-bitlocker).
- **Máte vše aktuální?** Spusťte `omarchy update` a na vyzvání restartujte.
- **Jsou TPM 2.0 a IOMMU zapnuté?** V nastavení UEFI zapněte **TPM 2.0**, bezpečnostní čip ve vašem počítači (často nazývaný Intel PTT nebo AMD fTPM), a **IOMMU**, které ohraničuje, kam zařízení mohou v paměti sahat (Intel VT-d nebo AMD-Vi).
- **Můžete vymazat klíče Secure Boot?** Nastavení UEFI vám to musí dovolit. Některé notebooky, jako mnohé Razer Blade, to nedovolují a Secure Boot zatím používat nemohou.
- **Stále používáte Limine s diskem MBR?** Než Omarchy může kvůli Secure Boot přepnout na systemd-boot, musí disk obsahující váš systémový oddíl EFI používat GPT. Přepnutí se zastaví před provedením změn, pokud najde MBR (`dos`).
- **Který zavaděč?** Spusťte `omarchy boot backend`. Pokud řekne `limine`, musíte použít menu místo kroků níže, protože nejprve váš počítač přesune na systemd-boot, zavaděč, který Secure Boot potřebuje. To vyžaduje dva restarty a nelze to vrátit. Přesun smaže vaše starší snímky a Windows může zmizet ze spouštěcího menu, takže než začnete, ujistěte se, že vlastní spouštěcí menu vašeho počítače dokáže Windows spustit.

### Zapnutí Secure Boot

1. Zkontrolujte, zda je váš počítač připravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Pokud nic nevypíše, jste připraveni. Pokud ohlásí problém, opravte ho (viz [Řešení potíží](#troubleshooting)) a kontrolu spusťte znovu.

2. Pokud jste už Omarchy Secure Boot nastavili a klíče si ponechali, nebo své klíče spravujete pomocí `sbctl`, přejděte ke kroku 3. Pokud spoléháte na jiné vlastní klíče Secure Boot, zastavte se zde a poraďte se s tím, kdo tyto klíče spravuje. Jejich vymazání může jinému operačnímu systému zabránit v bootování. Jinak restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup`, vymažte všechny klíče Secure Boot, jak ukazuje tabulka níže, pak uložte a ukončete.

3. Zpět v Omarchy zaregistrujte klíče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 restartujte rovnou do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a před bootováním Omarchy nastavte **Secure Boot** na **Enabled**. Při prvním startu bezprostředně po **Clear All Secure Boot Keys** může firmware HP nově zaregistrované klíče jednou vymazat (i při přímém vstupu do UEFI); pokud UEFI stále ukazuje **Platform Key: Not Enrolled**, ukončete bez uložení, zaregistrujte klíče ještě jednou a pak v UEFI zapněte **Secure Boot**. Na ostatních modelech restartujte normálně.

4. Většina počítačů po tomto Secure Boot zapne sama. Pokud ten váš ne, zapněte ho v nastavení UEFI. Na deskách ASUS nastavte také **OS Type** na **Windows UEFI Mode**.

5. Zkontrolujte, že to funguje. Každý řádek by měl říkat `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Pokud jste pozastavili BitLocker, nabootujte do Windows a [znovu ho zapněte](#windows-and-bitlocker).

### Vymazání klíčů Secure Boot

Zvolte možnost, která vymaže **všechny** klíče. Nevolte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy v menu se mezi modely liší, takže pokud ji nemůžete najít, podívejte se do příručky k vašemu počítači.

| Značka | Kde to najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: zapněte **Custom Mode**, pak **Delete All Keys**. Režim Custom Mode nechte zapnutý. Pokud poté na stolním počítači s grafickou kartou zůstane při startu černá obrazovka, zapojte monitor místo toho do základní desky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na některých modelech **Reset to Setup Mode** nevymaže všechny. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, pak _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypněte **Provision Factory Default Keys**, pak _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, pak _Key Management > Reset to Setup Mode_. Odpovězte ne, pokud nabídne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, pak _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nebo _Boot Options_ u OmniBook): **Clear All Secure Boot Keys**, pak při restartu potvrďte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Nechte **Enforce Secure Boot** zapnuté. |

### Windows a BitLocker

BitLocker je šifrování disku ve Windows a může požadovat svůj obnovovací klíč, když se změní nastavení bootování. Takže pokud používáte také Windows s BitLockerem, pozastavte ho, zatímco nastavujete Secure Boot. (Pozastavení zde stačí. Instalace Omarchy vedle Windows je jiná: pro ni musí být BitLocker [zcela vypnutý](04-dual-boot-install.md#bitlocker).)

Nejprve si 48místný obnovovací klíč uložte někam jinam než do tohoto počítače. Pak před změnou jakéhokoli nastavení UEFI otevřete ve Windows terminál jako správce a spusťte:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Až budete připraveni BitLocker znovu zapnout, spusťte Windows z vlastního spouštěcího menu vašeho počítače a v terminálu správce spusťte toto.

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
| Kontrola zmiňuje moduly DKMS | Moduly DKMS jsou ovladače, které si váš počítač sestavil sám, a Secure Boot je nemůže načíst. Odeberte balíček `-dkms`, který jmenuje, a jeho zbylou složku v `/var/lib/dkms`, nebo ho nahraďte podepsanou verzí Omarchy, například `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Pro ovladače Xbox spusťte `omarchy install gaming xbox-controllers`. Podepsané ovladače vyžadují, aby `linux-omarchy` bylo vaším jediným jádrem a nebylo pozdržováno před aktualizacemi. |
| Chybí TPM 2.0 | Zapněte **TPM 2.0** (Intel PTT nebo AMD fTPM) v nastavení UEFI. Pokud tam je nastavení banky PCR, zvolte **SHA-256**. |
| IOMMU není dostupná | Zapněte **Intel VT-d** nebo **AMD-Vi** v nastavení UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spusťte `sudo omarchy boot rebuild` a restartujte. |
| Chyba klíče `immutable` při registraci | Váš firmware možná vymazal jen jeden klíč. Pokud nastavujete s novými klíči, použijte možnost, která vymaže **všechny** klíče Secure Boot. |
| `SecureBoot=0` po restartu | Zapněte **Secure Boot** v nastavení UEFI. Na deskách ASUS nastavte také **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Jiný nástroj, například `sbctl sign`, znovu podepsal spouštěcí soubory Omarchy. Spusťte `sudo omarchy boot secure status` a pro každou cestu uvedenou na řádku `sbctl tracking` použijte `sudo sbctl remove-file <path>`. Pokud chyba jmenuje jádro, přeinstalujte ho pomocí `sudo pacman -S linux-omarchy`. Pokud jmenuje zavaděč, spusťte `sudo pacman -S systemd-boot-omarchy-signed`. Pak spusťte `sudo omarchy boot rebuild`. Nepoužívejte `sbctl sign` na soubory Omarchy. |
| Obnovení do továrního nastavení nebo obnovení snímku se odmítá spustit | Nejprve [vypněte Secure Boot](#turn-off-secure-boot). |
