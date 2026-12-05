# Varnost

Omarchy jemlje varnost izjemno resno. To naj bi bil operacijski sistem, ki ga lahko uporabljate za _Resno delo_ v _Resničnem svetu_. Kjer izguba prenosnika ne more voditi do varnostne krize. Tukaj je torej, kaj počnemo:

1. *Šifriranje celotnega diska je vedno vklopljeno*: To je najpomembnejši korak za zavarovanje fizične zaščite vaših podatkov. Če računalnik izgubite ali vam ga ukradejo, so podatki v celoti šifrirani s standardnim LUKS (Linux Unified Key Setup).
2. *Požarni zid je privzeto omogočen*: Ves dohodni promet je privzeto blokiran, z nekaj izjemami: vrata 53317 za [LocalSend](https://localsend.org/); poizvedbe DNS do lastnega razreševalnika računalnika na naslovu Dockerjevega mostu (172.17.0.1), sprejete iz zasebnih obsegov naslovov, ki jih Docker dodeli svojim vsebnikom; in multicast DNS (vrata 5353), ki tiskalnikom in drugim napravam v vašem omrežju omogoča, da se med seboj najdejo, in tam tudi objavi ime vašega računalnika. Poleg tega požarni zid ohranja standardna dovoljenja UFW za ping, pridobivanje naslova od vašega usmerjevalnika (DHCP) in odkrivanje UPnP. Tudi ssh je izklopljen, dokler ga ne vklopite prek _Setup > Security > SSHD_, kar odobri vaš ključ SSH, izklopi prijave z geslom in šele nato odpre vrata 22 (z omejitvijo hitrosti proti poskusom z grobo silo). Celo dostop do Dockerja zaklenemo z nastavitvijo [ufw-docker](https://github.com/chaifeng/ufw-docker), da preprečimo, da bi bili vaši vsebniki po nesreči izpostavljeni svetu.
3. *Arch ima vedno najnovejše posodobitve*: Arch, temeljna distribucija, na kateri je zgrajen Omarchy, je distribucija rolling. To pomeni, da je vsaka odkrita in popravljena varnostna ranljivost v katerem koli paketu hitro na voljo za namestitev z `omarchy-update`. Tako vedno uporabljate najnovejše, najvarnejše različice vsega.
4. *Omarchy vzdržuje lastne pakete in zrcalo*: Omarchy se privzeto zanaša le na pakete iz Archovih lastnih repozitorijev core/extra/multilib (na napravah ARM iz repozitorijev Arch Linux ARM) in svojega repozitorija Omarchy Package Repository. Programsko opremo lahko namestite neposredno iz AUR, vendar osnovna namestitev tega ne počne — iz AUR vleče le nekaj izbirnih namestitev, kot so brskalniki tretjih oseb.
5. *Cloudflare nas ščiti pred DDoS*: Infrastruktura za distribucijo Omarchyja — datoteke ISO, paketi Omarchy, Archovo zrcalo — je zaščitena za mogočnim ščitom Cloudflare pred DDoS in gostuje na njihovem CDN. To zagotavlja izvrstno razpoložljivost.

## Spreminjanje gesel

Pri šifrirani namestitvi imate dve gesli: eno, ki ob zagonu odklene disk, in drugo, s katerim se prijavite in uporabljate `sudo`. Namestitev ju nastavi na isto. _Update > Password_ v meniju Omarchy spremeni obe hkrati, tako da ostaneta enaki: vpraša vas za trenutno geslo diska, nato za novo, spremeni geslo diska in nato nastavi vaše prijavno geslo tako, da se ujema. Brez šifriranja diska spremeni le vaše prijavno geslo. Če je sprememba prekinjena, znova zaženite _Update > Password_: vprašal vas bo za geslo, ki zdaj odklene disk, dokončal spremembo in nastavil vaše prijavno geslo nanj. Če želite spremeniti geslo drugega šifriranega diska, v terminalu zaženite `omarchy-drive-password`.

## Predaja računalnika, ki ste ga že uporabljali

Če računalnik predajate nekomu drugemu, vam ga ni treba znova namestiti. Zaženite _Remove > Factory Reset_ v meniju Omarchy, za potrditev vtipkajte `reset`, vnesite geslo za šifriranje diska, če ste pozvani, in znova zaženite računalnik. To izbriše vsak uporabniški račun in vse v `/home`, zavrže vse pakete in sistemske spremembe, ki ste jih naredili od namestitve, ter počisti identiteto računalnika — omrežne povezave, gostiteljske ključe, vse. Kar se vrne, je čarovnik za namestitev s prvega zagona, pripravljen, da novi lastnik vnese svoje ime in geslo, ki odklene tudi disk, če je šifriran.

Deluje tako, da obnovi osnovni posnetek, ki ga naredi namestitveni program, zato je na voljo le na računalnikih, nameščenih z ISO Omarchy. Na disku, nameščenem brez šifriranja, kot so to dopuščali starejši namestitveni programi, pa je ponastavitev brisanje in ne varno prepisovanje, zato, če so bili podatki občutljivi, raje opravite svežo namestitev. Če ste vklopili Secure Boot, ga [izklopite](#turn-off-secure-boot) pred ponastavitvijo. Računalnik, ki je bil zaradi Secure Boota premaknjen na systemd-boot, se vrne na izvirni zagonski nalagalnik, tako da njegov naslednji lastnik Secure Boot nastavi od začetka.

## sudo brez gesla

Včasih želite, da `sudo` neha spraševati, najpogosteje, ko agent UI za vas opravlja daljše sistemsko delo. _Setup > Security > Passwordless Sudo_ vpraša, kako dolgo naj dovoli dostop: **15 minut**, **1 Hour**, **1 Day** ali **Permanently**. Medtem ko je dostop aktiven, se ob drugih kazalnikih v menijski vrstici prikaže rdeča opozorilna ikona. Kliknite jo ali znova zaženite ukaz, da dostop izklopite. Z `omarchy-sudo-passwordless 30` lahko podate tudi svoje število minut (od 1 do 1440) ali uporabite `omarchy-sudo-passwordless permanent`.

Časovno omejen dostop samodejno poteče, tudi takoj po prebujanju iz zaustavitve, ki je presegla rok. Ponovni zagon računalnika ga konča predčasno. Trajni dostop preživi ponovne zagone in ostane omogočen, dokler ga ne onemogočite.

Posodobitev ali odstranitev Omarchyjevega paketa z nastavitvami konča vsako začasno odobritev, preden se spremeni podpora za njen potek. Če ukaz poroča o napaki pri avtorizaciji ali čiščenju, jo odpravite, preden poskusite omogočiti drugo odobritev; napaka ne pomeni, da dostop brez gesla ni aktiven.

Bodite trezni glede tega: medtem ko je vklopljeno, lahko vse, kar teče kot vaš uporabnik, naredi vse kot root, ne da bi bilo vprašano. To je ves smisel in to je tudi vse tveganje.

## Prijava brez gesla

Nekateri računalniki se morajo zagnati, ko tam ni nikogar, ki bi vtipkal geslo diska: oddaljen računalnik, domači strežnik ali tak, ki ste ga predali agentu. _Setup > Security > Passwordless Login_ v zagonsko sliko vstavi ključ, ki odklene disk, tako da se računalnik zažene naravnost na vaše namizje, za **Next boot**, **Next 3 boots** ali **Always**. Tudi prebujanje iz spanja neha spraševati za vaše geslo. Zaženite ga znova, da ga izklopite, kar odstrani ključ z diska.

Medtem ko je vklopljeno, šifriranje več ne ščiti računalnika pred nekom, ki ga vzame: ključ potuje z njim. Vklopite ga le za toliko časa, kolikor ga potrebujete.

## Secure Boot

Secure Boot poskrbi, da računalnik pred zagonom preveri, ali sta zagonski nalagalnik in jedro podpisana. Nekatere igre ga potrebujejo, na primer [Fortnite](26-gaming.md#fortnite). Deluje na večini osebnih računalnikov Intel in AMD. Ni na voljo na napravah ARM (prenosniki RTX Spark, DGX Spark, prenosniki Snapdragon, Raspberry Pi), računalnikih Mac, Steam Deck ali HP ZBook Ultra G3a 16. ZBook potrebuje rešitev za spanje, ki je v nasprotju s Secure Bootom.

### Pred začetkom

- Če uporabljate tudi Windows z BitLockerjem, [začasno ustavite BitLocker](#windows-and-bitlocker), preden karkoli spremenite v nastavitvah UEFI.
- Zaženite `omarchy update` in znova zaženite računalnik, če vas k temu pozove.
- V nastavitvah UEFI vklopite **TPM 2.0** (pogosto imenovan Intel PTT ali AMD fTPM) in **IOMMU** (Intel VT-d ali AMD-Vi).
- Vaše nastavitve UEFI vam morajo omogočati brisanje ključev Secure Boot. Nekateri prenosniki, kot številni Razer Blades, tega ne omogočajo in Secure Boota še ne morejo uporabljati.
- Najlažji način je _Setup > Security > Secure Boot_ v meniju Omarchy (`Super + Space`), ki vas vodi skozi vse spodaj in se po vsakem ponovnem zagonu znova odpre. Če tega menijskega elementa ni, Secure Boot na tej namestitvi ni na voljo.
- Najprej zaženite `omarchy-boot-backend`. Če pove `limine`, morate uporabiti meni, ker ta najprej premakne vaš računalnik na systemd-boot, zagonski nalagalnik, ki ga Secure Boot potrebuje. To zahteva dva ponovna zagona in tega ni mogoče razveljaviti. Premik izbriše vaše starejše posnetke, Windows pa lahko izpade iz zagonskega menija, zato se pred začetkom prepričajte, da lahko lastni zagonski meni vašega računalnika zažene Windows.
- Mirovanje ne deluje, medtem ko je Secure Boot vklopljen, nekaterih starejših posnetkov pa ni mogoče obnoviti.

### Vklop Secure Boota

1. Preverite, ali je vaš računalnik pripravljen.

   ```bash
   sudo omarchy boot secure --check
   ```

   Če ne izpiše ničesar, ste pripravljeni. Če poroča o težavi, jo odpravite (glejte [Odpravljanje težav](#troubleshooting)) in znova zaženite preverjanje.

2. Če ste Omarchy Secure Boot že nastavili in obdržali njegove ključe ali svoje ključe upravljate s `sbctl`, preskočite na 3. korak. Če se zanašate na druge ključe Secure Boot po meri, se tu ustavite in preverite pri tistem, ki te ključe upravlja. Njihovo brisanje lahko prepreči zagon drugega operacijskega sistema. Sicer se z `systemctl reboot --firmware-setup` znova zaženite v nastavitve UEFI, izbrišite vse ključe Secure Boot, kot je prikazano v spodnji tabeli, nato shranite in zaprite.

3. Nazaj v Omarchyju vklopite Secure Boot in znova zaženite računalnik:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Večina računalnikov po tem sama vklopi Secure Boot. Če vaš tega ne stori, ga vklopite v nastavitvah UEFI. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**.

5. Preverite, ali deluje. Vsaka vrstica mora povedati `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Če ste začasno ustavili BitLocker, se zaženite v Windows in ga [znova vklopite](#windows-and-bitlocker).

### Brisanje ključev Secure Boot

Izberite možnost, ki izbriše **vse** ključe. Ne izberite **Restore Factory Keys**, **Reset All Keys** ali **Reset BIOS Defaults**. Imena menijev se med modeli razlikujejo, zato preverite priročnik svojega računalnika, če ga ne najdete.

| Znamka | Kje to najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogočite **Custom Mode**, nato **Delete All Keys**. Pustite Custom Mode vklopljen. Če zaslon po tem ob zagonu ostane črn na namiznem računalniku z grafično kartico, priključite monitor namesto tega na matično ploščo. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na nekaterih modelih **Reset to Setup Mode** ne izbriše vseh. |
| **ASUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, izklopite **Provision Factory Default Keys**, nato _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Reset to Setup Mode_. Odgovorite ne, če ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, nato ob ponovnem zagonu potrdite. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Pustite **Enforce Secure Boot** vklopljen. |

### Windows in BitLocker

Če uporabljate tudi Windows z BitLockerjem, shranite svojo 48-mestno obnovitveno kodo nekam drugam, ne na ta računalnik. Preden spremenite katere koli nastavitve UEFI, v Windowsu odprite terminal kot skrbnik in zaženite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ko ste pripravljeni BitLocker znova vklopiti, zaženite Windows iz lastnega zagonskega menija računalnika in to zaženite v skrbniškem terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Izklop Secure Boota

1. Če uporabljate Windows z BitLockerjem, ga najprej [začasno ustavite](#windows-and-bitlocker).
2. Z `systemctl reboot --firmware-setup` se znova zaženite v nastavitve UEFI in nastavite **Secure Boot** na **Disabled**.
3. Nazaj v Omarchyju zaženite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Če ste začasno ustavili BitLocker, se zaženite v Windows in ga [znova vklopite](#windows-and-bitlocker).

### Odpravljanje težav

| Težava | Rešitev |
|---|---|
| Preverjanje omenja module DKMS | Secure Boot ne more naložiti gonilnikov, ki jih je vaš računalnik zgradil sam. Odstranite paket `-dkms`, ki ga navede, in njegovo preostalo mapo v `/var/lib/dkms` ali ga zamenjajte z Omarchyjevo podpisano različico, na primer `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za krmilnike Xbox zaženite `omarchy install gaming xbox-controllers`. Podpisani gonilniki potrebujejo, da je `linux-omarchy` vaše edino jedro in da ni zadržano pred posodobitvami. |
| Manjka TPM 2.0 | V nastavitvah UEFI vklopite **TPM 2.0** (Intel PTT ali AMD fTPM). Če obstaja nastavitev banke PCR, izberite **SHA-256**. |
| IOMMU ni na voljo | V nastavitvah UEFI vklopite **Intel VT-d** ali **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Zaženite `sudo omarchy-boot-rebuild` in znova zaženite računalnik. |
| Napaka `immutable` pri vpisu ključa | Vaša vdelana programska oprema je morda izbrisala le en ključ. Če nastavljate z novimi ključi, uporabite možnost, ki izbriše **vse** ključe Secure Boot. |
| `SecureBoot=0` po ponovnem zagonu | V nastavitvah UEFI vklopite **Secure Boot**. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**. |
| Napaka `extra signature` | Drugo orodje, na primer `sbctl sign`, je znova podpisalo Omarchyjeve zagonske datoteke. Zaženite `sudo omarchy boot secure status` in za vsako pot, navedeno v vrstici `sbctl tracking`, uporabite `sudo sbctl remove-file <path>`. Če napaka navede jedro, ga znova namestite s `sudo pacman -S linux-omarchy`. Če navede nalagalnik, zaženite `sudo pacman -S systemd-boot-omarchy-signed`. Nato zaženite `sudo omarchy-boot-rebuild`. Na Omarchyjevih datotekah ne uporabljajte `sbctl sign`. |
| Tovarniška ponastavitev ali obnovitev posnetka noče teči | Najprej [izklopite Secure Boot](#turn-off-secure-boot). |

## Podpisni ključi

Javni ključ za vse podpise ISO in paket repozitorija Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([preverite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` vsebuje tudi tega in bo uporabljen za brezšivno uvajanje morebitnih posodobitev.

Podpis za katero koli izdajo ISO najdete tako, da njenemu URL dodate `.sig`, na primer `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ali `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO kitajske izdaje se namesto tega začnejo z `omarchy-cn`, na primer `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
