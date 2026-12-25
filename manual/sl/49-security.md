# Varnost

Omarchy jemlje varnost izjemno resno. To naj bo operacijski sistem, ki ga lahko uporabljate za _Real Work_ v _Real World_, kjer izguba prenosnika ne sme povzročiti varnostne krize. Takoj po namestitvi, brez kakršnega koli nastavljanja z vaše strani:

- **Trenutni ISO sistema Omarchy šifrira vaš sistem in datoteke.** Uporablja LUKS, standardno šifriranje diska v sistemu Linux. Geslo vašega diska ščiti vaše datoteke, če računalnik izgubite ali vam ga ukradejo. Starejše namestitve so bile morda nastavljene brez šifriranja.
- **Požarni zid je vklopljen.** Ves dohodni promet je blokiran, razen tistega malo, kar potrebuje domače omrežje. Glejte [požarni zid](#the-firewall).
- **Varnostni popravki prispejo hitro.** Arch, distribucija, na kateri temelji Omarchy, je sproti posodabljana distribucija, zato je popravek za vsako ranljivost na voljo takoj, ko je zapakiran. Zaženite `omarchy update` in ga imate.
- **Vaša programska oprema prihaja s kratkega seznama virov.** Glejte [od kod prihaja vaša programska oprema](#where-your-software-comes-from).

Preostanek tega poglavja opisuje, kaj lahko spremenite: vaša gesla, kdaj jih naprava zahteva, kako predati napravo naprej in Secure Boot. Za prijavo s prstnim odtisom in FIDO2 glejte [strojno preverjanje pristnosti](38-hardware-authentication.md).

## Spreminjanje gesel

Šifrirana namestitev ima dve gesli: eno ob zagonu odklene pogon, drugo je za prijavo in `sudo`. Namestitev ju nastavi enaki, _Update > Password_ v meniju Omarchy (`Super + Space`) pa spremeni obe hkrati, tako da ostaneta enaki. Najprej vas vpraša za trenutno geslo pogona, nato za novo, spremeni geslo pogona in nato nastavi vaše prijavno geslo tako, da se ujema.

- Na napravi brez šifriranja pogona spremeni samo vaše prijavno geslo.
- Če je sprememba prekinjena, znova zaženite _Update > Password_. Vpraša vas za geslo, ki zdaj odklene pogon, dokonča spremembo in nanj nastavi vaše prijavno geslo.
- Če želite spremeniti geslo drugega šifriranega pogona, v terminalu zaženite `omarchy drive password`.

## sudo brez gesla

Včasih želite, da `sudo` preneha spraševati, najpogosteje takrat, ko agent AI za vas opravlja dolgo raztegovanje sistemskega dela. _Setup > Security > Passwordless Sudo_ to vklopi in ostane vklopljeno, tudi čez ponovne zagone, dokler ga ne izklopite. Rdeča opozorilna ikona ves čas sedi poleg drugih kazalnikov v zgornji vrstici. Kliknite jo ali znova zaženite ukaz, da sudo brez gesla izklopite. Iz terminala je to `omarchy security passwordless sudo`.

Če ukaz sporoči napako pri avtorizaciji ali čiščenju, jo odpravite, preden poskusite znova: napaka ne pomeni, da je sudo brez gesla izklopljen.

Bodite trezni glede tega: dokler je vklopljeno, lahko vse, kar teče kot vaš uporabnik, naredi vse kot root, ne da bi bilo vprašano. To je ves smisel in to je tudi vse tveganje.

## Zaklepanje diska

Na računalniku z varnostnim čipom TPM 2.0 _Setup > Security > Disk Lock_ veže vaš šifrirani disk na ta računalnik. Ob zagonu še vedno vtipkate isto geslo diska, vendar deluje samo skupaj s čipom, zato nekdo, ki disk vzame ven ali ga kopira, ga ne more odpreti samo z geslom. Nova namestitev to običajno sama vklopi, kadar računalnik to podpira, na šifriranem disku, ki ste ga pripravili sami, pa to pusti izklopljeno.

Vklop vam da obnovitveni ključ, razen če ga disk že ima. Shranite ga v svoj upravitelj gesel: odpre disk, če je čip kadar koli ponastavljen ali zamenjan. Znova izberite Disk Lock, da ga izklopite, kar morate storiti, preden disk prestavite v drug računalnik ali zamenjate matično ploščo. V terminalu enako stori `omarchy security tpm`.

## Prijava brez gesla

Nekatere naprave se morajo zagnati, ne da bi bil kdo zraven, ki bi vtipkal geslo diska: oddaljena naprava, domači strežnik ali takšna, ki ste jo predali agentu. _Setup > Security > Passwordless Login_ v zagonsko sliko vstavi ključ, ki odklene disk, tako da se naprava zažene naravnost na vaše namizje. Tudi prebujanje iz spanja vas preneha spraševati po geslu. Ostane vklopljeno, z rdečo opozorilno ikono v zgornji vrstici, dokler ne kliknete te ikone ali ga znova zaženete, da ga izklopite, kar odstrani ključ z diska.

Dokler je vklopljeno, šifriranje naprave ne ščiti več pred nekom, ki jo vzame: ključ potuje z njo. Vklopite ga samo za toliko časa, kolikor ga potrebujete. (Za namestitve takšnih naprav brez človeškega posredovanja glejte [nenadzorovane namestitve](06-unattended-installs.md).)

## Ključi SSH

Vsak računalnik s čipom TPM, varnostnim čipom, vgrajenim v večino prenosnikov od leta 2016, ima lahko svoj ključ SSH, vezan na ta čip. Med vašimi računalniki se nikoli ne kopira nič skrivnega, izguba prenosnika pa pomeni odstranitev enega ključa. Zaženite `omarchy security ssh key`, da vidite javni ključ tega računalnika. Prvič ga ustvari.

Ključ deluje brez gesla ali poziva, njegova datoteka pa je na kateri koli drugi napravi neuporabna, zato ga ni mogoče kopirati drugam in tam uporabiti. Program, ki na tem računalniku teče kot vi, ga med delovanjem še vedno lahko uporablja. Ključi TPM so ECDSA, ne Ed25519, kar sprejemata tako GitHub kot OpenSSH.

Računalnik brez čipa TPM, na primer Mac z Apple Silicon, od sistema Omarchy ne dobi ključa. Prinesite svojega, z geslom.

Če želite ključ uporabljati med svojimi računalniki, se prijavite z `gh auth login`, da se v meniju SSH pokažeta Publish in Revoke.

1. Na vsakem računalniku izberite _Setup > Security > SSH > Publish Key to GitHub_ ali zaženite `omarchy security ssh publish`. Ustvari ključ, če ga še ni, ga kopira in odpre stran GitHub za njegovo dodajanje. Poimenujte ga z imenom računalnika, da jih boste lahko ločili. To vam omogoča tudi `git push` prek SSH.
2. Na računalniku, v katerega se želite prijaviti, izberite _Setup > Security > SSH > Allow Logins_ in izberite, da vzamete svoje ključe z GitHuba.
3. Ko dodate ali umaknete računalnik, na tistih, v katere se prijavljate, izberite _Setup > Security > SSH > Sync Keys from GitHub_ (ali zaženite `omarchy security ssh sync`). Doda ključe, objavljene od takrat, in odstrani tiste, ki ste jih izbrisali z GitHuba. Ključi, ki ste jih dodali ročno, ostanejo nedotaknjeni. Vsak račun je pripet na svoj ID računa GitHub, zato če nekdo drug kadar koli prevzame vaše uporabniško ime, sinhronizacija raje zavrne, kot da bi spustila noter njegove ključe. Po preimenovanju svojega računa sinhronizirajte novo ime.

Če želite umakniti računalnik ali odrezati izgubljenega, izberite _Setup > Security > SSH > Revoke Key on GitHub_ (ali zaženite `omarchy security ssh revoke`). Odpre stran GitHub z vašimi ključi in pokaže prstni odtis tega računalnika, da lahko izbrišete pravega, nato pa sinhronizirate kot v 3. koraku. Če izbrišete zadnji ključ na svojem računu GitHub, sinhronizacija raje zavrne, kot da bi vas zaklenila ven, zato ročno odstranite njegovo vrstico `github:` iz `~/.ssh/authorized_keys`.

Če ima vsak ključ na sinhroniziranem računu že lokalne omejitve SSH, sinhronizacija zapiše njegov ID računa GitHub v komentar `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstranite ta komentar, da prenehate sinhronizirati, obdržite pa svoje omejene ključe.

GitHub odstrani ključe, ki z njim niso bili uporabljeni eno leto. Računalnik, ki se prijavlja samo v vaše druge računalnike, bo tako odpadel, naslednja sinhronizacija pa mu odstrani dostop.

## Agent SSH

Na računalniku s čipom TPM Omarchy takoj po namestitvi poganja agenta SSH: agenta TPM, ki hrani ključ tega računalnika. Drugi ključi, ki jih dodate z `ssh-add`, gredo naprej do lastnega agenta OpenSSH za njim, tako da en agent streže obema, geslo ključa pa vtipkate enkrat na prijavo.

Če ste prej nastavili starejšega agenta gcr, ga je Omarchy pustil pri miru. Izberite _Setup > Security > SSH > Switch to TPM_, da se preselite nanj, nato se odjavite in znova prijavite. Ustvari ključ tega računalnika in če `~/.ssh/config` pošilja ssh do gcr, to vrstico usmeri na agenta TPM, staro datoteko pa obdrži kot `~/.ssh/config.bak`. Po vsaki prijavi zaženite `ssh-add path/to/private-key`, da odklenete ključ, ki ga je gcr včasih odklepal iz vašega obeska za ključe.

Če za SSH uporabljate 1Password, njegova vrstica `IdentityAgent` v `~/.ssh/config` pošlje ssh mimo ključa tega računalnika in `omarchy security ssh key` to pove. Odstranite to vrstico, da uporabite ključ TPM, ali obdržite oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokaže, kako omogočiti agentu TPM, da doseže tudi ključe 1Password.

## Požarni zid

Požarni zid je privzeto vklopljen in blokira ves dohodni promet, z nekaj izjemami:

| Dovoljeno noter | Zakaj |
| --- | --- |
| Vrata 53317 | Souporaba datotek [LocalSend](https://localsend.org/) |
| Multicast DNS (vrata 5353) | Omogoča tiskalnikom in drugim napravam v vašem omrežju, da se najdejo med seboj. Tam tudi objavi ime vašega računalnika. |
| Ping, DHCP in odkrivanje UPnP | Standardne dovoljitve UFW, vključno s pridobitvijo naslova od vašega usmerjevalnika |
| Poizvedbe DNS iz vsebnikov Docker | Sprejete samo na naslovu mostu Docker (172.17.0.1), lastnem razreševalniku računalnika, iz zasebnih obsegov naslovov, ki jih Docker daje svojim vsebnikom |

Zaklenjeni sta še dve stvari, za kateri bi morda pričakovali, da sta odprti:

- **SSH je izklopljen**, dokler ga ne vklopite prek _Setup > Security > SSH > Allow Logins_, kar avtorizira vaš ključ SSH, izklopi prijave z geslom in šele nato odpre vrata 22 (z omejitvijo hitrosti proti napadom z grobo silo). _Stop Logins_ v istem meniju ga znova izklopi.
- **Docker ne more po nesreči odpreti vrat v svet.** Omarchy uporablja namestitev [ufw-docker](https://github.com/chaifeng/ufw-docker), da vaši vsebniki niso izpostavljeni.

## Od kod prihaja vaša programska oprema

Privzeto se Omarchy opira samo na pakete iz Archovih lastnih repozitorijev core/extra/multilib (na napravah ARM pa Arch Linux ARM) in iz svojega lastnega repozitorija Omarchy Package Repository. Programsko opremo lahko namestite iz AUR, vendar osnovna namestitev tega ne počne. Samo nekaj izbirnih namestitev, kot so brskalniki tretjih oseb, vleče iz AUR.

Distribucijska infrastruktura sistema Omarchy (ISO-ji, paketi Omarchy, zrcalo Arch) gostuje na CDN podjetja Cloudflare, za njegovo zaščito DDoS, ki jo ohranja na voljo. Vse je podpisano, glejte [podpisne ključe](#signing-keys).

## Predaja naprave, ki ste jo že uporabljali

Če svojo napravo predajate nekomu drugemu, vam je ni treba znova namestiti. V meniju Omarchy zaženite _Remove > Factory Reset_, vtipkajte `reset` za potrditev, vnesite geslo za šifriranje pogona, če ste pozvani, in znova zaženite.

To izbriše vsak uporabniški račun in vse v `/home`, zavrže vse pakete in sistemske spremembe, ki ste jih naredili od namestitve, in počisti identiteto naprave: omrežne povezave, ključe gostitelja in vse ostalo. Kar se znova zažene, je čarovnik za namestitev s prvega zagona, pripravljen, da novi lastnik vnese svoje ime in geslo, ki odklene tudi pogon, če je šifriran.

Tri stvari, ki jih morate vedeti vnaprej:

- Deluje tako, da obnovi osnovni [posnetek](48-system-snapshots.md), ki ga naredi namestitveni program, zato je na voljo samo na napravah, nameščenih z ISO sistema Omarchy.
- Ponastavitev na tovarniške nastavitve ni varno brisanje. Na nešifriranem pogonu izbriše vaše datoteke, na šifriranem pa spremeni geslo, ne da bi znova šifriral, kar je bilo tam. Če so bili podatki občutljivi, pred ponovno namestitvijo in predajo naprave uporabite postopek varnega brisanja proizvajalca pogona.
- Če ste vklopili Secure Boot, ga pred ponastavitvijo [izklopite](#turn-off-secure-boot). Naprava, ki je bila zaradi Secure Boot prestavljena na systemd-boot, se vrne na svoj izvirni zagonski nalagalnik, tako da njen naslednji lastnik Secure Boot nastavi od začetka.

## Podpisni ključi

Vsak ISO in paket sistema Omarchy je podpisan, tako da lahko preverite, ali je to, kar ste prenesli, to, kar je Omarchy objavil. Javni ključ za vse podpise ISO in pakete repozitorija Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([preverite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` ga prav tako vsebuje in je pot, po kateri vsaka prihodnja sprememba ključa doseže vašo napravo.

Podpis za katero koli izdajo ISO najdete tako, da njenemu URL-ju dodate `.sig`, na primer `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ali `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-ji kitajske izdaje se namesto tega začnejo z `omarchy-cn`, na primer `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot poskrbi, da vaš računalnik pred zagonom preveri, ali sta zagonski nalagalnik (majhen program, ki zažene Omarchy) in jedro podpisana, tako da se ob zagonu ne more naložiti nič prirejenega. Za vsakdanjo uporabo ga ne potrebujete, nekatere igre pa ga, na primer [Fortnite](23-gaming.md#fortnite).

Deluje na večini osebnih računalnikov Intel in AMD ter na napravah UEFI ARM64 s TPM 2.0, ARM SMMU in podpisanim jedrom ARM64 (`linux-omarchy-efi-signed`, kot so podprti prenosniki Snapdragon). Ni na voljo na Macih, Raspberry Pi, Steam Deck ali napravah ARM brez TPM 2.0 ali upravljanja ključev UEFI Secure Boot.

Najlažji način, da ga nastavite, je _Setup > Security > Secure Boot_ v meniju Omarchy (`Super + Space`), ki vas vodi skozi namestitev in se po vsakem ponovnem zagonu znova odpre. Če te postavke menija ni, Secure Boot na tej namestitvi ni na voljo. Spodnji koraki so ista stvar, opravljena ročno. Na ploščah MSI preverite tudi prednastavitev vdelane programske opreme v 4. koraku pri [Vklop Secure Boot](#turn-on-secure-boot).

Nekaj korakov se zgodi v vaših nastavitvah UEFI, zaslonu za nastavitev vdelane programske opreme, ki se je včasih imenoval BIOS. `systemctl reboot --firmware-setup` znova zažene naravnost vanj.

### Preden začnete

Vedite, čemu se odpoveste:

- Hibernacija ne deluje, dokler je Secure Boot vklopljen.
- Nekaterih starejših posnetkov ni mogoče obnoviti.

Nato preverite vsako od teh stvari:

- **Windows z BitLocker?** [Začasno ustavite BitLocker](#windows-and-bitlocker), preden karkoli spremenite v nastavitvah UEFI.
- **Posodobljeno?** Zaženite `omarchy update` in znova zaženite, če vas k temu pozove.
- **TPM 2.0 in IOMMU vklopljena?** V nastavitvah UEFI vklopite **TPM 2.0**, varnostni čip v vašem računalniku (pogosto imenovan Intel PTT ali AMD fTPM), in **IOMMU**, ki omejuje, kaj lahko naprave dosežejo v pomnilniku (Intel VT-d ali AMD-Vi).
- **Ali lahko počistite ključe Secure Boot?** Vaše nastavitve UEFI vam morajo to omogočati. Nekateri prenosniki, kot so številni Razer Blade, tega ne omogočajo in Secure Boot še ne morejo uporabljati.
- **Še vedno na Limine z diskom MBR?** Preden lahko Omarchy za Secure Boot preklopi na systemd-boot, mora disk, na katerem je vaša sistemska particija EFI, uporabljati GPT. Preklop se ustavi, preden naredi spremembe, če najde MBR (`dos`).
- **Kateri zagonski nalagalnik?** Zaženite `omarchy boot backend`. Če pove `limine`, morate uporabiti meni namesto spodnjih korakov, ker najprej prestavi vaš računalnik na systemd-boot, zagonski nalagalnik, ki ga potrebuje Secure Boot. To zahteva dva ponovna zagona in tega ni mogoče razveljaviti. Premik izbriše vaše starejše posnetke, Windows pa lahko izpade iz zagonskega menija, zato se pred začetkom prepričajte, da lahko lastni zagonski meni vašega računalnika zažene Windows.

### Vklop Secure Boot

1. Preverite, ali je vaš računalnik pripravljen.

   ```bash
   sudo omarchy boot secure --check
   ```

   Če ničesar ne izpiše, ste pripravljeni. Če sporoči težavo, jo odpravite (glejte [Odpravljanje težav](#troubleshooting)) in preverjanje zaženite znova.

2. Če ste Omarchy Secure Boot že nastavili in obdržali njegove ključe ali svoje ključe upravljate z `sbctl`, preskočite na 3. korak. Če se opirate na druge prilagojene ključe Secure Boot, se tukaj ustavite in preverite pri tistem, ki te ključe upravlja. Njihovo brisanje lahko drugemu operacijskemu sistemu prepreči zagon. Sicer znova zaženite v nastavitve UEFI z `systemctl reboot --firmware-setup`, počistite vse ključe Secure Boot, kot je prikazano v spodnji tabeli, nato shranite in zaprite.

3. Nazaj v sistemu Omarchy vpišite ključe Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 znova zaženite naravnost v nastavitve UEFI z `systemctl reboot --firmware-setup` in nastavite **Secure Boot** na **Enabled**, preden zaženete Omarchy. Pri prvem zagonu takoj po **Clear All Secure Boot Keys** lahko vdelana programska oprema HP enkrat izbriše na novo vpisane ključe (tudi ob neposrednem vstopu v UEFI); če UEFI še vedno kaže **Platform Key: Not Enrolled**, zaprite brez shranjevanja, ključe vpišite še enkrat, nato v UEFI omogočite **Secure Boot**. Na drugih modelih znova zaženite običajno.

4. Večina računalnikov po tem sama vklopi Secure Boot. Če vaš tega ne stori, ga vklopite v nastavitvah UEFI. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**.

   Na ploščah MSI, če imajo vaše nastavitve UEFI možnost **Secure Boot Preset**, se prepričajte, da je nastavljena na **Maximum Security**, tudi če se je Secure Boot vklopil samodejno. To storite, preden nadaljujete BitLocker, če ste ga začasno ustavili. Prednastavitev **Hardware/OS Compatibility** lahko dovoli zagonske komponente, ki ne prestanejo preverjanja podpisa.

5. Preverite, ali deluje. Vsaka vrstica mora povedati `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Če ste začasno ustavili BitLocker, zaženite Windows in ga [znova vklopite](#windows-and-bitlocker).

### Brisanje ključev Secure Boot

Izberite možnost, ki počisti **vse** ključe. Ne izberite **Restore Factory Keys**, **Reset All Keys** ali **Reset BIOS Defaults**. Imena menijev se med modeli razlikujejo, zato preverite priročnik svojega računalnika, če je ne najdete.

| Znamka | Kje jo najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogočite **Custom Mode**, nato **Delete All Keys**. Custom Mode pustite vklopljen. Na modelih z menijem _Security_ InsydeH2O (kot je XPS 13 DX13260) nastavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, nato pod _Expert Key Management_ omogočite **Custom Mode** in nastavite **Delete all Keys** na **YES**; sprejmite katero koli potrditveno kodo, prikazano ob ponovnem zagonu. Glejte [Odpravljanje težav](#troubleshooting). Če zaslon po tem ob zagonu na namiznem računalniku z grafično kartico ostane črn, monitor namesto tega priključite na matično ploščo. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na nekaterih modelih **Reset to Setup Mode** ne počisti vseh. |
| **ASUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, izklopite **Provision Factory Default Keys**, nato _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Reset to Setup Mode_. Odgovorite ne, če ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ali _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, nato ob ponovnem zagonu potrdite. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Pustite **Enforce Secure Boot** vklopljen. |

### Windows in BitLocker

BitLocker je šifriranje diska sistema Windows in lahko zahteva svoj obnovitveni ključ, kadar se spremeni zagonska nastavitev. Če torej uporabljate tudi Windows z BitLocker, ga med nastavljanjem Secure Boot začasno ustavite. (Tukaj zadostuje začasna ustavitev. Namestitev sistema Omarchy poleg Windows je drugačna: za to mora biti BitLocker [popolnoma izklopljen](04-dual-boot-install.md#bitlocker).)

Najprej shranite svoj 48-mestni obnovitveni ključ nekam drugam, ne na ta računalnik. Nato, preden spremenite kakršne koli nastavitve UEFI, odprite terminal kot skrbnik v sistemu Windows in zaženite:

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

4. Če ste začasno ustavili BitLocker, zaženite Windows in ga [znova vklopite](#windows-and-bitlocker).

### Odpravljanje težav

| Težava | Rešitev |
|---|---|
| Preverjanje omenja module DKMS | Moduli DKMS so gonilniki, ki jih je vaš računalnik izdelal sam, Secure Boot pa takšnih ne more naložiti. Odstranite paket `-dkms`, ki ga navede, in njegovo ostalo mapo v `/var/lib/dkms` ali ga zamenjajte s podpisano različico Omarchy, na primer `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za krmilnike Xbox zaženite `omarchy install gaming xbox-controllers`. Podpisani gonilniki zahtevajo, da je `linux-omarchy` vaše edino jedro in da ni zadržano pred posodobitvami. |
| Manjka TPM 2.0 | V nastavitvah UEFI vklopite **TPM 2.0** (Intel PTT ali AMD fTPM). Če obstaja nastavitev banke PCR, izberite **SHA-256**. |
| IOMMU ni na voljo | V nastavitvah UEFI vklopite **Intel VT-d** ali **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Zaženite `sudo omarchy boot rebuild` in znova zaženite. |
| Napaka ključa `immutable` med vpisom | Vaša vdelana programska oprema je morda počistila samo en ključ. Če nastavljate z novimi ključi, uporabite možnost, ki počisti **vse** ključe Secure Boot. |
| Namestitev vas kar naprej prosi, naj počistite ključe, ali UEFI ponuja samo **Audit Mode** | Na prizadeti vdelani programski opremi Dell počistite vse ključe Secure Boot in v UEFI izberite **Audit Mode**. Na vdelani programski opremi XPS 13 DX13260 InsydeH2O (zavihek _Security_) nastavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, nato pod _Expert Key Management_ nastavite **Custom Mode** na **Enabled** in **Delete all Keys** na **YES** ter sprejmite potrditveno kodo, prikazano ob ponovnem zagonu. Uveljavljanje Secure Boot ostane izklopljeno, dokler je vdelana programska oprema v načinu Audit Mode. Zaženite Omarchy in odprite _Setup > Security > Secure Boot_. Izberite **Re-enroll Secure Boot keys**, če je ponujeno, nato potrdite **Enable Secure Boot now?** in sledite navodilom čarovnika za ponovni zagon. |
| `SecureBoot=0` po ponovnem zagonu | V nastavitvah UEFI vklopite **Secure Boot**. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**. |
| Napaka `extra signature` | Drugo orodje, kot je `sbctl sign`, je znova podpisalo zagonske datoteke sistema Omarchy. Zaženite `sudo omarchy boot secure status` in uporabite `sudo sbctl remove-file <path>` za vsako pot, navedeno v vrstici `sbctl tracking`. Če napaka navede jedro, ga znova namestite z `sudo pacman -S linux-omarchy`. Če navede nalagalnik, zaženite `sudo pacman -S systemd-boot-omarchy-signed`. Nato zaženite `sudo omarchy boot rebuild`. Ne uporabljajte `sbctl sign` na datotekah sistema Omarchy. |
| Ponastavitev na tovarniške nastavitve ali obnovitev posnetka zavrne zagon | Najprej [izklopite Secure Boot](#turn-off-secure-boot). |
