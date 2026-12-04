# Zabezpečení

Omarchy bere bezpečnost nesmírně vážně. Má to být operační systém, který můžete používat ke _skutečné práci_ ve _skutečném světě_. Kde ztráta notebooku nemůže vést k bezpečnostní nouzi. Takže tady je, co děláme:

1. *Šifrování celého disku je vždy zapnuté*: Toto je nejdůležitější krok k zabezpečení fyzické ochrany vašich dat. Pokud se váš počítač ztratí nebo vám ho ukradnou, data jsou plně zašifrovaná pomocí standardního LUKS (Linux Unified Key Setup).
2. *Firewall je ve výchozím nastavení povolený*: Veškerý příchozí provoz je ve výchozím nastavení blokovaný, s několika výjimkami: port 53317 pro [LocalSend](https://localsend.org/); dotazy DNS na vlastní resolver počítače na adrese mostu Dockeru (172.17.0.1), přijímané z rozsahů privátních adres, které Docker přiděluje svým kontejnerům; a multicast DNS (port 5353), který umožňuje tiskárnám a dalším zařízením ve vaší síti najít se navzájem a také tam oznamuje název vašeho počítače. Kromě toho firewall zachovává standardní povolení UFW pro ping, získání adresy z vašeho routeru (DHCP) a vyhledávání UPnP. Dokonce i ssh je vypnuté, dokud ho nezapnete přes _Setup > Security > SSHD_, což autorizuje váš SSH klíč, vypne přihlašování heslem a teprve poté otevře port 22 (s omezením rychlosti proti útokům hrubou silou). Dokonce zamykáme i přístup k Dockeru pomocí nastavení [ufw-docker](https://github.com/chaifeng/ufw-docker), abychom zabránili náhodnému vystavení vašich kontejnerů světu.
3. *Arch má vždy nejnovější aktualizace*: Arch, základní distro, na kterém je Omarchy postavené, je rolling distribuce. To znamená, že jakákoli bezpečnostní zranitelnost, která je objevena a opravena v jakémkoli balíčku, je rychle dostupná k instalaci pomocí `omarchy-update`. Tímto způsobem vždy používáte nejnovější, nejbezpečnější verze všeho.
4. *Omarchy udržuje vlastní balíčky a zrcadlo*: Omarchy ve výchozím nastavení spoléhá pouze na balíčky z vlastních repozitářů Archu core/extra/multilib (na počítačích ARM z Arch Linux ARM) a na vlastní Omarchy Package Repository. Software můžete instalovat přímo z AUR, ale základní instalace to nedělá — z AUR čerpá pouze několik volitelných instalací, například prohlížeče třetích stran.
5. *Cloudflare nás chrání před DDoS*: Distribuční infrastruktura Omarchy — ISO obrazy, balíčky Omarchy, zrcadlo Archu — je chráněná za impozantním DDoS štítem Cloudflare a hostovaná na jejich CDN. To zajišťuje vynikající dostupnost.

## Změna vašich hesel

Na zašifrované instalaci máte dvě hesla: jedno, které odemyká disk při startu, a druhé, kterým se přihlašujete a používáte `sudo`. Prvotní nastavení je nastaví na stejnou hodnotu. _Update > Password_ v nabídce Omarchy změní obě najednou, takže zůstanou stejná: zeptá se na aktuální heslo disku, poté na nové, změní heslo disku a poté nastaví vaše přihlašovací heslo tak, aby odpovídalo. Bez šifrování disku změní pouze vaše přihlašovací heslo. Pokud je změna přerušena, spusťte _Update > Password_ znovu: zeptá se na heslo, které nyní odemyká disk, dokončí změnu a nastaví na něj vaše přihlašovací heslo. Chcete-li změnit heslo jiného zašifrovaného disku, spusťte v terminálu `omarchy-drive-password`.

## Předání počítače, který jste již používali

Pokud předáváte svůj počítač někomu jinému, nemusíte ho přeinstalovávat. Spusťte _Remove > Factory Reset_ v nabídce Omarchy, zadejte `reset` pro potvrzení, v případě výzvy zadejte heslo šifrování disku a restartujte. Tím se smaže každý uživatelský účet a vše v `/home`, zahodí všechny balíčky a systémové změny, které jste od instalace provedli, a vymaže identitu počítače — síťová připojení, klíče hostitele a vše. Co se vrátí, je průvodce nastavením z prvního spuštění, připravený pro nového vlastníka, aby zadal své vlastní jméno a heslo, které také odemkne disk, pokud je zašifrovaný.

Funguje to obnovením základního snímku, který instalátor pořídí, takže je k dispozici pouze na počítačích nainstalovaných z ISO Omarchy. A na disku nainstalovaném bez šifrování, jak umožňovaly starší instalátory, je resetování odstraněním spíše než bezpečným vymazáním, takže pokud byla data citlivá, proveďte místo toho čerstvou instalaci.

## Sudo bez hesla

Někdy chcete, aby `sudo` přestalo žádat, nejčastěji když za vás AI agent vykonává dlouhý úsek systémové práce. _Setup > Security > Passwordless Sudo_ se zeptá, na jak dlouho povolit přístup: **15 minut**, **1 hodina**, **1 den** nebo **Trvale**. Zatímco je přístup aktivní, vedle ostatních indikátorů panelu nabídek se objeví červená varovná ikona. Kliknutím na ni nebo opětovným spuštěním příkazu přístup vypnete. Můžete také zadat vlastní počet minut (od 1 do 1440) pomocí `omarchy-sudo-passwordless 30` nebo použít `omarchy-sudo-passwordless permanent`.

Časovaný přístup automaticky vyprší, včetně okamžitě po obnovení z pozastavení, které překročilo lhůtu. Restartování počítače ho ukončí předčasně. Trvalý přístup přežije restarty a zůstává povolený, dokud ho nevypnete.

Aktualizace nebo odstranění balíčku nastavení Omarchy ukončí jakékoli dočasné oprávnění dříve, než se změní jeho podpora vypršení. Pokud příkaz hlásí chybu autorizace nebo čištění, vyřešte ji před pokusem o povolení dalšího oprávnění; chyba neznamená, že přístup bez hesla není aktivní.

Mějte v této věci jasno: zatímco je zapnutý, cokoli běžící pod vaším uživatelem může dělat cokoli jako root bez dotazu. To je celý smysl a je to také celé riziko.

## Přihlášení bez hesla

Některé počítače musí startovat, aniž by tam někdo zadával heslo disku: vzdálený počítač, domácí server nebo počítač, který jste předali agentovi. _Setup > Security > Passwordless Login_ vloží klíč, který odemyká disk, do bootovacího obrazu, takže počítač nabootuje přímo na vaši plochu, pro **Příští spuštění**, **Příští 3 spuštění** nebo **Vždy**. Probouzení ze spánku také přestane žádat o vaše heslo. Spusťte to znovu pro vypnutí, čímž se klíč z disku odstraní.

Zatímco je zapnuté, šifrování již počítač nechrání před někým, kdo si ho vezme: klíč cestuje s ním. Zapínejte ho jen na tak dlouho, jak potřebujete.

## Secure Boot

Omarchy nabízí volitelný UEFI Secure Boot na x86_64 s bootloadery a jádry podepsanými Omarchy. Na svém počítači negenerujete, neukládáte ani nerotujete podpisové klíče jádra: Omarchy podepisuje bootloader a jádro centrálně a `omarchy-boot-secure` zapíše veřejný Root CA Omarchy vedle klíčů Microsoftu.

Před povolením Secure Boot potvrďte, že váš počítač splňuje tyto požadavky:

- **Firmware UEFI x86_64** s **TPM 2.0** a **hardwarovým IOMMU** (Intel VT-d nebo AMD-Vi) povoleným v nastavení UEFI. BIOS/legacy boot, Macy s Intelem a T2, Steam Deck, HP ZBook Ultra G3a 16 a ARM (`aarch64`) dnes nejsou podporovány.
- **`systemd-boot` aktivní:** zkontrolujte pomocí `omarchy-boot-backend`. Pokud váš počítač používá Limine, nejprve přepněte pomocí _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`), což vyžaduje dva úspěšné starty k dokončení, a potvrďte `Switch: active` pomocí `omarchy-boot-switch status`. Přepnutí odstraní snímky Limine a může vyřadit položky jiných OS z bootovací nabídky.
- **Žádné aktivní moduly DKMS:** pod uzamčením jádra nelze načíst místně sestavené nepodepsané moduly DKMS. Odstraňte všechny balíčky `*-dkms` a zbylé stromy pod `/var/lib/dkms` nebo přepněte na předpřipravené ovladačové balíčky Omarchy (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (nebo existující klíče `sbctl`):** váš firmware vám musí umožnit vymazat klíče Secure Boot do Setup Mode, aby `omarchy-boot-secure` mohl zapsat Root CA Omarchy. Notebooky, jejichž firmware skrývá správu klíčů Secure Boot (například mnoho modelů Razer Blade), nemohou zapsat vlastní CA, dokud Omarchy nedodá shim podepsaný Microsoftem.
- **Kompromis s hibernací:** uzamčení jádra blokuje obnovení neověřených obrazů hibernace, takže hibernace není dostupná, zatímco je povolený Secure Boot.

### Povolení Secure Boot

1. Spusťte `omarchy update` a restartujte, pokud bylo nainstalováno nové jádro.

2. Nainstalujte nástroj pro nastavení a zkontrolujte svůj počítač předtím, než sáhnete na nastavení UEFI:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Pokud dual-bootujete Windows s **BitLocker**, pozastavte BitLocker v povýšeném Windows PowerShell **před** změnou jakýchkoli klíčů nebo nastavení Secure Boot (včetně aktualizací klíčů User Mode) a mějte po ruce svůj 48místný obnovovací klíč BitLocker:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Vstupte do UEFI Setup Mode (jednorázový krok v BIOSu).** Přeskočte tento krok, pokud již spravujete klíče pomocí `sbctl` v User Mode nebo pokud již je zapsán Root CA Omarchy. Zálohujte všechny vlastní klíče, které si chcete ponechat, restartujte do nastavení UEFI pomocí `systemctl reboot --firmware-setup` a vymažte **všechny** klíče Secure Boot (nevybírejte _Restore Factory Keys_, u Dellu _Reset All Keys_ ani _Reset BIOS Defaults_):

   | Firmware / Výrobce | Kde vstoupit do Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (ponechte _Enforce Secure Boot_ povolený). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Ponechte _Custom Mode_ povolený a vyhněte se _Reset All Keys_. U desktopů Dell XPS s diskrétními GPU (například XPS 8950/8960) přepněte monitor na výstup integrovaného displeje, pokud POST po smazání klíčů zůstane prázdný. |
   | **ThinkPad / Lenovo** | Použijte možnost specifickou pro model pod _Security > Secure Boot_, která vymaže **všechny** klíče Secure Boot. Vymazání pouze `PK` může ponechat `KEK` a `db` neměnné. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, desktopy)** | _Security_ nebo _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (nebo _Delete all Secure Boot variables_). |

5. Nabootujte zpět do Omarchy a povolte Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Restartujte. Mnoho desek po zápisu automaticky zapne Secure Boot; pokud vaše ho nechá vypnutý, otevřete nastavení UEFI a nastavte **Secure Boot** na **Enabled**. Po nabootování zpět do Omarchy ověřte, že projde všech 14 kontrol:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Pokud dual-bootujete Windows, nabootujte Windows přes bootovací nabídku firmware, abyste potvrdili, že se čistě spustí. Pokud byl BitLocker pozastaven v kroku 3, ověřte, že `Confirm-SecureBootUEFI` vrací `True` v povýšeném PowerShell, a obnovte BitLocker, aby se znovu zapečetil vůči aktualizované databázi Secure Boot:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Nikdy nespouštějte `sbctl sign` na jádro Omarchy ani `systemd-boot` — obojí přichází předpodepsané Omarchy a `omarchy-boot-secure` odmítá místně přepodepsané kopie.

### Zakázání Secure Boot

1. Pokud dual-bootujete Windows s BitLocker, pozastavte BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) před změnou nastavení UEFI Secure Boot nebo obnovením továrních klíčů.
2. Restartujte do nastavení firmware UEFI a nastavte **Secure Boot** na **Disabled**.
3. Nabootujte zpět do Omarchy a spusťte:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` odmítne, zatímco firmware stále hlásí Secure Boot povolený, takže nemůžete omylem nechat svůj počítač nenabootovatelný. Jakmile je zakázán, můžete volitelně obnovit tovární klíče v BIOSu a poté nabootovat Windows pro obnovení BitLocker.

### Řešení problémů

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Odstraňte uvedený balíček `*-dkms` a zbylý adresář pod `/var/lib/dkms` nebo přepněte na předpřipravený podepsaný balíček, například `linux-omarchy-nvidia-open` nebo `linux-omarchy-nvidia-580xx`, poté znovu spusťte `sudo omarchy-boot-secure --check`.
- **`File is immutable: .../KEK-...` nebo `db-...`:** Bylo vymazáno pouze `PK`. Použijte možnost firmware, která vymaže **všechny** klíče Secure Boot, restartujte a zkuste znovu `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` nebo `Signed systemd-boot loader has an extra signature`:** Zrušte sledování uvedené cesty pomocí `sudo sbctl remove-file <path>`, přeinstalujte `linux-omarchy` nebo `systemd-boot-omarchy-signed`, spusťte `sudo omarchy-boot-rebuild` a zkuste znovu.
- **`Omarchy Secure Boot is enabled` během továrního resetu nebo obnovení starého snímku:** Vypněte Secure Boot ve firmware a nejprve spusťte `sudo omarchy-boot-secure disable`.

## Podpisové klíče

Veřejný klíč pro všechny podpisy ISO a balíček repozitáře Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ověřte na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Balíček `omarchy/omarchy-keyring` ho také obsahuje a bude použit k bezproblémovému zavedení všech potenciálních aktualizací.

Podpis pro jakékoli vydání ISO najdete přidáním `.sig` k jeho URL, například `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` nebo `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
