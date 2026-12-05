# Zabezpečení

Omarchy bere zabezpečení nesmírně vážně. Toto má být operační systém, který můžete používat k _Real Work_ v _Real World_, kde ztráta laptopu nemůže vést k bezpečnostní nouzi. Hned po instalaci, aniž byste museli cokoli nastavovat:

- **Aktuální ISO Omarchy šifruje váš systém i soubory.** Používá LUKS, standardní linuxové šifrování disku. Heslo k disku chrání vaše soubory, pokud počítač ztratíte nebo vám ho ukradnou. Starší instalace mohly být nastavené bez šifrování.
- **Firewall je zapnutý.** Veškerý příchozí provoz je blokovaný kromě toho mála, které domácí síť potřebuje. Viz [firewall](#the-firewall).
- **Opravy zabezpečení přicházejí rychle.** Arch, distribuce, na které Omarchy stojí, je průběžně aktualizovaná distribuce, takže oprava jakékoli zranitelnosti je dostupná, jakmile je zabalená. Stačí spustit `omarchy update` a máte ji.
- **Váš software pochází z krátkého seznamu zdrojů.** Viz [odkud váš software pochází](#where-your-software-comes-from).

Zbytek této kapitoly je o tom, co můžete změnit: vaše hesla, kdy si je stroj vyžádá, jak stroj předat dál a Secure Boot. Přihlášení otiskem prstu a FIDO2 viz [hardwarové ověřování](38-hardware-authentication.md).

## Změna hesel

Zašifrovaná instalace má dvě hesla: jedno odemyká disk při startu, druhé slouží k přihlášení a `sudo`. Při nastavení se nastaví stejná a _Update > Password_ v nabídce Omarchy (`Super + Space`) je mění obě najednou, takže zůstanou stejná. Zeptá se na aktuální heslo k disku, pak na nové, změní heslo disku a poté k němu přizpůsobí vaše přihlašovací heslo.

- Na stroji bez šifrování disku změní jen vaše přihlašovací heslo.
- Pokud je změna přerušena, spusťte _Update > Password_ znovu. Zeptá se na heslo, které nyní odemyká disk, změnu dokončí a nastaví k němu vaše přihlašovací heslo.
- Chcete-li změnit heslo jiného zašifrovaného disku, spusťte v terminálu `omarchy drive password`.

## sudo bez hesla

Někdy chcete, aby `sudo` přestalo žádat o heslo, nejčastěji když za vás AI agent dělá dlouhý úsek systémové práce. _Setup > Security > Passwordless Sudo_ se zeptá, na jak dlouho přístup povolit: **15 minut**, **1 hodina**, **1 den**, nebo **Trvale**. Dokud je přístup aktivní, objeví se vedle ostatních indikátorů v horní liště červená výstražná ikona. Kliknutím na ni nebo opětovným spuštěním příkazu přístup vypnete. Můžete také zadat vlastní počet minut (od 1 do 1440) pomocí `omarchy sudo passwordless 30`, nebo použít `omarchy sudo passwordless permanent`.

Časově omezený přístup automaticky vyprší, a to i okamžitě po probuzení z režimu spánku, který překročil lhůtu. Restart počítače jej ukončí předčasně. Trvalý přístup přežije restarty a zůstává zapnutý, dokud jej nevypnete.

Aktualizace Omarchy může časově omezený přístup ukončit předčasně. A pokud příkaz nahlásí chybu autorizace nebo čištění, vyřešte ji, než to zkusíte znovu: chyba neznamená, že je přístup bez hesla vypnutý.

Buďte v tomto ohledu střízliví: dokud je to zapnuté, cokoli běžící pod vaším uživatelem může bez dotazu dělat cokoli jako root. To je celý smysl a zároveň celé riziko.

## Přihlášení bez hesla

Některé stroje musí nastartovat, aniž by u nich někdo zadával heslo k disku: vzdálený stroj, domácí server nebo stroj, který jste svěřili agentovi. _Setup > Security > Passwordless Login_ vloží do spouštěcího obrazu klíč, který odemkne disk, takže stroj nabootuje rovnou na plochu, a to pro **Příští start**, **Příští 3 starty**, nebo **Vždy**. Probouzení ze spánku také přestane žádat o heslo. Opětovným spuštěním jej vypnete, čímž klíč z disku odstraníte.

Dokud je to zapnuté, šifrování už stroj nechrání před někým, kdo si ho vezme: klíč cestuje s ním. Zapínejte to jen na tak dlouho, jak potřebujete. (Bezobslužné instalace takových strojů viz [bezobslužné instalace](06-unattended-installs.md).)

## SSH agent

Pokud má váš klíč SSH přístupovou frázi, jste o ni požádáni pokaždé, když použijete `ssh` nebo `git push`. SSH agent za vás drží odemčený klíč, takže frázi zadáte jednou. Omarchy ve výchozím nastavení žádný nespouští, ale zapnutí je na jeden krok:

1. V nabídce Omarchy vyberte _Setup > Security > SSH Agent_.
2. Odhlaste se a znovu přihlaste, aby o něm věděla každá aplikace.

Při prvním použití klíče s přístupovou frází se zobrazí dialog, který si ji vyžádá, s možností zapamatovat si ji v klíčence, abyste nebyli žádáni znovu.

Chcete-li jej vypnout, vyberte _Remove > Services > SSH Agent_ a odhlaste se a znovu přihlaste.

Pokud pro své klíče SSH používáte 1Password, toto nepotřebujete. 1Password má vlastního agenta.

## Firewall

Firewall je ve výchozím nastavení zapnutý a blokuje veškerý příchozí provoz, s několika výjimkami:

| Povoleno dovnitř | Důvod |
| --- | --- |
| Port 53317 | Sdílení souborů [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tiskárnám a dalším zařízením ve vaší síti, aby se navzájem našly. Oznamuje tam také název vašeho počítače. |
| Ping, DHCP a zjišťování UPnP | Standardní povolení UFW, včetně získání adresy z routeru |
| Dotazy DNS z kontejnerů Dockeru | Přijímány pouze na adrese přemostění Dockeru (172.17.0.1), vlastním resolveru počítače, z privátních rozsahů adres, které Docker přiděluje svým kontejnerům |

Další dvě věci jsou uzamčené, u kterých byste možná čekali, že budou otevřené:

- **SSH je vypnuté**, dokud jej nezapnete přes _Setup > Security > SSHD_, což autorizuje váš klíč SSH, vypne přihlašování heslem a teprve poté otevře port 22 (s omezením rychlosti proti útokům hrubou silou).
- **Docker nemůže omylem otevřít porty do světa.** Omarchy používá nastavení [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontejnery nebyly vystavené.

## Odkud pochází váš software

Ve výchozím nastavení Omarchy spoléhá pouze na balíčky z vlastních repozitářů Archu core/extra/multilib (na strojích ARM z repozitářů Arch Linux ARM) a z vlastního repozitáře balíčků Omarchy. Software z AUR instalovat můžete, ale základní instalace to nedělá. Jen několik volitelných instalací, například prohlížeče třetích stran, čerpá z AUR.

Distribuční infrastruktura Omarchy (ISO, balíčky Omarchy, mirror Archu) je hostována na CDN Cloudflare, za její ochranou proti DDoS, která ji udržuje dostupnou. Vše je podepsané, viz [podpisové klíče](#signing-keys).

## Předání stroje, který jste už používali

Pokud svůj stroj předáváte někomu jinému, nemusíte jej přeinstalovat. Spusťte v nabídce Omarchy _Remove > Factory Reset_, pro potvrzení napište `reset`, na požádání zadejte heslo šifrování disku a restartujte.

Tím se smažou všechny uživatelské účty a vše v `/home`, zahodí se všechny balíčky a systémové změny provedené od instalace a vymaže se identita stroje: síťová připojení, hostitelské klíče a tak dále. Co naběhne, je průvodce nastavením z prvního startu, připravený, aby jeho nový vlastník zadal vlastní jméno a heslo, které zároveň odemkne disk, je-li zašifrovaný.

Tři věci, které byste měli vědět předem:

- Funguje to obnovením výchozího [snímku](48-system-snapshots.md), který instalační program pořídí, takže je to dostupné pouze na strojích nainstalovaných z ISO Omarchy.
- Obnovení do továrního nastavení není bezpečné vymazání. Na nezašifrovaném disku vaše soubory smaže a na zašifrovaném změní heslo, aniž by přešifrovalo to, co tam bylo. Pokud byla data citlivá, použijte před přeinstalací a předáním stroje postup bezpečného vymazání od výrobce disku.
- Pokud jste zapnuli Secure Boot, před obnovením jej [vypněte](#turn-off-secure-boot). Stroj, který byl kvůli Secure Boot převeden na systemd-boot, se vrátí k původnímu zavaděči, takže jeho další vlastník nastaví Secure Boot od začátku.

## Podpisové klíče

Každé ISO a balíček Omarchy je podepsaný, takže si můžete ověřit, že to, co jste stáhli, je to, co Omarchy zveřejnila. Veřejný klíč pro všechny podpisy ISO a balíčky repozitáře Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ověřit na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Obsahuje jej také balíček `omarchy/omarchy-keyring` a právě přes něj se ke vašemu stroji dostane jakákoli budoucí změna klíče.

Podpis pro jakékoli vydání ISO najdete přidáním `.sig` k jeho URL, například `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, nebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínské edice začínají místo toho `omarchy-cn`, například `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zajistí, že váš počítač před spuštěním zkontroluje, zda jsou zavaděč (malý program, který spouští Omarchy) a jádro podepsané, takže se při startu nemůže načíst nic pozměněného. Pro každodenní používání jej nepotřebujete, ale některé hry ano, například [Fortnite](23-gaming.md#fortnite).

Funguje na většině počítačů Intel a AMD a na strojích UEFI ARM64 s TPM 2.0, ARM SMMU a podepsaným jádrem ARM64 (`linux-omarchy-efi-signed`, například podporované laptopy Snapdragon). Není dostupný na počítačích Mac, Raspberry Pi, Steam Decku, HP ZBook Ultra G3a 16 ani na strojích ARM bez TPM 2.0 nebo bez správy klíčů UEFI Secure Boot. ZBook potřebuje náhradní řešení pro spánek, které je v konfliktu se Secure Boot.

Nejjednodušší způsob nastavení je _Setup > Security > Secure Boot_ v nabídce Omarchy (`Super + Space`), který vás provede vším níže a po každém restartu se znovu otevře. Pokud tam tato položka nabídky není, Secure Boot v této instalaci není dostupný. Kroky níže jsou totéž provedené ručně.

Několik kroků probíhá v nastavení UEFI, obrazovce nastavení firmwaru, které se dříve říkalo BIOS. `systemctl reboot --firmware-setup` restartuje přímo do něj.

### Než začnete

Vězte, o co přijdete:

- Hibernace nefunguje, dokud je Secure Boot zapnutý.
- Některé starší snímky nelze obnovit.

Pak zkontrolujte každou z těchto věcí:

- **Windows s BitLockerem?** Před změnou čehokoli v nastavení UEFI [pozastavte BitLocker](#windows-and-bitlocker).
- **Aktuální?** Spusťte `omarchy update` a restartujte, pokud vás o to požádá.
- **TPM 2.0 a IOMMU zapnuté?** V nastavení UEFI zapněte **TPM 2.0**, bezpečnostní čip ve vašem počítači (často nazývaný Intel PTT nebo AMD fTPM), a **IOMMU**, které ohraničuje, kam zařízení mohou v paměti sahat (Intel VT-d nebo AMD-Vi).
- **Můžete vymazat klíče Secure Boot?** Nastavení UEFI vám to musí umožnit. Některé laptopy, například mnoho Razer Blade, to neumí a zatím nemohou Secure Boot používat.
- **Který zavaděč?** Spusťte `omarchy boot backend`. Pokud vypíše `limine`, musíte místo kroků níže použít nabídku, protože nejprve převede váš počítač na systemd-boot, zavaděč, který Secure Boot potřebuje. To vyžaduje dva restarty a nelze to vzít zpět. Převod smaže vaše starší snímky a Windows může zmizet ze spouštěcí nabídky, takže se před začátkem ujistěte, že vlastní spouštěcí nabídka vašeho počítače umí Windows spustit.

### Zapnutí Secure Boot

1. Zkontrolujte, zda je váš počítač připravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Pokud nic nevypíše, jste připraveni. Pokud nahlásí problém, opravte jej (viz [Odstraňování problémů](#troubleshooting)) a kontrolu spusťte znovu.

2. Pokud jste již Omarchy Secure Boot nastavili a klíče jste si ponechali, nebo své klíče spravujete pomocí `sbctl`, přeskočte na krok 3. Pokud spoléháte na jiné vlastní klíče Secure Boot, zastavte se zde a poraďte se s tím, kdo tyto klíče spravuje. Jejich vymazání může zabránit startu jiného operačního systému. Jinak restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup`, vymažte všechny klíče Secure Boot, jak ukazuje tabulka níže, poté uložte a ukončete.

3. Zpět v Omarchy zaregistrujte klíče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 restartujte přímo do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a před spuštěním Omarchy nastavte **Secure Boot** na **Enabled**. Při prvním startu bezprostředně po **Clear All Secure Boot Keys** může firmware HP jednou vymazat nově zaregistrované klíče (i při přímém vstupu do UEFI); pokud UEFI stále ukazuje **Platform Key: Not Enrolled**, ukončete bez uložení, klíče zaregistrujte ještě jednou a poté v UEFI povolte **Secure Boot**. Na ostatních modelech restartujte normálně.

4. Většina počítačů po tomto kroku zapne Secure Boot sama. Pokud váš ne, zapněte jej v nastavení UEFI. Na deskách ASUS nastavte také **OS Type** na **Windows UEFI Mode**.

5. Zkontrolujte, že funguje. Každý řádek by měl hlásit `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Pokud jste pozastavili BitLocker, spusťte Windows a [znovu jej zapněte](#windows-and-bitlocker).

### Vymazání klíčů Secure Boot

Vyberte možnost, která vymaže **všechny** klíče. Nevybírejte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy nabídek se liší podle modelu, takže pokud ji nemůžete najít, podívejte se do příručky k vašemu počítači.

| Značka | Kde ji najít |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: povolte **Custom Mode**, poté **Delete All Keys**. Nechte Custom Mode zapnutý. Pokud poté zůstane na desktopu s grafickou kartou při startu černá obrazovka, zapojte monitor místo toho do základní desky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. U některých modelů **Reset to Setup Mode** nevymaže všechny. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, poté _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypněte **Provision Factory Default Keys**, poté _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, poté _Key Management > Reset to Setup Mode_. Odpovězte ne, pokud nabídne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, poté _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nebo _Boot Options_ na OmniBooku): **Clear All Secure Boot Keys**, poté při restartu potvrďte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Nechte **Enforce Secure Boot** zapnutý. |

### Windows a BitLocker

BitLocker je šifrování disku Windows a při změně nastavení startu může požadovat obnovovací klíč. Pokud tedy používáte i Windows s BitLockerem, pozastavte jej, zatímco nastavujete Secure Boot. (Pozastavení zde stačí. Instalace Omarchy vedle Windows je jiná: pro ni musí být BitLocker [úplně vypnutý](04-dual-boot-install.md#bitlocker).)

Nejprve si uložte 48místný obnovovací klíč někam jinam než do tohoto počítače. Poté, než změníte jakékoli nastavení UEFI, otevřete ve Windows terminál jako správce a spusťte:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Až budete připraveni BitLocker znovu zapnout, spusťte Windows z vlastní spouštěcí nabídky vašeho počítače a spusťte toto v terminálu správce.

```powershell
manage-bde -protectors -enable C:
```

### Vypnutí Secure Boot

1. Pokud používáte Windows s BitLockerem, [nejprve jej pozastavte](#windows-and-bitlocker).
2. Restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Disabled**.
3. Zpět v Omarchy spusťte:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Pokud jste pozastavili BitLocker, spusťte Windows a [znovu jej zapněte](#windows-and-bitlocker).

### Odstraňování problémů

| Problém | Oprava |
|---|---|
| Kontrola zmiňuje moduly DKMS | Moduly DKMS jsou ovladače, které si váš počítač sám sestavil, a Secure Boot je nemůže načíst. Odstraňte balíček `-dkms`, který jmenuje, a jeho zbylou složku v `/var/lib/dkms`, nebo jej nahraďte podepsanou verzí Omarchy, například `linux-omarchy-nvidia-open` místo `nvidia-open-dkms`. Pro ovladače Xbox spusťte `omarchy install gaming xbox-controllers`. Podepsané ovladače vyžadují, aby `linux-omarchy` bylo vaše jediné jádro a nebylo zdržováno od aktualizací. |
| Chybí TPM 2.0 | Zapněte **TPM 2.0** (Intel PTT nebo AMD fTPM) v nastavení UEFI. Pokud je k dispozici nastavení banky PCR, zvolte **SHA-256**. |
| IOMMU není dostupná | Zapněte **Intel VT-d** nebo **AMD-Vi** v nastavení UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spusťte `sudo omarchy boot rebuild` a restartujte. |
| Chyba klíče `immutable` při registraci | Váš firmware možná vymazal pouze jeden klíč. Pokud nastavujete s novými klíči, použijte možnost, která vymaže **všechny** klíče Secure Boot. |
| `SecureBoot=0` po restartu | Zapněte **Secure Boot** v nastavení UEFI. Na deskách ASUS nastavte také **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Jiný nástroj, například `sbctl sign`, znovu podepsal spouštěcí soubory Omarchy. Spusťte `sudo omarchy boot secure status` a pro každou cestu uvedenou na řádku `sbctl tracking` použijte `sudo sbctl remove-file <path>`. Pokud chyba jmenuje jádro, přeinstalujte jej pomocí `sudo pacman -S linux-omarchy`. Pokud jmenuje zavaděč, spusťte `sudo pacman -S systemd-boot-omarchy-signed`. Poté spusťte `sudo omarchy boot rebuild`. Nepoužívejte `sbctl sign` na soubory Omarchy. |
| Obnovení do továrního nastavení nebo obnovení snímku se odmítá spustit | Nejprve [vypněte Secure Boot](#turn-off-secure-boot). |
