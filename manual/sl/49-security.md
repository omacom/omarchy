# Varnost

Omarchy varnost jemlje izjemno resno. To naj bo operacijski sistem, ki ga lahko uporabljate za _resnično delo_ v _resničnem svetu_, kjer izguba prenosnika ne sme povzročiti varnostne panike. Takoj po namestitvi, brez kakršnega koli nastavljanja z vaše strani:

- **Trenutni Omarchy ISO šifrira vaš sistem in datoteke.** Uporablja LUKS, standardno šifriranje diskov za Linux. Geslo diska varuje vaše datoteke, če računalnik izgubite ali vam ga ukradejo. Starejše namestitve so bile morda nastavljene brez šifriranja.
- **Požarni zid je vklopljen.** Ves vhodni promet je blokiran, razen tistega malo, ki ga domače omrežje potrebuje. Glejte [požarni zid](#the-firewall).
- **Varnostni popravki prispejo hitro.** Arch, distribucija, na kateri temelji Omarchy, je distribucija s sprotnimi posodobitvami, zato je popravek za vsako ranljivost na voljo takoj, ko je zapakiran. Zaženite `omarchy update` in ga imate.
- **Vaša programska oprema prihaja s kratkega seznama virov.** Glejte [od kod prihaja vaša programska oprema](#where-your-software-comes-from).

Preostanek tega poglavja opisuje, kaj lahko spremenite: svoja gesla, kdaj vas naprava vpraša po njih, kako napravo predate naprej in Secure Boot. Za prijavo s prstnim odtisom in FIDO2 glejte [strojno preverjanje pristnosti](38-hardware-authentication.md).

## Spreminjanje gesel

Šifrirana namestitev ima dve gesli: eno ob zagonu odklene pogon, drugo je za prijavo in `sudo`. Nastavitev ju določi kot enaki, možnost _Posodobitev > Geslo_ v meniju Omarchy (`Super + Space`) pa ju spremeni skupaj, tako da ostaneta enaki. Najprej vpraša po trenutnem geslu pogona, nato po novem, spremeni geslo pogona in nato vaše prijavno geslo nastavi enako.

- Na napravi brez šifriranja pogona spremeni samo vaše prijavno geslo.
- Če je sprememba prekinjena, znova zaženite _Posodobitev > Geslo_. Vpraša po geslu, ki trenutno odklene pogon, dokonča spremembo in vaše prijavno geslo nastavi nanj.
- Za spremembo gesla drugega šifriranega pogona v terminalu zaženite `omarchy drive password`.

## Sudo brez gesla

Včasih želite, da vas `sudo` neha spraševati, najpogosteje takrat, ko agent UI za vas opravlja daljše obdobje sistemskega dela. Možnost _Nastavitev > Varnost > Sudo brez gesla_ vpraša, kako dolgo naj bo dostop dovoljen: **15 minut**, **1 ura**, **1 dan** ali **Trajno**. Medtem ko je dostop aktiven, se poleg drugih kazalnikov v zgornji vrstici prikaže rdeča opozorilna ikona. Kliknite jo ali znova zaženite ukaz, da dostop izklopite. Z ukazom `omarchy security passwordless sudo 30` lahko podate tudi svoje število minut (od 1 do 1440) ali uporabite `omarchy security passwordless sudo permanent`.

Časovno omejen dostop poteče samodejno, tudi takoj po prebujanju iz zaustavitve, ki je prekoračila rok. Ponovni zagon računalnika ga konča predčasno. Trajni dostop preživi ponovne zagone in ostane omogočen, dokler ga ne onemogočite.

Posodobitev sistema Omarchy lahko časovno omejen dostop konča predčasno. In če ukaz sporoči napako pri pooblastilu ali čiščenju, jo odpravite, preden poskusite znova: napaka ne pomeni, da je dostop brez gesla izklopljen.

Pri tem imejte odprte oči: medtem ko je vklopljen, lahko vse, kar teče kot vaš uporabnik, brez vprašanja naredi karkoli kot root. To je ves smisel in to je tudi vse tveganje.

## Prijava brez gesla

Nekatere naprave se morajo zagnati, ne da bi bil kdo tam in vtipkal geslo diska: oddaljena naprava, domači strežnik ali naprava, ki ste jo predali agentu. Možnost _Nastavitev > Varnost > Prijava brez gesla_ v zagonsko sliko vstavi ključ, ki odklene disk, tako da se naprava zažene naravnost na vaše namizje, za **Naslednji zagon**, **Naslednje 3 zagone** ali **Vedno**. Tudi prebujanje iz spanja vas ne sprašuje več po geslu. Možnost znova zaženite, da jo izklopite, kar odstrani ključ z diska.

Medtem ko je vklopljena, šifriranje naprave ne varuje več pred nekom, ki jo vzame: ključ potuje z njo. Vklopite jo le za toliko časa, kolikor jo potrebujete. (Za namestitve takih naprav brez posredovanja glejte [nenadzorovane namestitve](06-unattended-installs.md).)

## Ključi SSH

Vsak računalnik s čipom TPM, varnostnim čipom, vgrajenim v večino prenosnikov od leta 2016, ima lahko lasten ključ SSH, vezan na ta čip. Med vašimi računalniki se nikoli ne kopira nič tajnega, izguba prenosnika pa pomeni odstranitev enega ključa. Za prikaz javnega ključa tega računalnika zaženite `omarchy security ssh key`. Prvič ga ustvari.

Ključ deluje brez geselnega izraza ali poziva, njegova datoteka pa na kateri koli drugi napravi ne koristi nič, zato je ni mogoče skopirati in uporabiti drugje. Program, ki teče kot vi na tem računalniku, ga lahko med delovanjem še vedno uporablja. Ključi TPM so ECDSA in ne Ed25519, kar GitHub in OpenSSH sprejemata.

Računalnik brez čipa TPM, kot je Mac z Apple Silicon, od sistema Omarchy ne dobi ključa. Prinesite svojega, z geselnim izrazom.

Če želite ključ uporabljati med svojimi računalniki, se prijavite z `gh auth login`, da se v meniju SSH prikažeta možnosti Objavi in Prekliči.

1. Na vsakem računalniku izberite _Nastavitev > Varnost > SSH > Objavi ključ SSH na GitHubu_ ali zaženite `omarchy security ssh publish`. Ustvari ključ, če ga še ni, ga kopira in odpre GitHubovo stran za njegovo dodajanje. Poimenujte ga z imenom računalnika, da jih boste lahko ločili. To vam omogoča tudi `git push` prek SSH.
2. Na računalniku, v katerega se želite prijaviti, izberite _Nastavitev > Varnost > SSH > Dovoli prijave SSH_ in izberite prevzem svojih ključev z GitHuba.
3. Ko dodate ali umaknete računalnik, na tistih, v katere se prijavljate, izberite _Nastavitev > Varnost > SSH > Sinhroniziraj ključe SSH z GitHuba_ (ali zaženite `omarchy security ssh sync`). Doda ključe, objavljene od takrat, in odstrani tiste, ki ste jih izbrisali z GitHuba. Ključe, ki ste jih dodali ročno, pusti pri miru. Vsak račun je pripet na svoj ID računa GitHub, zato sinhronizacija zavrne, namesto da bi spustila ključe nekoga drugega, če bi ta kdaj prevzel vaše uporabniško ime. Po preimenovanju lastnega računa sinhronizirajte novo ime.

Če želite umakniti računalnik ali odrezati izgubljenega, izberite _Nastavitev > Varnost > SSH > Prekliči ključ SSH na GitHubu_ (ali zaženite `omarchy security ssh revoke`). Odpre GitHubovo stran vaših ključev in prikaže prstni odtis tega računalnika, da lahko izbrišete pravega, nato pa sinhronizirajte kot v 3. koraku. Če izbrišete zadnji ključ na svojem računu GitHub, sinhronizacija zavrne, namesto da bi vas zaklenila ven, zato z roko odstranite njegovo vrstico `github:` iz `~/.ssh/authorized_keys`.

Če imajo vsi ključi na sinhroniziranem računu že lokalne omejitve SSH, sinhronizacija zabeleži njegov ID računa GitHub v komentar `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstranite ta komentar, da prenehate sinhronizirati in hkrati obdržite omejene ključe.

GitHub odstrani ključe, ki z njim niso bili uporabljeni eno leto. Računalnik, ki se prijavlja samo v vaše druge računalnike, bo na ta način izpadel in naslednja sinhronizacija mu bo odstranila dostop.

## Agent SSH

Na računalniku s čipom TPM Omarchy takoj po namestitvi poganja agenta SSH: agenta TPM, ki hrani ključ tega računalnika. Drugi ključi, ki jih dodate z `ssh-add`, gredo naprej do lastnega agenta OpenSSH za njim, tako da en agent služi obema, vi pa geselni izraz ključa vtipkate enkrat na prijavo.

Če ste prej nastavili starejšega agenta gcr, ga je Omarchy pustil pri miru. Za prehod izberite _Nastavitev > Varnost > SSH > Preklopi SSH na TPM_, nato se odjavite in znova prijavite. Ustvari ključ tega računalnika in če `~/.ssh/config` pošilja ssh na gcr, to vrstico usmeri na agenta TPM in staro datoteko obdrži kot `~/.ssh/config.bak`. Po vsaki prijavi zaženite `ssh-add path/to/private-key`, da odklenete ključ, ki ga je gcr odklepaval iz vaše shrambe ključev.

Če za SSH uporabljate 1Password, njegova vrstica `IdentityAgent` v `~/.ssh/config` pošilja ssh mimo ključa tega računalnika in `omarchy security ssh key` to pove. Odstranite to vrstico, da uporabite ključ TPM, ali obdržite oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokaže, kako agentu TPM omogočiti, da doseže tudi ključe 1Password.

## Požarni zid

Požarni zid je privzeto vklopljen in blokira ves vhodni promet, z nekaj izjemami:

| Dovoljeni vhodni promet | Zakaj |
| --- | --- |
| Vrata 53317 | Deljenje datotek z [LocalSend](https://localsend.org/) |
| Multicast DNS (vrata 5353) | Omogoča tiskalnikom in drugim napravam v vašem omrežju, da se najdejo. Tam tudi objavlja ime vašega računalnika. |
| Ping, DHCP in odkrivanje UPnP | Standardne dovoljene povezave UFW, vključno s pridobivanjem naslova od vašega usmerjevalnika |
| Poizvedbe DNS iz vsebnikov Docker | Sprejete samo na naslovu mosta Docker (172.17.0.1), lastnem razreševalniku računalnika, iz obsegov zasebnih naslovov, ki jih Docker dodeli svojim vsebnikom |

Še dve stvari sta zaklenjeni, za kateri bi morda pričakovali, da sta odprti:

- **SSH je izklopljen**, dokler ga ne vklopite prek _Nastavitev > Varnost > SSH > Dovoli prijave SSH_, kar pooblasti vaš ključ SSH, izklopi prijave z geslom in šele nato odpre vrata 22 (omejena hitrost proti napadom z grobo silo). Možnost _Ustavi prijave SSH_ v istem meniju ga znova izklopi.
- **Docker ne more po nesreči odpreti vrat svetu.** Omarchy uporablja nastavitev [ufw-docker](https://github.com/chaifeng/ufw-docker), da vaši vsebniki ostanejo neizpostavljeni.

## Od kod prihaja vaša programska oprema

Omarchy privzeto uporablja samo pakete iz Archovih lastnih repozitorijev core/extra/multilib (na napravah ARM iz repozitorijev Arch Linux ARM) in svojega lastnega repozitorija paketov Omarchy. Programsko opremo lahko namestite iz AUR, vendar osnovna namestitev tega ne počne. Le nekaj neobveznih namestitev, kot so brskalniki tretjih ponudnikov, vleče iz AUR.

Distribucijska infrastruktura sistema Omarchy (datoteke ISO, paketi Omarchy, zrcalo Arch) gostuje na omrežju CDN podjetja Cloudflare, za njegovo zaščito pred DDoS, kar jo ohranja na voljo. Vse je podpisano, glejte [podpisne ključe](#signing-keys).

## Predaja naprave, ki ste jo že uporabljali

Če svojo napravo predajate nekomu drugemu, vam je ni treba znova namestiti. V meniju Omarchy zaženite _Odstrani > Ponastavitev na tovarniške nastavitve_, za potrditev vtipkajte `reset`, na poziv vnesite geslo za šifriranje pogona in znova zaženite.

To pobriše vsak uporabniški račun in vse v `/home`, zavrže vse pakete in sistemske spremembe, ki ste jih naredili od namestitve, in počisti identiteto naprave: omrežne povezave, gostiteljske ključe in vse. Kar se znova zažene, je čarovnik za nastavitev s prvega zagona, pripravljen, da njegov novi lastnik vnese svoje ime in geslo, ki odklene tudi pogon, če je šifriran.

Najprej morate vedeti tri stvari:

- Deluje tako, da obnovi osnovni [posnetek](48-system-snapshots.md), ki ga naredi namestitveni program, zato je na voljo samo na napravah, nameščenih iz Omarchy ISO.
- Ponastavitev na tovarniške nastavitve ni varno brisanje. Na nešifriranem pogonu izbriše vaše datoteke, na šifriranem pa spremeni geslo, ne da bi znova šifriral, kar je bilo tam. Če so bili podatki občutljivi, pred ponovno namestitvijo in predajo naprave uporabite postopek varnega brisanja proizvajalca pogona.
- Če ste vklopili Secure Boot, ga pred ponastavitvijo [izklopite](#turn-off-secure-boot). Naprava, ki je bila za Secure Boot premaknjena na systemd-boot, se vrne na svoj izvirni zagonski nalagalnik, zato njen naslednji lastnik Secure Boot nastavi od začetka.

## Podpisni ključi

Vsak Omarchy ISO in paket je podpisan, tako da lahko preverite, da je to, kar ste prenesli, to, kar je Omarchy objavil. Javni ključ za vse podpise ISO in pakete repozitorija Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([preverite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` ga prav tako vsebuje in tako vsaka prihodnja sprememba ključa doseže vašo napravo.

Podpis za katero koli izdajo ISO najdete tako, da njenemu URL dodate `.sig`, na primer `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ali `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Datoteke ISO kitajske izdaje se namesto tega začnejo z `omarchy-cn`, na primer `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot poskrbi, da vaš računalnik pred zagonom preveri, ali sta zagonski nalagalnik (majhen program, ki zažene Omarchy) in jedro podpisana, tako da se ob zagonu ne more naložiti nič prirejenega. Za vsakdanjo uporabo ga ne potrebujete, nekatere igre pa ga, na primer [Fortnite](23-gaming.md#fortnite).

Deluje na večini računalnikov Intel in AMD ter na napravah UEFI ARM64 s TPM 2.0, ARM SMMU in podpisanim jedrom ARM64 (`linux-omarchy-efi-signed`, kot so podprti prenosniki Snapdragon). Ni na voljo na računalnikih Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ali napravah ARM brez TPM 2.0 ali upravljanja ključev UEFI Secure Boot. ZBook potrebuje obhod za spanje, ki je v nasprotju s Secure Boot.

Najlažji način nastavitve je _Nastavitev > Varnost > Secure Boot_ v meniju Omarchy (`Super + Space`), ki vas vodi skozi vse spodaj in se po vsakem ponovnem zagonu znova odpre. Če tega menijskega elementa ni, Secure Boot na tej namestitvi ni na voljo. Spodnji koraki so ista stvar, opravljena ročno.

Več korakov poteka v vaših nastavitvah UEFI, zaslonu za nastavitev vdelane programske opreme, ki se je včasih imenoval BIOS. Ukaz `systemctl reboot --firmware-setup` znova zažene naravnost vanj.

### Preden začnete

Vedite, čemu se odpoveste:

- Mirovanje ne deluje, medtem ko je Secure Boot vklopljen.
- Nekaterih starejših posnetkov ni mogoče obnoviti.

Nato preverite vsako od teh:

- **Windows z BitLocker?** Pred spreminjanjem česar koli v nastavitvah UEFI [začasno zaustavite BitLocker](#windows-and-bitlocker).
- **Posodobljeno?** Zaženite `omarchy update` in znova zaženite, če vas k temu pozove.
- **TPM 2.0 in IOMMU vklopljena?** V nastavitvah UEFI vklopite **TPM 2.0**, varnostni čip v vašem računalniku (pogosto imenovan Intel PTT ali AMD fTPM), in **IOMMU**, ki omejuje, kaj lahko naprave dosežejo v pomnilniku (Intel VT-d ali AMD-Vi).
- **Ali lahko počistite ključe Secure Boot?** Vaše nastavitve UEFI vam morajo to omogočati. Nekateri prenosniki, kot so številni Razer Blades, tega ne omogočajo in Secure Boot še ne morejo uporabljati.
- **Še vedno na Limine z diskom MBR?** Preden lahko Omarchy za Secure Boot preklopi na systemd-boot, mora disk, na katerem je vaša sistemska particija EFI, uporabljati GPT. Preklop se ustavi, preden naredi spremembe, če najde MBR (`dos`).
- **Kateri zagonski nalagalnik?** Zaženite `omarchy boot backend`. Če pove `limine`, morate uporabiti meni namesto spodnjih korakov, ker najprej premakne vaš računalnik na systemd-boot, zagonski nalagalnik, ki ga Secure Boot potrebuje. To zahteva dva ponovna zagona in tega ni mogoče razveljaviti. Premik izbriše vaše starejše posnetke, Windows pa lahko izpade iz zagonskega menija, zato se pred začetkom prepričajte, da lahko lastni zagonski meni vašega računalnika zažene Windows.

### Vklop funkcije Secure Boot

1. Preverite, ali je vaš računalnik pripravljen.

   ```bash
   sudo omarchy boot secure --check
   ```

   Če ne izpiše ničesar, ste pripravljeni. Če sporoči težavo, jo odpravite (glejte [Odpravljanje težav](#troubleshooting)) in preverjanje zaženite znova.

2. Če ste Omarchy Secure Boot že nastavili in obdržali njegove ključe ali svoje ključe upravljate z `sbctl`, preskočite na 3. korak. Če se zanašate na druge ključe Secure Boot po meri, se tukaj ustavite in preverite pri tistem, ki te ključe upravlja. Njihovo brisanje lahko prepreči zagon drugega operacijskega sistema. Sicer se z ukazom `systemctl reboot --firmware-setup` znova zaženite v nastavitve UEFI, počistite vse ključe Secure Boot, kot je prikazano v spodnji tabeli, nato shranite in zaprite.

3. Nazaj v sistemu Omarchy vpišite ključe Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 se z ukazom `systemctl reboot --firmware-setup` znova zaženite naravnost v nastavitve UEFI in **Secure Boot** nastavite na **Enabled**, preden zaženete Omarchy. Ob prvem zagonu takoj po **Clear All Secure Boot Keys** lahko vdelana programska oprema HP enkrat pobriše novo vpisane ključe (tudi ob neposrednem vstopu v UEFI); če UEFI še vedno kaže **Platform Key: Not Enrolled**, zaprite brez shranjevanja, znova vpišite še enkrat in nato v UEFI omogočite **Secure Boot**. Na drugih modelih znova zaženite normalno.

4. Večina računalnikov po tem Secure Boot vklopi sama. Če vaš tega ne stori, ga vklopite v nastavitvah UEFI. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**.

5. Preverite, ali deluje. Vsaka vrstica mora povedati `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Če ste začasno zaustavili BitLocker, se zaženite v Windows in ga [znova vklopite](#windows-and-bitlocker).

### Brisanje ključev Secure Boot

Izberite možnost, ki počisti **vse** ključe. Ne izberite **Restore Factory Keys**, **Reset All Keys** ali **Reset BIOS Defaults**. Imena menijev se med modeli razlikujejo, zato preverite priročnik svojega računalnika, če ga ne najdete.

| Znamka | Kje to najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogočite **Custom Mode**, nato **Delete All Keys**. Pustite Custom Mode vklopljen. Če zaslon ob zagonu zatem na namiznem računalniku z grafično kartico ostane črn, monitor namesto tega priključite na matično ploščo. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na nekaterih modelih **Reset to Setup Mode** ne počisti vseh. |
| **ASUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, izklopite **Provision Factory Default Keys**, nato _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Reset to Setup Mode_. Odgovorite ne, če ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ali _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, nato ob ponovnem zagonu potrdite. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Pustite **Enforce Secure Boot** vklopljen. |

### Windows in BitLocker

BitLocker je šifriranje diskov sistema Windows in lahko ob spremembi zagonske nastavitve zahteva svoj obnovitveni ključ. Če torej uporabljate tudi Windows z BitLocker, ga med nastavljanjem Secure Boot začasno zaustavite. (Začasna zaustavitev tukaj zadostuje. Namestitev sistema Omarchy poleg Windows je drugačna: za to mora biti BitLocker [popolnoma izklopljen](04-dual-boot-install.md#bitlocker).)

Najprej shranite svoj 48-mestni obnovitveni ključ nekam drugam, ne na ta računalnik. Nato pred spreminjanjem kakršnih koli nastavitev UEFI v Windows odprite terminal kot skrbnik in zaženite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ko ste pripravljeni BitLocker znova vklopiti, zaženite Windows iz lastnega zagonskega menija računalnika in to zaženite v skrbniškem terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Izklop funkcije Secure Boot

1. Če uporabljate Windows z BitLocker, ga najprej [začasno zaustavite](#windows-and-bitlocker).
2. Z ukazom `systemctl reboot --firmware-setup` se znova zaženite v nastavitve UEFI in **Secure Boot** nastavite na **Disabled**.
3. Nazaj v sistemu Omarchy zaženite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Če ste začasno zaustavili BitLocker, se zaženite v Windows in ga [znova vklopite](#windows-and-bitlocker).

### Odpravljanje težav

| Težava | Rešitev |
|---|---|
| Preverjanje omenja module DKMS | Moduli DKMS so gonilniki, ki jih je vaš računalnik zgradil sam, in Secure Boot jih ne more naložiti. Odstranite paket `-dkms`, ki ga navede, in njegovo preostalo mapo v `/var/lib/dkms` ali ga zamenjajte s podpisano različico sistema Omarchy, kot je `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za krmilnike Xbox zaženite `omarchy install gaming xbox-controllers`. Podpisani gonilniki zahtevajo, da je `linux-omarchy` vaše edino jedro in da ni zadržano pred posodobitvami. |
| Manjka TPM 2.0 | V nastavitvah UEFI vklopite **TPM 2.0** (Intel PTT ali AMD fTPM). Če obstaja nastavitev za banko PCR, izberite **SHA-256**. |
| IOMMU ni na voljo | V nastavitvah UEFI vklopite **Intel VT-d** ali **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Zaženite `sudo omarchy boot rebuild` in znova zaženite. |
| Napaka `immutable` pri ključu med vpisom | Vaša vdelana programska oprema je morda počistila samo en ključ. Če nastavljate z novimi ključi, uporabite možnost, ki počisti **vse** ključe Secure Boot. |
| `SecureBoot=0` po ponovnem zagonu | V nastavitvah UEFI vklopite **Secure Boot**. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**. |
| Napaka `extra signature` | Drugo orodje, kot je `sbctl sign`, je znova podpisalo zagonske datoteke sistema Omarchy. Zaženite `sudo omarchy boot secure status` in za vsako pot, navedeno v vrstici `sbctl tracking`, uporabite `sudo sbctl remove-file <path>`. Če napaka imenuje jedro, ga znova namestite z `sudo pacman -S linux-omarchy`. Če imenuje nalagalnik, zaženite `sudo pacman -S systemd-boot-omarchy-signed`. Nato zaženite `sudo omarchy boot rebuild`. Na datotekah sistema Omarchy ne uporabljajte `sbctl sign`. |
| Ponastavitev na tovarniške nastavitve ali obnova posnetka zavrne izvedbo | Najprej [izklopite Secure Boot](#turn-off-secure-boot). |
