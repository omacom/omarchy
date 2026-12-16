# Varnost

Omarchy jemlje varnost izjemno resno. Ta sistem je namenjen temu, da z njim opravljaš _resno delo_ v _resničnem svetu_, kjer izguba prenosnika ne sme voditi v varnostno krizo. Že takoj po namestitvi, brez kakršne koli tvoje nastavitve:

- **Trenutni ISO sistema Omarchy šifrira tvoj sistem in datoteke.** Uporablja LUKS, standardno šifriranje diska v Linuxu. Geslo za disk varuje tvoje datoteke, če računalnik izgubiš ali ti ga ukradejo. Starejše namestitve so bile morda vzpostavljene brez šifriranja.
- **Požarni zid je vklopljen.** Ves dohodni promet je blokiran, razen tistega malo, kar domače omrežje potrebuje. Glej [požarni zid](#the-firewall).
- **Varnostni popravki prispejo hitro.** Arch, distribucija, na kateri temelji Omarchy, je sproti posodabljana distribucija, zato je popravek za vsako ranljivost na voljo takoj, ko je zapakiran. Zaženi `omarchy update` in ga imaš.
- **Tvoja programska oprema prihaja s kratkega seznama virov.** Glej [od kod prihaja tvoja programska oprema](#where-your-software-comes-from).

Preostanek tega poglavja opisuje, kaj lahko spremeniš: gesla, kdaj naprava sprašuje po njih, kako napravo predati naprej in Secure Boot. Za prijavo s prstnim odtisom in FIDO2 glej [strojno preverjanje pristnosti](38-hardware-authentication.md).

## Spreminjanje gesel

Šifrirana namestitev ima dve gesli: eno ob zagonu odklene pogon, drugo je za prijavo in `sudo`. Nastavitev ju nastavi enaki, _Update > Password_ v meniju Omarchy (`Super + Space`) pa obe spremeni skupaj, tako da ostaneta enaki. Najprej vpraša po trenutnem geslu za pogon, nato po novem, spremeni geslo pogona in nato temu ustrezno nastavi tvoje prijavno geslo.

- Na napravi brez šifriranja pogona spremeni samo prijavno geslo.
- Če se sprememba prekine, znova zaženi _Update > Password_. Vpraša po geslu, ki trenutno odklene pogon, dokonča spremembo in nanj nastavi tvoje prijavno geslo.
- Če želiš spremeniti geslo drugega šifriranega pogona, v terminalu zaženi `omarchy drive password`.

## Sudo brez gesla

Včasih želiš, da `sudo` neha spraševati, najpogosteje takrat, ko agent z umetno inteligenco zate opravlja daljši sklop sistemskega dela. _Setup > Security > Passwordless Sudo_ vpraša, kako dolgo naj bo dostop dovoljen: **15 minut**, **1 ura**, **1 dan** ali **trajno**. Dokler je dostop aktiven, se poleg drugih kazalnikov v zgornji vrstici prikaže rdeča opozorilna ikona. Klikni jo ali znova zaženi ukaz, da dostop izklopiš. Z `omarchy security passwordless sudo 30` lahko določiš tudi svoje število minut (od 1 do 1440) ali uporabiš `omarchy security passwordless sudo permanent`.

Časovno omejen dostop samodejno poteče, tudi takoj po prebujanju iz stanja mirovanja, če je rok med mirovanjem potekel. Ponovni zagon računalnika ga konča predčasno. Trajni dostop preživi ponovne zagone in ostane omogočen, dokler ga ne onemogočiš.

Posodobitev sistema Omarchy lahko časovno omejen dostop konča predčasno. Če ukaz sporoči napako pri pooblastilu ali čiščenju, jo odpravi, preden poskusiš znova: napaka ne pomeni, da je dostop brez gesla izklopljen.

Pri tem imej odprte oči: dokler je vklopljeno, lahko vse, kar teče pod tvojim uporabnikom, brez vprašanja naredi karkoli kot root. To je ves smisel in to je tudi vse tveganje.

## Prijava brez gesla

Nekatere naprave se morajo zagnati, ko ni nikogar, ki bi vtipkal geslo za disk: oddaljena naprava, domači strežnik ali naprava, ki si jo predal agentu. _Setup > Security > Passwordless Login_ v zagonsko sliko vstavi ključ, ki odklene disk, tako da se naprava zažene naravnost na namizje, za **naslednji zagon**, **naslednje 3 zagone** ali **vedno**. Tudi po prebujanju iz spanja neha spraševati po geslu. Zaženi jo znova, da jo izklopiš, kar ključ odstrani z diska.

Dokler je vklopljena, šifriranje naprave ne varuje več pred nekom, ki jo vzame: ključ potuje z njo. Vklopi jo samo za toliko časa, kolikor jo potrebuješ. (Za namestitve takih naprav brez posredovanja glej [nenadzorovane namestitve](06-unattended-installs.md).)

## Ključi SSH

Vsak računalnik s TPM, varnostnim čipom, vgrajenim v večino prenosnikov od leta 2016, ima lahko svoj ključ SSH, vezan na ta čip. Med tvojimi računalniki se nikoli ne kopira nič tajnega, izguba prenosnika pa pomeni odstranitev enega ključa. Zaženi `omarchy security ssh key`, da vidiš javni ključ tega računalnika. Prvič ga ustvari.

Ključ deluje brez gesla ali poziva, njegova datoteka pa je na kateri koli drugi napravi neuporabna, zato ga ni mogoče kopirati drugam in tam uporabiti. Program, ki na tem računalniku teče pod tvojim uporabnikom, ga lahko med svojim delovanjem še vedno uporabi. Ključi TPM so ECDSA, ne Ed25519, sprejemata pa jih tako GitHub kot OpenSSH.

Računalnik brez TPM, kot je Mac z Apple Silicon, od Omarchyja ne dobi ključa. Prinesi svojega, z geslom.

Če želiš ključ uporabljati med svojimi računalniki, se prijavi z `gh auth login`, da se v meniju SSH prikažeta možnosti Publish in Revoke.

1. Na vsakem računalniku izberi _Setup > Security > SSH > Publish SSH Key to GitHub_ ali zaženi `omarchy security ssh publish`. Ustvari ključ, če ga še ni, ga kopira in odpre GitHubovo stran za njegovo dodajanje. Poimenuj ga z imenom računalnika, da jih boš ločil med seboj. To ti omogoča tudi `git push` prek SSH.
2. Na računalniku, v katerega se želiš prijaviti, izberi _Setup > Security > SSH > Allow SSH Logins_ in izberi prevzem ključev z GitHuba.
3. Ko računalnik dodaš ali upokojiš, na tistih, v katere se prijavljaš, izberi _Setup > Security > SSH > Sync SSH Keys from GitHub_ (ali zaženi `omarchy security ssh sync`). Doda ključe, objavljene vmes, in odstrani tiste, ki si jih izbrisal z GitHuba. Ključi, ki si jih dodal ročno, ostanejo nedotaknjeni. Vsak račun je pripet na svoj ID računa GitHub, zato sinhronizacija zavrne ključe nekoga drugega, če bi kdaj prevzel tvoje uporabniško ime, namesto da bi jih spustila noter. Po preimenovanju svojega računa sinhroniziraj novo ime.

Če želiš računalnik upokojiti ali odrezati izgubljenega, izberi _Setup > Security > SSH > Revoke SSH Key on GitHub_ (ali zaženi `omarchy security ssh revoke`). Odpre GitHubovo stran s tvojimi ključi in prikaže prstni odtis tega računalnika, da lahko izbrišeš pravega, nato sinhroniziraj kot v 3. koraku. Če izbrišeš zadnji ključ na svojem računu GitHub, sinhronizacija raje zavrne, kot da te zaklene ven, zato vrstico `github:` iz `~/.ssh/authorized_keys` odstrani ročno.

Če imajo vsi ključi na sinhroniziranem računu že lokalne omejitve SSH, sinhronizacija zabeleži njegov ID računa GitHub v komentar `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstrani ta komentar, da sinhronizacijo ustaviš, omejene ključe pa obdržiš.

GitHub odstrani ključe, ki z njim niso bili uporabljeni eno leto. Računalnik, ki se prijavlja samo v tvoje druge računalnike, bo tako odpadel, naslednja sinhronizacija pa mu odstrani dostop.

## Agent SSH

Na računalniku s TPM Omarchy že takoj poganja agenta SSH: agenta TPM, ki hrani ključ tega računalnika. Drugi ključi, ki jih dodaš s `ssh-add`, gredo naprej k OpenSSHjevemu lastnemu agentu za njim, tako da en agent služi obema, ti pa geslo ključa vtipkaš enkrat na prijavo.

Če si prej nastavil starejšega agenta gcr, ga je Omarchy pustil pri miru. Izberi _Setup > Security > SSH > Switch SSH to TPM_, da preklopiš nanj, nato se odjavi in znova prijavi. Ustvari ključ tega računalnika, in če `~/.ssh/config` pošilja ssh k gcr, to vrstico preusmeri na agenta TPM, staro datoteko pa obdrži kot `~/.ssh/config.bak`. Po vsaki prijavi zaženi `ssh-add path/to/private-key`, da odkleneš ključ, ki ga je gcr prej odklepala iz tvoje zbirke ključev.

Če za SSH uporabljaš 1Password, njegova vrstica `IdentityAgent` v `~/.ssh/config` pošilja ssh mimo ključa tega računalnika in `omarchy security ssh key` ti to pove. Odstrani to vrstico, da uporabiš ključ TPM, ali obdrži oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokaže, kako agentu TPM omogočiti, da doseže tudi ključe 1Password.

## Požarni zid

Požarni zid je privzeto vklopljen in blokira ves dohodni promet, z nekaj izjemami:

| Dovoljeni dohodni promet | Zakaj |
| --- | --- |
| Vrata 53317 | Deljenje datotek z [LocalSend](https://localsend.org/) |
| Multicast DNS (vrata 5353) | Omogoča tiskalnikom in drugim napravam v tvojem omrežju, da se najdejo med seboj. Tam oznanja tudi ime tvojega računalnika. |
| Ping, DHCP in odkrivanje UPnP | Standardne dovoljene izjeme UFW, vključno s pridobitvijo naslova od tvojega usmerjevalnika |
| Poizvedbe DNS iz vsebnikov Docker | Sprejeto samo na naslovu mostu Docker (172.17.0.1), računalnikovem lastnem razreševalniku, iz obsegov zasebnih naslovov, ki jih Docker daje svojim vsebnikom |

Dve dodatni stvari sta zaklenjeni, čeprav bi pričakoval, da sta odprti:

- **SSH je izklopljen**, dokler ga ne vklopiš prek _Setup > Security > SSH > Allow SSH Logins_, kar pooblasti tvoj ključ SSH, izklopi prijave z geslom in šele nato odpre vrata 22 (z omejitvijo hitrosti proti napadom z grobo silo). _Stop SSH Logins_ v istem meniju ga znova izklopi.
- **Docker ne more po nesreči odpreti vrat v svet.** Omarchy uporablja namestitev [ufw-docker](https://github.com/chaifeng/ufw-docker), da tvojih vsebnikov ne izpostavi.

## Od kod prihaja tvoja programska oprema

Privzeto se Omarchy zanaša samo na pakete iz Archovih lastnih skladišč core/extra/multilib (na napravah ARM iz skladišč Arch Linux ARM) in svojega lastnega skladišča paketov Omarchy. Programsko opremo lahko namestiš iz AUR, vendar osnovna namestitev tega ne počne. Le nekaj neobveznih namestitev, kot so brskalniki tretjih oseb, vleče iz AUR.

Infrastruktura za distribucijo sistema Omarchy (slike ISO, paketi Omarchy, zrcalo Arch) gostuje na omrežju CDN podjetja Cloudflare, za njegovo zaščito pred DDoS, kar jo ohranja na voljo. Vse je podpisano, glej [podpisne ključe](#signing-keys).

## Predaja rabljene naprave

Če napravo predajaš nekomu drugemu, je ni treba znova namestiti. Zaženi _Remove > Factory Reset_ v meniju Omarchy, za potrditev vtipkaj `reset`, vpiši geslo za šifriranje pogona, če te vpraša, in znova zaženi.

To izbriše vsak uporabniški račun in vse v `/home`, zavrže vse pakete in sistemske spremembe, ki si jih naredil od namestitve, in počisti identiteto naprave: omrežne povezave, gostiteljske ključe in vse. Po ponovnem zagonu se prikaže čarovnik za nastavitev s prvega zagona, pripravljen, da novi lastnik vpiše svoje ime in geslo, ki obenem odklene pogon, če je šifriran.

Tri stvari, ki jih moraš vedeti vnaprej:

- Deluje tako, da obnovi osnovni [posnetek](48-system-snapshots.md), ki ga namestitveni program naredi, zato je na voljo samo na napravah, nameščenih s slike ISO sistema Omarchy.
- Ponastavitev na tovarniške nastavitve ni varno brisanje. Na nešifriranem pogonu izbriše tvoje datoteke, na šifriranem pa spremeni geslo, ne da bi znova šifriral, kar je bilo na njem. Če so bili podatki občutljivi, pred ponovno namestitvijo in predajo naprave uporabi postopek za varno brisanje proizvajalca pogona.
- Če si vklopil Secure Boot, ga pred ponastavitvijo [izklopi](#turn-off-secure-boot). Naprava, ki je bila zaradi Secure Boot prestavljena na systemd-boot, se vrne na izvirni zagonski nalagalnik, zato njen naslednji lastnik Secure Boot nastavi od začetka.

## Podpisni ključi

Vsaka slika ISO in paket sistema Omarchy sta podpisana, tako da lahko preveriš, da je to, kar si prenesel, to, kar je Omarchy objavil. Javni ključ za vse podpise slik ISO in pakete iz skladišča Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([preveri na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Vsebuje ga tudi paket `omarchy/omarchy-keyring`, in po tej poti vsaka prihodnja sprememba ključa doseže tvojo napravo.

Podpis za katero koli izdajo ISO najdeš tako, da njenemu URL-ju dodaš `.sig`, na primer `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ali `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Slike ISO kitajske izdaje se namesto tega začnejo z `omarchy-cn`, na primer `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot poskrbi, da računalnik pred zagonom preveri, ali sta zagonski nalagalnik (majhen program, ki zažene Omarchy) in jedro podpisana, tako da se ob zagonu ne more naložiti nič prirejenega. Za vsakdanjo uporabo ga ne potrebuješ, nekatere igre pa ga, na primer [Fortnite](23-gaming.md#fortnite).

Deluje na večini računalnikov Intel in AMD ter na napravah UEFI ARM64 s TPM 2.0, ARM SMMU in podpisanim jedrom ARM64 (`linux-omarchy-efi-signed`, kot so podprti prenosniki Snapdragon). Ni na voljo na računalnikih Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ali napravah ARM brez TPM 2.0 ali upravljanja ključev UEFI Secure Boot. ZBook potrebuje obhod za spanje, ki je v sporu s Secure Boot.

Najlažje ga nastaviš z _Setup > Security > Secure Boot_ v meniju Omarchy (`Super + Space`), ki te vodi skozi nastavitev in se po vsakem ponovnem zagonu znova odpre. Če tega menijskega elementa ni, Secure Boot na tej namestitvi ni na voljo. Spodnji koraki so ista stvar, opravljena ročno. Na ploščah MSI preveri tudi prednastavitev vdelane programske opreme v 4. koraku pri [Vklop Secure Boot](#turn-on-secure-boot).

Več korakov se zgodi v nastavitvah UEFI, zaslonu za nastavitev vdelane programske opreme, ki se je včasih imenoval BIOS. `systemctl reboot --firmware-setup` znova zažene naravnost vanj.

### Preden začneš

Vedi, čemu se odpoveš:

- Hibernacija ne deluje, dokler je Secure Boot vklopljen.
- Nekaterih starejših posnetkov ni mogoče obnoviti.

Nato preveri vsako od teh stvari:

- **Windows z BitLockerjem?** Preden karkoli spremeniš v nastavitvah UEFI, [začasno ustavi BitLocker](#windows-and-bitlocker).
- **Posodobljeno?** Zaženi `omarchy update` in znova zaženi, če te k temu pozove.
- **Ali sta TPM 2.0 in IOMMU vklopljena?** V nastavitvah UEFI vklopi **TPM 2.0**, varnostni čip v tvojem računalniku (pogosto imenovan Intel PTT ali AMD fTPM), in **IOMMU**, ki omejuje, kaj lahko naprave dosežejo v pomnilniku (Intel VT-d ali AMD-Vi).
- **Ali lahko izbrišeš ključe Secure Boot?** Nastavitve UEFI ti morajo to dovoliti. Nekateri prenosniki, kot številni Razer Blade, tega ne dovolijo in Secure Boot še ne morejo uporabljati.
- **Še vedno na Limine z diskom MBR?** Preden lahko Omarchy za Secure Boot preklopi na systemd-boot, mora disk, ki drži razdelek sistema EFI, uporabljati GPT. Preklop se ustavi, preden naredi spremembe, če najde MBR (`dos`).
- **Kateri zagonski nalagalnik?** Zaženi `omarchy boot backend`. Če pove `limine`, moraš uporabiti meni in ne spodnjih korakov, ker najprej tvoj računalnik prestavi na systemd-boot, zagonski nalagalnik, ki ga Secure Boot potrebuje. To zahteva dva ponovna zagona in tega ni mogoče razveljaviti. Prestavitev izbriše tvoje starejše posnetke, Windows pa lahko odpade iz zagonskega menija, zato se pred začetkom prepričaj, da lahko Windows zaženeš z računalnikovega lastnega zagonskega menija.

### Vklop Secure Boot

1. Preveri, ali je tvoj računalnik pripravljen.

   ```bash
   sudo omarchy boot secure --check
   ```

   Če ne izpiše ničesar, si pripravljen. Če sporoči težavo, jo odpravi (glej [Odpravljanje težav](#troubleshooting)) in preverjanje zaženi znova.

2. Če je Secure Boot sistema Omarchy že nastavljen in so njegovi ključi obdržani ali ključe upravljaš s `sbctl`, preskoči na 3. korak. Če se zanašaš na druge ključe Secure Boot po meri, se tukaj ustavi in se posvetuj s tistim, ki te ključe upravlja. Njihovo brisanje lahko drugemu operacijskemu sistemu prepreči zagon. Sicer se z `systemctl reboot --firmware-setup` znova zaženi v nastavitve UEFI, izbriši vse ključe Secure Boot, kot je prikazano v spodnji tabeli, nato shrani in zapri.

3. Nazaj v Omarchyju vpiši ključe Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 se z `systemctl reboot --firmware-setup` znova zaženi naravnost v nastavitve UEFI in pred zagonom Omarchyja nastavi **Secure Boot** na **Enabled**. Ob prvem zagonu takoj po **Clear All Secure Boot Keys** lahko vdelana programska oprema HP enkrat izbriše na novo vpisane ključe (tudi ob neposrednem vstopu v UEFI); če UEFI še vedno kaže **Platform Key: Not Enrolled**, zapri brez shranjevanja, enkrat znova vpiši ključe, nato v UEFI omogoči **Secure Boot**. Na drugih modelih znova zaženi običajno.

4. Večina računalnikov po tem Secure Boot vklopi sama. Če tvoj ne, ga vklopi v nastavitvah UEFI. Na ploščah ASUS nastavi tudi **OS Type** na **Windows UEFI Mode**.

   Na ploščah MSI, če imajo nastavitve UEFI možnost **Secure Boot Preset**, poskrbi, da je nastavljena na **Maximum Security**, tudi če se je Secure Boot vklopil samodejno. To naredi, preden nadaljuješ BitLocker, če si ga začasno ustavil. Prednastavitev **Hardware/OS Compatibility** lahko dovoli zagonske komponente, ki ne prestanejo preverjanja podpisov.

5. Preveri, da deluje. Vsaka vrstica mora povedati `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Če si BitLocker začasno ustavil, se zaženi v Windows in [ga znova vklopi](#windows-and-bitlocker).

### Brisanje ključev Secure Boot

Izberi možnost, ki izbriše **vse** ključe. Ne izberi **Restore Factory Keys**, **Reset All Keys** ali **Reset BIOS Defaults**. Imena menijev se med modeli razlikujejo, zato preveri priročnik svojega računalnika, če je ne najdeš.

| Znamka | Kje to najdeš |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogoči **Custom Mode**, nato **Delete All Keys**. Pusti Custom Mode vklopljen. Na modelih z menijem _Security_ InsydeH2O (kot je XPS 13 DX13260) nastavi **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, nato pod _Expert Key Management_ omogoči **Custom Mode** in nastavi **Delete all Keys** na **YES**; sprejmi potrditveno kodo, prikazano ob ponovnem zagonu. Glej [Odpravljanje težav](#troubleshooting). Če zaslon po tem ob zagonu ostane črn na namiznem računalniku z grafično kartico, monitor namesto tega priključi v matično ploščo. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na nekaterih modelih **Reset to Setup Mode** ne izbriše vseh. |
| **ASUS** | _Boot > Secure Boot_: nastavi **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavi **Secure Boot Mode** na **Custom**, izklopi **Provision Factory Default Keys**, nato _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavi **Secure Boot Mode** na **Custom**, nato _Key Management > Reset to Setup Mode_. Odgovori ne, če ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavi **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ali _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, nato potrdi ob ponovnem zagonu. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Pusti **Enforce Secure Boot** vklopljen. |

### Windows in BitLocker

BitLocker je šifriranje diska v Windows in lahko ob spremembi zagonske nastavitve zahteva obnovitveni ključ. Če torej Windows uporabljaš tudi z BitLockerjem, ga med nastavljanjem Secure Boot začasno ustavi. (Začasna ustavitev tukaj zadošča. Namestitev Omarchyja poleg Windows je drugačna: za to mora biti BitLocker [popolnoma izklopljen](04-dual-boot-install.md#bitlocker).)

Najprej shrani svoj 48-mestni obnovitveni ključ nekam drugam, ne na ta računalnik. Nato pred spreminjanjem kakršnih koli nastavitev UEFI v Windows odpri terminal kot skrbnik in zaženi:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ko si pripravljen BitLocker znova vklopiti, zaženi Windows iz računalnikovega lastnega zagonskega menija in to zaženi v skrbniškem terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Izklop Secure Boot

1. Če Windows uporabljaš z BitLockerjem, ga najprej [začasno ustavi](#windows-and-bitlocker).
2. Z `systemctl reboot --firmware-setup` se znova zaženi v nastavitve UEFI in nastavi **Secure Boot** na **Disabled**.
3. Nazaj v Omarchyju zaženi:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Če si BitLocker začasno ustavil, se zaženi v Windows in [ga znova vklopi](#windows-and-bitlocker).

### Odpravljanje težav

| Težava | Rešitev |
|---|---|
| Preverjanje omenja module DKMS | Moduli DKMS so gonilniki, ki jih je tvoj računalnik zgradil sam, in Secure Boot jih ne more naložiti. Odstrani paket `-dkms`, ki ga navede, in njegovo ostalo mapo v `/var/lib/dkms` ali ga zamenjaj s podpisano različico sistema Omarchy, kot je `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za krmilnike Xbox zaženi `omarchy install gaming xbox-controllers`. Podpisani gonilniki potrebujejo, da je `linux-omarchy` tvoje edino jedro in da ni zadržano pred posodobitvami. |
| Manjka TPM 2.0 | V nastavitvah UEFI vklopi **TPM 2.0** (Intel PTT ali AMD fTPM). Če obstaja nastavitev za banko PCR, izberi **SHA-256**. |
| IOMMU ni na voljo | V nastavitvah UEFI vklopi **Intel VT-d** ali **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Zaženi `sudo omarchy boot rebuild` in znova zaženi. |
| Napaka zaradi ključa `immutable` med vpisovanjem | Tvoja vdelana programska oprema je morda izbrisala samo en ključ. Če nastavljaš z novimi ključi, uporabi možnost, ki izbriše **vse** ključe Secure Boot. |
| Nastavitev vedno znova zahteva brisanje ključev ali UEFI ponuja samo **Audit Mode** | Na prizadeti vdelani programski opremi Dell izbriši vse ključe Secure Boot in v UEFI izberi **Audit Mode**. Na vdelani programski opremi XPS 13 DX13260 InsydeH2O (zavihek _Security_) nastavi **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, nato pod _Expert Key Management_ nastavi **Custom Mode** na **Enabled** in **Delete all Keys** na **YES** ter sprejmi potrditveno kodo, prikazano ob ponovnem zagonu. Uveljavljanje Secure Boot ostane izklopljeno, dokler je vdelana programska oprema v Audit Mode. Zaženi Omarchy in odpri _Setup > Security > Secure Boot_. Izberi **Re-enroll Secure Boot keys**, če je ponujena, nato potrdi **Enable Secure Boot now?** in sledi navodilom čarovnika za ponovni zagon. |
| `SecureBoot=0` po ponovnem zagonu | V nastavitvah UEFI vklopi **Secure Boot**. Na ploščah ASUS nastavi tudi **OS Type** na **Windows UEFI Mode**. |
| Napaka `extra signature` | Drugo orodje, kot je `sbctl sign`, je znova podpisalo zagonske datoteke sistema Omarchy. Zaženi `sudo omarchy boot secure status` in uporabi `sudo sbctl remove-file <path>` za vsako pot, navedeno v vrstici `sbctl tracking`. Če napaka navede jedro, ga znova namesti s `sudo pacman -S linux-omarchy`. Če navede nalagalnik, zaženi `sudo pacman -S systemd-boot-omarchy-signed`. Nato zaženi `sudo omarchy boot rebuild`. Na datotekah sistema Omarchy ne uporabljaj `sbctl sign`. |
| Ponastavitev na tovarniške nastavitve ali obnova posnetka se noče zagnati | Najprej [izklopi Secure Boot](#turn-off-secure-boot). |
