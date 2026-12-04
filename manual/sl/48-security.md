# Varnost

Omarchy varnost jemlje izjemno resno. To naj bo operacijski sistem, ki ga lahko uporabljate za _resnično delo_ v _resničnem svetu_. Kjer izguba prenosnika ne more povzročiti varnostne krize. Tukaj je, kaj naredimo:

1. *Šifriranje celotnega diska je vedno vklopljeno*: To je najpomembnejši korak za varovanje fizične zaščite vaših podatkov. Če računalnik izgubite ali vam ga ukradejo, so podatki v celoti šifrirani s standardnim LUKS (Linux Unified Key Setup).
2. *Požarni zid je privzeto omogočen*: Ves dohodni promet je privzeto blokiran, z nekaj izjemami: vrata 53317 za [LocalSend](https://localsend.org/); poizvedbe DNS do lastnega razreševalnika računalnika na naslovu mostu Docker (172.17.0.1), sprejete iz obsegov zasebnih naslovov, ki jih Docker dodeli svojim vsebnikom; ter večvrstni DNS (port 5353), ki tiskalnikom in drugim napravam v vašem omrežju omogoča, da se med seboj najdejo, in tam tudi objavi ime vašega računalnika. Poleg tega požarni zid ohranja standardne izjeme UFW za ping, pridobivanje naslova od vašega usmerjevalnika (DHCP) in odkrivanje UPnP. Tudi ssh je izklopljen, dokler ga ne vklopite prek _Setup > Security > SSHD_, kar odobri vaš ključ SSH, izklopi prijave z geslom in šele nato odpre vrata 22 (z omejitvijo hitrosti proti napadom z grobo silo). Z namestitvijo [ufw-docker](https://github.com/chaifeng/ufw-docker) celo zaklenemo dostop do Dockerja, da preprečimo, da bi bili vaši vsebniki po nesreči izpostavljeni svetu.
3. *Arch ima vedno najnovejše posodobitve*: Arch, temeljna distribucija, na kateri je zgrajen Omarchy, je sproti posodabljana distribucija. To pomeni, da je vsaka varnostna ranljivost, ki je odkrita in popravljena v katerem koli paketu, hitro na voljo za namestitev z `omarchy-update`. Na ta način vedno uporabljate najnovejše, najvarnejše različice vsega.
4. *Omarchy vzdržuje lastne pakete in zrcalo*: Omarchy se privzeto zanaša le na pakete iz Archovih lastnih repozitorijev core/extra/multilib (na računalnikih ARM iz repozitorijev Arch Linux ARM) in iz lastnega repozitorija Omarchy Package Repository. Programsko opremo lahko namestite neposredno iz AUR, vendar osnovna namestitev tega ne počne — le nekaj izbirnih namestitev, kot so brskalniki drugih ponudnikov, črpa iz AUR.
5. *Cloudflare nas ščiti pred DDoS*: Infrastruktura za distribucijo Omarchyja — ISO-ji, paketi Omarchy, zrcalo Arch — je zaščitena za mogočnim ščitom Cloudflare pred DDoS in gostuje v njihovem CDN. To zagotavlja izvrstno razpoložljivost.

## Spreminjanje gesel

Pri šifrirani namestitvi imate dve gesli: tisto, ki ob zagonu odklene pogon, in tisto, s katerim se prijavite in uporabljate `sudo`. Namestitev ju nastavi enaki. _Update > Password_ v meniju Omarchy spremeni obe hkrati, tako da ostaneta enaki: vpraša vas za trenutno geslo pogona, nato za novo, spremeni geslo pogona in nato nastavi vaše prijavno geslo, da se ujema z njim. Brez šifriranja pogona spremeni le vaše prijavno geslo. Če je sprememba prekinjena, znova zaženite _Update > Password_: vprašal vas bo za geslo, ki zdaj odklene pogon, dokončal spremembo in nanj nastavil vaše prijavno geslo. Za spremembo gesla drugega šifriranega pogona v terminalu zaženite `omarchy-drive-password`.

## Predaja računalnika, ki ste ga že uporabljali

Če svoj računalnik predajate nekomu drugemu, vam ga ni treba znova namestiti. V meniju Omarchy zaženite _Remove > Factory Reset_, za potrditev vtipkajte `reset`, vnesite geslo za šifriranje pogona, če ste k temu pozvani, in znova zaženite računalnik. To izbriše vsak uporabniški račun in vse v `/home`, zavrže vse pakete in sistemske spremembe, ki ste jih naredili od namestitve, ter počisti identiteto računalnika — omrežne povezave, gostiteljske ključe in vse. Kar se znova zažene, je čarovnik za namestitev s prvega zagona, pripravljen, da novi lastnik vnese svoje ime in geslo, ki odklene tudi pogon, če je šifriran.

Deluje tako, da obnovi osnovni posnetek, ki ga naredi namestitveni program, zato je na voljo le na računalnikih, nameščenih z ISO Omarchy. Na pogonu, nameščenem brez šifriranja, kot so dovoljevali starejši namestitveni programi, pa je ponastavitev izbris namesto varnega brisanja, zato namesto tega opravite svežo namestitev, če so bili podatki občutljivi.

## sudo brez gesla

Včasih želite, da `sudo` preneha spraševati, najpogosteje, ko agent UI za vas opravlja daljše sistemsko delo. _Setup > Security > Passwordless Sudo_ vas vpraša, kako dolgo naj bo dostop dovoljen: **15 minutes**, **1 Hour**, **1 Day** ali **Permanently**. Medtem ko je dostop aktiven, se poleg drugih kazalnikov v menijski vrstici prikaže rdeča opozorilna ikona. Kliknite jo ali znova zaženite ukaz, da dostop izklopite. Svoje število minut (od 1 do 1440) lahko podate tudi z `omarchy-sudo-passwordless 30` ali uporabite `omarchy-sudo-passwordless permanent`.

Časovno omejen dostop samodejno poteče, tudi takoj po prebujanju iz mirovanja, ki je prestopilo rok. Ponovni zagon računalnika ga konča predčasno. Trajni dostop preživi ponovne zagone in ostane omogočen, dokler ga ne onemogočite.

Posodobitev ali odstranitev paketa z nastavitvami Omarchy konča vsako začasno odobritev, preden se spremeni njena podpora poteku. Če ukaz poroča o napaki pri pooblastitvi ali čiščenju, jo odpravite, preden poskusite omogočiti drugo odobritev; napaka ne pomeni, da dostop brez gesla ni aktiven.

Pri tem bodite trezne glave: medtem ko je vklopljen, lahko vse, kar se izvaja kot vaš uporabnik, brez vprašanj naredi karkoli kot root. To je celoten smisel in to je tudi celotno tveganje.

## Prijava brez gesla

Nekateri računalniki se morajo zagnati, ne da bi bil kdo tam, ki bi vtipkal geslo diska: oddaljeni računalnik, domači strežnik ali tak, ki ste ga predali agentu. _Setup > Security > Passwordless Login_ v zagonsko sliko vstavi ključ, ki odklene disk, tako da se računalnik zažene naravnost na vaše namizje, za **Next boot**, **Next 3 boots** ali **Always**. Tudi prebujanje iz spanja vas preneha spraševati po geslu. Zaženite ga znova, da ga izklopite, kar odstrani ključ z diska.

Dokler je vklopljeno, šifriranje računalnika ne ščiti več pred nekom, ki ga vzame: ključ potuje z njim. Vklopite ga le za toliko časa, kolikor ga potrebujete.

## Secure Boot

Secure Boot poskrbi, da vaš računalnik pred zagonom preveri, ali sta zagonski nalagalnik in jedro podpisana. Nekatere igre ga potrebujejo, na primer [Fortnite](26-gaming.md#fortnite). Deluje na večini računalnikov Intel in AMD. Maci, Steam Deck in HP ZBook Ultra G3a 16 so izključeni. ZBook potrebuje rešitev za spanje, ki je v nasprotju s Secure Boot.

### Preden začnete

- Če uporabljate tudi Windows z BitLockerjem, [začasno zaustavite BitLocker](#windows-and-bitlocker), preden karkoli spremenite v nastavitvah UEFI.
- Zaženite `omarchy update` in se znova zaženite, če vas k temu pozove.
- V nastavitvah UEFI vklopite **TPM 2.0** (pogosto imenovan Intel PTT ali AMD fTPM) in **IOMMU** (Intel VT-d ali AMD-Vi).
- Vaše nastavitve UEFI vam morajo omogočati brisanje ključev Secure Boot. Nekateri prenosniki, kot so številni Razer Blades, tega ne omogočajo in Secure Boot še ne morejo uporabljati.
- Zaženite `omarchy-boot-backend`. Če izpiše `limine`, namesto spodnjih korakov uporabite _Setup > Security > Secure Boot_ v meniju Omarchy (`Super + Space`). Najprej vaš računalnik premakne na systemd-boot, zagonski nalagalnik, ki ga Secure Boot potrebuje, kar zahteva dva ponovna zagona in ga ni mogoče razveljaviti, nato pa vas vodi skozi vklop Secure Boot. Premik izbriše vaše starejše posnetke, Windows pa lahko izpade iz zagonskega menija, zato se pred začetkom prepričajte, da lahko Windows zaženete z lastnim zagonskim menijem računalnika. Če tega menijskega elementa ni, Secure Boot na tej namestitvi ni na voljo.
- Hibernacija ne deluje, medtem ko je Secure Boot vklopljen, nekaterih starejših posnetkov pa ni mogoče obnoviti.

### Vklop Secure Boot

1. Preverite, ali je vaš računalnik pripravljen.

   ```bash
   sudo omarchy boot secure --check
   ```

   Če ne izpiše ničesar, ste pripravljeni. Če sporoči težavo, jo odpravite (glejte [Odpravljanje težav](#troubleshooting)) in znova zaženite preverjanje.

2. Če ste Omarchy Secure Boot že nastavili in obdržali njegove ključe ali svoje ključe upravljate z `sbctl`, preskočite na korak 3. Če se zanašate na druge ključe Secure Boot po meri, se tu ustavite in se posvetujte s tistim, ki te ključe upravlja. Njihovo brisanje lahko prepreči zagon drugega operacijskega sistema. V nasprotnem primeru se znova zaženite v nastavitve UEFI z `systemctl reboot --firmware-setup`, izbrišite vse ključe Secure Boot, kot je prikazano v spodnji tabeli, nato shranite in zaprite.

3. Nazaj v Omarchyju vklopite Secure Boot in se znova zaženite:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Večina računalnikov po tem Secure Boot vklopi sama. Če vaš tega ne stori, ga vklopite v nastavitvah UEFI. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**.

5. Preverite, ali deluje. Vsaka vrstica mora izpisati `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Če ste začasno zaustavili BitLocker, se zaženite v Windows in ga [znova vklopite](#windows-and-bitlocker).

### Brisanje ključev Secure Boot

Izberite možnost, ki izbriše **vse** ključe. Ne izberite **Restore Factory Keys**, **Reset All Keys** ali **Reset BIOS Defaults**. Imena menijev se med modeli razlikujejo, zato preverite priročnik svojega računalnika, če ga ne najdete.

| Znamka | Kje to najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogočite **Custom Mode**, nato **Delete All Keys**. Pustite Custom Mode vklopljen. Če zaslon zatem ob zagonu ostane črn na namiznem računalniku z grafično kartico, priključite monitor na matično ploščo. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Pri nekaterih modelih **Reset to Setup Mode** ne izbriše vseh. |
| **ASUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, izklopite **Provision Factory Default Keys**, nato _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Reset to Setup Mode_. Odgovorite ne, če ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, nato potrdite ob ponovnem zagonu. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Pustite **Enforce Secure Boot** vklopljen. |

### Windows in BitLocker

Če uporabljate tudi Windows z BitLockerjem, shranite svoj 48-mestni obnovitveni ključ nekam drugam kot na ta računalnik. Preden spremenite katero koli nastavitev UEFI, v Windowsu odprite terminal kot skrbnik in zaženite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ko ste pripravljeni znova vklopiti BitLocker, zaženite Windows iz lastnega zagonskega menija računalnika in to zaženite v skrbniškem terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Izklop Secure Boot

1. Če uporabljate Windows z BitLockerjem, ga najprej [začasno zaustavite](#windows-and-bitlocker).
2. Znova se zaženite v nastavitve UEFI z `systemctl reboot --firmware-setup` in nastavite **Secure Boot** na **Disabled**.
3. Nazaj v Omarchyju zaženite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Če ste začasno zaustavili BitLocker, se zaženite v Windows in ga [znova vklopite](#windows-and-bitlocker).

### Odpravljanje težav

| Težava | Rešitev |
|---|---|
| Preverjanje omenja module DKMS | Secure Boot ne more naložiti gonilnikov, ki jih je vaš računalnik zgradil sam. Odstranite paket `-dkms`, ki ga navede, in njegovo ostalo mapo v `/var/lib/dkms` ali ga zamenjajte s podpisano različico Omarchy, kot je `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za krmilnike Xbox zaženite `omarchy install gaming xbox-controllers`. Podpisani gonilniki zahtevajo, da je `linux-omarchy` vaše edino jedro in da ni zadržano pred posodobitvami. |
| Manjka TPM 2.0 | V nastavitvah UEFI vklopite **TPM 2.0** (Intel PTT ali AMD fTPM). Če obstaja nastavitev banke PCR, izberite **SHA-256**. |
| IOMMU ni na voljo | V nastavitvah UEFI vklopite **Intel VT-d** ali **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Zaženite `sudo omarchy-boot-rebuild` in se znova zaženite. |
| Napaka ključa `immutable` med vpisovanjem | Vaša vdelana programska oprema je morda izbrisala le en ključ. Če nastavljate z novimi ključi, uporabite možnost, ki izbriše **vse** ključe Secure Boot. |
| `SecureBoot=0` po ponovnem zagonu | Vklopite **Secure Boot** v nastavitvah UEFI. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**. |
| Napaka `extra signature` | Drugo orodje, kot je `sbctl sign`, je znova podpisalo zagonske datoteke Omarchy. Zaženite `sudo omarchy boot secure status` in uporabite `sudo sbctl remove-file <path>` za vsako pot, navedeno v vrstici `sbctl tracking`. Če napaka navede jedro, ga znova namestite s `sudo pacman -S linux-omarchy`. Če navede nalagalnik, zaženite `sudo pacman -S systemd-boot-omarchy-signed`. Nato zaženite `sudo omarchy-boot-rebuild`. Za datoteke Omarchy ne uporabljajte `sbctl sign`. |
| Ponastavitev na tovarniške nastavitve ali obnova posnetka noče zagnati | Najprej [izklopite Secure Boot](#turn-off-secure-boot). |

## Podpisni ključi

Javni ključ za vse podpise ISO in paket repozitorija Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([preverite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` ga prav tako vsebuje in bo uporabljen za nemoteno uvajanje morebitnih posodobitev.

Podpis za katero koli izdajo ISO najdete tako, da njenemu URL-ju dodate `.sig`, kot je `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` ali `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
