# Bezpečnost

Omarchy bere bezpečnost nesmírně vážně. Má to být operační systém, který můžete používat na _Skutečnou práci_ ve _Skutečném světě_. Kde ztráta notebooku nemůže vést k bezpečnostní nouzi. Takže tady je, co děláme:

1. *Šifrování celého disku je vždy zapnuté*: Toto je nejdůležitější krok k zajištění fyzické ochrany vašich dat. Pokud svůj počítač ztratíte nebo vám ho ukradnou, data jsou plně zašifrovaná pomocí standardního LUKS (Linux Unified Key Setup).
2. *Firewall je ve výchozím nastavení zapnutý*: Veškerý příchozí provoz je ve výchozím nastavení blokovaný, s několika výjimkami: port 53317 pro [LocalSend](https://localsend.org/); dotazy DNS na vlastní resolver počítače na adrese mostu Dockeru (172.17.0.1), přijímané z rozsahů privátních adres, které Docker dává svým kontejnerům; a multicast DNS (port 5353), který umožňuje tiskárnám a dalším zařízením ve vaší síti, aby se navzájem našly, a také tam oznamuje jméno vašeho počítače. Kromě toho firewall zachovává standardní povolení UFW pro ping, získání adresy z vašeho routeru (DHCP) a zjišťování UPnP. Dokonce i ssh je vypnuté, dokud ho nezapnete přes _Setup > Security > SSHD_, což autorizuje váš klíč SSH, vypne přihlašování heslem a teprve pak otevře port 22 (s omezením rychlosti proti útokům hrubou silou). Dokonce zamykáme přístup k Dockeru pomocí nastavení [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontejnery nebyly náhodou vystavené světu.
3. *Arch má vždy nejnovější aktualizace*: Arch, základní distribuce, na které je Omarchy postavené, je průběžně aktualizovaná distribuce. To znamená, že jakákoli bezpečnostní zranitelnost, která je objevená a opravená v jakémkoli balíčku, je rychle dostupná k instalaci pomocí `omarchy-update`. Takto máte vždy spuštěné nejnovější, nejbezpečnější verze všeho.
4. *Omarchy spravuje vlastní balíčky a mirror*: Omarchy se ve výchozím nastavení spoléhá pouze na balíčky z vlastních repozitářů Archu core/extra/multilib (na počítačích ARM z repozitářů Arch Linux ARM) a na svůj vlastní Omarchy Package Repository. Software můžete instalovat přímo z AUR, ale základní instalace to nedělá — pouze několik volitelných instalací, jako prohlížeče třetích stran, čerpá z AUR.
5. *Cloudflare nás chrání před DDoS*: Distribuční infrastruktura Omarchy — ISO, balíčky Omarchy, mirror Archu — je chráněná za mohutným štítem Cloudflare proti DDoS a hostovaná na jejich CDN. To poskytuje vynikající dostupnost.

## Změna vašich hesel

Na zašifrované instalaci máte dvě hesla: jedno, které odemyká disk při startu, a druhé, kterým se přihlašujete a používáte `sudo`. Nastavení je nastaví stejně. _Update > Password_ v nabídce Omarchy změní obě najednou, takže zůstanou stejná: zeptá se na aktuální heslo disku, pak na nové, změní heslo disku a poté nastaví vaše přihlašovací heslo tak, aby odpovídalo. Bez šifrování disku změní pouze vaše přihlašovací heslo. Pokud je změna přerušená, spusťte _Update > Password_ znovu: zeptá se na heslo, které nyní odemyká disk, dokončí změnu a nastaví podle něj vaše přihlašovací heslo. Chcete-li změnit heslo jiného zašifrovaného disku, spusťte v terminálu `omarchy-drive-password`.

## Předání počítače, který jste už používali

Pokud svůj počítač předáváte někomu jinému, nemusíte ho přeinstalovávat. Spusťte _Remove > Factory Reset_ v nabídce Omarchy, pro potvrzení napište `reset`, na vyzvání zadejte heslo šifrování disku a restartujte. Tím se smažou všechny uživatelské účty a všechno v `/home`, zahodí se všechny balíčky a systémové změny, které jste od instalace provedli, a vymaže se identita počítače — síťová připojení, klíče hostitele, prostě všechno. Co se znovu spustí, je průvodce nastavením z prvního spuštění, připravený, aby jeho nový majitel zadal své vlastní jméno a heslo, které také odemkne disk, pokud je zašifrovaný.

Funguje to obnovením základního snímku, který instalátor pořídí, takže je dostupné pouze na počítačích nainstalovaných z ISO Omarchy. A na disku nainstalovaném bez šifrování, jak to starší instalátory umožňovaly, je reset smazáním, nikoli bezpečným vymazáním, takže pokud byla data citlivá, proveďte místo toho čerstvou instalaci.

## Sudo bez hesla

Někdy chcete, aby `sudo` přestalo žádat o heslo, nejčastěji když za vás AI agent dělá dlouhý úsek systémové práce. _Setup > Security > Passwordless Sudo_ se zeptá, jak dlouho má být přístup povolený: **15 minut**, **1 hodina**, **1 den** nebo **Trvale**. Po dobu, kdy je přístup aktivní, se vedle ostatních indikátorů v liště nabídky zobrazuje červená varovná ikona. Kliknutím na ni nebo opětovným spuštěním příkazu přístup vypnete. Můžete také předat vlastní počet minut (od 1 do 1440) pomocí `omarchy-sudo-passwordless 30`, nebo použít `omarchy-sudo-passwordless permanent`.

Časovaný přístup automaticky vyprší, a to i okamžitě po probuzení z uspání, které překročilo lhůtu. Restartování počítače ho ukončí předčasně. Trvalý přístup přežije restarty a zůstane zapnutý, dokud ho nevypnete.

Aktualizace nebo odstranění balíčku nastavení Omarchy ukončí jakýkoli dočasný grant dříve, než se změní jeho podpora vypršení. Pokud příkaz nahlásí chybu autorizace nebo čištění, vyřešte ji, než se pokusíte povolit další grant; chyba neznamená, že přístup bez hesla není aktivní.

Mějte v tomhle jasno: když je to zapnuté, cokoli spuštěné pod vaším uživatelem může dělat cokoli jako root, aniž by se ptalo. To je celý smysl, a také celé riziko.

## Přihlášení bez hesla

Některé počítače se musí spustit, aniž by byl někdo u nich a mohl zadat heslo disku: vzdálený počítač, domácí server nebo počítač, který jste předali agentovi. _Setup > Security > Passwordless Login_ umístí klíč, který odemyká disk, do spouštěcího obrazu, takže se počítač spustí rovnou na vaši plochu, pro **Další spuštění**, **Další 3 spuštění** nebo **Vždy**. Probuzení ze spánku po vás také přestane žádat heslo. Spuštěním znovu ho vypnete, čímž se klíč z disku odstraní.

Když je to zapnuté, šifrování už počítač nechrání před někým, kdo ho vezme: klíč putuje s ním. Zapínejte to pouze na dobu, po kterou to potřebujete.

## Secure Boot

Secure Boot zajistí, že váš počítač před spuštěním zkontroluje, zda jsou bootloader a jádro podepsané. Některé hry ho potřebují, například [Fortnite](26-gaming.md#fortnite). Funguje na většině PC s Intel a AMD. Macy, Steam Deck a HP ZBook Ultra G3a 16 jsou vyloučené. ZBook potřebuje náhradní řešení pro spánek, které je v konfliktu se Secure Boot.

### Než začnete

- Pokud také používáte Windows s BitLockerem, [pozastavte BitLocker](#windows-and-bitlocker), než cokoli změníte v nastavení UEFI.
- Spusťte `omarchy update` a restartujte, pokud vás k tomu vyzve.
- V nastavení UEFI zapněte **TPM 2.0** (často nazývané Intel PTT nebo AMD fTPM) a **IOMMU** (Intel VT-d nebo AMD-Vi).
- Vaše nastavení UEFI vám musí umožnit vymazat klíče Secure Boot. Některé notebooky, jako mnoho Razer Blades, to neumožňují a zatím nemohou Secure Boot používat.
- Spusťte `omarchy-boot-backend`. Pokud vypíše `limine`, použijte místo níže uvedených kroků _Setup > Security > Secure Boot_ v nabídce Omarchy (`Super + Space`). Nejprve přesune váš počítač na systemd-boot, bootloader, který Secure Boot potřebuje, což vyžaduje dva restarty a nelze to vrátit zpět, a poté vás provede zapnutím Secure Boot. Přesun smaže vaše starší snímky a Windows může zmizet ze spouštěcí nabídky, takže se před zahájením ujistěte, že vlastní spouštěcí nabídka vašeho počítače dokáže Windows spustit. Pokud tam tato položka nabídky není, Secure Boot není na této instalaci dostupný.
- Hibernace nefunguje, když je Secure Boot zapnutý, a některé starší snímky nelze obnovit.

### Zapnutí Secure Boot

1. Zkontrolujte, zda je váš počítač připravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Pokud nic nevypíše, jste připraveni. Pokud nahlásí problém, opravte ho (viz [Řešení problémů](#troubleshooting)) a spusťte kontrolu znovu.

2. Pokud jste už nastavili Omarchy Secure Boot a ponechali jste si jeho klíče, nebo své klíče spravujete pomocí `sbctl`, přeskočte na krok 3. Pokud se spoléháte na jiné vlastní klíče Secure Boot, zastavte se zde a poraďte se s tím, kdo tyto klíče spravuje. Jejich vymazání může zabránit spuštění jiného operačního systému. Jinak restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup`, vymažte všechny klíče Secure Boot, jak je uvedeno v tabulce níže, a poté uložte a ukončete.

3. Zpět v Omarchy zapněte Secure Boot a restartujte:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Většina počítačů po tomto kroku zapne Secure Boot sama. Pokud váš ne, zapněte ho v nastavení UEFI. Na deskách ASUS nastavte také **OS Type** na **Windows UEFI Mode**.

5. Zkontrolujte, zda to funguje. Každý řádek by měl říkat `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Pokud jste pozastavili BitLocker, spusťte Windows a [znovu ho zapněte](#windows-and-bitlocker).

### Vymazání klíčů Secure Boot

Zvolte možnost, která vymaže **všechny** klíče. Nevolte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy nabídek se mezi modely liší, takže pokud ji nemůžete najít, podívejte se do příručky k vašemu počítači.

| Značka | Kde to najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: zapněte **Custom Mode**, poté **Delete All Keys**. Nechejte Custom Mode zapnutý. Pokud poté na stolním počítači s grafickou kartou zůstane obrazovka při startu černá, zapojte monitor místo toho do základní desky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na některých modelech **Reset to Setup Mode** nevymaže všechny. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, poté _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypněte **Provision Factory Default Keys**, poté _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, poté _Key Management > Reset to Setup Mode_. Odpovězte ne, pokud nabídne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, poté _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, poté při restartu potvrďte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Nechejte **Enforce Secure Boot** zapnuté. |

### Windows a BitLocker

Pokud také používáte Windows s BitLockerem, uložte si svůj 48místný obnovovací klíč někam jinam než do tohoto počítače. Před změnou jakéhokoli nastavení UEFI otevřete ve Windows terminál jako správce a spusťte:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Až budete připraveni BitLocker znovu zapnout, spusťte Windows z vlastní spouštěcí nabídky počítače a spusťte toto v terminálu správce.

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

### Řešení problémů

| Problém | Oprava |
|---|---|
| Kontrola zmiňuje moduly DKMS | Secure Boot nemůže načíst ovladače, které si váš počítač sám sestavil. Odstraňte balíček `-dkms`, který jmenuje, a jeho zbylou složku v `/var/lib/dkms`, nebo ho nahraďte podepsanou verzí od Omarchy, například `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Pro ovladače Xbox spusťte `omarchy install gaming xbox-controllers`. Podepsané ovladače vyžadují, aby `linux-omarchy` bylo vaším jediným jádrem a nebylo zdržováno od aktualizací. |
| Chybí TPM 2.0 | Zapněte **TPM 2.0** (Intel PTT nebo AMD fTPM) v nastavení UEFI. Pokud je tam nastavení banky PCR, zvolte **SHA-256**. |
| IOMMU není dostupné | Zapněte **Intel VT-d** nebo **AMD-Vi** v nastavení UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spusťte `sudo omarchy-boot-rebuild` a restartujte. |
| Chyba `immutable` klíče během registrace | Váš firmware možná vymazal pouze jeden klíč. Pokud nastavujete s novými klíči, použijte možnost, která vymaže **všechny** klíče Secure Boot. |
| `SecureBoot=0` po restartu | Zapněte **Secure Boot** v nastavení UEFI. Na deskách ASUS nastavte také **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Jiný nástroj, například `sbctl sign`, znovu podepsal spouštěcí soubory Omarchy. Spusťte `sudo omarchy boot secure status` a použijte `sudo sbctl remove-file <path>` pro každou cestu uvedenou na řádku `sbctl tracking`. Pokud chyba jmenuje jádro, přeinstalujte ho pomocí `sudo pacman -S linux-omarchy`. Pokud jmenuje zavaděč, spusťte `sudo pacman -S systemd-boot-omarchy-signed`. Poté spusťte `sudo omarchy-boot-rebuild`. Nepoužívejte `sbctl sign` na soubory Omarchy. |
| Obnovení do továrního nastavení nebo obnovení snímku se odmítne spustit | Nejprve [vypněte Secure Boot](#turn-off-secure-boot). |

## Podpisové klíče

Veřejný klíč pro všechny podpisy ISO a balíček repozitáře Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ověřit na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Balíček `omarchy/omarchy-keyring` ho také obsahuje a bude použitý k bezproblémovému zavedení případných aktualizací.

Podpis pro jakékoli vydání ISO najdete přidáním `.sig` k jeho URL, například `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` nebo `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
