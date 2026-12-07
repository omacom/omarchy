# Varnost

Omarchy jemlje varnost izjemno resno. To naj bi bil operacijski sistem, ki ga lahko uporabljate za _Real Work_ v _Real World_, kjer izguba prenosnika ne sme povzročiti varnostne krize. Takoj po namestitvi, brez da bi morali kar koli nastaviti:

- **Trenutna slika ISO sistema Omarchy šifrira vaš sistem in datoteke.** Uporablja LUKS, standardno šifriranje diska v Linuxu. Geslo za disk varuje vaše datoteke, če računalnik izgubite ali vam ga ukradejo. Starejše namestitve so bile morda nastavljene brez šifriranja.
- **Požarni zid je vklopljen.** Ves vhodni promet je blokiran, razen tistega malo, kar domače omrežje potrebuje. Glejte [požarni zid](#the-firewall).
- **Varnostni popravki prispejo hitro.** Arch, distribucija, na kateri temelji Omarchy, je sproti posodabljana distribucija, zato je popravek za vsako ranljivost na voljo takoj, ko je zapakiran. Zaženite `omarchy update` in ga imate.
- **Vaša programska oprema prihaja s kratkega seznama virov.** Glejte [od kod prihaja vaša programska oprema](#where-your-software-comes-from).

Preostanek tega poglavja govori o tem, kaj lahko spremenite: vaša gesla, kdaj jih naprava zahteva, kako napravo predate naprej in Secure Boot. Za prijavo s prstnim odtisom in FIDO2 glejte [strojna avtentikacija](38-hardware-authentication.md).

## Spreminjanje gesel

Šifrirana namestitev ima dve gesli: eno ob zagonu odklene pogon, drugo je za prijavo in `sudo`. Namestitev ju nastavi enaki, _Update > Password_ v meniju Omarchy (`Super + Space`) pa spremeni obe hkrati, tako da ostaneta enaki. Zahteva trenutno geslo za pogon, nato novo geslo, spremeni geslo pogona in nato nastavi vaše prijavno geslo, da se ujema.

- Na napravi brez šifriranja pogona spremeni samo vaše prijavno geslo.
- Če je sprememba prekinjena, znova zaženite _Update > Password_. Zahteva geslo, ki pogon odklene zdaj, dokonča spremembo in nanj nastavi vaše prijavno geslo.
- Za spremembo gesla drugega šifriranega pogona v terminalu zaženite `omarchy drive password`.

## sudo brez gesla

Včasih želite, da `sudo` neha spraševati, najpogosteje takrat, ko agent UI za vas opravlja daljši sklop sistemskega dela. _Setup > Security > Passwordless Sudo_ vpraša, kako dolgo naj bo dostop dovoljen: **15 minutes**, **1 Hour**, **1 Day** ali **Permanently**. Medtem ko je dostop aktiven, se poleg drugih kazalnikov v zgornji vrstici prikaže rdeča opozorilna ikona. Kliknite jo ali znova zaženite ukaz, da dostop izklopite. Z `omarchy security passwordless sudo 30` lahko podate tudi svoje število minut (od 1 do 1440) ali uporabite `omarchy security passwordless sudo permanent`.

Časovno omejen dostop poteče samodejno, tudi takoj po prebujanju iz mirovanja, ki je preseglo rok. Ponovni zagon računalnika ga konča predčasno. Trajni dostop preživi ponovne zagone in ostane omogočen, dokler ga ne onemogočite.

Posodobitev sistema Omarchy lahko časovno omejen dostop konča predčasno. In če ukaz sporoči napako pri avtorizaciji ali čiščenju, jo odpravite, preden poskusite znova: napaka ne pomeni, da je dostop brez gesla izklopljen.

Pri tem imejte odprte oči: medtem ko je vklopljen, lahko vse, kar teče kot vaš uporabnik, brez vprašanja naredi kar koli kot root. To je ves smisel in to je tudi vse tveganje.

## Prijava brez gesla

Nekatere naprave se morajo zagnati, ne da bi bil kdo zraven, ki bi vtipkal geslo za disk: oddaljena naprava, domači strežnik ali naprava, ki ste jo predali agentu. _Setup > Security > Passwordless Login_ v zagonsko sliko vstavi ključ, ki odklene disk, tako da se naprava zažene naravnost na vaše namizje, za **Next boot**, **Next 3 boots** ali **Always**. Tudi prebujanje iz spanja neha zahtevati vaše geslo. Zaženite ga znova, da ga izklopite, kar ključ odstrani z diska.

Medtem ko je vklopljen, šifriranje naprave ne varuje več pred nekom, ki jo vzame: ključ potuje z njo. Vklopite ga samo za toliko časa, kolikor ga potrebujete. (Za namestitve takih naprav brez posredovanja glejte [namestitve brez nadzora](06-unattended-installs.md).)

## SSH agent

Če ima vaš ključ SSH geselsko frazo, jo morate vnesti vsakič, ko uporabite `ssh` ali `git push`. Agent SSH hrani odklenjen ključ namesto vas, tako da geselsko frazo vtipkate samo enkrat. Omarchy privzeto ne poganja nobenega, a vklop je en sam korak:

1. V meniju Omarchy izberite _Setup > Security > SSH Agent_.
2. Odjavite se in znova prijavite, da bo vsaka aplikacija vedela zanj.

Prvič, ko uporabite ključ z geselsko frazo, vas pogovorno okno vpraša zanjo in ponudi možnost, da si jo zapomni v vašem obesku ključev, da vas ne bo spraševalo znova.

Za izklop izberite _Remove > Services > SSH Agent_ ter se odjavite in znova prijavite.

Če za svoje ključe SSH uporabljate 1Password, tega ne potrebujete. 1Password ima svojega agenta.

## Požarni zid

Požarni zid je privzeto vklopljen in blokira ves vhodni promet, z nekaj izjemami:

| Dovoljeni vhodni promet | Zakaj |
| --- | --- |
| Vrata 53317 | Izmenjava datotek z [LocalSend](https://localsend.org/) |
| Multicast DNS (vrata 5353) | Tiskalnikom in drugim napravam v vašem omrežju omogoča, da se med seboj najdejo. Tam tudi objavi ime vašega računalnika. |
| Ping, DHCP in odkrivanje UPnP | Standardne dovoljene storitve UFW, vključno s pridobivanjem naslova od vašega usmerjevalnika |
| Poizvedbe DNS iz vsebnikov Docker | Sprejete samo na naslovu mostu Docker (172.17.0.1), lastnem razreševalniku računalnika, iz obsegov zasebnih naslovov, ki jih Docker dodeli svojim vsebnikom |

Še dve stvari sta zaklenjeni, za kateri bi morda pričakovali, da sta odprti:

- **SSH je izklopljen**, dokler ga ne vklopite prek _Setup > Security > SSHD_, kar avtorizira vaš ključ SSH, izklopi prijave z geslom in šele nato odpre vrata 22 (s hitrostno omejitvijo proti napadom z grobo silo).
- **Docker ne more po nesreči odpreti vrat v svet.** Omarchy uporablja nastavitev [ufw-docker](https://github.com/chaifeng/ufw-docker), da vaši vsebniki niso izpostavljeni.

## Od kod prihaja vaša programska oprema

Privzeto se Omarchy zanaša samo na pakete iz Archovih lastnih repozitorijev core/extra/multilib (na napravah ARM iz repozitorijev Arch Linux ARM) in iz lastnega repozitorija paketov Omarchy. Programsko opremo lahko namestite iz AUR, vendar je osnovna namestitev ne. Samo nekaj izbirnih namestitev, kot so brskalniki tretjih oseb, vleče iz AUR.

Infrastruktura za distribucijo sistema Omarchy (slike ISO, paketi Omarchy, ogledalo Arch) gostuje na CDN omrežja Cloudflare, za njegovo zaščito pred DDoS, ki skrbi, da ostane na voljo. Vse je podpisano, glejte [podpisni ključi](#signing-keys).

## Predaja naprave, ki ste jo že uporabljali

Če svojo napravo predajate nekomu drugemu, je ni treba znova namestiti. V meniju Omarchy zaženite _Remove > Factory Reset_, za potrditev vtipkajte `reset`, po potrebi vnesite geslo za šifriranje pogona in znova zaženite.

To izbriše vsak uporabniški račun in vse v `/home`, zavrže vse pakete in sistemske spremembe, ki ste jih naredili od namestitve, in počisti identiteto naprave: omrežne povezave, gostiteljske ključe in vse. Kar se vrne, je čarovnik za namestitev s prvega zagona, pripravljen, da novi lastnik vnese svoje ime in geslo, ki odklene tudi pogon, če je šifriran.

Tri stvari, ki jih morate vedeti prej:

- Deluje tako, da obnovi osnovni [posnetek](48-system-snapshots.md), ki ga namestitveni program naredi, zato je na voljo samo na napravah, nameščenih s slike ISO sistema Omarchy.
- Ponastavitev na tovarniške nastavitve ni varno brisanje. Na nešifriranem pogonu izbriše vaše datoteke, na šifriranem pa spremeni geslo, ne da bi znova šifrirala, kar je bilo tam. Če so bili podatki občutljivi, pred ponovno namestitvijo in predajo naprave uporabite postopek za varno brisanje proizvajalca pogona.
- Če ste vklopili Secure Boot, ga [izklopite](#turn-off-secure-boot), preden ponastavite. Naprava, ki je bila zaradi Secure Boot prestavljena na systemd-boot, se vrne na svoj izvirni zagonski nalagalnik, zato njen naslednji lastnik Secure Boot nastavi od začetka.

## Podpisni ključi

Vsaka slika ISO in paket sistema Omarchy sta podpisana, tako da lahko preverite, ali je to, kar ste prenesli, to, kar je Omarchy objavil. Javni ključ za vse podpise slik ISO in pakete iz repozitorija Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([preverite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Vsebuje ga tudi paket `omarchy/omarchy-keyring` in prek njega vsaka prihodnja sprememba ključa doseže vašo napravo.

Podpis za katero koli izdajo ISO najdete tako, da njenemu URL-ju dodate `.sig`, kot na primer `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ali `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Slike ISO kitajske izdaje se namesto tega začnejo z `omarchy-cn`, kot na primer `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot poskrbi, da vaš računalnik pred zagonom preveri, ali sta zagonski nalagalnik (majhen program, ki zažene Omarchy) in jedro podpisana, tako da se ob zagonu ne more naložiti nič prirejenega. Za vsakdanjo uporabo ga ne potrebujete, nekatere igre pa ga, kot je [Fortnite](23-gaming.md#fortnite).

Deluje na večini računalnikov Intel in AMD ter na napravah UEFI ARM64 s TPM 2.0, ARM SMMU in podpisanim jedrom ARM64 (`linux-omarchy-efi-signed`, kot so podprti prenosniki Snapdragon). Ni na voljo na računalnikih Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ali napravah ARM brez TPM 2.0 ali upravljanja ključev UEFI Secure Boot. ZBook potrebuje obvoz za spanje, ki je v nasprotju s Secure Boot.

Najpreprostejši način za namestitev je _Setup > Security > Secure Boot_ v meniju Omarchy (`Super + Space`), ki vas vodi skozi vse spodaj in se po vsakem ponovnem zagonu znova odpre. Če te menijske postavke ni, Secure Boot na tej namestitvi ni na voljo. Spodnji koraki so ista stvar, opravljena ročno.

Več korakov se zgodi v vaših nastavitvah UEFI, zaslonu za nastavitev vdelane programske opreme, ki se je nekoč imenoval BIOS. `systemctl reboot --firmware-setup` znova zažene naravnost vanj.

### Preden začnete

Vedite, čemu se odpoveste:

- Hibernacija ne deluje, medtem ko je Secure Boot vklopljen.
- Nekaterih starejših posnetkov ni mogoče obnoviti.

Nato preverite vsako od teh:

- **Windows z BitLocker?** [Začasno ustavite BitLocker](#windows-and-bitlocker), preden karkoli spremenite v nastavitvah UEFI.
- **Posodobljeno?** Zaženite `omarchy update` in znova zaženite, če vas k temu pozove.
- **TPM 2.0 in IOMMU vklopljena?** V nastavitvah UEFI vklopite **TPM 2.0**, varnostni čip v vašem računalniku (pogosto imenovan Intel PTT ali AMD fTPM), in **IOMMU**, ki ograjuje, kaj lahko naprave dosežejo v pomnilniku (Intel VT-d ali AMD-Vi).
- **Ali lahko počistite ključe Secure Boot?** Vaše nastavitve UEFI vam morajo to omogočati. Nekateri prenosniki, kot so številni Razer Blades, tega ne omogočajo in Secure Boot še ne morejo uporabljati.
- **Še vedno na Limine z diskom MBR?** Preden lahko Omarchy za Secure Boot preklopi na systemd-boot, mora disk z vašo sistemsko particijo EFI uporabljati GPT. Preklop se ustavi, preden naredi spremembe, če najde MBR (`dos`).
- **Kateri zagonski nalagalnik?** Zaženite `omarchy boot backend`. Če piše `limine`, morate uporabiti meni in ne spodnjih korakov, ker najprej prestavi vaš računalnik na systemd-boot, zagonski nalagalnik, ki ga Secure Boot potrebuje. To zahteva dva ponovna zagona in tega ni mogoče razveljaviti. Premik izbriše vaše starejše posnetke, Windows pa lahko izpade iz zagonskega menija, zato se pred začetkom prepričajte, da lahko lastni zagonski meni vašega računalnika zažene Windows.

### Vklop Secure Boot

1. Preverite, ali je vaš računalnik pripravljen.

   ```bash
   sudo omarchy boot secure --check
   ```

   Če ne izpiše ničesar, ste pripravljeni. Če sporoči težavo, jo odpravite (glejte [Odpravljanje težav](#troubleshooting)) in znova zaženite preverjanje.

2. Če ste Omarchy Secure Boot že nastavili in obdržali njegove ključe ali svoje ključe upravljate s `sbctl`, preskočite na 3. korak. Če se zanašate na druge ključe Secure Boot po meri, se tukaj ustavite in se posvetujte s tistim, ki te ključe upravlja. Njihovo čiščenje lahko drugemu operacijskemu sistemu prepreči zagon. Sicer znova zaženite v nastavitve UEFI z `systemctl reboot --firmware-setup`, počistite vse ključe Secure Boot, kot je prikazano v spodnji razpredelnici, nato shranite in zapustite.

3. Nazaj v Omarchy vpišite ključe Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Pri Snapdragon X2 HP OmniBook Ultra 14 znova zaženite naravnost v nastavitve UEFI z `systemctl reboot --firmware-setup` in nastavite **Secure Boot** na **Enabled**, preden zaženete Omarchy. Ob prvem zagonu takoj po **Clear All Secure Boot Keys** lahko vdelana programska oprema HP enkrat izbriše na novo vpisane ključe (tudi ob neposrednem vstopu v UEFI); če UEFI še vedno prikazuje **Platform Key: Not Enrolled**, zapustite brez shranjevanja, znova vpišite še enkrat in nato v UEFI omogočite **Secure Boot**. Pri drugih modelih znova zaženite običajno.

4. Večina računalnikov po tem Secure Boot vklopi sama. Če vaš tega ne stori, ga vklopite v nastavitvah UEFI. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**.

5. Preverite, ali deluje. Vsaka vrstica mora reči `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Če ste začasno ustavili BitLocker, zaženite Windows in ga [znova vklopite](#windows-and-bitlocker).

### Čiščenje ključev Secure Boot

Izberite možnost, ki počisti **vse** ključe. Ne izberite **Restore Factory Keys**, **Reset All Keys** ali **Reset BIOS Defaults**. Imena menijev se med modeli razlikujejo, zato preverite priročnik vašega računalnika, če možnosti ne najdete.

| Znamka | Kje jo najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogočite **Custom Mode**, nato **Delete All Keys**. Pustite Custom Mode vklopljen. Če zaslon po tem ob zagonu na namiznem računalniku z grafično kartico ostane črn, monitor priključite namesto tega na matično ploščo. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Pri nekaterih modelih **Reset to Setup Mode** ne počisti vseh. |
| **ASUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, izklopite **Provision Factory Default Keys**, nato _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Reset to Setup Mode_. Odgovorite ne, če ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ali _Boot Options_ pri OmniBook): **Clear All Secure Boot Keys**, nato potrdite ob ponovnem zagonu. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Pustite **Enforce Secure Boot** vklopljen. |

### Windows in BitLocker

BitLocker je šifriranje diska v Windows in lahko ob spremembi zagonske nastavitve zahteva svoj obnovitveni ključ. Zato, če uporabljate tudi Windows z BitLocker, ga med nastavljanjem Secure Boot začasno ustavite. (Začasna ustavitev je tukaj dovolj. Namestitev Omarchy ob Windows je drugačna: za to mora biti BitLocker [popolnoma izklopljen](04-dual-boot-install.md#bitlocker).)

Najprej shranite svoj 48-mestni obnovitveni ključ nekam, kjer ni ta računalnik. Nato pred spreminjanjem kakršnih koli nastavitev UEFI v Windows odprite terminal kot skrbnik in zaženite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ko ste pripravljeni BitLocker znova vklopiti, zaženite Windows iz lastnega zagonskega menija vašega računalnika in to zaženite v skrbniškem terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Izklop Secure Boot

1. Če uporabljate Windows z BitLocker, ga najprej [začasno ustavite](#windows-and-bitlocker).
2. Znova zaženite v nastavitve UEFI z `systemctl reboot --firmware-setup` in nastavite **Secure Boot** na **Disabled**.
3. Nazaj v Omarchy zaženite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Če ste začasno ustavili BitLocker, zaženite Windows in ga [znova vklopite](#windows-and-bitlocker).

### Odpravljanje težav

| Težava | Popravek |
|---|---|
| Preverjanje omenja module DKMS | Moduli DKMS so gonilniki, ki jih je vaš računalnik zgradil sam, in Secure Boot jih ne more naložiti. Odstranite paket `-dkms`, ki ga navede, in njegovo preostalo mapo v `/var/lib/dkms` ali ga zamenjajte s podpisano različico sistema Omarchy, kot je `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za krmilnike Xbox zaženite `omarchy install gaming xbox-controllers`. Podpisani gonilniki potrebujejo, da je `linux-omarchy` vaše edino jedro in da ni zadržano pred posodobitvami. |
| Manjka TPM 2.0 | V nastavitvah UEFI vklopite **TPM 2.0** (Intel PTT ali AMD fTPM). Če obstaja nastavitev za banko PCR, izberite **SHA-256**. |
| IOMMU ni na voljo | V nastavitvah UEFI vklopite **Intel VT-d** ali **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Zaženite `sudo omarchy boot rebuild` in znova zaženite. |
| Napaka `immutable` pri ključu med vpisom | Vaša vdelana programska oprema je morda počistila samo en ključ. Če nastavljate z novimi ključi, uporabite možnost, ki počisti **vse** ključe Secure Boot. |
| `SecureBoot=0` po ponovnem zagonu | V nastavitvah UEFI vklopite **Secure Boot**. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**. |
| Napaka `extra signature` | Drugo orodje, kot je `sbctl sign`, je znova podpisalo zagonske datoteke sistema Omarchy. Zaženite `sudo omarchy boot secure status` in uporabite `sudo sbctl remove-file <path>` za vsako pot, navedeno v vrstici `sbctl tracking`. Če napaka navede jedro, ga znova namestite s `sudo pacman -S linux-omarchy`. Če navede nalagalnik, zaženite `sudo pacman -S systemd-boot-omarchy-signed`. Nato zaženite `sudo omarchy boot rebuild`. Ne uporabljajte `sbctl sign` na datotekah sistema Omarchy. |
| Ponastavitev na tovarniške nastavitve ali obnovitev posnetka noče teči | Najprej [izklopite Secure Boot](#turn-off-secure-boot). |
