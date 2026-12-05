# Zabezpečení

Omarchy bere zabezpečení nesmírně vážně. Má to být operační systém, který můžete používat ke _skutečné práci_ ve _skutečném světě_, kde ztráta laptopu nemůže vést k bezpečnostní nouzi. Hned po vybalení, aniž byste museli cokoli nastavovat:

- **Aktuální ISO Omarchy šifruje váš systém i soubory.** Používá LUKS, standardní šifrování disku v Linuxu. Heslo vašeho disku chrání vaše soubory, pokud se počítač ztratí nebo je ukraden. Starší instalace mohly být nastaveny bez šifrování.
- **Firewall je zapnutý.** Veškerý příchozí provoz je blokován kromě toho mála, které domácí síť potřebuje. Viz [firewall](#the-firewall).
- **Bezpečnostní opravy přicházejí rychle.** Arch, distribuce, na které je Omarchy postavené, je průběžně aktualizovaná distribuce, takže oprava jakékoli zranitelnosti je dostupná, jakmile je zabalená. Spusťte `omarchy update` a máte ji.
- **Váš software pochází z krátkého seznamu zdrojů.** Viz [odkud pochází váš software](#where-your-software-comes-from).

Zbytek této kapitoly je o tom, co můžete změnit: vaše hesla, kdy si je počítač vyžádá, jak počítač předat dál a Secure Boot. Přihlašování otiskem prstu a FIDO2 najdete v [hardwarovém ověřování](38-hardware-authentication.md).

## Změna hesel

Šifrovaná instalace má dvě hesla: jedno odemyká disk při startu, druhé slouží k přihlášení a `sudo`. Při nastavení se nastaví stejná a _Update > Password_ v nabídce Omarchy (`Super + Space`) mění obě společně, takže stejná zůstanou. Zeptá se na aktuální heslo disku, potom na nové, změní heslo disku a pak nastaví vaše přihlašovací heslo tak, aby odpovídalo.

- Na počítači bez šifrování disku změní pouze vaše přihlašovací heslo.
- Pokud je změna přerušena, spusťte _Update > Password_ znovu. Zeptá se na heslo, které nyní disk odemyká, dokončí změnu a nastaví vaše přihlašovací heslo na něj.
- Chcete-li změnit heslo jiného šifrovaného disku, spusťte v terminálu `omarchy drive password`.

## Sudo bez hesla

Někdy chcete, aby `sudo` přestalo žádat o heslo, nejčastěji když za vás AI agent dělá dlouhý kus práce na systému. _Setup > Security > Passwordless Sudo_ se zeptá, na jak dlouho přístup povolit: **15 minut**, **1 hodina**, **1 den** nebo **Trvale**. Dokud je přístup aktivní, objeví se vedle ostatních indikátorů v horní liště červená varovná ikona. Přístup vypnete kliknutím na ni nebo opětovným spuštěním příkazu. Můžete také předat vlastní počet minut (od 1 do 1440) pomocí `omarchy sudo passwordless 30` nebo použít `omarchy sudo passwordless permanent`.

Časově omezený přístup vyprší automaticky, včetně okamžitě po probuzení z uspání, které překročilo lhůtu. Restartování počítače jej ukončí předčasně. Trvalý přístup přežije restarty a zůstává povolený, dokud ho nevypnete.

Aktualizace Omarchy může časově omezený přístup ukončit předčasně. A pokud příkaz nahlásí chybu autorizace nebo čištění, vyřešte ji, než to zkusíte znovu: chyba neznamená, že je přístup bez hesla vypnutý.

Mějte v tom jasno: dokud je zapnuté, cokoli běžící pod vaším uživatelem může dělat cokoli jako root, aniž by se ptalo. To je celý smysl a zároveň celé riziko.

## Přihlášení bez hesla

Některé počítače musí nastartovat, aniž by u nich někdo zadával heslo disku: vzdálený počítač, domácí server nebo takový, který jste předali agentovi. _Setup > Security > Passwordless Login_ vloží do bootovacího obrazu klíč, který odemkne disk, takže počítač nastartuje rovnou na plochu, pro **další start**, **další 3 starty** nebo **Vždy**. Probouzení ze spánku také přestane žádat o vaše heslo. Opětovným spuštěním ho vypnete, což klíč z disku odstraní.

Dokud je zapnuté, šifrování už počítač nechrání před někým, kdo si ho vezme: klíč cestuje s ním. Zapínejte ho jen na tak dlouho, jak potřebujete. (Pro bezobslužné instalace takových počítačů viz [bezobslužné instalace](06-unattended-installs.md).)

## SSH agent

Pokud má váš klíč SSH přístupovou frázi, jste o ni požádáni pokaždé, když `ssh` nebo `git push`. Agent SSH za vás podrží odemčený klíč, takže přístupovou frázi napíšete jednou. Omarchy žádného ve výchozím stavu nespouští, ale zapnutí je na jeden krok:

1. Vyberte _Setup > Security > SSH Agent_ v nabídce Omarchy.
2. Odhlaste se a znovu přihlaste, aby o něm věděla každá aplikace.

Při prvním použití klíče s přístupovou frází se objeví dialog, který si ji vyžádá, s možností zapamatovat si ji ve vaší klíčence, abyste o ni nebyli žádáni znovu.

Chcete-li ho vypnout, vyberte _Remove > Services > SSH Agent_ a odhlaste se a znovu přihlaste.

Pokud pro své klíče SSH používáte 1Password, tohle nepotřebujete. 1Password má vlastního agenta.

## Firewall

Firewall je ve výchozím stavu zapnutý a blokuje veškerý příchozí provoz, s několika výjimkami:

| Povoleno dovnitř | Proč |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) sdílení souborů |
| Multicast DNS (port 5353) | Umožňuje tiskárnám a dalším zařízením ve vaší síti najít se navzájem. Také tam oznamuje jméno vašeho počítače. |
| Ping, DHCP a vyhledávání UPnP | Standardní povolení UFW, včetně získání adresy z vašeho routeru |
| DNS dotazy z kontejnerů Dockeru | Přijímány pouze na adrese mostu Dockeru (172.17.0.1), vlastním resolveru počítače, z rozsahů soukromých adres, které Docker přiděluje svým kontejnerům |

Další dvě věci jsou uzamčeny, u kterých byste možná čekali, že budou otevřené:

- **SSH je vypnuté** dokud ho nezapnete přes _Setup > Security > SSHD_, což autorizuje váš klíč SSH, vypne přihlašování heslem a teprve pak otevře port 22 (s omezením rychlosti proti útokům hrubou silou).
- **Docker nemůže omylem otevřít porty do světa.** Omarchy používá nastavení [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontejnery nebyly vystaveny.

## Odkud pochází váš software

Ve výchozím stavu Omarchy spoléhá pouze na balíčky z vlastních repozitářů Arch core/extra/multilib (na počítačích ARM z Arch Linux ARM) a na svůj vlastní Omarchy Package Repository. Software z AUR instalovat můžete, ale základní instalace to nedělá. Jen několik volitelných instalací, například prohlížeče třetích stran, čerpá z AUR.

Distribuční infrastruktura Omarchy (ISO, balíčky Omarchy, zrcadlo Arch) je hostována na CDN Cloudflare za její ochranou proti DDoS, což ji udržuje dostupnou. Vše je podepsáno, viz [podpisové klíče](#signing-keys).

## Předání počítače, který jste už používali

Pokud počítač předáváte někomu dalšímu, nemusíte ho přeinstalovávat. Spusťte _Remove > Factory Reset_ v nabídce Omarchy, pro potvrzení napište `reset`, zadejte heslo šifrování disku, pokud budete požádáni, a restartujte.

To smaže každý uživatelský účet a všechno v `/home`, zahodí všechny balíčky a systémové změny, které jste od instalace provedli, a vymaže identitu počítače: síťová připojení, hostitelské klíče a všechno. Co naběhne, je průvodce nastavením z prvního startu, připravený pro nového majitele, aby zadal své vlastní jméno a heslo, které také odemkne disk, pokud je šifrovaný.

Tři věci, které je dobré vědět předem:

- Funguje to obnovením výchozího [snímku](48-system-snapshots.md), který instalátor pořídí, takže je dostupné pouze na počítačích nainstalovaných z ISO Omarchy.
- Obnovení do továrního nastavení není bezpečné vymazání. Na nešifrovaném disku smaže vaše soubory a na šifrovaném změní heslo bez přešifrování toho, co tam bylo. Pokud byla data citlivá, před přeinstalací a předáním počítače použijte postup bezpečného vymazání od výrobce disku.
- Pokud jste zapnuli Secure Boot, před resetem ho [vypněte](#turn-off-secure-boot). Počítač, který byl kvůli Secure Boot přesunut na systemd-boot, se vrátí ke svému původnímu zavaděči, takže jeho další majitel si Secure Boot nastaví od začátku.

## Podpisové klíče

Každé ISO a balíček Omarchy je podepsané, takže si můžete ověřit, že to, co jste stáhli, je to, co Omarchy zveřejnilo. Veřejný klíč pro všechny podpisy ISO a balíčky repozitáře Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ověřit na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Balíček `omarchy/omarchy-keyring` ho také obsahuje a právě tak se k vašemu počítači dostane jakákoli budoucí změna klíče.

Podpis pro jakékoli vydání ISO najdete přidáním `.sig` k jeho URL, například `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` nebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínské edice začínají místo toho `omarchy-cn`, například `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zajišťuje, že počítač před spuštěním zkontroluje, že zavaděč (malý program, který spouští Omarchy) a jádro jsou podepsané, takže se při startu nemůže načíst nic pozměněného. Pro každodenní používání ho nepotřebujete, ale některé hry ano, například [Fortnite](23-gaming.md#fortnite).

Funguje na většině PC s Intel a AMD. Není dostupný na počítačích ARM (laptopy RTX Spark, DGX Spark, laptopy Snapdragon, Raspberry Pi), počítačích Mac, Steam Decku ani HP ZBook Ultra G3a 16. ZBook potřebuje řešení pro spánek, které je v konfliktu se Secure Boot.

Nejjednodušší způsob, jak ho nastavit, je _Setup > Security > Secure Boot_ v nabídce Omarchy (`Super + Space`), která vás provede vším níže a po každém restartu se znovu otevře. Pokud tam tato položka nabídky není, Secure Boot na této instalaci není dostupný. Kroky níže jsou totéž provedené ručně.

Několik kroků probíhá v nastavení UEFI, obrazovce nastavení firmwaru, která se dříve nazývala BIOS. `systemctl reboot --firmware-setup` restartuje rovnou do ní.

### Než začnete

Vězte, čeho se vzdáváte:

- Hibernace nefunguje, dokud je Secure Boot zapnutý.
- Některé starší snímky nelze obnovit.

Potom zkontrolujte každé z tohoto:

- **Windows s BitLockerem?** Před změnou čehokoli v nastavení UEFI [pozastavte BitLocker](#windows-and-bitlocker).
- **Aktuální?** Spusťte `omarchy update` a restartujte, pokud vás k tomu vyzve.
- **TPM 2.0 a IOMMU zapnuté?** V nastavení UEFI zapněte **TPM 2.0**, bezpečnostní čip ve vašem počítači (často nazývaný Intel PTT nebo AMD fTPM), a **IOMMU**, které ohraničuje, kam mohou zařízení dosáhnout v paměti (Intel VT-d nebo AMD-Vi).
- **Můžete vymazat klíče Secure Boot?** Vaše nastavení UEFI to musí umožňovat. Některé laptopy, například mnoho Razer Blades, to neumožňují a zatím nemohou Secure Boot používat.
- **Který zavaděč?** Spusťte `omarchy boot backend`. Pokud řekne `limine`, musíte místo kroků níže použít nabídku, protože nejprve přesune váš počítač na systemd-boot, zavaděč, který Secure Boot potřebuje. To vyžaduje dva restarty a nelze to vrátit zpět. Přesun smaže vaše starší snímky a Windows může zmizet z bootovací nabídky, takže se před začátkem ujistěte, že vlastní bootovací nabídka vašeho počítače dokáže Windows spustit.

### Zapnutí Secure Boot

1. Zkontrolujte, zda je váš počítač připravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Pokud nic nevypíše, jste připraveni. Pokud nahlásí problém, opravte ho (viz [Řešení potíží](#troubleshooting)) a spusťte kontrolu znovu.

2. Pokud jste už nastavili Omarchy Secure Boot a ponechali si jeho klíče, nebo své klíče spravujete pomocí `sbctl`, přeskočte ke kroku 3. Pokud spoléháte na jiné vlastní klíče Secure Boot, zastavte se zde a poraďte se s tím, kdo tyto klíče spravuje. Jejich vymazání může zabránit jinému operačnímu systému v nabootování. V opačném případě restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup`, vymažte všechny klíče Secure Boot, jak ukazuje tabulka níže, potom uložte a ukončete.

3. Zpět v Omarchy zapněte Secure Boot a restartujte:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Většina počítačů po tomto Secure Boot zapne sama. Pokud váš ne, zapněte ho v nastavení UEFI. Na deskách ASUS také nastavte **OS Type** na **Windows UEFI Mode**.

5. Zkontrolujte, že funguje. Každý řádek by měl říkat `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Pokud jste pozastavili BitLocker, nabootujte do Windows a [znovu ho zapněte](#windows-and-bitlocker).

### Mazání klíčů Secure Boot

Vyberte možnost, která vymaže **všechny** klíče. Nevybírejte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy nabídek se mezi modely liší, takže pokud ji nemůžete najít, podívejte se do příručky k vašemu počítači.

| Značka | Kde to najít |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: povolte **Custom Mode**, potom **Delete All Keys**. Nechte Custom Mode zapnutý. Pokud potom obrazovka zůstane při startu černá na stolním počítači s grafickou kartou, zapojte monitor místo toho do základní desky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na některých modelech **Reset to Setup Mode** je všechny nevymaže. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypněte **Provision Factory Default Keys**, potom _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Reset to Setup Mode_. Odpovězte ne, pokud nabídne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, potom potvrďte při restartu. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Nechte **Enforce Secure Boot** zapnuté. |

### Windows a BitLocker

BitLocker je šifrování disku ve Windows a může při změně nastavení startu vyžadovat svůj obnovovací klíč. Takže pokud také používáte Windows s BitLockerem, pozastavte ho, zatímco nastavujete Secure Boot. (Pozastavení zde stačí. Instalace Omarchy vedle Windows je jiná: tam musí být BitLocker [úplně vypnutý](04-dual-boot-install.md#bitlocker).)

Nejprve si 48místný obnovovací klíč uložte někam jinam než do tohoto počítače. Potom, před změnou jakéhokoli nastavení UEFI, otevřete ve Windows terminál jako správce a spusťte:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Když jste připraveni BitLocker znovu zapnout, spusťte Windows z vlastní bootovací nabídky počítače a spusťte toto v terminálu správce.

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
| Kontrola zmiňuje moduly DKMS | Moduly DKMS jsou ovladače, které si váš počítač sám sestavil, a Secure Boot je nemůže načíst. Odstraňte balíček `-dkms`, který jmenuje, a jeho zbylou složku v `/var/lib/dkms`, nebo ho nahraďte podepsanou verzí Omarchy, například `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Pro ovladače Xbox spusťte `omarchy install gaming xbox-controllers`. Podepsané ovladače potřebují, aby `linux-omarchy` bylo vaším jediným jádrem a nebylo pozdržováno před aktualizacemi. |
| Chybí TPM 2.0 | Zapněte **TPM 2.0** (Intel PTT nebo AMD fTPM) v nastavení UEFI. Pokud je tam nastavení banky PCR, zvolte **SHA-256**. |
| IOMMU není dostupné | Zapněte **Intel VT-d** nebo **AMD-Vi** v nastavení UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spusťte `sudo omarchy boot rebuild` a restartujte. |
| Chyba `immutable` klíče při zápisu | Váš firmware možná vymazal pouze jeden klíč. Pokud nastavujete s novými klíči, použijte možnost, která vymaže **všechny** klíče Secure Boot. |
| `SecureBoot=0` po restartu | Zapněte **Secure Boot** v nastavení UEFI. Na deskách ASUS také nastavte **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Jiný nástroj, například `sbctl sign`, znovu podepsal bootovací soubory Omarchy. Spusťte `sudo omarchy boot secure status` a použijte `sudo sbctl remove-file <path>` pro každou cestu uvedenou na řádku `sbctl tracking`. Pokud chyba jmenuje jádro, přeinstalujte ho pomocí `sudo pacman -S linux-omarchy`. Pokud jmenuje zavaděč, spusťte `sudo pacman -S systemd-boot-omarchy-signed`. Potom spusťte `sudo omarchy boot rebuild`. Nepoužívejte `sbctl sign` na soubory Omarchy. |
| Obnovení do továrního nastavení nebo obnova snímku odmítá běžet | Nejprve [vypněte Secure Boot](#turn-off-secure-boot). |
