# Varnost

Omarchy varnost jemlje izjemno resno. To naj bi bil operacijski sistem, ki ga lahko uporabljate za _Resno delo_ v _Resničnem svetu_. Kjer izguba prenosnika ne more voditi v varnostno katastrofo. Takole torej poskrbimo za to:

1. *Šifriranje celotnega diska je vedno vklopljeno*: To je najpomembnejši korak za zaščito fizične varnosti vaših podatkov. Če računalnik izgubite ali vam ga ukradejo, so podatki v celoti šifrirani s standardnim LUKS (Linux Unified Key Setup).
2. *Požarni zid je privzeto omogočen*: Ves dohodni promet je privzeto blokiran, z nekaj izjemami: vrata 53317 za [LocalSend](https://localsend.org/); poizvedbe DNS do lastnega razreševalnika računalnika na naslovu mostu Docker (172.17.0.1), sprejete iz obsegov zasebnih naslovov, ki jih Docker dodeli svojim vsebnikom; in večvrstni DNS (vrata 5353), ki tiskalnikom in drugim napravam v vašem omrežju omogoča, da se med seboj najdejo, ter tam tudi objavi ime vašega računalnika. Poleg teh požarni zid ohranja standardna dovoljenja UFW za ping, pridobivanje naslova od vašega usmerjevalnika (DHCP) in odkrivanje UPnP. Tudi ssh je izklopljen, dokler ga ne vklopite prek _Setup > Security > SSHD_, kar odobri vaš ključ SSH, izklopi prijave z geslom in šele nato odpre vrata 22 (z omejitvijo hitrosti proti napadom z grobo silo). Z nastavitvijo [ufw-docker](https://github.com/chaifeng/ufw-docker) celo zaklenemo dostop do Dockerja, da preprečimo, da bi bili vaši vsebniki po nesreči izpostavljeni svetu.
3. *Arch ima vedno najnovejše posodobitve*: Arch, osnovna distribucija, na kateri je zgrajen Omarchy, je drseča distribucija. To pomeni, da je vsaka varnostna ranljivost, ki jo odkrijejo in popravijo v katerem koli paketu, hitro na voljo za namestitev z `omarchy-update`. Tako vedno uporabljate najnovejše, najbolj varne različice vsega.
4. *Omarchy vzdržuje lastne pakete in zrcalo*: Omarchy se privzeto zanaša le na pakete iz Archovih lastnih repozitorijev core/extra/multilib (na računalnikih ARM iz repozitorijev Arch Linux ARM) in svojega lastnega repozitorija paketov Omarchy. Programsko opremo lahko namestite neposredno iz AUR, vendar osnovna namestitev tega ne počne — le nekaj neobveznih namestitev, kot so brskalniki drugih ponudnikov, črpa iz AUR.
5. *Cloudflare nas ščiti pred DDoS*: Distribucijska infrastruktura Omarchyja — ISO-ji, paketi Omarchy in zrcalo Archa — je zaščitena za mogočnim ščitom Cloudflare pred DDoS in gostuje na njihovem CDN. To zagotavlja vrhunsko razpoložljivost.

## Spreminjanje gesel

Pri šifrirani namestitvi imate dve gesli: eno, ki ob zagonu odklene disk, in eno, s katerim se prijavite in uporabljate `sudo`. Namestitev ju nastavi na isto. _Update > Password_ v meniju Omarchy spremeni obe hkrati, tako da ostaneta enaki: vpraša po trenutnem geslu diska, nato po novem, spremeni geslo diska in nato vaše prijavno geslo nastavi tako, da se ujema. Brez šifriranja diska spremeni le vaše prijavno geslo. Če je sprememba prekinjena, znova zaženite _Update > Password_: vpraša po geslu, ki zdaj odklene disk, dokonča spremembo in vaše prijavno geslo nastavi nanj. Če želite spremeniti geslo drugega šifriranega diska, v terminalu zaženite `omarchy-drive-password`.

## Predaja računalnika, ki ste ga že uporabljali

Če računalnik predajate nekomu drugemu, vam ga ni treba znova namestiti. V meniju Omarchy zaženite _Remove > Factory Reset_, za potrditev vnesite `reset`, po potrebi vnesite svoje geslo za šifriranje diska in znova zaženite. To izbriše vsak uporabniški račun in vse v `/home`, zavrže vse pakete in sistemske spremembe, ki ste jih naredili od namestitve, ter počisti identiteto računalnika — omrežne povezave, gostiteljske ključe in vse. Kar se vrne, je čarovnik za namestitev iz prvega zagona, pripravljen, da njegov novi lastnik vnese svoje ime in geslo, ki odklene tudi disk, če je šifriran.

Deluje tako, da obnovi osnovni posnetek, ki ga naredi namestitveni program, zato je na voljo le na računalnikih, nameščenih iz ISO-ja Omarchy. Na disku, nameščenem brez šifriranja, kot so to dovoljevali starejši namestitveni programi, pa je ponastavitev brisanje in ne varno izbrisanje, zato, če so bili podatki občutljivi, raje opravite svežo namestitev.

## sudo brez gesla

Včasih želite, da `sudo` neha spraševati, najpogosteje, ko agent UI za vas opravlja dolgo raztegovanje sistemskega dela. _Setup > Security > Passwordless Sudo_ vpraša, kako dolgo naj bo dostop dovoljen: **15 minut**, **1 ura**, **1 dan** ali **Za stalno**. Medtem ko je dostop aktiven, se poleg drugih kazalnikov v menijski vrstici prikaže rdeča opozorilna ikona. Kliknite jo ali znova zaženite ukaz, da dostop izklopite. Z `omarchy-sudo-passwordless 30` lahko podate tudi svoje število minut (od 1 do 1440) ali uporabite `omarchy-sudo-passwordless permanent`.

Časovno omejen dostop poteče samodejno, tudi takoj po prebujanju iz mirovanja, ki je prestopilo rok. Ponovni zagon računalnika ga konča predčasno. Stalni dostop preživi ponovne zagone in ostane omogočen, dokler ga ne onemogočite.

Posodobitev ali odstranitev Omarchyjevega paketa z nastavitvami konča vsako začasno dovoljenje, preden se spremeni podpora za njen potek. Če ukaz poroča o napaki pri pooblastilu ali čiščenju, jo odpravite, preden poskusite omogočiti drugo dovoljenje; napaka ne pomeni, da dostop brez gesla ni aktiven.

Pri tej stvari imejte odprte oči: medtem ko je vklopljena, lahko vse, kar teče kot vaš uporabnik, počne vse kot root, ne da bi bilo vprašano. To je celoten smisel in to je tudi celotno tveganje.

## Prijava brez gesla

Nekateri računalniki se morajo zagnati, ne da bi bil kdo tam, da bi vnesel geslo diska: oddaljeni računalnik, domači strežnik ali tak, ki ste ga predali agentu. _Setup > Security > Passwordless Login_ v zagonsko sliko vstavi ključ, ki odklene disk, tako da se računalnik zažene naravnost na vaše namizje, za **naslednji zagon**, **naslednje 3 zagone** ali **vedno**. Tudi prebujanje iz spanja neha spraševati po vašem geslu. Zaženite ga znova, da ga izklopite, kar odstrani ključ z diska.

Medtem ko je vklopljena, šifriranje računalnika ne ščiti več pred nekom, ki ga vzame: ključ potuje z njim. Vklopite jo le za toliko časa, kolikor jo potrebujete.

## Secure Boot

Omarchy ponuja neobvezen UEFI Secure Boot na x86_64 z zagonskimi nalagalniki in jedri, ki jih podpiše Omarchy. Na svojem računalniku ne ustvarjate, ne shranjujete in ne menjate ključev za podpisovanje jedra: Omarchy zagonski nalagalnik in jedro podpiše centralno, `omarchy-boot-secure` pa poleg Microsoftovih ključev vpiše Omarchyjev javni Root CA.

Preden omogočite Secure Boot, potrdite, da vaš računalnik izpolnjuje te zahteve:

- **Vdelana programska oprema UEFI x86_64** s **TPM 2.0** in **strojnim IOMMU** (Intel VT-d ali AMD-Vi), omogočenim v nastavitvah UEFI. BIOS/zastareli zagon, računalniki Mac z Intelom in T2, Steam Deck, HP ZBook Ultra G3a 16 in ARM (`aarch64`) danes niso podprti.
- **Aktiven `systemd-boot`:** preverite z `omarchy-boot-backend`. Če vaš računalnik uporablja Limine, najprej preklopite z _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`), kar za dokončanje zahteva dva uspešna zagona, in z `omarchy-boot-switch status` potrdite `Switch: active`. Preklop odstrani posnetke Limine in lahko iz zagonskega menija izpusti vnose drugih operacijskih sistemov.
- **Brez aktivnih modulov DKMS:** pod zaklepanjem jedra se lokalno zgrajeni nepodpisani moduli DKMS ne morejo naložiti. Odstranite vse pakete `*-dkms` in preostala drevesa pod `/var/lib/dkms` ali preklopite na vnaprej zgrajene pakete gonilnikov Omarchy (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (ali obstoječi ključi `sbctl`):** vaša vdelana programska oprema vam mora omogočiti, da ključe Secure Boot počistite v Setup Mode, tako da lahko `omarchy-boot-secure` vpiše Omarchyjev Root CA. Prenosniki, katerih vdelana programska oprema skriva upravljanje ključev Secure Boot (kot številni modeli Razer Blade), ne morejo vpisati CA po meri, dokler Omarchy ne dobavi z Microsoftovim podpisom podpisanega vmesnika shim.
- **Kompromis glede mirovanja:** zaklepanje jedra blokira nadaljevanje iz nepreverjenih slik mirovanja, zato mirovanje ni na voljo, medtem ko je Secure Boot omogočen.

### Omogočanje Secure Boota

1. Zaženite `omarchy update` in znova zaženite, če je bilo nameščeno novo jedro.

2. Namestite orodje za nastavitev in preverite svoj računalnik, preden se dotaknete nastavitev UEFI:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Če dvojno zaganjate Windows z **BitLocker**, BitLocker začasno ustavite v povišanem Windows PowerShell **preden** spremenite kakršne koli ključe ali nastavitve Secure Boot (vključno s posodobitvami ključev v User Mode), in imejte pri roki svojo 48-mestno obnovitveno ključ BitLocker:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Vstopite v UEFI Setup Mode (enkraten korak v BIOS-u).** Ta korak preskočite, če ključe že upravljate s `sbctl` v User Mode ali če je Omarchyjev Root CA že vpisan. Varnostno kopirajte vse ključe po meri, ki jih želite obdržati, znova zaženite v nastavitve UEFI z `systemctl reboot --firmware-setup` in počistite **vse** ključe Secure Boot (ne izberite _Restore Factory Keys_, Dellovega _Reset All Keys_ ali _Reset BIOS Defaults_):

   | Vdelana programska oprema / proizvajalec | Kje vstopiti v Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (pustite _Enforce Secure Boot_ omogočen). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Pustite _Custom Mode_ omogočen in se izognite _Reset All Keys_. Na namiznih računalnikih Dell XPS z diskretnimi GPU-ji (kot sta XPS 8950/8960) monitor preklopite na integrirani izhod zaslona, če POST po brisanju ključev postane prazen. |
   | **ThinkPad / Lenovo** | Uporabite možnost, specifično za model, pod _Security > Secure Boot_, ki počisti **vse** ključe Secure Boot. Če počistite le `PK`, lahko `KEK` in `db` ostaneta nespremenljiva. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, namizni računalniki)** | _Security_ ali _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (ali _Delete all Secure Boot variables_). |

5. Zaženite nazaj v Omarchy in omogočite Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Znova zaženite. Številne plošče po vpisu samodejno vklopijo Secure Boot; če ga vaša pusti izklopljenega, odprite nastavitve UEFI in **Secure Boot** nastavite na **Enabled**. Ko se zaženete nazaj v Omarchy, preverite, da vseh 14 preverjanj uspe:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Če dvojno zaganjate Windows, Windows zaženite prek zagonskega menija vdelane programske opreme, da potrdite, da se zažene čisto. Če ste v 3. koraku BitLocker začasno ustavili, preverite, da `Confirm-SecureBootUEFI` v povišanem PowerShell vrne `True`, in nadaljujte z BitLocker, tako da se znova zapečati glede na posodobljeno zbirko podatkov Secure Boot:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Nikoli ne zaženite `sbctl sign` na Omarchyjevem jedru ali `systemd-boot` — oba prispeta vnaprej podpisana s strani Omarchyja, `omarchy-boot-secure` pa zavrne lokalno znova podpisane kopije.

### Onemogočanje Secure Boota

1. Če dvojno zaganjate Windows z BitLocker, BitLocker začasno ustavite (`Suspend-BitLocker -MountPoint C: -RebootCount 0`), preden spremenite nastavitve UEFI Secure Boot ali obnovite tovarniške ključe.
2. Znova zaženite v nastavitve vdelane programske opreme UEFI in **Secure Boot** nastavite na **Disabled**.
3. Zaženite nazaj v Omarchy in zaženite:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` zavrne, medtem ko vdelana programska oprema še vedno poroča, da je Secure Boot omogočen, tako da računalnika ne morete po nesreči pustiti v stanju, ko ga ni mogoče zagnati. Ko je onemogočen, lahko po želji v BIOS-u obnovite tovarniške ključe in nato zaženete Windows, da nadaljujete z BitLocker.

### Odpravljanje težav

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Odstranite navedeni paket `*-dkms` in preostali imenik pod `/var/lib/dkms` ali preklopite na vnaprej zgrajen podpisan paket, kot je `linux-omarchy-nvidia-open` ali `linux-omarchy-nvidia-580xx`, nato znova zaženite `sudo omarchy-boot-secure --check`.
- **`File is immutable: .../KEK-...` ali `db-...`:** Počiščen je bil le `PK`. Uporabite možnost vdelane programske opreme, ki počisti **vse** ključe Secure Boot, znova zaženite in poskusite znova s `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` ali `Signed systemd-boot loader has an extra signature`:** Prijavljeni poti odstranite sledenje z `sudo sbctl remove-file <path>`, znova namestite `linux-omarchy` ali `systemd-boot-omarchy-signed`, zaženite `sudo omarchy-boot-rebuild` in poskusite znova.
- **`Omarchy Secure Boot is enabled` med tovarniško ponastavitvijo ali obnovo starega posnetka:** V vdelani programski opremi izklopite Secure Boot in najprej zaženite `sudo omarchy-boot-secure disable`.

## Podpisni ključi

Javni ključ za vse podpise ISO in pakete repozitorija Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([preverite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` vsebuje tudi tega in bo uporabljen za brezšivno uvajanje morebitnih posodobitev.

Podpis za katero koli izdajo ISO najdete tako, da njenemu URL-ju dodate `.sig`, kot je `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` ali `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
