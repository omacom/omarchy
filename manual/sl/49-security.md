# Varnost

Omarchy jemlje varnost izjemno resno. To naj bi bil operacijski sistem, s katerim lahko opravljaš _resnično delo_ v _resničnem svetu_, kjer izguba prenosnika ne sme povzročiti varnostne krize. Takoj po namestitvi, brez da bi moral karkoli nastaviti:

- **Trenutni ISO sistema Omarchy šifrira tvoj sistem in datoteke.** Uporablja LUKS, standardno šifriranje diska v Linuxu. Geslo za disk varuje tvoje datoteke, če računalnik izgubiš ali ti ga ukradejo. Starejše namestitve so bile morda nastavljene brez šifriranja.
- **Požarni zid je vklopljen.** Ves dohodni promet je blokiran, razen tistega malo, ki ga domače omrežje potrebuje. Glej [požarni zid](#the-firewall).
- **Varnostni popravki prispejo hitro.** Arch, distribucija, na kateri temelji Omarchy, je sprotno posodobljena distribucija, zato je popravek za vsako ranljivost na voljo takoj, ko je zapakiran. Zaženi `omarchy update` in ga imaš.
- **Tvoja programska oprema prihaja s kratkega seznama virov.** Glej [od kod prihaja tvoja programska oprema](#where-your-software-comes-from).

Preostanek tega poglavja govori o tem, kaj lahko spremeniš: tvoja gesla, kdaj naprava vpraša zanje, kako napravo predati naprej in Secure Boot. Za prijavo s prstnim odtisom in FIDO2 glej [strojna avtentikacija](38-hardware-authentication.md).

## Spreminjanje gesel

Šifrirana namestitev ima dve gesli: eno ob zagonu odklene pogon, drugo je za prijavo in `sudo`. Namestitev ju nastavi enaki, _Update > Password_ v meniju Omarchy (`Super + Space`) pa obe spremeni skupaj, da ostaneta enaki. Najprej vpraša za trenutno geslo za pogon, nato za novo, spremeni geslo pogona in nato geslo za prijavo nastavi na enako.

- Na napravi brez šifriranja pogona spremeni samo tvoje geslo za prijavo.
- Če je sprememba prekinjena, znova zaženi _Update > Password_. Vpraša za geslo, ki zdaj odklene pogon, dokonča spremembo in geslo za prijavo nastavi nanj.
- Za spremembo gesla drugega šifriranega pogona v terminalu zaženi `omarchy drive password`.

## sudo brez gesla

Včasih želiš, da `sudo` neha spraševati, najpogosteje takrat, ko agent UI zate opravlja dolg odsek sistemskega dela. _Setup > Security > Passwordless Sudo_ vpraša, kako dolgo naj bo dostop dovoljen: **15 minut**, **1 ura**, **1 dan** ali **Trajno**. Rdeča opozorilna ikona se med aktivnim dostopom prikaže ob drugih kazalnikih v zgornji vrstici. Klikni jo ali znova zaženi ukaz, da dostop izklopiš. Z `omarchy security passwordless sudo 30` lahko določiš tudi svoje število minut (od 1 do 1440), ali uporabi `omarchy security passwordless sudo permanent`.

Časovno omejen dostop poteče samodejno, tudi takoj po prebujanju iz stanja pripravljenosti, ki je prekoračilo rok. Ponovni zagon računalnika ga konča predčasno. Trajni dostop preživi ponovne zagone in ostane omogočen, dokler ga ne onemogočiš.

Posodobitev sistema Omarchy lahko časovno omejen dostop konča predčasno. In če ukaz sporoči napako pri avtorizaciji ali čiščenju, jo odpravi, preden poskusiš znova: napaka ne pomeni, da je dostop brez gesla izklopljen.

Pri tem imej odprte oči: dokler je vklopljen, lahko vse, kar se izvaja pod tvojim uporabniškim računom, brez vprašanja naredi karkoli kot root. To je celoten smisel in tudi celotno tveganje.

## Prijava brez gesla

Nekatere naprave se morajo zagnati, ko ni nikogar, ki bi vtipkal geslo za disk: oddaljena naprava, domači strežnik ali naprava, ki si jo predal agentu. _Setup > Security > Passwordless Login_ vstavi ključ, ki odklene disk, v zagonsko sliko, tako da se naprava zažene naravnost na namizje, za **naslednji zagon**, **naslednje 3 zagone** ali **vedno**. Tudi ob prebujanju iz spanja neha spraševati po tvojem geslu. Zaženi jo znova, da jo izklopiš, kar odstrani ključ z diska.

Dokler je vklopljena, šifriranje naprave ne varuje več pred nekom, ki jo vzame: ključ potuje z njo. Vklopi jo le za toliko časa, kolikor jo potrebuješ. (Za namestitve takšnih naprav brez človeškega posredovanja glej [nenadzorovane namestitve](06-unattended-installs.md).)

## Agent SSH

Če ima tvoj ključ SSH geselsko frazo, te vpraša zanjo vsakič, ko uporabiš `ssh` ali `git push`. Agent SSH hrani odklenjeni ključ zate, zato geselsko frazo vtipkaš samo enkrat. Omarchy ga privzeto ne poganja, vendar ga vklopiš v enem koraku:

1. V meniju Omarchy izberi _Setup > Security > SSH Agent_.
2. Odjavi se in znova prijavi, da o njem vedo vse aplikacije.

Ko prvič uporabiš ključ z geselsko frazo, se prikaže pogovorno okno, ki te vpraša zanjo, z možnostjo, da si jo zapomni v tvoji shrambi ključev, da te ne sprašuje znova.

Da ga izklopiš, izberi _Remove > Services > SSH Agent_ in se odjavi ter znova prijavi.

Če za ključe SSH uporabljaš 1Password, tega ne potrebuješ. 1Password ima svojega agenta.

## Požarni zid

Požarni zid je privzeto vklopljen in blokira ves dohodni promet, z nekaj izjemami:

| Dovoljeni vhodni promet | Zakaj |
| --- | --- |
| Vrata 53317 | Deljenje datotek prek [LocalSend](https://localsend.org/) |
| Multicast DNS (vrata 5353) | Tiskalnikom in drugim napravam v tvojem omrežju omogoča, da se med seboj najdejo. Tam tudi objavi ime tvojega računalnika. |
| Ping, DHCP in odkrivanje UPnP | Standardne dovolitve UFW, vključno s pridobivanjem naslova od tvojega usmerjevalnika |
| Poizvedbe DNS iz vsebnikov Docker | Sprejete samo na naslovu mostu Docker (172.17.0.1), lastnem razreševalniku računalnika, iz zasebnih obsegov naslovov, ki jih Docker dodeli svojim vsebnikom |

Zaklenjeni sta še dve stvari, za kateri bi morda pričakoval, da sta odprti:

- **SSH je izklopljen**, dokler ga ne vklopiš prek _Setup > Security > SSHD_, kar avtorizira tvoj ključ SSH, izklopi prijave z geslom in šele nato odpre vrata 22 (z omejitvijo hitrosti proti napadom s surovo silo).
- **Docker ne more pomotoma odpreti vrat svetu.** Omarchy uporablja nastavitev [ufw-docker](https://github.com/chaifeng/ufw-docker), da tvoji vsebniki niso izpostavljeni.

## Od kod prihaja tvoja programska oprema

Omarchy privzeto zaupa le paketom iz Archovih lastnih skladišč core/extra/multilib (na napravah ARM iz skladišč Arch Linux ARM) in svojega lastnega skladišča paketov Omarchy Package Repository. Programsko opremo lahko namestiš iz AUR, vendar je osnovna namestitev ne. Le nekaj neobveznih namestitev, na primer brskalniki drugih ponudnikov, vleče iz AUR.

Distribucijska infrastruktura sistema Omarchy (ISO-ji, paketi Omarchy in Archovo zrcalo) gostuje na CDN podjetja Cloudflare, za njegovo zaščito pred DDoS, ki jo ohranja dosegljivo. Vse je podpisano, glej [ključi za podpisovanje](#signing-keys).

## Predaja naprave, ki si jo že uporabljal

Če napravo predajaš nekomu drugemu, je ni treba znova namestiti. V meniju Omarchy zaženi _Remove > Factory Reset_, za potrditev vtipkaj `reset`, vnesi geslo za šifriranje pogona, če te vpraša, in znova zaženi napravo.

To izbriše vsak uporabniški račun in vse v `/home`, zavrže vse pakete in sistemske spremembe, ki si jih naredil od namestitve, ter počisti identiteto naprave: omrežne povezave, ključe gostitelja in vse. Kar se znova zažene, je čarovnik za nastavitev s prvega zagona, pripravljen, da novi lastnik vnese svoje ime in geslo, ki odklene tudi pogon, če je šifriran.

Pred tem moraš vedeti tri stvari:

- Deluje tako, da obnovi osnovni [posnetek](48-system-snapshots.md), ki ga ustvari namestitveni program, zato je na voljo le na napravah, nameščenih iz ISO-ja Omarchy.
- Ponastavitev na tovarniške nastavitve ni varno brisanje. Na nešifriranem pogonu izbriše tvoje datoteke, na šifriranem pa spremeni geslo, ne da bi znova šifrirala, kar je bilo tam. Če so bili podatki občutljivi, pred ponovno namestitvijo in predajo naprave uporabi postopek varnega brisanja proizvajalca pogona.
- Če si vklopil Secure Boot, ga [izklopi](#turn-off-secure-boot) pred ponastavitvijo. Naprava, ki je bila zaradi Secure Boot prestavljena na systemd-boot, se vrne na prvotni zagonski nalagalnik, tako da njen naslednji lastnik Secure Boot nastavi od začetka.

## Ključi za podpisovanje

Vsak ISO in paket Omarchy je podpisan, tako da lahko preveriš, da je to, kar si prenesel, to, kar je Omarchy objavil. Javni ključ za vse podpise ISO in pakete iz skladišča Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([preveri na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Vsebuje ga tudi paket `omarchy/omarchy-keyring`, ki je način, kako vsaka prihodnja zamenjava ključa doseže tvojo napravo.

Podpis za katero koli izdajo ISO najdeš tako, da njenemu URL-ju dodaš `.sig`, na primer `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ali `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-ji kitajske izdaje se namesto tega začnejo z `omarchy-cn`, na primer `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot poskrbi, da računalnik preveri, ali sta zagonski nalagalnik (majhen program, ki zažene Omarchy) in jedro podpisana, preden ju zažene, tako da se ob zagonu ne more naložiti nič prirejenega. Za vsakodnevno uporabo ga ne potrebuješ, nekatere igre pa ga, na primer [Fortnite](23-gaming.md#fortnite).

Deluje na večini računalnikov Intel in AMD ter na napravah UEFI ARM64 s TPM 2.0, ARM SMMU in podpisanim jedrom ARM64 (`linux-omarchy-efi-signed`, kot na podprtih prenosnikih Snapdragon). Ni na voljo na računalnikih Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ali napravah ARM brez TPM 2.0 ali upravljanja ključev UEFI Secure Boot. ZBook potrebuje rešitev za spanje, ki je v nasprotju s Secure Boot.

Najlažji način nastavitve je _Setup > Security > Secure Boot_ v meniju Omarchy (`Super + Space`), ki te vodi skozi vse spodaj in se po vsakem ponovnem zagonu znova odpre. Če tega menijskega elementa ni, Secure Boot na tej namestitvi ni na voljo. Spodnji koraki so ista stvar, opravljena ročno.

Več korakov se zgodi v nastavitvah UEFI, zaslonu za nastavitev vdelane programske opreme, ki se je nekoč imenoval BIOS. `systemctl reboot --firmware-setup` znova zažene naravnost vanj.

### Preden začneš

Vedi, čemu se odpoveš:

- Mirovanje ne deluje, dokler je Secure Boot vklopljen.
- Nekaterih starejših posnetkov ni mogoče obnoviti.

Nato preveri vsako od teh stvari:

- **Windows z BitLockerjem?** [Začasno zaustavi BitLocker](#windows-and-bitlocker), preden karkoli spremeniš v nastavitvah UEFI.
- **Posodobljeno?** Zaženi `omarchy update` in znova zaženi, če te k temu pozove.
- **Sta TPM 2.0 in IOMMU vklopljena?** V nastavitvah UEFI vklopi **TPM 2.0**, varnostni čip v računalniku (pogosto imenovan Intel PTT ali AMD fTPM), in **IOMMU**, ki omejuje, kaj lahko naprave dosežejo v pomnilniku (Intel VT-d ali AMD-Vi).
- **Ali lahko počistiš ključe Secure Boot?** Nastavitve UEFI ti morajo to omogočati. Nekateri prenosniki, kot mnogi Razer Blade, tega ne omogočajo in Secure Boot še ne morejo uporabljati.
- **Kateri zagonski nalagalnik?** Zaženi `omarchy boot backend`. Če pove `limine`, moraš uporabiti meni namesto spodnjih korakov, ker najprej prestavi računalnik na systemd-boot, zagonski nalagalnik, ki ga Secure Boot potrebuje. To zahteva dva ponovna zagona in tega ni mogoče razveljaviti. Prestavitev izbriše tvoje starejše posnetke, Windows pa lahko izpade iz zagonskega menija, zato se pred začetkom prepričaj, da lahko Windows zaženeš iz lastnega zagonskega menija računalnika.

### Vklop Secure Boot

1. Preveri, ali je računalnik pripravljen.

   ```bash
   sudo omarchy boot secure --check
   ```

   Če ne izpiše ničesar, si pripravljen. Če sporoči težavo, jo odpravi (glej [Odpravljanje težav](#troubleshooting)) in znova zaženi preverjanje.

2. Če si Secure Boot sistema Omarchy že nastavil in obdržal njegove ključe ali ključe upravljaš s `sbctl`, preskoči na 3. korak. Če se zanašaš na druge ključe Secure Boot po meri, se tu ustavi in se posvetuj s tistim, ki te ključe upravlja. Njihovo brisanje lahko drugemu operacijskemu sistemu prepreči zagon. Sicer se z `systemctl reboot --firmware-setup` znova zaženi v nastavitve UEFI, počisti vse ključe Secure Boot, kot je prikazano v spodnji tabeli, nato shrani in zapri.

3. Nazaj v Omarchy vpiši ključe Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 se z `systemctl reboot --firmware-setup` znova zaženi naravnost v nastavitve UEFI in nastavi **Secure Boot** na **Enabled**, preden zaženeš Omarchy. Ob prvem zagonu takoj po **Clear All Secure Boot Keys** lahko vdelana programska oprema HP enkrat izbriše novo vpisane ključe (tudi ob neposrednem vstopu v UEFI); če UEFI še vedno kaže **Platform Key: Not Enrolled**, zapri brez shranjevanja, ključe vpiši še enkrat, nato v UEFI omogoči **Secure Boot**. Na drugih modelih se znova zaženi normalno.

4. Večina računalnikov po tem sama preklopi Secure Boot na vklopljeno. Če tvoj ne, ga vklopi v nastavitvah UEFI. Na ploščah ASUS nastavi tudi **OS Type** na **Windows UEFI Mode**.

5. Preveri, ali deluje. Vsaka vrstica mora povedati `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Če si BitLocker začasno zaustavil, se zaženi v Windows in [ga znova vklopi](#windows-and-bitlocker).

### Brisanje ključev Secure Boot

Izberi možnost, ki počisti **vse** ključe. Ne izberi **Restore Factory Keys**, **Reset All Keys** ali **Reset BIOS Defaults**. Imena menijev se med modeli razlikujejo, zato preveri priročnik računalnika, če je ne najdeš.

| Znamka | Kje ga najdeš |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogoči **Custom Mode**, nato **Delete All Keys**. Pusti Custom Mode vklopljen. Če zaslon po tem ob zagonu na namiznem računalniku z grafično kartico ostane črn, priključi monitor na matično ploščo. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na nekaterih modelih **Reset to Setup Mode** ne počisti vseh. |
| **ASUS** | _Boot > Secure Boot_: nastavi **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavi **Secure Boot Mode** na **Custom**, izklopi **Provision Factory Default Keys**, nato _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavi **Secure Boot Mode** na **Custom**, nato _Key Management > Reset to Setup Mode_. Odgovori ne, če ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavi **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ali _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, nato ob ponovnem zagonu potrdi. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Pusti **Enforce Secure Boot** vklopljen. |

### Windows in BitLocker

BitLocker je šifriranje diska v Windows in lahko ob spremembi zagonske nastavitve zahteva obnovitveni ključ. Če torej uporabljaš tudi Windows z BitLockerjem, ga med nastavljanjem Secure Boot začasno zaustavi. (Tu zadostuje začasna zaustavitev. Namestitev Omarchy ob Windows je drugačna: za to mora biti BitLocker [popolnoma izklopljen](04-dual-boot-install.md#bitlocker).)

Najprej shrani svoj 48-mestni obnovitveni ključ nekam drugam, ne na ta računalnik. Nato pred spremembo kakršnih koli nastavitev UEFI v Windows odpri terminal kot skrbnik in zaženi:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ko si pripravljen BitLocker znova vklopiti, zaženi Windows iz lastnega zagonskega menija računalnika in to zaženi v skrbniškem terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Izklop Secure Boot

1. Če uporabljaš Windows z BitLockerjem, [ga najprej začasno zaustavi](#windows-and-bitlocker).
2. Z `systemctl reboot --firmware-setup` se znova zaženi v nastavitve UEFI in nastavi **Secure Boot** na **Disabled**.
3. Nazaj v Omarchy zaženi:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Če si BitLocker začasno zaustavil, se zaženi v Windows in [ga znova vklopi](#windows-and-bitlocker).

### Odpravljanje težav

| Težava | Rešitev |
|---|---|
| Preverjanje omenja module DKMS | Moduli DKMS so gonilniki, ki jih je računalnik zgradil sam, in Secure Boot jih ne more naložiti. Odstrani paket `-dkms`, ki ga navede, in njegovo preostalo mapo v `/var/lib/dkms`, ali ga zamenjaj s podpisano različico Omarchy, na primer `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za krmilnike Xbox zaženi `omarchy install gaming xbox-controllers`. Podpisani gonilniki potrebujejo, da je `linux-omarchy` tvoje edino jedro in da ni zadržano pred posodobitvami. |
| Manjka TPM 2.0 | V nastavitvah UEFI vklopi **TPM 2.0** (Intel PTT ali AMD fTPM). Če obstaja nastavitev banke PCR, izberi **SHA-256**. |
| IOMMU ni na voljo | V nastavitvah UEFI vklopi **Intel VT-d** ali **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Zaženi `sudo omarchy boot rebuild` in se znova zaženi. |
| Napaka `immutable` pri vpisu ključa | Tvoja vdelana programska oprema je morda počistila samo en ključ. Če nastavljaš z novimi ključi, uporabi možnost, ki počisti **vse** ključe Secure Boot. |
| `SecureBoot=0` po ponovnem zagonu | V nastavitvah UEFI vklopi **Secure Boot**. Na ploščah ASUS nastavi tudi **OS Type** na **Windows UEFI Mode**. |
| Napaka `extra signature` | Drugo orodje, na primer `sbctl sign`, je znova podpisalo zagonske datoteke Omarchy. Zaženi `sudo omarchy boot secure status` in za vsako pot, navedeno v vrstici `sbctl tracking`, uporabi `sudo sbctl remove-file <path>`. Če napaka navede jedro, ga znova namesti s `sudo pacman -S linux-omarchy`. Če navede nalagalnik, zaženi `sudo pacman -S systemd-boot-omarchy-signed`. Nato zaženi `sudo omarchy boot rebuild`. Ne uporabljaj `sbctl sign` na datotekah Omarchy. |
| Ponastavitev na tovarniške nastavitve ali obnova posnetka se noče zagnati | Najprej [izklopi Secure Boot](#turn-off-secure-boot). |
