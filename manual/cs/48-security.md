# Zabezpečení

Omarchy bere zabezpečení extrémně vážně. Má to být operační systém, který můžete používat k _skutečné práci_ ve _skutečném světě_. Kde ztráta notebooku nemůže vést k bezpečnostní nouzi. Takže tady je, co děláme:

1. *Šifrování celého disku je vždy zapnuté*: Toto je nejdůležitější krok k zabezpečení fyzické ochrany vašich dat. Pokud se váš počítač ztratí nebo vám ho ukradnou, data jsou plně zašifrovaná pomocí standardního LUKS (Linux Unified Key Setup).
2. *Firewall je ve výchozím nastavení povolený*: Veškerý příchozí provoz je ve výchozím nastavení blokovaný, s několika výjimkami: port 53317 pro [LocalSend](https://localsend.org/); dotazy DNS na vlastní resolver počítače na adrese mostu Docker (172.17.0.1), přijímané z rozsahů soukromých adres, které Docker přiděluje svým kontejnerům; a multicast DNS (port 5353), které umožňuje tiskárnám a dalším zařízením ve vaší síti, aby se navzájem našly, a také tam oznamuje název vašeho počítače. Kromě toho firewall zachovává standardní povolení UFW pro ping, získání adresy od vašeho routeru (DHCP) a zjišťování UPnP. Dokonce i ssh je vypnuté, dokud ho nezapnete přes _Setup > Security > SSHD_, což autorizuje váš SSH klíč, vypne přihlašování heslem, a teprve poté otevře port 22 (s omezením rychlosti proti útokům hrubou silou). Dokonce uzamykáme i přístup Docker pomocí nastavení [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontejnery nebyly omylem vystaveny světu.
3. *Arch má vždy nejnovější aktualizace*: Arch, základní distribuce, na které je Omarchy postavené, je průběžně aktualizovaná distribuce. To znamená, že jakákoli bezpečnostní zranitelnost, která je objevena a opravena v jakémkoli balíčku, je rychle k dispozici k instalaci pomocí `omarchy-update`. Tímto způsobem vždy používáte nejnovější, nejbezpečnější verze všeho.
4. *Omarchy udržuje vlastní balíčky a zrcadlo*: Omarchy ve výchozím nastavení spoléhá pouze na balíčky z vlastních repozitářů Arch core/extra/multilib (na počítačích ARM z repozitářů Arch Linux ARM) a z vlastního Omarchy Package Repository. Software můžete instalovat přímo z AUR, ale základní instalace to nedělá — pouze několik volitelných instalací, jako jsou prohlížeče třetích stran, čerpá z AUR.
5. *Cloudflare nás chrání před DDoS*: Distribuční infrastruktura Omarchy — ISO, balíčky Omarchy, zrcadlo Arch — je chráněna za impozantním štítem Cloudflare proti DDoS a hostována na jejich CDN. To zajišťuje vynikající dostupnost.

## Změna vašich hesel

Na zašifrované instalaci máte dvě hesla: jedno, které odemyká disk při startu, a jedno, kterým se přihlašujete a používáte `sudo`. Nastavení je nastaví jako stejná. _Update > Password_ v nabídce Omarchy změní obě najednou, takže zůstanou stejná: zeptá se na aktuální heslo disku, poté na nové, změní heslo disku a poté nastaví vaše přihlašovací heslo tak, aby odpovídalo. Bez šifrování disku změní pouze vaše přihlašovací heslo. Pokud je změna přerušena, spusťte _Update > Password_ znovu: zeptá se na heslo, které nyní odemyká disk, dokončí změnu a nastaví k němu vaše přihlašovací heslo. Chcete-li změnit heslo jiného zašifrovaného disku, spusťte v terminálu `omarchy-drive-password`.

## Předání počítače, který jste již používali

Pokud předáváte svůj počítač někomu jinému, nemusíte ho přeinstalovávat. Spusťte _Remove > Factory Reset_ v nabídce Omarchy, pro potvrzení napište `reset`, na požádání zadejte heslo pro šifrování disku a restartujte. Tím se vymažou všechny uživatelské účty a vše v `/home`, zahodí všechny balíčky a systémové změny, které jste od instalace provedli, a vymaže identita počítače — síťová připojení, klíče hostitele, úplně vše. Co se znovu spustí, je průvodce nastavením z prvního startu, připravený pro nového majitele, aby zadal své vlastní jméno a heslo, které také odemkne disk, pokud je zašifrovaný.

Funguje to obnovením základního snímku, který instalátor pořídí, takže je to k dispozici pouze na počítačích nainstalovaných z ISO Omarchy. A na disku nainstalovaném bez šifrování, jak to starší instalátory umožňovaly, je reset vymazáním, nikoli bezpečným smazáním, takže pokud byla data citlivá, proveďte místo toho čistou instalaci. Pokud jste zapnuli Secure Boot, před resetem ho [vypněte](#turn-off-secure-boot). Počítač, který byl kvůli Secure Boot přesunut na systemd-boot, se vrátí ke svému původnímu zavaděči, takže jeho další majitel nastaví Secure Boot od začátku.

## sudo bez hesla

Někdy chcete, aby `sudo` přestalo žádat o heslo, nejčastěji když za vás agent AI provádí dlouhou řadu systémové práce. _Setup > Security > Passwordless Sudo_ se zeptá, jak dlouho má být přístup povolen: **15 minut**, **1 Hour**, **1 Day** nebo **Permanently**. Zatímco je přístup aktivní, objeví se vedle ostatních indikátorů v panelu nabídek červená varovná ikona. Kliknutím na ni nebo opětovným spuštěním příkazu přístup vypnete. Můžete také předat vlastní počet minut (od 1 do 1440) pomocí `omarchy-sudo-passwordless 30` nebo použít `omarchy-sudo-passwordless permanent`.

Časovaný přístup automaticky vyprší, včetně ihned po obnovení z režimu spánku, který překročil lhůtu. Restartování počítače ho ukončí předčasně. Trvalý přístup přežije restarty a zůstává povolený, dokud ho nezakážete.

Aktualizace nebo odebrání balíčku nastavení Omarchy ukončí jakékoli dočasné povolení předtím, než se změní jeho podpora vypršení. Pokud příkaz ohlásí chybu autorizace nebo čištění, vyřešte ji před pokusem o povolení dalšího povolení; chyba neznamená, že přístup bez hesla není aktivní.

Mějte v tom jasno: zatímco je to zapnuté, cokoli běžící pod vaším uživatelem může dělat cokoli jako root, aniž by bylo požádáno. To je celý smysl a je to také celé riziko.

## Přihlášení bez hesla

Některé počítače musí startovat, aniž by tam někdo byl, kdo by zadal heslo disku: vzdálený počítač, domácí server nebo počítač, který jste předali agentovi. _Setup > Security > Passwordless Login_ vloží do spouštěcího obrazu klíč, který odemkne disk, takže se počítač spustí přímo na vaši plochu, pro **příští start**, **příští 3 starty** nebo **vždy**. Probouzení ze spánku také přestane žádat o vaše heslo. Spusťte to znovu, abyste to vypnuli, čímž se klíč z disku odebere.

Zatímco je to zapnuté, šifrování již počítač nechrání před někým, kdo si ho vezme: klíč cestuje s ním. Zapínejte to pouze na dobu, po kterou to potřebujete.

## Secure Boot

Secure Boot zajišťuje, že váš počítač před spuštěním zkontroluje, že zavaděč a jádro jsou podepsané. Některé hry to potřebují, například [Fortnite](26-gaming.md#fortnite). Funguje na většině počítačů Intel a AMD. Není k dispozici na počítačích ARM (notebooky RTX Spark, DGX Spark, notebooky Snapdragon, Raspberry Pi), počítačích Mac, Steam Deck ani HP ZBook Ultra G3a 16. ZBook potřebuje řešení problému se spánkem, které koliduje se Secure Boot.

### Než začnete

- Pokud také používáte Windows s BitLocker, [pozastavte BitLocker](#windows-and-bitlocker) před změnou čehokoli v nastavení UEFI.
- Spusťte `omarchy update` a restartujte, pokud vás o to požádá.
- V nastavení UEFI zapněte **TPM 2.0** (často nazývané Intel PTT nebo AMD fTPM) a **IOMMU** (Intel VT-d nebo AMD-Vi).
- Vaše nastavení UEFI vám musí umožnit vymazat klíče Secure Boot. Některé notebooky, jako mnoho Razer Blades, to neumožňují a Secure Boot zatím nemohou používat.
- Nejjednodušší způsob je _Setup > Security > Secure Boot_ v nabídce Omarchy (`Super + Space`), které vás provede vším níže a po každém restartu se znovu otevře. Pokud tam tato položka nabídky není, Secure Boot není na této instalaci k dispozici.
- Nejprve spusťte `omarchy-boot-backend`. Pokud říká `limine`, musíte použít nabídku, protože nejprve přesune váš počítač na systemd-boot, zavaděč, který Secure Boot potřebuje. To vyžaduje dva restarty a nelze to vrátit zpět. Přesun smaže vaše starší snímky a Windows může zmizet ze spouštěcí nabídky, takže se před začátkem ujistěte, že vlastní spouštěcí nabídka vašeho počítače dokáže spustit Windows.
- Hibernace nefunguje, když je Secure Boot zapnutý, a některé starší snímky nelze obnovit.

### Zapnutí Secure Boot

1. Zkontrolujte, zda je váš počítač připraven.

   ```bash
   sudo omarchy boot secure --check
   ```

   Pokud nic nevypíše, jste připraveni. Pokud ohlásí problém, opravte ho (viz [Řešení problémů](#troubleshooting)) a spusťte kontrolu znovu.

2. Pokud jste již nastavili Omarchy Secure Boot a ponechali si jeho klíče, nebo spravujete své klíče pomocí `sbctl`, přeskočte ke kroku 3. Pokud spoléháte na jiné vlastní klíče Secure Boot, zde se zastavte a poraďte se s tím, kdo tyto klíče spravuje. Jejich vymazání může zabránit spuštění jiného operačního systému. Jinak restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup`, vymažte všechny klíče Secure Boot, jak je uvedeno v tabulce níže, poté uložte a ukončete.

3. Zpět v Omarchy zapněte Secure Boot a restartujte:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Většina počítačů po tomto kroku Secure Boot sama zapne. Pokud váš ne, zapněte ho v nastavení UEFI. Na deskách ASUS také nastavte **OS Type** na **Windows UEFI Mode**.

5. Zkontrolujte, že to funguje. Každý řádek by měl říkat `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Pokud jste pozastavili BitLocker, spusťte Windows a [znovu ho zapněte](#windows-and-bitlocker).

### Vymazání klíčů Secure Boot

Vyberte možnost, která vymaže **všechny** klíče. Nevybírejte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy nabídek se mezi modely liší, takže pokud to nemůžete najít, podívejte se do příručky k vašemu počítači.

| Značka | Kde to najít |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: povolte **Custom Mode**, poté **Delete All Keys**. Nechte Custom Mode zapnutý. Pokud poté obrazovka zůstává při startu černá na stolním počítači s grafickou kartou, zapojte monitor místo toho do základní desky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. U některých modelů **Reset to Setup Mode** je všechny nevymaže. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, poté _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypněte **Provision Factory Default Keys**, poté _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, poté _Key Management > Reset to Setup Mode_. Odpovězte ne, pokud nabídne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, poté _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, poté při restartu potvrďte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Nechte **Enforce Secure Boot** zapnutý. |

### Windows a BitLocker

Pokud také používáte Windows s BitLocker, uložte svůj 48místný obnovovací klíč někam jinam než na tento počítač. Před změnou jakéhokoli nastavení UEFI otevřete ve Windows terminál jako správce a spusťte:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Když jste připraveni BitLocker znovu zapnout, spusťte Windows z vlastní spouštěcí nabídky vašeho počítače a spusťte toto v terminálu správce.

```powershell
manage-bde -protectors -enable C:
```

### Vypnutí Secure Boot

1. Pokud používáte Windows s BitLocker, [nejprve ho pozastavte](#windows-and-bitlocker).
2. Restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Disabled**.
3. Zpět v Omarchy spusťte:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Pokud jste pozastavili BitLocker, spusťte Windows a [znovu ho zapněte](#windows-and-bitlocker).

### Řešení problémů

| Problém | Oprava |
|---|---|
| Kontrola zmiňuje moduly DKMS | Secure Boot nemůže načíst ovladače, které si váš počítač sám sestavil. Odeberte balíček `-dkms`, který uvádí, a jeho zbylou složku v `/var/lib/dkms`, nebo ho nahraďte podepsanou verzí Omarchy, jako je `linux-omarchy-nvidia-open` pro `nvidia-open-dkms`. Pro ovladače Xbox spusťte `omarchy install gaming xbox-controllers`. Podepsané ovladače potřebují, aby `linux-omarchy` bylo vaším jediným jádrem a nebylo pozastaveno před aktualizacemi. |
| Chybí TPM 2.0 | Zapněte **TPM 2.0** (Intel PTT nebo AMD fTPM) v nastavení UEFI. Pokud je k dispozici nastavení banky PCR, zvolte **SHA-256**. |
| IOMMU není k dispozici | Zapněte **Intel VT-d** nebo **AMD-Vi** v nastavení UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spusťte `sudo omarchy-boot-rebuild` a restartujte. |
| Chyba `immutable` klíče během registrace | Váš firmware mohl vymazat pouze jeden klíč. Pokud nastavujete s novými klíči, použijte možnost, která vymaže **všechny** klíče Secure Boot. |
| `SecureBoot=0` po restartu | Zapněte **Secure Boot** v nastavení UEFI. Na deskách ASUS také nastavte **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Jiný nástroj, jako `sbctl sign`, znovu podepsal spouštěcí soubory Omarchy. Spusťte `sudo omarchy boot secure status` a použijte `sudo sbctl remove-file <path>` pro každou cestu uvedenou na řádku `sbctl tracking`. Pokud chyba uvádí jádro, přeinstalujte ho pomocí `sudo pacman -S linux-omarchy`. Pokud uvádí zavaděč, spusťte `sudo pacman -S systemd-boot-omarchy-signed`. Poté spusťte `sudo omarchy-boot-rebuild`. Nepoužívejte `sbctl sign` na soubory Omarchy. |
| Obnovení továrního nastavení nebo obnova snímku odmítá spuštění | Nejprve [vypněte Secure Boot](#turn-off-secure-boot). |

## Podpisové klíče

Veřejný klíč pro všechny podpisy ISO a balíček repozitáře Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ověřit na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Balíček `omarchy/omarchy-keyring` ho také obsahuje a bude použit k bezproblémovému zavedení případných aktualizací.

Podpis pro jakékoli vydání ISO najdete přidáním `.sig` k jeho URL, jako `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` nebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínské edice začínají místo toho `omarchy-cn`, jako `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
