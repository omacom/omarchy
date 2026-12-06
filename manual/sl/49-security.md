# Varnost

Omarchy jemlje varnost izjemno resno. To naj bo operacijski sistem, ki ga lahko uporabljate za _Resnično delo_ v _Resničnem svetu_, kjer izguba prenosnika ne sme povzročiti varnostne krize. Takoj po namestitvi, brez kakršnega koli nastavljanja:

- **Trenutni Omarchy ISO šifrira vaš sistem in datoteke.** Uporablja LUKS, standardno šifriranje diska v Linuxu. Geslo za disk varuje vaše datoteke, če računalnik izgubite ali vam ga ukradejo. Starejše namestitve so bile morda nastavljene brez šifriranja.
- **Požarni zid je vklopljen.** Ves vhodni promet je blokiran, razen tistega malega, kar potrebuje domače omrežje. Glejte [požarni zid](#the-firewall).
- **Varnostni popravki prispejo hitro.** Arch, distribucija, na kateri temelji Omarchy, je sprotno posodobljena distribucija, zato je popravek za vsako ranljivost na voljo takoj, ko je zapakiran. Zaženite `omarchy update` in ga imate.
- **Vaša programska oprema prihaja s kratkega seznama virov.** Glejte [od kod prihaja vaša programska oprema](#where-your-software-comes-from).

Preostanek tega poglavja opisuje, kaj lahko spremenite: svoja gesla, kdaj vas naprava vpraša za njih, kako napravo predate naprej in Secure Boot. Za prijavo s prstnim odtisom in FIDO2 glejte [strojno preverjanje pristnosti](38-hardware-authentication.md).

## Spreminjanje gesel

Šifrirana namestitev ima dve gesli: eno odklene pogon ob zagonu, drugo je za prijavo in `sudo`. Nastavitev ju določi kot enaki, _Update > Password_ v meniju Omarchy (`Super + Space`) pa spremeni obe skupaj, da ostaneta enaki. Vpraša vas za trenutno geslo pogona, nato za novo, spremeni geslo pogona in nato nastavi vaše prijavno geslo na enako.

- Na napravi brez šifriranja pogona spremeni samo vaše prijavno geslo.
- Če je sprememba prekinjena, znova zaženite _Update > Password_. Vprašal vas bo za geslo, ki zdaj odklene pogon, dokončal spremembo in vaše prijavno geslo nastavil nanj.
- Če želite spremeniti geslo drugega šifriranega pogona, v terminalu zaženite `omarchy drive password`.

## Sudo brez gesla

Včasih želite, da `sudo` neha spraševati, najpogosteje takrat, ko agent z umetno inteligenco za vas opravlja daljše obdobje sistemskega dela. _Setup > Security > Passwordless Sudo_ vas vpraša, kako dolgo naj bo dostop dovoljen: **15 minut**, **1 ura**, **1 dan** ali **Trajno**. Medtem ko je dostop aktiven, se poleg drugih kazalnikov v zgornji vrstici pojavi rdeča opozorilna ikona. Kliknite jo ali znova zaženite ukaz, da dostop izklopite. Svoje lastno število minut (od 1 do 1440) lahko podate tudi z `omarchy sudo passwordless 30` ali uporabite `omarchy sudo passwordless permanent`.

Časovno omejen dostop samodejno poteče, tudi takoj po prebujanju iz stanja mirovanja, ki je prekoračilo rok. Ponovni zagon računalnika ga predčasno konča. Trajni dostop preživi ponovne zagone in ostane omogočen, dokler ga ne onemogočite.

Posodobitev sistema Omarchy lahko časovno omejen dostop predčasno konča. In če ukaz sporoči napako pri avtorizaciji ali čiščenju, jo odpravite, preden poskusite znova: napaka ne pomeni, da je dostop brez gesla izklopljen.

Pri tem bodite povsem trezni: dokler je vklopljen, lahko vse, kar se izvaja v okviru vašega uporabniškega računa, brez vprašanj naredi karkoli kot root. To je celoten smisel in to je tudi celotno tveganje.

## Prijava brez gesla

Nekatere naprave se morajo zagnati, ko ni nikogar, ki bi vtipkal geslo za disk: oddaljena naprava, domači strežnik ali takšna, ki ste jo predali agentu. _Setup > Security > Passwordless Login_ v zagonsko sliko vstavi ključ, ki odklene disk, zato se naprava zažene naravnost na vaše namizje, za **Naslednji zagon**, **Naslednje 3 zagone** ali **Vedno**. Tudi ob prebujanju iz spanja vas ne bo več spraševala po geslu. Zaženite jo znova, da jo izklopite, kar odstrani ključ z diska.

Dokler je vklopljena, šifriranje naprave ne varuje več pred nekom, ki jo vzame: ključ potuje z njo. Vklopite jo le za toliko časa, kolikor jo potrebujete. (Za nenadzorovane namestitve takšnih naprav glejte [nenadzorovane namestitve](06-unattended-installs.md).)

## Agent SSH

Če ima vaš ključ SSH geslo, boste zanj vprašani vsakič, ko uporabite `ssh` ali `git push`. Agent SSH hrani odklenjeni ključ za vas, zato geslo vtipkate le enkrat. Omarchy ga privzeto ne poganja, a ga vklopite v enem koraku:

1. V meniju Omarchy izberite _Setup > Security > SSH Agent_.
2. Odjavite se in znova prijavite, da bo vsaka aplikacija vedela zanj.

Ko prvič uporabite ključ z geslom, vas pogovorno okno vpraša zanj, z možnostjo, da si ga zapomni v vaši zbirki ključev, da vas ne sprašuje znova.

Če ga želite izklopiti, izberite _Remove > Services > SSH Agent_ in se odjavite ter znova prijavite.

Če za svoje ključe SSH uporabljate 1Password, tega ne potrebujete. 1Password ima svojega agenta.

## Požarni zid

Požarni zid je privzeto vklopljen in blokira ves vhodni promet, z nekaj izjemami:

| Dovoljeni vhod | Zakaj |
| --- | --- |
| Vrata 53317 | Deljenje datotek z [LocalSend](https://localsend.org/) |
| Multicast DNS (vrata 5353) | Omogoča tiskalnikom in drugim napravam v vašem omrežju, da se medsebojno najdejo. Tam tudi oglašuje ime vašega računalnika. |
| Ping, DHCP in odkrivanje UPnP | Standardne dovoljene storitve v UFW, vključno s pridobivanjem naslova od vašega usmerjevalnika |
| Poizvedbe DNS iz vsebnikov Docker | Sprejete samo na naslovu mostu Docker (172.17.0.1), lastnem razreševalniku računalnika, iz zasebnih obsegov naslovov, ki jih Docker dodeli svojim vsebnikom |

Še dve stvari sta zaklenjeni, za kateri morda pričakujete, da sta odprti:

- **SSH je izklopljen**, dokler ga ne vklopite prek _Setup > Security > SSHD_, kar odobri vaš ključ SSH, izklopi prijave z geslom in šele nato odpre vrata 22 (s hitrostno omejitvijo proti napadom s surovo silo).
- **Docker ne more po pomoti odpreti vrat svetu.** Omarchy uporablja namestitev [ufw-docker](https://github.com/chaifeng/ufw-docker), da vaši vsebniki ostanejo neizpostavljeni.

## Od kod prihaja vaša programska oprema

Privzeto se Omarchy zanaša samo na pakete iz Archovih lastnih repozitorijev core/extra/multilib (na napravah ARM iz repozitorijev Arch Linux ARM) in iz svojega lastnega repozitorija paketov Omarchy Package Repository. Programsko opremo lahko namestite iz AUR, vendar je osnovna namestitev ne vključuje. Samo nekaj izbirnih namestitev, kot so brskalniki tretjih oseb, črpa iz AUR.

Distribucijska infrastruktura sistema Omarchy (ISO-ji, paketi Omarchy, zrcalo Arch) gostuje na omrežju CDN podjetja Cloudflare, za njegovo zaščito DDoS, kar jo ohranja na voljo. Vse je podpisano, glejte [podpisne ključe](#signing-keys).

## Predaja naprave, ki ste jo že uporabljali

Če svojo napravo predate nekomu drugemu, vam je ni treba znova namestiti. Zaženite _Remove > Factory Reset_ v meniju Omarchy, za potrditev vtipkajte `reset`, vnesite geslo za šifriranje pogona, če boste zanj vprašani, in znova zaženite računalnik.

To izbriše vsak uporabniški račun in vse v `/home`, zavrže vse pakete in sistemske spremembe, ki ste jih naredili od namestitve, ter počisti identiteto naprave: omrežne povezave, gostiteljske ključe in vse ostalo. Po ponovnem zagonu se prikaže čarovnik za nastavitev iz prvega zagona, pripravljen, da novi lastnik vnese svoje ime in geslo, ki tudi odklene pogon, če je šifriran.

Pred tem morate vedeti tri stvari:

- Deluje tako, da obnovi osnovni [posnetek](48-system-snapshots.md), ki ga ustvari namestitveni program, zato je na voljo samo na napravah, nameščenih z Omarchy ISO.
- Ponastavitev na tovarniške nastavitve ni varno brisanje. Na nešifriranem pogonu izbriše vaše datoteke, na šifriranem pa spremeni geslo, ne da bi znova šifrirala, kar je bilo tam. Če so bili podatki občutljivi, pred ponovno namestitvijo in predajo naprave uporabite postopek varnega brisanja proizvajalca pogona.
- Če ste vklopili Secure Boot, ga pred ponastavitvijo [izklopite](#turn-off-secure-boot). Naprava, ki je bila zaradi Secure Boot prestavljena na systemd-boot, se vrne na svoj izvirni zagonski nalagalnik, zato njen naslednji lastnik Secure Boot nastavi od začetka.

## Podpisni ključi

Vsak Omarchy ISO in paket je podpisan, zato lahko preverite, da je to, kar ste prenesli, to, kar je Omarchy objavil. Javni ključ za vse podpise ISO in pakete repozitorija Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([preverite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` ga prav tako vsebuje in je pot, po kateri vsaka prihodnja sprememba ključa pride do vaše naprave.

Podpis za katero koli izdajo ISO najdete tako, da njenemu URL-ju dodate `.sig`, kot na primer `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ali `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-ji kitajske izdaje se namesto tega začnejo z `omarchy-cn`, kot na primer `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot poskrbi, da vaš računalnik pred zagonom preveri, ali sta zagonski nalagalnik (majhen program, ki zažene Omarchy) in jedro podpisana, zato se ob zagonu ne more naložiti nič, kar je bilo spremenjeno. Za vsakodnevno uporabo ga ne potrebujete, nekatere igre pa ga, kot je [Fortnite](23-gaming.md#fortnite).

Deluje na večini računalnikov PC z Intel in AMD ter na napravah UEFI ARM64 s TPM 2.0, ARM SMMU in podpisanim jedrom ARM64 (`linux-omarchy-efi-signed`, kot so podprti prenosniki Snapdragon). Ni na voljo na računalnikih Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ali napravah ARM brez TPM 2.0 ali upravljanja ključev UEFI Secure Boot. ZBook potrebuje obvoz za spanje, ki je v nasprotju s Secure Boot.

Najlažji način, da ga nastavite, je _Setup > Security > Secure Boot_ v meniju Omarchy (`Super + Space`), ki vas vodi skozi vse spodaj navedeno in se po vsakem ponovnem zagonu znova odpre. Če tega menijskega elementa ni, Secure Boot na tej namestitvi ni na voljo. Spodnji koraki so ista stvar, opravljena ročno.

Več korakov se zgodi v vaših nastavitvah UEFI, zaslonu za nastavitev vdelane programske opreme, ki se je včasih imenoval BIOS. `systemctl reboot --firmware-setup` znova zažene naravnost vanj.

### Preden začnete

Vedite, čemu se odpoveste:

- Mirovanje (hibernacija) ne deluje, dokler je Secure Boot vklopljen.
- Nekaterih starejših posnetkov ni mogoče obnoviti.

Nato preverite vsako od teh stvari:

- **Windows z BitLocker?** [Začasno ustavite BitLocker](#windows-and-bitlocker), preden karkoli spremenite v nastavitvah UEFI.
- **Posodobljeno?** Zaženite `omarchy update` in znova zaženite, če vas k temu pozove.
- **TPM 2.0 in IOMMU vklopljena?** V nastavitvah UEFI vklopite **TPM 2.0**, varnostni čip v vašem računalniku (pogosto imenovan Intel PTT ali AMD fTPM), in **IOMMU**, ki omejuje, kaj lahko naprave dosežejo v pomnilniku (Intel VT-d ali AMD-Vi).
- **Ali lahko počistite ključe Secure Boot?** Vaše nastavitve UEFI vam morajo to omogočati. Nekateri prenosniki, kot so številni Razer Blades, tega ne omogočajo in še ne morejo uporabljati Secure Boot.
- **Kateri zagonski nalagalnik?** Zaženite `omarchy boot backend`. Če piše `limine`, morate uporabiti meni namesto spodnjih korakov, ker najprej prestavi vaš računalnik na systemd-boot, zagonski nalagalnik, ki ga potrebuje Secure Boot. To zahteva dva ponovna zagona in tega ni mogoče razveljaviti. Premik izbriše vaše starejše posnetke, Windows pa lahko izpade iz zagonskega menija, zato se prepričajte, da lahko lastni zagonski meni vašega računalnika pred začetkom zažene Windows.

### Vklop Secure Boot

1. Preverite, ali je vaš računalnik pripravljen.

   ```bash
   sudo omarchy boot secure --check
   ```

   Če ne izpiše ničesar, ste pripravljeni. Če sporoči težavo, jo odpravite (glejte [Odpravljanje težav](#troubleshooting)) in znova zaženite preverjanje.

2. Če ste Omarchy Secure Boot že nastavili in obdržali njegove ključe ali svoje ključe upravljate z `sbctl`, preskočite na korak 3. Če se zanašate na druge ključe Secure Boot po meri, se tukaj ustavite in preverite pri tistem, ki te ključe upravlja. Njihovo brisanje lahko prepreči zagon drugega operacijskega sistema. Sicer znova zaženite v nastavitve UEFI z `systemctl reboot --firmware-setup`, počistite vse ključe Secure Boot, kot je prikazano v spodnji tabeli, nato shranite in zapustite.

3. Nazaj v sistemu Omarchy vpišite ključe Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 znova zaženite naravnost v nastavitve UEFI z `systemctl reboot --firmware-setup` in nastavite **Secure Boot** na **Enabled**, preden zaženete Omarchy. Pri prvem zagonu takoj po **Clear All Secure Boot Keys** lahko vdelana programska oprema HP enkrat izbriše na novo vpisane ključe (tudi ob neposrednem vstopu v UEFI); če UEFI še vedno prikazuje **Platform Key: Not Enrolled**, zapustite brez shranjevanja, ključe še enkrat vpišite, nato v UEFI omogočite **Secure Boot**. Pri drugih modelih znova zaženite kot običajno.

4. Večina računalnikov po tem Secure Boot vklopi sama od sebe. Če ga vaš ne, ga vklopite v nastavitvah UEFI. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**.

5. Preverite, ali deluje. Vsaka vrstica naj pravi `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Če ste BitLocker začasno ustavili, zaženite Windows in ga [znova vklopite](#windows-and-bitlocker).

### Brisanje ključev Secure Boot

Izberite možnost, ki počisti **vse** ključe. Ne izbirajte **Restore Factory Keys**, **Reset All Keys** ali **Reset BIOS Defaults**. Imena menijev se med modeli razlikujejo, zato preverite priročnik vašega računalnika, če ga ne najdete.

| Znamka | Kje ga najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogočite **Custom Mode**, nato **Delete All Keys**. Pustite Custom Mode vklopljen. Če zaslon po tem na namiznem računalniku z grafično kartico ob zagonu ostane črn, monitor namesto tega priključite na matično ploščo. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Pri nekaterih modelih **Reset to Setup Mode** ne počisti vseh. |
| **ASUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, izklopite **Provision Factory Default Keys**, nato _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Reset to Setup Mode_. Če vam ponudi **Reset without saving**, odgovorite z ne. |
| **ASRock** | _Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ali _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, nato potrdite ob ponovnem zagonu. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Pustite **Enforce Secure Boot** vklopljen. |

### Windows in BitLocker

BitLocker je šifriranje diska sistema Windows in lahko ob spremembi zagonske nastavitve zahteva svojo obnovitveno kodo. Če torej uporabljate tudi Windows z BitLocker, ga med nastavljanjem Secure Boot začasno ustavite. (Začasna ustavitev je tukaj dovolj. Namestitev sistema Omarchy ob sistem Windows je drugačna: za to mora biti BitLocker [popolnoma izklopljen](04-dual-boot-install.md#bitlocker).)

Najprej svojo 48-mestno obnovitveno kodo shranite nekam drugam in ne na ta računalnik. Nato, preden spremenite kakršne koli nastavitve UEFI, v sistemu Windows kot skrbnik odprite terminal in zaženite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ko ste pripravljeni BitLocker znova vklopiti, zaženite Windows iz lastnega zagonskega menija računalnika in to zaženite v skrbniškem terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Izklop Secure Boot

1. Če uporabljate Windows z BitLocker, ga najprej [začasno ustavite](#windows-and-bitlocker).
2. Znova zaženite v nastavitve UEFI z `systemctl reboot --firmware-setup` in nastavite **Secure Boot** na **Disabled**.
3. Nazaj v sistemu Omarchy zaženite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Če ste BitLocker začasno ustavili, zaženite Windows in ga [znova vklopite](#windows-and-bitlocker).

### Odpravljanje težav

| Težava | Rešitev |
|---|---|
| Preverjanje omenja module DKMS | Moduli DKMS so gonilniki, ki jih je vaš računalnik zgradil sam, Secure Boot pa jih ne more naložiti. Odstranite paket `-dkms`, ki ga navede, in njegovo preostalo mapo v `/var/lib/dkms`, ali ga zamenjajte s podpisano različico sistema Omarchy, kot je `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za kontrolerje Xbox zaženite `omarchy install gaming xbox-controllers`. Podpisani gonilniki potrebujejo, da je `linux-omarchy` vaše edino jedro in da ni zadržano pred posodobitvami. |
| Manjka TPM 2.0 | V nastavitvah UEFI vklopite **TPM 2.0** (Intel PTT ali AMD fTPM). Če obstaja nastavitev banke PCR, izberite **SHA-256**. |
| IOMMU ni na voljo | V nastavitvah UEFI vklopite **Intel VT-d** ali **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Zaženite `sudo omarchy boot rebuild` in znova zaženite. |
| Napaka ključa `immutable` med vpisom | Vaša vdelana programska oprema je morda počistila samo en ključ. Če nastavljate z novimi ključi, uporabite možnost, ki počisti **vse** ključe Secure Boot. |
| `SecureBoot=0` po ponovnem zagonu | V nastavitvah UEFI vklopite **Secure Boot**. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**. |
| Napaka `extra signature` | Drugo orodje, kot je `sbctl sign`, je znova podpisalo zagonske datoteke sistema Omarchy. Zaženite `sudo omarchy boot secure status` in uporabite `sudo sbctl remove-file <path>` za vsako pot, navedeno v vrstici `sbctl tracking`. Če napaka imenuje jedro, ga znova namestite z `sudo pacman -S linux-omarchy`. Če imenuje nalagalnik, zaženite `sudo pacman -S systemd-boot-omarchy-signed`. Nato zaženite `sudo omarchy boot rebuild`. Ne uporabljajte `sbctl sign` na datotekah sistema Omarchy. |
| Ponastavitev na tovarniške nastavitve ali obnova posnetka se noče zagnati | Najprej [izklopite Secure Boot](#turn-off-secure-boot). |
