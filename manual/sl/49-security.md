# Varnost

Omarchy varnost jemlje izjemno resno. To naj bo operacijski sistem, ki ga lahko uporabljate za _pravo delo_ v _pravem svetu_, kjer izguba prenosnika ne more povzročiti varnostne krize. Že takoj po namestitvi, brez da bi morali kar koli nastaviti:

- **Trenutna slika ISO sistema Omarchy šifrira vaš sistem in datoteke.** Uporablja LUKS, standardno šifriranje diska v Linuxu. Geslo za disk varuje vaše datoteke, če računalnik izgubite ali vam ga ukradejo. Starejše namestitve so bile morda nastavljene brez šifriranja.
- **Požarni zid je vklopljen.** Vsa dohodna komunikacija je blokirana, razen tiste malenkosti, ki jo potrebuje domače omrežje. Glejte [požarni zid](#the-firewall).
- **Varnostni popravki prispejo hitro.** Arch, distribucija, na kateri temelji Omarchy, je sproti posodabljana distribucija, zato je popravek za vsako ranljivost na voljo takoj, ko je zapakiran. Zaženite `omarchy update` in ga imate.
- **Vaša programska oprema prihaja s kratkega seznama virov.** Glejte [od kod prihaja vaša programska oprema](#where-your-software-comes-from).

Preostanek tega poglavja je tisto, kar lahko spremenite: vaša gesla, kdaj stroj zahteva gesla, kako stroj predate naprej in Secure Boot. Za prijavo s prstnim odtisom in FIDO2 glejte [strojna avtentikacija](38-hardware-authentication.md).

## Spreminjanje gesel

Šifrirana namestitev ima dve gesli: eno odklene pogon ob zagonu, drugo je za prijavo in `sudo`. Nastavitev ju določi kot enaki, _Update > Password_ v meniju Omarchy (`Super + Space`) pa spremeni obe skupaj, tako da ostaneta enaki. Zahteva trenutno geslo pogona, nato novo geslo, spremeni geslo pogona in nato nastavi vaše prijavno geslo, da se ujema.

- Na stroju brez šifriranja pogona spremeni samo vaše prijavno geslo.
- Če je sprememba prekinjena, znova zaženite _Update > Password_. Zahteva geslo, ki zdaj odklene pogon, dokonča spremembo in vaše prijavno geslo nastavi nanj.
- Za spremembo gesla drugega šifriranega pogona v terminalu zaženite `omarchy drive password`.

## Sudo brez gesla

Včasih želite, da `sudo` preneha spraševati, najpogosteje takrat, ko agent z umetno inteligenco za vas opravlja daljše obdobje sistemskega dela. _Setup > Security > Passwordless Sudo_ vpraša, kako dolgo dovoliti dostop: **15 minut**, **1 ura**, **1 dan** ali **trajno**. Medtem ko je dostop aktiven, se poleg drugih kazalnikov v zgornji vrstici prikaže rdeča opozorilna ikona. Kliknite jo ali znova zaženite ukaz, da dostop izklopite. Svoje število minut (od 1 do 1440) lahko podate tudi z `omarchy security passwordless sudo 30` ali uporabite `omarchy security passwordless sudo permanent`.

Časovno omejen dostop samodejno poteče, tudi takoj po prebujanju iz stanja mirovanja, ki je preseglo rok. Ponovni zagon računalnika ga predčasno konča. Trajni dostop preživi ponovne zagone in ostane omogočen, dokler ga ne onemogočite.

Posodobitev sistema Omarchy lahko časovno omejen dostop predčasno konča. In če ukaz poroča o napaki pri avtorizaciji ali čiščenju, jo odpravite, preden poskusite znova: napaka ne pomeni, da je dostop brez gesla izklopljen.

Pri tem bodite trezni: medtem ko je vklopljeno, lahko vse, kar teče kot vaš uporabnik, brez vprašanja naredi vse kot root. To je celoten namen in to je tudi celotno tveganje.

## Prijava brez gesla

Nekateri stroji se morajo zagnati, ko ni nikogar, ki bi vtipkal geslo diska: oddaljeni stroj, domači strežnik ali stroj, ki ste ga predali agentu. _Setup > Security > Passwordless Login_ v zagonsko sliko vstavi ključ, ki odklene disk, tako da se stroj zažene naravnost na vaše namizje, za **naslednji zagon**, **naslednje 3 zagone** ali **vedno**. Tudi prebujanje iz spanja preneha zahtevati vaše geslo. Zaženite ga znova, da ga izklopite, kar odstrani ključ z diska.

Medtem ko je vklopljeno, šifriranje stroja ne varuje več pred nekom, ki ga vzame: ključ potuje z njim. Vklopite ga samo za toliko časa, kolikor ga potrebujete. (Za namestitve takšnih strojev brez posadke glejte [namestitve brez nadzora](06-unattended-installs.md).)

## Ključi SSH

Vsak računalnik s TPM, varnostnim čipom, vgrajenim v večino prenosnikov od leta 2016, ima lahko svoj ključ SSH, vezan na ta čip. Med vašimi računalniki se nikoli ne kopira nič skrivnega in izguba prenosnika pomeni odstranitev enega ključa. Zaženite `omarchy security ssh key`, da vidite javni ključ tega računalnika. Ob prvi uporabi ga ustvari.

Ključ deluje brez geselske fraze ali poziva in njegova datoteka je na vsakem drugem stroju neuporabna, zato je ni mogoče kopirati in uporabiti drugje. Program, ki na tem računalniku teče kot vi, ga lahko med izvajanjem še vedno uporablja. Ključi TPM so ECDSA in ne Ed25519, kar sprejemata tako GitHub kot OpenSSH.

Računalnik brez TPM, kot je Mac z Apple Silicon, od sistema Omarchy ne dobi ključa. Prinesite svojega, z geselsko frazo.

Za uporabo ključa med vašimi računalniki se prijavite z `gh auth login`, da v meniju SSH prikažete Publish in Revoke.

1. Na vsakem računalniku izberite _Setup > Security > SSH > Publish SSH Key to GitHub_ ali zaženite `omarchy security ssh publish`. Če ključa še ni, ga ustvari, ga kopira in odpre stran GitHub za njegovo dodajanje. Poimenujte ga z imenom računalnika, da jih lahko ločite. To je tudi tisto, kar vam omogoča `git push` prek SSH.
2. Na računalniku, v katerega se želite prijaviti, izberite _Setup > Security > SSH > Allow SSH Logins_ in izberite, da svoje ključe prenesete iz storitve GitHub.
3. Ko dodate ali umaknete računalnik, na tistih, v katere se prijavljate, izberite _Setup > Security > SSH > Sync SSH Keys from GitHub_ (ali zaženite `omarchy security ssh sync`). Doda ključe, objavljene od takrat, in odstrani tiste, ki ste jih izbrisali iz storitve GitHub. Ključi, ki ste jih dodali ročno, ostanejo nedotaknjeni. Vsak račun je pripet na svoj ID računa GitHub, zato če nekdo drug kdaj prevzame vaše uporabniško ime, sinhronizacija zavrne, namesto da bi spustila njihove ključe. Po preimenovanju lastnega računa sinhronizirajte novo ime.

Za umik računalnika ali odrezanje izgubljenega izberite _Setup > Security > SSH > Revoke SSH Key on GitHub_ (ali zaženite `omarchy security ssh revoke`). Odpre stran GitHub z vašimi ključi in pokaže prstni odtis tega računalnika, da lahko izbrišete pravega, nato sinhronizirajte kot v koraku 3. Če izbrišete zadnji ključ na svojem računu GitHub, sinhronizacija zavrne, namesto da bi vas zaklenila zunaj, zato njegovo vrstico `github:` iz datoteke `~/.ssh/authorized_keys` odstranite ročno.

Če ima vsak ključ na sinhroniziranem računu že lokalne omejitve SSH, sinhronizacija ID njegovega računa GitHub zabeleži v komentar `# omarchy-ssh-sync` v datoteki `~/.ssh/authorized_keys`. Odstranite ta komentar, da prenehate sinhronizirati, pri tem pa ohranite omejene ključe.

GitHub odstrani ključe, ki z njim eno leto niso bili uporabljeni. Računalnik, ki se prijavlja samo v vaše druge računalnike, bo na ta način odpadel, naslednja sinhronizacija pa mu bo odstranila dostop.

## Agent SSH

Na računalniku s TPM Omarchy že takoj po namestitvi poganja agenta SSH: agenta TPM, ki hrani ključ tega računalnika. Drugi ključi, ki jih dodate z `ssh-add`, gredo naprej do lastnega agenta OpenSSH za njim, tako da en agent služi obema, geselsko frazo ključa pa vtipkate enkrat na prijavo.

Če ste pred tem nastavili starejšega agenta gcr, ga je Omarchy pustil pri miru. Za prehod izberite _Setup > Security > SSH > Switch SSH to TPM_, nato se odjavite in znova prijavite. Ustvari ključ tega računalnika in če `~/.ssh/config` pošilja ssh na gcr, to vrstico usmeri na agenta TPM, staro datoteko pa ohrani kot `~/.ssh/config.bak`. Po vsaki prijavi zaženite `ssh-add path/to/private-key`, da odklenete ključ, ki ga je gcr odklepaval iz vaše zbirke ključev.

Če za SSH uporabljate 1Password, njegova vrstica `IdentityAgent` v datoteki `~/.ssh/config` pošilja ssh mimo ključa tega računalnika in `omarchy security ssh key` to pove. Odstranite to vrstico, da uporabite ključ TPM, ali ohranite oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokaže, kako agentu TPM omogočiti, da doseže tudi ključe storitve 1Password.

## Požarni zid

Požarni zid je privzeto vklopljen in blokira vso dohodno komunikacijo, z nekaj izjemami:

| Dovoljeno navznoter | Zakaj |
| --- | --- |
| Vrata 53317 | Deljenje datotek [LocalSend](https://localsend.org/) |
| Multicast DNS (vrata 5353) | Tiskalnikom in drugim napravam v vašem omrežju omogoča, da se med seboj najdejo. Tam tudi objavi ime vašega računalnika. |
| Ping, DHCP in odkrivanje UPnP | Standardna dovoljenja UFW, vključno s pridobivanjem naslova od vašega usmerjevalnika |
| Poizvedbe DNS iz vsebnikov Docker | Sprejete samo na naslovu mostu Docker (172.17.0.1), lastnem razreševalniku računalnika, iz zasebnih obsegov naslovov, ki jih Docker daje svojim vsebnikom |

Zaklenjeni sta še dve stvari, za kateri bi morda pričakovali, da sta odprti:

- **SSH je izklopljen**, dokler ga ne vklopite prek _Setup > Security > SSH > Allow SSH Logins_, ki avtorizira vaš ključ SSH, izklopi prijave z geslom in šele nato odpre vrata 22 (z omejeno hitrostjo proti napadom z grobo silo). _Stop SSH Logins_ v istem meniju ga znova izklopi.
- **Docker ne more po nesreči odpreti vrat v svet.** Omarchy uporablja nastavitev [ufw-docker](https://github.com/chaifeng/ufw-docker), da vaši vsebniki niso izpostavljeni.

## Od kod prihaja vaša programska oprema

Privzeto se Omarchy zanaša samo na pakete iz Archovih lastnih repozitorijev core/extra/multilib (na strojih ARM iz repozitorijev Arch Linux ARM) in svojega lastnega repozitorija paketov Omarchy. Programsko opremo lahko namestite iz AUR, vendar osnovna namestitev tega ne počne. Samo nekaj izbirnih namestitev, kot so brskalniki tretjih oseb, črpa iz AUR.

Distribucijska infrastruktura sistema Omarchy (slike ISO, paketi Omarchy, zrcalo Arch) gostuje na CDN storitve Cloudflare, za njeno zaščito pred DDoS, kar jo ohranja na voljo. Vse je podpisano, glejte [podpisni ključi](#signing-keys).

## Predaja stroja, ki ste ga že uporabljali

Če stroj predajate nekomu drugemu, vam ga ni treba znova namestiti. Zaženite _Remove > Factory Reset_ v meniju Omarchy, za potrditev vtipkajte `reset`, vnesite geslo za šifriranje pogona, če ste k temu pozvani, in znova zaženite.

To izbriše vsak uporabniški račun in vse v `/home`, zavrže vse pakete in sistemske spremembe, ki ste jih naredili od namestitve, ter počisti identiteto stroja: omrežne povezave, gostiteljske ključe in vse. Kar se znova zažene, je čarovnik za nastavitev ob prvem zagonu, pripravljen, da novi lastnik vnese svoje ime in geslo, ki odklene tudi pogon, če je šifriran.

Tri stvari, ki jih morate vedeti vnaprej:

- Deluje tako, da obnovi osnovni [posnetek](48-system-snapshots.md), ki ga naredi namestitveni program, zato je na voljo samo na strojih, nameščenih iz slike ISO sistema Omarchy.
- Ponastavitev na tovarniške nastavitve ni varno brisanje. Na nešifriranem pogonu izbriše vaše datoteke, na šifriranem pa spremeni geslo, ne da bi znova šifriral, kar je bilo na njem. Če so bili podatki občutljivi, pred ponovno namestitvijo in predajo stroja uporabite postopek varnega brisanja proizvajalca pogona.
- Če ste vklopili Secure Boot, ga pred ponastavitvijo [izklopite](#turn-off-secure-boot). Stroj, ki je bil zaradi Secure Boot premaknjen na systemd-boot, se vrne na prvotni zagonski nalagalnik, tako da njegov naslednji lastnik Secure Boot nastavi od začetka.

## Podpisni ključi

Vsaka slika ISO in vsak paket sistema Omarchy je podpisan, tako da lahko preverite, ali je to, kar ste prenesli, to, kar je Omarchy objavil. Javni ključ za vse podpise slik ISO in pakete repozitorija Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([preverite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Vsebuje ga tudi paket `omarchy/omarchy-keyring`, ki je način, kako morebitna prihodnja sprememba ključa doseže vaš stroj.

Podpis za vsako izdajo ISO najdete tako, da njenemu URL dodate `.sig`, na primer `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ali `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Slike ISO kitajske izdaje se namesto tega začnejo z `omarchy-cn`, na primer `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot poskrbi, da vaš računalnik preveri, ali sta zagonski nalagalnik (majhen program, ki zažene Omarchy) in jedro podpisana, preden ju zažene, tako da se ob zagonu ne more naložiti nič prirejenega. Za vsakodnevno uporabo ga ne potrebujete, nekatere igre pa ga potrebujejo, na primer [Fortnite](23-gaming.md#fortnite).

Deluje na večini osebnih računalnikov Intel in AMD ter na strojih UEFI ARM64 s TPM 2.0, ARM SMMU in podpisanim jedrom ARM64 (`linux-omarchy-efi-signed`, kot so podprti prenosniki Snapdragon). Ni na voljo na računalnikih Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ali strojih ARM brez TPM 2.0 ali upravljanja ključev UEFI Secure Boot. ZBook potrebuje rešitev za spanje, ki je v nasprotju s Secure Boot.

Najlažji način za nastavitev je _Setup > Security > Secure Boot_ v meniju Omarchy (`Super + Space`), ki vas vodi skozi vse spodaj in se po vsakem ponovnem zagonu znova odpre. Če tega menijskega elementa tam ni, Secure Boot na tej namestitvi ni na voljo. Spodnji koraki so ista stvar, opravljena ročno.

Več korakov se zgodi v vaših nastavitvah UEFI, zaslonu za nastavitev vdelane programske opreme, ki se je nekoč imenoval BIOS. `systemctl reboot --firmware-setup` znova zažene naravnost vanj.

### Preden začnete

Vedite, čemu se odpoveste:

- Hibernacija ne deluje, medtem ko je Secure Boot vklopljen.
- Nekaterih starejših posnetkov ni mogoče obnoviti.

Nato preverite vsako od teh točk:

- **Windows z BitLocker?** Preden v nastavitvah UEFI kar koli spremenite, [začasno ustavite BitLocker](#windows-and-bitlocker).
- **Posodobljeno?** Zaženite `omarchy update` in znova zaženite, če vas k temu pozove.
- **TPM 2.0 in IOMMU vklopljena?** V nastavitvah UEFI vklopite **TPM 2.0**, varnostni čip v vašem računalniku (pogosto imenovan Intel PTT ali AMD fTPM), in **IOMMU**, ki omejuje, kaj lahko naprave dosežejo v pomnilniku (Intel VT-d ali AMD-Vi).
- **Ali lahko počistite ključe Secure Boot?** Vaše nastavitve UEFI vam morajo to omogočati. Nekateri prenosniki, kot je veliko modelov Razer Blade, tega ne omogočajo in Secure Boot še ne morejo uporabljati.
- **Še vedno na Limine z diskom MBR?** Preden lahko Omarchy za Secure Boot preklopi na systemd-boot, mora disk, na katerem je vaša sistemska particija EFI, uporabljati GPT. Preklop se ustavi, preden naredi spremembe, če najde MBR (`dos`).
- **Kateri zagonski nalagalnik?** Zaženite `omarchy boot backend`. Če pove `limine`, morate namesto spodnjih korakov uporabiti meni, ker najprej vaš računalnik premakne na systemd-boot, zagonski nalagalnik, ki ga Secure Boot potrebuje. To zahteva dva ponovna zagona in tega ni mogoče razveljaviti. Premik izbriše vaše starejše posnetke, Windows pa lahko izpade iz zagonskega menija, zato se pred začetkom prepričajte, da lahko lastni zagonski meni vašega računalnika zažene Windows.

### Vklop Secure Boot

1. Preverite, ali je vaš računalnik pripravljen.

   ```bash
   sudo omarchy boot secure --check
   ```

   Če ne izpiše ničesar, ste pripravljeni. Če poroča o težavi, jo odpravite (glejte [Odpravljanje težav](#troubleshooting)) in znova zaženite preverjanje.

2. Če ste Omarchy Secure Boot že nastavili in ohranili njegove ključe ali svoje ključe upravljate z `sbctl`, preskočite na korak 3. Če se zanašate na druge ključe Secure Boot po meri, se tu ustavite in se posvetujte s tistim, ki te ključe upravlja. Njihovo brisanje lahko drugemu operacijskemu sistemu prepreči zagon. Sicer se z `systemctl reboot --firmware-setup` znova zaženite v nastavitve UEFI, počistite vse ključe Secure Boot, kot je prikazano v spodnji tabeli, nato shranite in zaprite.

3. Nazaj v sistemu Omarchy vpišite ključe Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na modelu Snapdragon X2 HP OmniBook Ultra 14 se z `systemctl reboot --firmware-setup` znova zaženite naravnost v nastavitve UEFI in nastavite **Secure Boot** na **Enabled**, preden zaženete Omarchy. Ob prvem zagonu takoj po **Clear All Secure Boot Keys** lahko vdelana programska oprema HP enkrat izbriše na novo vpisane ključe (tudi ob neposrednem vstopu v UEFI); če UEFI še vedno prikazuje **Platform Key: Not Enrolled**, zaprite brez shranjevanja, enkrat znova vpišite in nato v UEFI omogočite **Secure Boot**. Na drugih modelih znova zaženite običajno.

4. Večina računalnikov Secure Boot po tem vklopi sama. Če vaš tega ne stori, ga vklopite v nastavitvah UEFI. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**.

5. Preverite, ali deluje. Vsaka vrstica mora izpisati `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Če ste začasno ustavili BitLocker, zaženite Windows in ga [znova vklopite](#windows-and-bitlocker).

### Brisanje ključev Secure Boot

Izberite možnost, ki počisti **vse** ključe. Ne izberite **Restore Factory Keys**, **Reset All Keys** ali **Reset BIOS Defaults**. Imena menijev se med modeli razlikujejo, zato preverite priročnik svojega računalnika, če možnosti ne najdete.

| Znamka | Kje jo najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogočite **Custom Mode**, nato **Delete All Keys**. Custom Mode pustite vklopljen. Pri modelih z menijem _Security_ vdelane programske opreme InsydeH2O (kot je XPS 13 DX13260) nastavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, nato pod _Expert Key Management_ omogočite **Custom Mode** in nastavite **Delete all Keys** na **YES**; sprejmite vsako potrditveno kodo, prikazano ob ponovnem zagonu. Glejte [Odpravljanje težav](#troubleshooting). Če zaslon zatem ob zagonu na namiznem računalniku z grafično kartico ostane črn, monitor priključite na matično ploščo. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Pri nekaterih modelih **Reset to Setup Mode** ne počisti vseh. |
| **ASUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, izklopite **Provision Factory Default Keys**, nato _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Reset to Setup Mode_. Odgovorite ne, če ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ali _Boot Options_ pri OmniBook): **Clear All Secure Boot Keys**, nato ob ponovnem zagonu potrdite. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** pustite vklopljen. |

### Windows in BitLocker

BitLocker je šifriranje diska v sistemu Windows in lahko zahteva obnovitveni ključ, ko se zagonska nastavitev spremeni. Zato če uporabljate tudi Windows z BitLocker, ga med nastavljanjem Secure Boot začasno ustavite. (Začasna ustavitev tu zadostuje. Namestitev sistema Omarchy poleg sistema Windows je drugačna: za to mora biti BitLocker [popolnoma izklopljen](04-dual-boot-install.md#bitlocker).)

Najprej svoj 48-mestni obnovitveni ključ shranite nekam drugam kot na ta računalnik. Nato pred spreminjanjem kakršnih koli nastavitev UEFI v sistemu Windows odprite terminal kot skrbnik in zaženite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ko ste pripravljeni BitLocker znova vklopiti, zaženite Windows iz lastnega zagonskega menija računalnika in to zaženite v skrbniškem terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Izklop Secure Boot

1. Če uporabljate Windows z BitLocker, ga najprej [začasno ustavite](#windows-and-bitlocker).
2. Z `systemctl reboot --firmware-setup` se znova zaženite v nastavitve UEFI in nastavite **Secure Boot** na **Disabled**.
3. Nazaj v sistemu Omarchy zaženite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Če ste začasno ustavili BitLocker, zaženite Windows in ga [znova vklopite](#windows-and-bitlocker).

### Odpravljanje težav

| Težava | Rešitev |
|---|---|
| Preverjanje omenja module DKMS | Moduli DKMS so gonilniki, ki jih je vaš računalnik zgradil sam, in Secure Boot jih ne more naložiti. Odstranite paket `-dkms`, ki ga navede, in njegovo preostalo mapo v `/var/lib/dkms` ali ga zamenjajte s podpisano različico sistema Omarchy, kot je `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za krmilnike Xbox zaženite `omarchy install gaming xbox-controllers`. Podpisani gonilniki zahtevajo, da je `linux-omarchy` vaše edino jedro in da ni zadržano pred posodobitvami. |
| Manjka TPM 2.0 | V nastavitvah UEFI vklopite **TPM 2.0** (Intel PTT ali AMD fTPM). Če obstaja nastavitev banke PCR, izberite **SHA-256**. |
| IOMMU ni na voljo | V nastavitvah UEFI vklopite **Intel VT-d** ali **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Zaženite `sudo omarchy boot rebuild` in znova zaženite. |
| Napaka ključa `immutable` med vpisom | Vaša vdelana programska oprema je morda počistila samo en ključ. Če nastavljate z novimi ključi, uporabite možnost, ki počisti **vse** ključe Secure Boot. |
| Nastavitev vas nenehno poziva, da počistite ključe, ali UEFI ponuja samo **Audit Mode** | Pri prizadeti vdelani programski opremi Dell počistite vse ključe Secure Boot in v UEFI izberite **Audit Mode**. Pri vdelani programski opremi XPS 13 DX13260 InsydeH2O (zavihek _Security_) nastavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, nato pod _Expert Key Management_ nastavite **Custom Mode** na **Enabled** in **Delete all Keys** na **YES** ter sprejmite potrditveno kodo, prikazano ob ponovnem zagonu. Uveljavljanje Secure Boot ostane izklopljeno, medtem ko je vdelana programska oprema v Audit Mode. Zaženite Omarchy in odprite _Setup > Security > Secure Boot_. Izberite **Re-enroll Secure Boot keys**, če je ponujeno, nato potrdite **Enable Secure Boot now?** in upoštevajte navodila čarovnika za ponovni zagon. |
| `SecureBoot=0` po ponovnem zagonu | V nastavitvah UEFI vklopite **Secure Boot**. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**. |
| Napaka `extra signature` | Drugo orodje, kot je `sbctl sign`, je znova podpisalo zagonske datoteke sistema Omarchy. Zaženite `sudo omarchy boot secure status` in za vsako pot, navedeno v vrstici `sbctl tracking`, uporabite `sudo sbctl remove-file <path>`. Če napaka navede jedro, ga znova namestite s `sudo pacman -S linux-omarchy`. Če navede nalagalnik, zaženite `sudo pacman -S systemd-boot-omarchy-signed`. Nato zaženite `sudo omarchy boot rebuild`. Za datoteke sistema Omarchy ne uporabljajte `sbctl sign`. |
| Ponastavitev na tovarniške nastavitve ali obnovitev posnetka zavrne zagon | Najprej [izklopite Secure Boot](#turn-off-secure-boot). |
