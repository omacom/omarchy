# Varnost

Omarchy varnost jemlje izjemno resno. To naj bi bil operacijski sistem, ki ga lahko uporabljate za _Resno delo_ v _Resničnem svetu_. Kjer izguba prenosnika ne more povzročiti varnostne krize. Takole to počnemo:

1. *Šifriranje celotnega diska je vedno vklopljeno*: To je najpomembnejši korak za zagotovitev fizične zaščite vaših podatkov. Če računalnik izgubite ali vam ga ukradejo, so podatki v celoti šifrirani s standardnim LUKS (Linux Unified Key Setup).
2. *Požarni zid je privzeto omogočen*: Ves vhodni promet je privzeto blokiran, z nekaj izjemami: vrata 53317 za [LocalSend](https://localsend.org/); poizvedbe DNS do lastnega razreševalnika računalnika na naslovu mostu Docker (172.17.0.1), sprejete iz obsegov zasebnih naslovov, ki jih Docker dodeli svojim vsebnikom; in multicast DNS (vrata 5353), ki tiskalnikom in drugim napravam v vašem omrežju omogoča, da se medsebojno najdejo, in tam tudi objavi ime vašega računalnika. Poleg teh požarni zid ohranja standardne dovolitve UFW za ping, pridobivanje naslova od vašega usmerjevalnika (DHCP) in odkrivanje UPnP. Tudi ssh je izklopljen, dokler ga ne vklopite prek _Setup > Security > SSHD_, kar odobri vaš ključ SSH, izklopi prijave z geslom in šele nato odpre vrata 22 (z omejitvijo hitrosti proti napadom z grobo silo). Dostop do Dockerja celo omejimo z namestitvijo [ufw-docker](https://github.com/chaifeng/ufw-docker), da preprečimo, da bi bili vaši vsebniki po nesreči izpostavljeni svetu.
3. *Arch ima vedno najnovejše posodobitve*: Arch, osnovna distribucija, na kateri je zgrajen Omarchy, je sproti posodabljana distribucija. To pomeni, da je vsaka odkrita in popravljena varnostna ranljivost v katerem koli paketu hitro na voljo za namestitev z `omarchy-update`. Tako vedno uporabljate najnovejše, najbolj varne različice vsega.
4. *Omarchy vzdržuje lastne pakete in zrcalo*: Omarchy se privzeto zanaša le na pakete iz Archovih lastnih skladišč core/extra/multilib (na napravah ARM iz skladišč Arch Linux ARM) in na lastno skladišče paketov Omarchy Package Repository. Programsko opremo lahko namestite neposredno iz AUR, vendar osnovna namestitev tega ne počne — le nekaj izbirnih namestitev, kot so brskalniki tretjih oseb, črpa iz AUR.
5. *Cloudflare nas ščiti pred DDoS*: Infrastruktura za distribucijo Omarchy — ISO-ji, paketi Omarchy, zrcalo Arch — je zaščitena za mogočnim ščitom Cloudflare pred DDoS in gostuje na njihovem CDN. To zagotavlja vrhunsko razpoložljivost.

## Spreminjanje gesel

Pri šifrirani namestitvi imate dve gesli: eno, ki ob zagonu odklene pogon, in eno, s katerim se prijavite in uporabljate `sudo`. Nastavitev ju nastavi na enako. _Update > Password_ v meniju Omarchy spremeni obe hkrati, tako da ostaneta enaki: vpraša vas za trenutno geslo pogona, nato za novo, spremeni geslo pogona in nato nastavi vaše prijavno geslo, da se ujema. Brez šifriranja pogona spremeni le vaše prijavno geslo. Če je sprememba prekinjena, znova zaženite _Update > Password_: vpraša vas za geslo, ki zdaj odklene pogon, dokonča spremembo in nanj nastavi vaše prijavno geslo. Če želite spremeniti geslo drugega šifriranega pogona, v terminalu zaženite `omarchy-drive-password`.

## Predaja naprave, ki ste jo že uporabljali

Če napravo predajate nekomu drugemu, vam je ni treba znova namestiti. V meniju Omarchy zaženite _Remove > Factory Reset_, za potrditev vnesite `reset`, po potrebi vnesite geslo za šifriranje pogona in znova zaženite računalnik. To izbriše vsak uporabniški račun in vse v `/home`, zavrže vse pakete in sistemske spremembe, ki ste jih naredili od namestitve, ter počisti identiteto naprave — omrežne povezave, gostiteljske ključe in vse. Ob ponovnem zagonu se prikaže čarovnik za nastavitev s prvega zagona, pripravljen, da novi lastnik vnese svoje ime in geslo, ki odklene tudi pogon, če je šifriran.

Deluje tako, da obnovi osnovni posnetek, ki ga namestitveni program naredi ob namestitvi, zato je na voljo le na napravah, nameščenih z ISO Omarchy. Na pogonu, nameščenem brez šifriranja, kot so to dopuščali starejši namestitveni programi, je ponastavitev brisanje in ne varno izbrisovanje, zato namesto tega naredite svežo namestitev, če so bili podatki občutljivi.

## sudo brez gesla

Včasih želite, da `sudo` preneha spraševati, najpogosteje takrat, ko agent UI za vas opravlja daljše sistemsko delo. _Setup > Security > Passwordless Sudo_ vas vpraša, kako dolgo naj dovoli dostop: **15 minutes**, **1 Hour**, **1 Day** ali **Permanently**. Medtem ko je dostop aktiven, se poleg drugih kazalnikov v menijski vrstici prikaže rdeča opozorilna ikona. Kliknite jo ali znova zaženite ukaz, da dostop izklopite. Z `omarchy-sudo-passwordless 30` lahko podate tudi svoje število minut (od 1 do 1440) ali uporabite `omarchy-sudo-passwordless permanent`.

Časovno omejen dostop samodejno poteče, tudi takoj po prebujanju iz stanja mirovanja, ki je prekoračilo rok. Ponovni zagon računalnika ga konča predčasno. Trajni dostop preživi ponovne zagone in ostane omogočen, dokler ga ne onemogočite.

Posodobitev ali odstranitev paketa z nastavitvami Omarchy konča vsako začasno dovoljenje, preden se spremeni njegova podpora za potek. Če ukaz poroča o napaki pri pooblastitvi ali čiščenju, jo odpravite, preden poskusite omogočiti drugo dovoljenje; napaka ne pomeni, da je dostop brez gesla neaktiven.

Pri tej možnosti imejte odprte oči: medtem ko je vklopljena, lahko vse, kar se izvaja kot vaš uporabnik, brez vprašanja naredi karkoli kot root. To je celoten namen in tudi celotno tveganje.

## Prijava brez gesla

Nekatere naprave se morajo zagnati, ko ni nikogar, ki bi vnesel geslo za disk: oddaljena naprava, domači strežnik ali naprava, ki ste jo predali agentu. _Setup > Security > Passwordless Login_ v zagonsko sliko vstavi ključ, ki odklene disk, tako da se naprava zažene naravnost na vaše namizje, za **Next boot**, **Next 3 boots** ali **Always**. Tudi prebujanje iz spanja vas preneha spraševati po geslu. Zaženite ga znova, da ga izklopite, kar odstrani ključ z diska.

Medtem ko je vklopljena, šifriranje naprave ne ščiti več pred nekom, ki jo vzame: ključ potuje z njo. Vklopite jo le za toliko časa, kolikor jo potrebujete.

## Secure Boot

Secure Boot poskrbi, da računalnik pred zagonom preveri, ali sta zagonski nalagalnik in jedro podpisana. Nekatere igre ga potrebujejo, na primer [Fortnite](26-gaming.md#fortnite). Deluje na večini računalnikov Intel in AMD. Maci, Steam Deck in HP ZBook Ultra G3a 16 so izključeni. ZBook potrebuje obhod za spanje, ki je v nasprotju s Secure Boot.

### Preden začnete

- Če uporabljate tudi Windows z BitLocker, [začasno ustavite BitLocker](#windows-and-bitlocker), preden karkoli spremenite v nastavitvah UEFI.
- Zaženite `omarchy update` in se znova zaženite, če vas k temu pozove.
- V nastavitvah UEFI vklopite **TPM 2.0** (pogosto imenovan Intel PTT ali AMD fTPM) in **IOMMU** (Intel VT-d ali AMD-Vi).
- Zaženite `omarchy-boot-backend`. Če izpiše `limine`, najprej preklopite na systemd-boot z _Update > Secure Bootloader_ v meniju Omarchy (`Super + Space`) in se dvakrat znova zaženite, ko vas k temu pozove. Preklop izbriše vaše starejše posnetke, Windows pa lahko izgine iz zagonskega menija (še vedno ga lahko zaženete iz lastnega zagonskega menija računalnika). Če tega menijskega elementa ni, Secure Boot na tej namestitvi ni na voljo.
- Vaše nastavitve UEFI vam morajo omogočati brisanje ključev Secure Boot. Nekateri prenosniki, kot so številni Razer Blades, tega ne omogočajo in Secure Boot še ne morejo uporabljati.
- Mirovanje ne deluje, medtem ko je Secure Boot vklopljen, nekaterih starejših posnetkov pa ni mogoče obnoviti.

### Vklop Secure Boot

1. Preverite, ali je vaš računalnik pripravljen.

   ```bash
   sudo omarchy boot secure --check
   ```

   Če ne izpiše ničesar, ste pripravljeni. Če poroča o težavi, jo odpravite (glejte [Odpravljanje težav](#troubleshooting)) in znova zaženite preverjanje.

2. Če ste Omarchy Secure Boot že nastavili in obdržali njegove ključe ali svoje ključe upravljate z `sbctl`, preskočite na 3. korak. Če se zanašate na druge ključe Secure Boot po meri, se tukaj ustavite in se posvetujte s tistim, ki te ključe upravlja. Njihovo brisanje lahko prepreči zagon drugega operacijskega sistema. Sicer se znova zaženite v nastavitve UEFI z `systemctl reboot --firmware-setup`, izbrišite vse ključe Secure Boot, kot je prikazano v spodnji tabeli, nato shranite in zaprite.

3. Nazaj v Omarchy vklopite Secure Boot in se znova zaženite:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Večina računalnikov po tem Secure Boot vklopi sama. Če vaš tega ne stori, ga vklopite v nastavitvah UEFI. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**.

5. Preverite, ali deluje. Vsaka vrstica mora izpisati `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Če ste začasno ustavili BitLocker, se zaženite v Windows in [ga znova vklopite](#windows-and-bitlocker).

### Brisanje ključev Secure Boot

Izberite možnost, ki izbriše **vse** ključe. Ne izberite **Restore Factory Keys**, **Reset All Keys** ali **Reset BIOS Defaults**. Imena menijev se med modeli razlikujejo, zato preverite priročnik za vaš računalnik, če možnosti ne najdete.

| Znamka | Kje to najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogočite **Custom Mode**, nato **Delete All Keys**. Custom Mode pustite vklopljen. Če zaslon ob zagonu na namiznem računalniku z grafično kartico zatem ostane črn, monitor priključite na matično ploščo. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na nekaterih modelih **Reset to Setup Mode** ne izbriše vseh. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** nastavite na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** nastavite na **Custom**, izklopite **Provision Factory Default Keys**, nato _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** nastavite na **Custom**, nato _Key Management > Reset to Setup Mode_. Odgovorite ne, če ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** nastavite na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, nato potrdite ob ponovnem zagonu. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** pustite vklopljen. |

### Windows in BitLocker

Če uporabljate tudi Windows z BitLocker, svojo 48-mestno obnovitveno kodo shranite nekam drugam, ne na ta računalnik. Pred spreminjanjem kakršnih koli nastavitev UEFI v Windows odprite terminal kot skrbnik in zaženite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ko ste pripravljeni BitLocker znova vklopiti, zaženite Windows iz lastnega zagonskega menija računalnika in to zaženite v skrbniškem terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Izklop Secure Boot

1. Če uporabljate Windows z BitLocker, [ga najprej začasno ustavite](#windows-and-bitlocker).
2. Z `systemctl reboot --firmware-setup` se znova zaženite v nastavitve UEFI in **Secure Boot** nastavite na **Disabled**.
3. Nazaj v Omarchy zaženite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Če ste začasno ustavili BitLocker, se zaženite v Windows in [ga znova vklopite](#windows-and-bitlocker).

### Odpravljanje težav

| Težava | Rešitev |
|---|---|
| Preverjanje omenja module DKMS | Secure Boot ne more naložiti gonilnikov, ki jih je vaš računalnik zgradil sam. Odstranite paket `-dkms`, ki ga navede, in njegovo preostalo mapo v `/var/lib/dkms` ali ga zamenjajte s podpisano različico Omarchy, na primer `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za krmilnike Xbox zaženite `omarchy install gaming xbox-controllers`. Podpisani gonilniki zahtevajo, da je `linux-omarchy` vaše edino jedro in da ni zadržano pred posodobitvami. |
| Manjka TPM 2.0 | V nastavitvah UEFI vklopite **TPM 2.0** (Intel PTT ali AMD fTPM). Če obstaja nastavitev za banko PCR, izberite **SHA-256**. |
| IOMMU ni na voljo | V nastavitvah UEFI vklopite **Intel VT-d** ali **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Zaženite `sudo omarchy-boot-rebuild` in se znova zaženite. |
| Napaka `immutable` pri vpisu ključa | Vaša vdelana programska oprema je morda izbrisala le en ključ. Če nastavljate z novimi ključi, uporabite možnost, ki izbriše **vse** ključe Secure Boot. |
| `SecureBoot=0` po ponovnem zagonu | V nastavitvah UEFI vklopite **Secure Boot**. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**. |
| Napaka `extra signature` | Drugo orodje, na primer `sbctl sign`, je znova podpisalo zagonske datoteke Omarchy. Zaženite `sudo omarchy boot secure status` in za vsako pot, navedeno v vrstici `sbctl tracking`, uporabite `sudo sbctl remove-file <path>`. Če napaka navaja jedro, ga znova namestite z `sudo pacman -S linux-omarchy`. Če navaja nalagalnik, zaženite `sudo pacman -S systemd-boot-omarchy-signed`. Nato zaženite `sudo omarchy-boot-rebuild`. Na datotekah Omarchy ne uporabljajte `sbctl sign`. |
| Tovarniška ponastavitev ali obnova posnetka noče teči | Najprej [izklopite Secure Boot](#turn-off-secure-boot). |

## Podpisni ključi

Javni ključ za vse podpise ISO in pakete skladišča Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([preverite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` ga prav tako vsebuje in bo uporabljen za brezšivno uvajanje morebitnih posodobitev.

Podpis za katero koli izdajo ISO najdete tako, da njenemu URL-ju dodate `.sig`, na primer `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` ali `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
