# Zabezpečení

Omarchy bere zabezpečení nesmírně vážně. Má to být operační systém, který můžete používat na _Skutečnou práci_ ve _Skutečném světě_. Kde ztráta notebooku nemůže vést k bezpečnostní nouzi. Takže tady je, co děláme:

1. *Šifrování celého disku je vždy zapnuté*: Toto je nejdůležitější krok k zajištění fyzické ochrany vašich dat. Pokud počítač ztratíte nebo vám ho ukradnou, data jsou plně zašifrovaná pomocí standardního LUKS (Linux Unified Key Setup).
2. *Firewall je ve výchozím nastavení povolený*: Veškerý příchozí provoz je ve výchozím nastavení blokovaný, s několika výjimkami: port 53317 pro [LocalSend](https://localsend.org/); dotazy DNS na vlastní resolver počítače na adrese mostu Dockeru (172.17.0.1), přijímané z rozsahů privátních adres, které Docker dává svým kontejnerům; a multicast DNS (port 5353), který umožňuje tiskárnám a dalším zařízením ve vaší síti, aby se navzájem našly, a také tam oznamuje název vašeho počítače. Kromě toho firewall zachovává standardní povolení UFW pro ping, získání adresy z vašeho routeru (DHCP) a zjišťování UPnP. Dokonce i ssh je vypnuté, dokud ho nezapnete přes _Setup > Security > SSHD_, což autorizuje váš klíč SSH, vypne přihlašování heslem a teprve poté otevře port 22 (s omezením rychlosti proti útokům hrubou silou). Dokonce i přístup k Dockeru zamykáme pomocí nastavení [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontejnery nebyly náhodou vystaveny světu.
3. *Arch má vždy nejnovější aktualizace*: Arch, základní distribuce, na které je Omarchy postavené, je průběžně aktualizovaná distribuce. To znamená, že jakákoli bezpečnostní zranitelnost, která je objevena a opravena v kterémkoli balíčku, je rychle k dispozici k instalaci pomocí `omarchy-update`. Tímto způsobem vždy používáte nejnovější, nejbezpečnější verze všeho.
4. *Omarchy spravuje vlastní balíčky a mirror*: Omarchy se ve výchozím nastavení spoléhá pouze na balíčky z vlastních repozitářů Archu core/extra/multilib (na počítačích ARM z repozitářů Arch Linux ARM) a na vlastní Omarchy Package Repository. Software si můžete nainstalovat přímo z AUR, ale základní instalace to nedělá — z AUR čerpá jen pár volitelných instalací, jako jsou prohlížeče třetích stran.
5. *Cloudflare nás chrání před DDoS*: Distribuční infrastruktura Omarchy — ISO obrazy, balíčky Omarchy, mirror Archu — je chráněná za mohutným štítem Cloudflare proti DDoS a hostovaná na jejich CDN. To zajišťuje vynikající dostupnost.

## Změna hesel

Na zašifrované instalaci máte dvě hesla: jedno, které při spuštění odemyká disk, a jedno, kterým se přihlašujete a používáte `sudo`. Nastavení je nastaví jako stejná. _Update > Password_ v nabídce Omarchy změní obě najednou, takže zůstanou stejná: zeptá se na aktuální heslo disku, potom na nové, změní heslo disku a poté nastaví vaše přihlašovací heslo tak, aby se shodovalo. Bez šifrování disku změní jen vaše přihlašovací heslo. Pokud je změna přerušena, spusťte _Update > Password_ znovu: zeptá se na heslo, které nyní disk odemyká, dokončí změnu a nastaví na něj vaše přihlašovací heslo. Chcete-li změnit heslo jiného zašifrovaného disku, spusťte v terminálu `omarchy-drive-password`.

## Předání počítače, který jste už používali

Pokud svůj počítač předáváte někomu jinému, nemusíte ho znovu instalovat. Spusťte _Remove > Factory Reset_ v nabídce Omarchy, napište `reset` pro potvrzení, zadejte heslo šifrování disku, pokud budete vyzváni, a restartujte. Tím se smaže každý uživatelský účet a vše v `/home`, zahodí všechny balíčky a systémové změny, které jste od instalace provedli, a vymaže identitu počítače — síťová připojení, klíče hostitele a všechno. Po restartu se objeví průvodce nastavením z prvního spuštění, připravený pro nového majitele, aby zadal své vlastní jméno a heslo, které také odemkne disk, pokud je zašifrovaný.

Funguje to obnovením základního snímku, který instalační program pořídí, takže je to dostupné pouze na počítačích nainstalovaných z ISO Omarchy. A na disku nainstalovaném bez šifrování, jak to starší instalační programy umožňovaly, je reset spíše smazáním než bezpečným vymazáním, takže pokud byla data citlivá, proveďte místo toho čistou instalaci.

## Sudo bez hesla

Někdy chcete, aby `sudo` přestalo žádat o heslo, nejčastěji když za vás AI agent dělá dlouhý úsek systémové práce. _Setup > Security > Passwordless Sudo_ se zeptá, jak dlouho má být přístup povolen: **15 minut**, **1 hodina**, **1 den** nebo **Trvale**. Zatímco je přístup aktivní, objeví se vedle ostatních indikátorů v pruhu nabídek červená varovná ikona. Kliknutím na ni nebo opětovným spuštěním příkazu přístup vypnete. Můžete také předat vlastní počet minut (od 1 do 1440) pomocí `omarchy-sudo-passwordless 30`, nebo použít `omarchy-sudo-passwordless permanent`.

Časově omezený přístup vyprší automaticky, a to i okamžitě po obnovení z uspání, které překročilo lhůtu. Restartování počítače ho ukončí předčasně. Trvalý přístup přežije restarty a zůstává povolený, dokud ho nevypnete.

Aktualizace nebo odebrání balíčku s nastaveními Omarchy ukončí každé dočasné povolení předtím, než se změní jeho podpora expirace. Pokud příkaz nahlásí chybu autorizace nebo čištění, vyřešte ji, než se pokusíte povolit další povolení; chyba neznamená, že přístup bez hesla není aktivní.

Mějte v tom jasno: zatímco je to zapnuté, cokoli běžící pod vaším uživatelem může dělat cokoli jako root, aniž by bylo požádáno. To je celý smysl, a je to také celé riziko.

## Přihlášení bez hesla

Některé počítače se musí spustit, aniž by tam byl někdo, kdo zadá heslo disku: vzdálený počítač, domácí server, nebo počítač, který jste předali agentovi. _Setup > Security > Passwordless Login_ vloží klíč, který odemyká disk, do spouštěcího obrazu, takže se počítač spustí rovnou na vaši plochu, pro **Příští spuštění**, **Příští 3 spuštění** nebo **Vždy**. Probouzení ze spánku se také přestane ptát na vaše heslo. Spusťte to znovu pro vypnutí, což klíč z disku odstraní.

Zatímco je to zapnuté, šifrování už počítač nechrání před někým, kdo si ho vezme: klíč cestuje s ním. Zapínejte to jen na tak dlouho, jak to potřebujete.

## Secure Boot

Secure Boot zajistí, že váš počítač před spuštěním zkontroluje, zda jsou zavaděč a jádro podepsané. Některé hry to potřebují, jako [Fortnite](26-gaming.md#fortnite). Funguje na většině počítačů Intel a AMD. Počítače Mac, Steam Deck a HP ZBook Ultra G3a 16 jsou vyloučeny. ZBook potřebuje řešení pro spánek, které je v konfliktu se Secure Boot.

### Než začnete

- Pokud používáte také Windows s BitLockerem, [pozastavte BitLocker](#windows-and-bitlocker) předtím, než cokoli změníte v nastavení UEFI.
- Spusťte `omarchy update` a restartujte, pokud vás k tomu vyzve.
- V nastavení UEFI zapněte **TPM 2.0** (často nazývané Intel PTT nebo AMD fTPM) a **IOMMU** (Intel VT-d nebo AMD-Vi).
- Spusťte `omarchy-boot-backend`. Pokud řekne `limine`, přepněte nejprve na systemd-boot pomocí _Update > Secure Bootloader_ v nabídce Omarchy (`Super + Space`) a restartujte dvakrát, až budete vyzváni. Přepnutí smaže vaše starší snímky a Windows může zmizet ze spouštěcí nabídky (stále ho můžete spustit z vlastní spouštěcí nabídky vašeho počítače). Pokud tam ta položka nabídky není, Secure Boot není na této instalaci dostupný.
- Vaše nastavení UEFI vám musí umožnit vymazat klíče Secure Boot. Některé notebooky, jako mnoho modelů Razer Blade, to neumožňují a Secure Boot zatím nemohou používat.
- Hibernace nefunguje, zatímco je Secure Boot zapnutý, a některé starší snímky nelze obnovit.

### Zapnutí Secure Boot

1. Zkontrolujte, zda je váš počítač připravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Pokud nic nevypíše, jste připraveni. Pokud nahlásí problém, opravte ho (viz [Řešení potíží](#troubleshooting)) a spusťte kontrolu znovu.

2. Pokud jste již nastavili Omarchy Secure Boot a ponechali si jeho klíče, nebo své klíče spravujete pomocí `sbctl`, přeskočte na krok 3. Pokud se spoléháte na jiné vlastní klíče Secure Boot, zastavte se zde a poraďte se s tím, kdo tyto klíče spravuje. Jejich vymazání může zabránit spuštění jiného operačního systému. Jinak restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup`, vymažte všechny klíče Secure Boot, jak je uvedeno v tabulce níže, a poté uložte a ukončete.

3. Zpět v Omarchy zapněte Secure Boot a restartujte:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Většina počítačů si po tomto Secure Boot zapne sama. Pokud váš ne, zapněte ho v nastavení UEFI. Na deskách ASUS také nastavte **OS Type** na **Windows UEFI Mode**.

5. Zkontrolujte, že to funguje. Každý řádek by měl říkat `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Pokud jste pozastavili BitLocker, spusťte Windows a [zapněte ho zpět](#windows-and-bitlocker).

### Vymazání klíčů Secure Boot

Zvolte možnost, která vymaže **všechny** klíče. Nevolte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy nabídek se mezi modely liší, takže pokud to nemůžete najít, podívejte se do příručky k vašemu počítači.

| Značka | Kde to najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: povolte **Custom Mode**, poté **Delete All Keys**. Nechte Custom Mode zapnutý. Pokud obrazovka poté při spuštění zůstane černá na stolním počítači s grafickou kartou, zapojte monitor místo toho do základní desky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na některých modelech **Reset to Setup Mode** nevymaže všechny. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, poté _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypněte **Provision Factory Default Keys**, poté _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, poté _Key Management > Reset to Setup Mode_. Odpovězte ne, pokud nabídne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, poté _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, poté potvrďte při restartu. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Nechte **Enforce Secure Boot** zapnuté. |

### Windows a BitLocker

Pokud používáte také Windows s BitLockerem, uložte si svůj 48místný obnovovací klíč někam jinam než do tohoto počítače. Před změnou jakéhokoli nastavení UEFI otevřete ve Windows terminál jako správce a spusťte:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Až budete připraveni BitLocker znovu zapnout, spusťte Windows z vlastní spouštěcí nabídky vašeho počítače a spusťte toto v terminálu správce.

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

4. Pokud jste pozastavili BitLocker, spusťte Windows a [zapněte ho zpět](#windows-and-bitlocker).

### Řešení potíží

| Problém | Řešení |
|---|---|
| Kontrola zmiňuje moduly DKMS | Secure Boot nemůže načíst ovladače, které si váš počítač sám sestavil. Odeberte balíček `-dkms`, který uvádí, a jeho zbývající složku v `/var/lib/dkms`, nebo ho nahraďte podepsanou verzí Omarchy, jako je `linux-omarchy-nvidia-open` pro `nvidia-open-dkms`. Pro gamepady Xbox spusťte `omarchy install gaming xbox-controllers`. Podepsané ovladače potřebují, aby `linux-omarchy` bylo vaším jediným jádrem a nebylo zadržováno před aktualizacemi. |
| Chybí TPM 2.0 | Zapněte **TPM 2.0** (Intel PTT nebo AMD fTPM) v nastavení UEFI. Pokud existuje nastavení banky PCR, zvolte **SHA-256**. |
| IOMMU není k dispozici | Zapněte **Intel VT-d** nebo **AMD-Vi** v nastavení UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spusťte `sudo omarchy-boot-rebuild` a restartujte. |
| Chyba `immutable` klíče během registrace | Váš firmware možná vymazal pouze jeden klíč. Pokud nastavujete s novými klíči, použijte možnost, která vymaže **všechny** klíče Secure Boot. |
| `SecureBoot=0` po restartu | Zapněte **Secure Boot** v nastavení UEFI. Na deskách ASUS také nastavte **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Jiný nástroj, jako například `sbctl sign`, znovu podepsal spouštěcí soubory Omarchy. Spusťte `sudo omarchy boot secure status` a použijte `sudo sbctl remove-file <path>` pro každou cestu uvedenou na řádku `sbctl tracking`. Pokud chyba uvádí jádro, přeinstalujte ho pomocí `sudo pacman -S linux-omarchy`. Pokud uvádí zavaděč, spusťte `sudo pacman -S systemd-boot-omarchy-signed`. Poté spusťte `sudo omarchy-boot-rebuild`. Nepoužívejte `sbctl sign` na soubory Omarchy. |
| Obnovení do továrního nastavení nebo obnovení snímku odmítá spustit se | Nejprve [vypněte Secure Boot](#turn-off-secure-boot). |

## Podpisové klíče

Veřejný klíč pro všechny podpisy ISO a balíčky repozitáře Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ověřit na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Balíček `omarchy/omarchy-keyring` ho také obsahuje a bude použit k bezproblémovému zavedení případných aktualizací.

Podpis pro každé vydání ISO najdete přidáním `.sig` k jeho URL, jako `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` nebo `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
