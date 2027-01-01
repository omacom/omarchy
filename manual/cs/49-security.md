# Bezpečnost

Omarchy bere bezpečnost nesmírně vážně. Má to být operační systém, který můžete používat na _skutečnou práci_ ve _skutečném světě_, kde ztráta notebooku nesmí vést k bezpečnostní nouzi. Hned po instalaci, aniž byste museli cokoli nastavovat:

- **Aktuální ISO Omarchy šifruje váš systém i soubory.** Používá LUKS, standardní linuxové šifrování disku. Heslo k disku chrání vaše soubory, pokud počítač ztratíte nebo vám ho ukradnou. Starší instalace mohly být nastaveny bez šifrování.
- **Firewall je zapnutý.** Veškerý příchozí provoz je blokován kromě toho mála, které domácí síť potřebuje. Viz [firewall](#the-firewall).
- **Bezpečnostní opravy přicházejí rychle.** Arch, distribuce, na které je Omarchy postavený, je průběžně aktualizovaná distribuce, takže oprava jakékoli zranitelnosti je k dispozici, jakmile je zabalena. Spusťte `omarchy update` a máte ji.
- **Váš software pochází z krátkého seznamu zdrojů.** Viz [odkud pochází váš software](#where-your-software-comes-from).

Zbytek této kapitoly je o tom, co můžete změnit: vaše hesla, kdy si je počítač vyžádá, jak počítač předat dál a Secure Boot. Přihlášení otiskem prstu a pomocí FIDO2 viz [hardwarová autentizace](38-hardware-authentication.md).

## Změna hesel

Šifrovaná instalace má dvě hesla: jedno odemyká disk při spuštění, druhé slouží k přihlášení a pro `sudo`. Nastavení je vytvoří stejná a _Aktualizace > Heslo_ v nabídce Omarchy (`Super + Space`) je mění obě společně, takže stejná zůstanou. Zeptá se na aktuální heslo k disku, potom na nové, změní heslo disku a následně nastaví vaše přihlašovací heslo tak, aby se shodovalo.

- Na počítači bez šifrování disku změní pouze vaše přihlašovací heslo.
- Pokud se změna přeruší, spusťte _Aktualizace > Heslo_ znovu. Zeptá se na heslo, které nyní disk odemyká, změnu dokončí a nastaví podle něj vaše přihlašovací heslo.
- Heslo jiného šifrovaného disku změníte spuštěním `omarchy drive password` v terminálu.

## Sdílení počítače

_Nastavení > Uživatelé > Přidat_ vytvoří na vašem počítači účet pro někoho jiného. Každý si zvolí vlastní heslo a právě toto heslo stačí k prokázání, kdo jste: při spuštění počítače zadáte své a otevře se vaše plocha, jiný člověk zadá své a otevře se jeho. Přihlašovací obrazovka funguje stejně.

Pro změnu osoby zamkněte obrazovku a nechte dotyčného zadat jeho heslo. Vaše plocha zůstane otevřená za jeho plochou a vrátí se přesně tak, jak jste ji zanechali, až jeho plochu zamknete a zadáte své heslo. Ikona lidí na pravém konci horní lišty ukazuje, kdo je přihlášený a kolik místa zabírají soubory jednotlivých uživatelů; výběrem někoho tam se obrazovka pro vás zamkne. Vypnutí nebo restart vás varuje, pokud je ještě někdo jiný přihlášený.

- **Administrátoři** mohou měnit systém a přidávat nebo odstraňovat lidi. **Standardní** uživatelé nemohou.
- Každé heslo musí být odlišné od hesel všech ostatních. Administrátor může komukoli nastavit nové heslo v _Nastavení > Uživatelé_. Standardní uživatelé si vlastní heslo mění v _Aktualizace > Heslo_, pokud počítač není šifrovaný; v tom případě to provádí administrátor.
- Na šifrovaném počítači heslo každého člověka odemyká disk, takže disk je jen tak bezpečný, jak bezpečné je nejslabší z těchto hesel. Účty lidem v běžném používání brání v přístupu k souborům ostatních, ale kdo umí disk otevřít a ví, jak na to, může číst vše, co na něm je. Sdílejte proto počítač s lidmi, kterým důvěřujete.
- Zámek disku (níže) funguje pro jednoho člověka. Přidání druhého člověka jej vypne, a to včetně jeho klíče pro obnovení.
- Pokud někoho smažete, jeho heslo přestane disk odemykat. Můžete si ponechat jeho soubory, které pak budou vaše.

## sudo bez hesla

Někdy chcete, aby `sudo` přestalo žádat o heslo, nejčastěji když za vás AI agent provádí dlouhou řadu systémových prací. Zapíná se to v _Nastavení > Zabezpečení > sudo bez hesla_ a zůstává to zapnuté, i po restartu, dokud to nevypnete. Celou dobu vedle ostatních indikátorů v horní liště sedí varovná ikona, ve většině motivů červená. Klikněte na ni nebo příkaz spusťte znovu a sudo bez hesla vypnete. V terminálu je to `omarchy security passwordless sudo`.

Pokud příkaz ohlásí chybu autorizace nebo čištění, vyřešte ji před dalším pokusem: chyba neznamená, že je sudo bez hesla vypnuté.

Buďte v tomto ohledu střízliví: dokud je to zapnuté, může cokoli běžící pod vaším uživatelem dělat cokoli jako root, aniž by se ptalo. To je celý smysl této funkce a zároveň celé riziko.

## Zámek disku

Na počítači s bezpečnostním čipem TPM 2.0 sváže _Nastavení > Zabezpečení > Zámek disku_ váš šifrovaný disk s tímto počítačem. Při spuštění stále zadáváte stejné heslo k disku, ale funguje pouze spolu s čipem, takže kdo disk vyjme nebo zkopíruje, nemůže ho otevřít jen pomocí hesla. Nová instalace to obvykle zapne sama, když to počítač podporuje, ale na šifrovaném disku, který jste si připravili sami, to nechá vypnuté.

Zapnutím získáte klíč pro obnovení, pokud ho disk už nemá. Uložte si ho do správce hesel: otevře disk, pokud se čip někdy resetuje nebo vymění. Zámek disku vypnete opětovným výběrem této možnosti, což byste měli udělat před přesunutím disku do jiného počítače nebo výměnou základní desky. V terminálu totéž udělá `omarchy security tpm`.

## Přihlášení bez hesla

Některé počítače musí nastartovat bez toho, aby tam někdo zadával heslo k disku: vzdálený počítač, domácí server nebo počítač, který jste předali agentovi. _Nastavení > Zabezpečení > Přihlášení bez hesla_ vloží do spouštěcího obrazu klíč, který disk odemkne, takže počítač naběhne rovnou na vaši plochu. Probuzení z režimu spánku nebo z neaktivní obrazovky po vás také přestane žádat heslo, takže se zobrazí dotaz pouze tehdy, když obrazovku zamknete sami. Zůstává to zapnuté, s varovnou ikonou v horní liště, dokud na ikonu nekliknete nebo to nespustíte znovu pro vypnutí, což klíč z disku odstraní.

Dokud je to zapnuté, šifrování už počítač nechrání před někým, kdo ho vezme: klíč cestuje spolu s ním. Zapínejte to jen na tak dlouho, jak potřebujete. (Bezobslužné instalace takových počítačů viz [bezobslužné instalace](06-unattended-installs.md).)

## Klíče SSH

Každý počítač s TPM, bezpečnostním čipem vestavěným do většiny notebooků od roku 2016, může mít vlastní klíč SSH vázaný na tento čip. Mezi vašimi počítači se nikdy nekopíruje nic tajného a ztráta notebooku znamená odstranění jednoho klíče. Spuštěním `omarchy security ssh key` zobrazíte veřejný klíč tohoto počítače. Při prvním spuštění se jeden vytvoří.

Klíč funguje bez přístupové fráze i bez výzvy a jeho soubor je na jakémkoli jiném počítači nepoužitelný, takže ho nelze zkopírovat a použít jinde. Program běžící na tomto počítači pod vaším uživatelem ho přesto může během svého běhu použít. Klíče TPM jsou ECDSA, nikoli Ed25519, což GitHub i OpenSSH přijímají.

Počítač bez TPM, například Mac s Apple Silicon, žádný klíč od Omarchy nedostane. Přineste si vlastní, s přístupovou frází.

Chcete-li klíč používat mezi svými počítači, přihlaste se pomocí `gh auth login`, aby se v nabídce SSH zobrazily možnosti Publish a Revoke.

1. Na každém počítači vyberte _Nastavení > Zabezpečení > SSH > Publikovat klíč na GitHub_ nebo spusťte `omarchy security ssh publish`. Vytvoří to klíč, pokud ještě žádný není, zkopíruje ho a otevře stránku GitHubu pro jeho přidání. Pojmenujte ho názvem počítače, abyste je od sebe rozeznali. To vám také umožní provádět `git push` přes SSH.
2. Na počítači, na který se chcete přihlašovat, vyberte _Nastavení > Zabezpečení > SSH > Povolit přihlášení_ a zvolte načtení svých klíčů z GitHubu.
3. Když počítač přidáváte nebo vyřazujete, vyberte na počítačích, na které se přihlašujete, _Nastavení > Zabezpečení > SSH > Synchronizovat klíče z GitHubu_ (nebo spusťte `omarchy security ssh sync`). Přidá to klíče publikované od té doby a odstraní ty, které jste z GitHubu smazali. Klíče, které jste přidali ručně, zůstanou nedotčené. Každý účet je přiřazen k ID svého GitHub účtu, takže pokud by vaše uživatelské jméno někdy převzal někdo jiný, synchronizace to odmítne, místo aby pustila dovnitř jeho klíče. Po přejmenování vlastního účtu nový název synchronizujte.

Chcete-li počítač vyřadit nebo odříznout ten, který jste ztratili, vyberte _Nastavení > Zabezpečení > SSH > Odvolat klíč na GitHubu_ (nebo spusťte `omarchy security ssh revoke`). Otevře to stránku GitHubu s vašimi klíči a zobrazí otisk tohoto počítače, abyste mohli smazat ten správný, a pak proveďte synchronizaci jako v kroku 3. Pokud smažete poslední klíč na svém GitHub účtu, synchronizace to odmítne, místo aby vás uzamkla venku, takže její řádek `github:` z `~/.ssh/authorized_keys` odstraňte ručně.

Pokud už má každý klíč synchronizovaného účtu místní omezení SSH, synchronizace zapíše ID jeho GitHub účtu do komentáře `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstraněním tohoto komentáře synchronizaci zastavíte a svá omezená klíče si ponecháte.

GitHub odstraňuje klíče, které s ním nebyly použity po dobu jednoho roku. Počítač, který se přihlašuje pouze na vaše ostatní počítače, tímto způsobem vypadne a další synchronizace mu odstraní přístup.

## Agent SSH

Na počítači s TPM běží v Omarchy hned po instalaci agent SSH: agent TPM, který drží klíč tohoto počítače. Další klíče, které přidáte pomocí `ssh-add`, jdou do vlastního agenta OpenSSH za ním, takže jeden agent obsluhuje oba a přístupovou frázi klíče zadáváte jednou za přihlášení.

Pokud jste si dříve nastavili staršího agenta gcr, Omarchy ho nechal být. Přejděte na něj výběrem _Nastavení > Zabezpečení > SSH > Přepnout na TPM_ a pak se odhlaste a znovu přihlaste. Vytvoří to klíč tohoto počítače, a pokud `~/.ssh/config` posílá ssh do gcr, nasměruje tento řádek na agenta TPM a starý soubor ponechá jako `~/.ssh/config.bak`. Po každém přihlášení spusťte `ssh-add path/to/private-key` a odemkněte klíč, který gcr dříve odemykal z vaší klíčenky.

Pokud pro SSH používáte 1Password, jeho řádek `IdentityAgent` v `~/.ssh/config` posílá ssh mimo klíč tohoto počítače a `omarchy security ssh key` to ohlásí. Tento řádek odstraňte, chcete-li používat klíč TPM, nebo si ponechte oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` ukazuje, jak agentovi TPM umožnit dosáhnout i na klíče 1Password.

## Firewall

Firewall je ve výchozím nastavení zapnutý a blokuje veškerý příchozí provoz, s několika výjimkami:

| Povoleno dovnitř | Důvod |
| --- | --- |
| Port 53317 | Sdílení souborů přes [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tiskárnám a dalším zařízením ve vaší síti najít se navzájem. Také tam oznamuje jméno vašeho počítače. |
| Ping, DHCP a zjišťování UPnP | Standardní povolení UFW, včetně získání adresy z vašeho routeru |
| Dotazy DNS z kontejnerů Dockeru | Přijímány pouze na adrese mostu Dockeru (172.17.0.1), vlastním resolveru počítače, z privátních rozsahů adres, které Docker svým kontejnerům přiděluje |

Další dvě věci jsou uzamčené, ačkoli byste možná čekali, že budou otevřené:

- **SSH je vypnuté**, dokud ho nezapnete v _Nastavení > Zabezpečení > SSH > Povolit přihlášení_, což autorizuje váš klíč SSH, vypne přihlašování heslem a teprve potom otevře port 22 (s omezením rychlosti proti útokům hrubou silou). _Zastavit přihlášení_ ve stejné nabídce ho zase vypne.
- **Docker nemůže omylem otevřít porty do světa.** Omarchy používá nastavení [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontejnery nebyly vystaveny.

## Odkud pochází váš software

Ve výchozím nastavení Omarchy spoléhá pouze na balíčky z vlastních repozitářů Archu core/extra/multilib (na počítačích ARM z repozitářů Arch Linux ARM) a z vlastního repozitáře balíčků Omarchy. Vestavěné instalátory prohlížeče a editoru tyto repozitáře také používají. Software z AUR můžete stále instalovat pomocí _Instalace > AUR_.

Distribuční infrastruktura Omarchy (ISO, balíčky Omarchy, zrcadlo Archu) je hostována na CDN Cloudflare, za její ochranou proti DDoS, což ji udržuje dostupnou. Vše je podepsané, viz [podpisové klíče](#signing-keys).

## Předání počítače, který jste už používali

Pokud počítač předáváte někomu jinému, nemusíte ho přeinstalovávat. Spusťte _Odstranit > Obnovení do továrního nastavení_ v nabídce Omarchy, pro potvrzení zadejte `reset`, na výzvu zadejte heslo pro šifrování disku a restartujte.

Tím se smaže každý uživatelský účet a vše v `/home`, zahodí se všechny balíčky a systémové změny provedené od instalace a vymaže se identita počítače: síťová připojení, klíče hostitele a všechno ostatní. Zpět naběhne průvodce nastavením z prvního spuštění, připravený na to, aby nový majitel zadal své vlastní jméno a heslo, které zároveň odemkne disk, je-li šifrovaný.

Nejprve byste měli vědět tři věci:

- Funguje to obnovou výchozího [snímku](48-system-snapshots.md), který instalátor pořídí, takže je dostupné pouze na počítačích nainstalovaných z ISO Omarchy.
- Obnovení do továrního nastavení není bezpečné vymazání. Na nešifrovaném disku vaše soubory smaže a na šifrovaném změní heslo, aniž by přešifrovalo to, co tam bylo. Pokud byla data citlivá, před přeinstalací a předáním počítače použijte postup bezpečného vymazání od výrobce disku.
- Pokud jste zapnuli Secure Boot, před obnovením ho [vypněte](#turn-off-secure-boot). Počítač, který byl kvůli Secure Boot přesunut na systemd-boot, se vrátí k původnímu zavaděči, takže jeho další majitel si Secure Boot nastaví od začátku.

## Podpisové klíče

Každé ISO a balíček Omarchy je podepsaný, takže si můžete ověřit, že to, co jste stáhli, je to, co Omarchy zveřejnil. Veřejný klíč pro všechny podpisy ISO a balíčky repozitáře Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ověřit na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Balíček `omarchy/omarchy-keyring` ho obsahuje také a právě jeho prostřednictvím se případná budoucí změna klíče dostane na váš počítač.

Podpis pro jakékoli vydání ISO najdete přidáním `.sig` k jeho URL, například `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` nebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínské edice začínají místo toho `omarchy-cn`, například `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zajišťuje, že počítač před spuštěním zkontroluje, že jsou zavaděč (malý program, který spouští Omarchy) a kernel podepsané, takže se při spuštění nemůže načíst nic pozměněného. Pro každodenní používání ho nepotřebujete, ale některé hry ano, například [Fortnite](23-gaming.md#fortnite).

Funguje na většině počítačů Intel a AMD a na počítačích UEFI ARM64 s TPM 2.0, ARM SMMU a podepsaným kernelem ARM64 (`linux-omarchy-efi-signed`, například na podporovaných noteboocích Snapdragon). Není dostupný na počítačích Mac, Raspberry Pi, Steam Deck ani na počítačích ARM bez TPM 2.0 nebo bez správy klíčů UEFI Secure Boot.

Nejjednodušší způsob nastavení je _Nastavení > Zabezpečení > Secure Boot_ v nabídce Omarchy (`Super + Space`), která vás provede nastavením a po každém restartu se znovu otevře. Pokud tato položka nabídky není k dispozici, Secure Boot na této instalaci dostupný není. Níže uvedené kroky jsou totéž provedené ručně. Na deskách MSI zkontrolujte také předvolbu firmware v kroku 4 části [Zapnutí Secure Boot](#turn-on-secure-boot).

Několik kroků probíhá v nastavení UEFI, na obrazovce nastavení firmware, která se dříve nazývala BIOS. Příkaz `systemctl reboot --firmware-setup` restartuje přímo do ní.

### Než začnete

Uvědomte si, čeho se vzdáváte:

- Hibernace při zapnutém Secure Boot nefunguje.
- Některé starší snímky nelze obnovit.

Pak zkontrolujte každou z těchto věcí:

- **Windows s BitLockerem?** Před změnou čehokoli v nastavení UEFI [pozastavte BitLocker](#windows-and-bitlocker).
- **Máte vše aktuální?** Spusťte `omarchy update` a na výzvu restartujte.
- **Jsou zapnuté TPM 2.0 a IOMMU?** V nastavení UEFI zapněte **TPM 2.0**, bezpečnostní čip ve vašem počítači (často nazývaný Intel PTT nebo AMD fTPM), a **IOMMU**, které ohraničuje, kam mohou zařízení v paměti zasáhnout (Intel VT-d nebo AMD-Vi).
- **Můžete vymazat klíče Secure Boot?** Vaše nastavení UEFI to musí umožňovat. Některé notebooky, například mnohé Razer Blades, to neumožňují a Secure Boot zatím používat nemohou.
- **Stále používáte Limine s diskem MBR?** Než může Omarchy pro Secure Boot přepnout na systemd-boot, musí disk obsahující váš systémový oddíl EFI používat GPT. Přepnutí se zastaví před provedením změn, pokud najde MBR (`dos`).
- **Který zavaděč?** Spusťte `omarchy boot backend`. Pokud odpoví `limine`, musíte místo níže uvedených kroků použít nabídku, protože nejprve přesune váš počítač na systemd-boot, zavaděč, který Secure Boot potřebuje. To vyžaduje dva restarty a nelze to vrátit zpět. Přesun smaže vaše starší snímky a Windows může vypadnout ze spouštěcí nabídky, takže se před zahájením ujistěte, že vlastní spouštěcí nabídka vašeho počítače dokáže Windows spustit.

### Zapnutí Secure Boot

1. Zkontrolujte, zda je váš počítač připravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Pokud nic nevypíše, jste připraveni. Pokud nahlásí problém, opravte ho (viz [Řešení potíží](#troubleshooting)) a kontrolu spusťte znovu.

2. Pokud už máte Omarchy Secure Boot nastavený a ponechali jste si jeho klíče, nebo své klíče spravujete pomocí `sbctl`, přeskočte na krok 3. Pokud spoléháte na jiné vlastní klíče Secure Boot, zastavte se zde a konzultujte to s tím, kdo tyto klíče spravuje. Jejich změna může jinému operačnímu systému zabránit v náběhu. Jinak restartujte do nastavení UEFI příkazem `systemctl reboot --firmware-setup` a podle níže uvedených kroků pro váš firmware přejděte do Setup Mode. Uložte finální změny a nabootujte Omarchy.

3. Zpátky v Omarchy zaregistrujte klíče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 restartujte přímo do nastavení UEFI příkazem `systemctl reboot --firmware-setup` a před náběhem Omarchy nastavte **Secure Boot** na **Enabled**. Při prvním spuštění bezprostředně po **Clear All Secure Boot Keys** může firmware HP jednou nově zaregistrované klíče vymazat (i při přímém přechodu do UEFI); pokud UEFI stále ukazuje **Platform Key: Not Enrolled**, ukončete bez uložení, klíče zaregistrujte ještě jednou a pak v UEFI povolte **Secure Boot**. Na ostatních modelech restartujte normálně.

4. Většina počítačů si po tomto kroku Secure Boot sama zapne. Pokud ten váš ne, zapněte ho v nastavení UEFI. Na deskách ASUS nastavte také **OS Type** na **Windows UEFI Mode**.

   Na deskách MSI, pokud má vaše nastavení UEFI možnost **Secure Boot Preset**, ujistěte se, že je nastavena na **Maximum Security**, i když se Secure Boot zapnul automaticky. Udělejte to před obnovením BitLockeru, pokud jste ho pozastavili. Předvolba **Hardware/OS Compatibility** může povolit spouštěcí komponenty, které neprojdou kontrolou podpisu.

5. Zkontrolujte, že to funguje. Každý řádek by měl hlásit `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Pokud jste BitLocker pozastavili, nabootujte Windows a [znovu ho zapněte](#windows-and-bitlocker).

### Vymazání klíčů Secure Boot

Pomocí kroků pro váš firmware přejděte do Setup Mode. U ostatních značek zvolte možnost, která vymaže **všechny** klíče Secure Boot. Volbu **Restore Factory Keys** zvolte pouze tehdy, když to tyto kroky vyžadují. Vyhněte se **Reset All Keys** a **Reset BIOS Defaults**. Názvy nabídek se mezi modely liší, takže pokud možnost nemůžete najít, podívejte se do příručky k vašemu počítači.

| Značka | Kde to najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: zapněte **Custom Mode** a pak **Delete All Keys**. Custom Mode nechte zapnutý. U modelů s nabídkou _Security_ InsydeH2O (například XPS 13 DX13260) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode** a pak v _Expert Key Management_ zapněte **Custom Mode** a nastavte **Delete all Keys** na **YES**; při restartu přijměte případný zobrazený potvrzovací kód. Viz [Řešení potíží](#troubleshooting). Pokud poté na stolním počítači s grafickou kartou zůstane obrazovka při spuštění černá, zapojte monitor místo toho do základní desky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. U některých modelů **Reset to Setup Mode** nevymaže všechny. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom** a pak _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypněte **Provision Factory Default Keys** a pak _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom** a pak _Key Management > Reset to Setup Mode_. Odpovězte ne, pokud nabídne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom** a pak _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nebo _Boot Options_ u OmniBook): **Clear All Secure Boot Keys** a při restartu to potvrďte. |
| **Framework** | _Security > Secure Boot > PK Options_: smažte pouze **Platform Key (PK)**. Při mazání PK nechte **Enforce Secure Boot** tak, jak je. Vyhněte se **Erase all Secure Boot Settings**, které může na dotčeném firmware skrýt stav Secure Boot před Linuxem. Pokud už jste klíče vymazali, vypněte **Enforce Secure Boot**, zvolte **Restore Secure Boot to Factory Settings** a pak uložte a jednou nabootujte Omarchy. Vraťte se do firmware, smažte PK a nechte **Enforce Secure Boot** vypnuté, dokud Omarchy nezaregistruje své klíče. Po registraci a restartu **Enforce Secure Boot** v UEFI znovu zapněte, pokud Secure Boot zůstane vypnutý. |

### Windows a BitLocker

BitLocker je šifrování disku ve Windows a při změně spouštěcího nastavení může požadovat svůj klíč pro obnovení. Pokud tedy zároveň používáte Windows s BitLockerem, při nastavování Secure Boot ho pozastavte. (Zde stačí pozastavení. Instalace Omarchy vedle Windows je jiná: pro ni musí být BitLocker [zcela vypnutý](04-dual-boot-install.md#bitlocker).)

Nejprve si svůj 48místný klíč pro obnovení uložte někam mimo tento počítač. Potom, před změnou jakéhokoli nastavení UEFI, otevřete ve Windows terminál jako správce a spusťte:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Až budete připraveni BitLocker znovu zapnout, spusťte Windows z vlastní spouštěcí nabídky svého počítače a v terminálu správce spusťte toto.

```powershell
manage-bde -protectors -enable C:
```

### Vypnutí Secure Boot

1. Pokud používáte Windows s BitLockerem, [nejprve ho pozastavte](#windows-and-bitlocker).
2. Restartujte do nastavení UEFI příkazem `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Disabled**.
3. Zpátky v Omarchy spusťte:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Pokud jste BitLocker pozastavili, nabootujte Windows a [znovu ho zapněte](#windows-and-bitlocker).

### Řešení potíží

| Problém | Oprava |
|---|---|
| Kontrola zmiňuje moduly DKMS | Moduly DKMS jsou ovladače, které si váš počítač sestavil sám, a Secure Boot je nemůže načíst. Odstraňte balíček `-dkms`, který jmenuje, a jeho zbylou složku v `/var/lib/dkms`, nebo ho nahraďte podepsanou verzí od Omarchy, například `linux-omarchy-nvidia-open` místo `nvidia-open-dkms`. Pro ovladače Xbox spusťte `omarchy install gaming xbox-controllers`. Podepsané ovladače potřebují, aby byl `linux-omarchy` vaším jediným kernelem a nebyl zadržován před aktualizacemi. |
| Chybí TPM 2.0 | V nastavení UEFI zapněte **TPM 2.0** (Intel PTT nebo AMD fTPM). Pokud je k dispozici nastavení banky PCR, zvolte **SHA-256**. |
| IOMMU není dostupná | V nastavení UEFI zapněte **Intel VT-d** nebo **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Spusťte `sudo omarchy boot rebuild` a restartujte. |
| Chyba klíče `immutable` při registraci | Existující klíč ve firmware může registraci blokovat. Pokud nastavujete nové klíče, přejděte do Setup Mode podle [pokynů pro váš firmware](#clearing-secure-boot-keys). |
| Nastavení stále žádá o vymazání klíčů, nebo UEFI nabízí pouze **Audit Mode** | Na dotčeném firmware Dell vymažte všechny klíče Secure Boot a v UEFI zvolte **Audit Mode**. Na firmwaru InsydeH2O u XPS 13 DX13260 (karta _Security_) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode** a pak v _Expert Key Management_ nastavte **Custom Mode** na **Enabled** a **Delete all Keys** na **YES** a při restartu přijměte zobrazený potvrzovací kód. Prosazování Secure Boot zůstává vypnuté, dokud je firmware v Audit Mode. Nabootujte Omarchy a otevřete _Nastavení > Zabezpečení > Secure Boot_. Pokud se nabídne, zvolte **Re-enroll Secure Boot keys**, pak potvrďte **Enable Secure Boot now?** a postupujte podle pokynů průvodce k restartu. |
| `SecureBoot=0` po restartu | V nastavení UEFI zapněte **Secure Boot**. Na deskách ASUS nastavte také **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Jiný nástroj, například `sbctl sign`, znovu podepsal spouštěcí soubory Omarchy. Spusťte `sudo omarchy boot secure status` a pro každou cestu uvedenou na řádku `sbctl tracking` použijte `sudo sbctl remove-file <path>`. Pokud chyba jmenuje kernel, přeinstalujte ho příkazem `sudo pacman -S linux-omarchy`. Pokud jmenuje zavaděč, spusťte `sudo pacman -S systemd-boot-omarchy-signed`. Pak spusťte `sudo omarchy boot rebuild`. Na soubory Omarchy nepoužívejte `sbctl sign`. |
| Obnovení do továrního nastavení nebo obnova snímku odmítne běžet | Nejprve [vypněte Secure Boot](#turn-off-secure-boot). |
