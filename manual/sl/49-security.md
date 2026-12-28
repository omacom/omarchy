# Varnost

Omarchy jemlje varnost izjemno resno. To naj bi bil operacijski sistem, ki ga lahko uporabljate za _Resnično delo_ v _resničnem svetu_, kjer izguba prenosnika ne sme povzročiti varnostne krize. Takoj po namestitvi, brez da bi morali kar koli nastaviti:

- **Trenutna slika ISO sistema Omarchy šifrira vaš sistem in datoteke.** Uporablja LUKS, standardno šifriranje diska v Linuxu. Vaše geslo za disk varuje vaše datoteke, če računalnik izgubite ali vam ga ukradejo. Starejše namestitve so bile morda nastavljene brez šifriranja.
- **Požarni zid je vklopljen.** Ves dohodni promet je blokiran, razen tistega malo, kar domače omrežje potrebuje. Glejte [požarni zid](#the-firewall).
- **Varnostni popravki prispejo hitro.** Arch, distribucija, na kateri temelji Omarchy, je sproti posodabljana distribucija, zato je popravek za vsako ranljivost na voljo takoj, ko je zapakiran. Zaženite `omarchy update` in ga imate.
- **Vaša programska oprema prihaja s kratkega seznama virov.** Glejte [od kod prihaja vaša programska oprema](#where-your-software-comes-from).

Preostanek tega poglavja opisuje, kaj lahko spremenite: svoja gesla, kdaj vas računalnik vpraša zanje, kako računalnik predati naprej in Secure Boot. Za prijavo s prstnim odtisom in FIDO2 glejte [strojno avtentikacijo](38-hardware-authentication.md).

## Spreminjanje gesel

Šifrirana namestitev ima dve gesli: eno ob zagonu odklene pogon, drugo je za prijavo in `sudo`. Namestitev ju nastavi enaki, _Posodobitev > Geslo_ v meniju Omarchy (`Super + Space`) pa spremeni obe hkrati, zato ostaneta enaki. Vpraša vas za trenutno geslo pogona, nato za novo, spremeni geslo pogona in nato nastavi vaše prijavno geslo, da se ujema.

- Na računalniku brez šifriranja pogona spremeni samo vaše prijavno geslo.
- Če je sprememba prekinjena, znova zaženite _Posodobitev > Geslo_. Vpraša vas za geslo, ki trenutno odklene pogon, dokonča spremembo in nastavi vaše prijavno geslo nanj.
- Če želite spremeniti geslo drugega šifriranega pogona, v terminalu zaženite `omarchy drive password`.

## Sudo brez gesla

Včasih želite, da `sudo` preneha spraševati, najpogosteje takrat, ko agent UI za vas opravlja daljši sklop sistemskega dela. _Nastavitev > Varnost > Sudo brez gesla_ to vklopi in ostane vklopljeno, tudi po ponovnih zagonih, dokler ga ne izklopite. Ves čas je ob drugih kazalnikih v zgornji vrstici opozorilna ikona, v večini tem rdeča. Kliknite jo ali znova zaženite ukaz, da sudo brez gesla izklopite. Iz terminala je to `omarchy security passwordless sudo`.

Če ukaz sporoči napako pri avtorizaciji ali čiščenju, jo odpravite, preden poskusite znova: napaka ne pomeni, da je sudo brez gesla izklopljen.

Pri tem imejte odprte oči: dokler je vklopljeno, lahko vse, kar teče kot vaš uporabnik, brez vprašanja naredi kar koli kot root. To je ves smisel in tudi vse tveganje.

## Zaklepanje diska

Na računalniku z varnostnim čipom TPM 2.0 _Nastavitev > Varnost > Zaklepanje diska_ veže vaš šifrirani disk na ta računalnik. Ob zagonu še vedno vtipkate isto geslo za disk, vendar deluje samo skupaj s čipom, zato nekdo, ki vzame disk ven ali ga kopira, ga ne more odpreti samo z geslom. Nova namestitev to običajno sama vklopi, kadar računalnik to podpira, na šifriranem disku, ki ste ga pripravili sami, pa pusti izklopljeno.

Vklop vam da obnovitveni ključ, razen če ga disk že ima. Shranite ga v svoj upravitelj gesel: odpre disk, če čip kdaj ponastavijo ali zamenjajo. Znova izberite Zaklepanje diska, da ga izklopite, kar morate narediti, preden disk prestavite v drug računalnik ali zamenjate matično ploščo. V terminalu enako naredi `omarchy security tpm`.

## Prijava brez gesla

Nekateri računalniki se morajo zagnati, ko ni nikogar, ki bi vtipkal geslo za disk: oddaljeni računalnik, domači strežnik ali računalnik, ki ste ga predali agentu. _Nastavitev > Varnost > Prijava brez gesla_ v zagonsko sliko vstavi ključ, ki odklene disk, zato se računalnik zažene naravnost na vaše namizje. Tudi prebujanje iz spanja vas preneha spraševati po geslu. Ostane vklopljeno, z opozorilno ikono v zgornji vrstici, dokler ne kliknete te ikone ali ga znova zaženete, da ga izklopite, kar odstrani ključ z diska.

Dokler je vklopljeno, šifriranje računalnika ne varuje več pred nekom, ki ga vzame: ključ potuje z njim. Vklopite ga samo za toliko časa, kolikor ga potrebujete. (Za nenadzorovano namestitev takih računalnikov glejte [nenadzorovane namestitve](06-unattended-installs.md).)

## Ključi SSH

Vsak računalnik s TPM, varnostnim čipom, vgrajenim v večino prenosnikov od leta 2016, ima lahko svoj ključ SSH, vezan na ta čip. Med vašimi računalniki se nikoli ne kopira nič tajnega, izguba prenosnika pa pomeni odstranitev enega ključa. Zaženite `omarchy security ssh key`, da vidite javni ključ tega računalnika. Prvič ga ustvari.

Ključ deluje brez gesla ali poziva, njegova datoteka pa je na katerem koli drugem računalniku neuporabna, zato je ni mogoče kopirati drugam in tam uporabiti. Program, ki na tem računalniku teče kot vi, ga lahko med delovanjem še vedno uporablja. Ključi TPM so ECDSA, ne Ed25519, kar GitHub in OpenSSH oba sprejemata.

Računalnik brez TPM, kot je Mac z Apple Silicon, od Omarchy ne dobi ključa. Prinesite svojega, z geslom.

Če želite ključ uporabljati med svojimi računalniki, se prijavite z `gh auth login`, da se v meniju SSH pokažeta Objavi in Prekliči.

1. Na vsakem računalniku izberite _Nastavitev > Varnost > SSH > Objavi ključ na GitHub_ ali zaženite `omarchy security ssh publish`. Ustvari ključ, če ga še ni, ga kopira in odpre stran GitHub za njegovo dodajanje. Poimenujte ga z imenom računalnika, da jih boste ločili. To vam omogoča tudi `git push` prek SSH.
2. Na računalniku, v katerega se želite prijaviti, izberite _Nastavitev > Varnost > SSH > Dovoli prijave_ in izberite, da svoje ključe prenesete z GitHuba.
3. Ko dodate ali upokojite računalnik, na tistih, v katere se prijavljate, izberite _Nastavitev > Varnost > SSH > Sinhroniziraj ključe z GitHuba_ (ali zaženite `omarchy security ssh sync`). Doda ključe, objavljene od takrat, in odstrani tiste, ki ste jih izbrisali z GitHuba. Ključi, ki ste jih dodali ročno, ostanejo pri miru. Vsak račun je pripet na svoj ID računa GitHub, zato sinhronizacija zavrne, namesto da bi spustila ključe nekoga drugega, če bi ta kdaj prevzel vaše uporabniško ime. Po preimenovanju svojega računa sinhronizirajte novo ime.

Če želite računalnik upokojiti ali odrezati tistega, ki ste ga izgubili, izberite _Nastavitev > Varnost > SSH > Prekliči ključ na GitHubu_ (ali zaženite `omarchy security ssh revoke`). Odpre stran GitHub z vašimi ključi in pokaže prstni odtis tega računalnika, da lahko izbrišete pravega, nato sinhronizirajte kot v 3. koraku. Če izbrišete zadnji ključ na svojem računu GitHub, sinhronizacija zavrne, namesto da bi vas zaklenila ven, zato njegovo vrstico `github:` iz `~/.ssh/authorized_keys` odstranite ročno.

Če imajo vsi ključi na sinhroniziranem računu že lokalne omejitve SSH, sinhronizacija zabeleži njegov ID računa GitHub v komentar `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstranite ta komentar, da prenehate sinhronizirati in obdržite svoje omejene ključe.

GitHub odstrani ključe, ki z njim niso bili uporabljeni eno leto. Računalnik, ki se prijavlja samo v vaše druge računalnike, bo na ta način odpadel, naslednja sinhronizacija pa mu odstrani dostop.

## Agent SSH

Na računalniku s TPM Omarchy takoj po namestitvi poganja agenta SSH: agenta TPM, ki hrani ključ tega računalnika. Drugi ključi, ki jih dodate z `ssh-add`, gredo naprej do lastnega agenta OpenSSH za njim, zato en agent streže obema, vi pa geslo ključa vtipkate enkrat na prijavo.

Če ste prej nastavili starejšega agenta gcr, ga je Omarchy pustil pri miru. Izberite _Nastavitev > Varnost > SSH > Preklopi na TPM_, da se preselite, nato se odjavite in znova prijavite. Ustvari ključ tega računalnika in če `~/.ssh/config` pošilja ssh na gcr, to vrstico usmeri na agenta TPM, staro datoteko pa obdrži kot `~/.ssh/config.bak`. Po vsaki prijavi zaženite `ssh-add path/to/private-key`, da odklenete ključ, ki ga je gcr včasih odklenil iz vaše shrambe ključev.

Če za SSH uporabljate 1Password, njegova vrstica `IdentityAgent` v `~/.ssh/config` pošilja ssh mimo ključa tega računalnika in `omarchy security ssh key` to pove. Odstranite to vrstico, da uporabite ključ TPM, ali obdržite oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokaže, kako omogočiti agentu TPM, da doseže tudi ključe 1Password.

## Požarni zid

Požarni zid je privzeto vklopljen in blokira ves dohodni promet, z nekaj izjemami:

| Dovoljena dohodna povezava | Zakaj |
| --- | --- |
| Vrata 53317 | Deljenje datotek [LocalSend](https://localsend.org/) |
| Multicast DNS (vrata 5353) | Omogoča, da tiskalniki in druge naprave v vašem omrežju najdejo druga drugo. Tam tudi oznanja ime vašega računalnika. |
| Ping, DHCP in odkrivanje UPnP | Standardne dovoljene povezave UFW, vključno s pridobivanjem naslova od vašega usmerjevalnika |
| Poizvedbe DNS iz vsebnikov Docker | Sprejeto samo na naslovu mosta Docker (172.17.0.1), lastnem razreševalniku računalnika, iz zasebnih obsegov naslovov, ki jih Docker daje svojim vsebnikom |

Še dve stvari sta zaklenjeni, za kateri bi morda pričakovali, da sta odprti:

- **SSH je izklopljen**, dokler ga ne vklopite prek _Nastavitev > Varnost > SSH > Dovoli prijave_, kar avtorizira vaš ključ SSH, izklopi prijave z geslom in šele nato odpre vrata 22 (omejena hitrost proti surovemu vsiljevanju). _Ustavi prijave_ v istem meniju ga znova izklopi.
- **Docker ne more po nesreči odpreti vrat svetu.** Omarchy uporablja nastavitev [ufw-docker](https://github.com/chaifeng/ufw-docker), da vaši vsebniki niso izpostavljeni.

## Od kod prihaja vaša programska oprema

Privzeto se Omarchy zanaša samo na pakete iz Archovih lastnih repozitorijev core/extra/multilib (na računalnikih ARM repozitorijev Arch Linux ARM) in svojega repozitorija paketov Omarchy. Programsko opremo lahko namestite iz AUR, vendar osnovna namestitev tega ne naredi. Samo nekaj izbirnih namestitev, kot so brskalniki drugih ponudnikov, vleče iz AUR.

Distribucijska infrastruktura Omarchy (slike ISO, paketi Omarchy, ogledalo Arch) gostuje na CDN Cloudflare, za njegovo zaščito pred DDoS, kar jo ohranja na voljo. Vse je podpisano, glejte [ključe za podpisovanje](#signing-keys).

## Predaja računalnika, ki ste ga že uporabljali

Če svoj računalnik predajate nekomu drugemu, vam ga ni treba znova namestiti. Zaženite _Odstrani > Ponastavitev na tovarniške nastavitve_ v meniju Omarchy, vtipkajte `reset` za potrditev, vnesite geslo za šifriranje pogona, če vas vpraša, in znova zaženite.

To izbriše vsak uporabniški račun in vse v `/home`, zavrže vse pakete in sistemske spremembe, ki ste jih naredili od namestitve, in počisti identiteto računalnika: omrežne povezave, gostiteljske ključe in vse. Kar se znova zažene, je čarovnik za nastavitev s prvega zagona, pripravljen, da novi lastnik vnese svoje ime in geslo, ki odklene tudi pogon, če je šifriran.

Tri stvari, ki jih morate vedeti vnaprej:

- Deluje tako, da obnovi osnovni [posnetek](48-system-snapshots.md), ki ga naredi namestitveni program, zato je na voljo samo na računalnikih, nameščenih s slike ISO Omarchy.
- Ponastavitev na tovarniške nastavitve ni varno brisanje. Na nešifriranem pogonu izbriše vaše datoteke, na šifriranem pa spremeni geslo, ne da bi znova šifrirala, kar je bilo tam. Če so bili podatki občutljivi, pred ponovno namestitvijo in predajo računalnika uporabite postopek varnega brisanja proizvajalca pogona.
- Če ste vklopili Secure Boot, ga [izklopite](#turn-off-secure-boot) pred ponastavitvijo. Računalnik, ki je bil zaradi Secure Boota prestavljen na systemd-boot, se vrne na svoj izvirni zagonski nalagalnik, zato njegov naslednji lastnik Secure Boot nastavi od začetka.

## Ključi za podpisovanje

Vsaka slika ISO in paket Omarchy je podpisana, zato lahko preverite, da je to, kar ste prenesli, to, kar je Omarchy objavil. Javni ključ za vse podpise slik ISO in pakete repozitorija Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([preverite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Vsebuje ga tudi paket `omarchy/omarchy-keyring` in tako vsaka prihodnja sprememba ključa doseže vaš računalnik.

Podpis za vsako izdajo ISO najdete tako, da njenemu URL-ju dodate `.sig`, na primer `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ali `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Slike ISO kitajske izdaje se namesto tega začnejo z `omarchy-cn`, na primer `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot poskrbi, da vaš računalnik pred zagonom preveri, ali sta zagonski nalagalnik (majhen program, ki zažene Omarchy) in jedro podpisana, zato se ob zagonu ne more naložiti nič prirejenega. Za vsakodnevno uporabo ga ne potrebujete, nekatere igre pa ga, na primer [Fortnite](23-gaming.md#fortnite).

Deluje na večini računalnikov Intel in AMD ter na računalnikih UEFI ARM64 s TPM 2.0, ARM SMMU in podpisanim jedrom ARM64 (`linux-omarchy-efi-signed`, na primer podprti prenosniki Snapdragon). Ni na voljo na Macih, Raspberry Pi, Steam Decku ali računalnikih ARM brez TPM 2.0 ali upravljanja ključev UEFI Secure Boot.

Najlažje ga nastavite z _Nastavitev > Varnost > Secure Boot_ v meniju Omarchy (`Super + Space`), ki vas vodi skozi nastavitev in se po vsakem ponovnem zagonu znova odpre. Če tega menijskega elementa ni, Secure Boot na tej namestitvi ni na voljo. Spodnji koraki so ista stvar, narejena ročno. Na ploščah MSI preverite tudi prednastavitev vdelane programske opreme v 4. koraku v [Vklop Secure Boota](#turn-on-secure-boot).

Več korakov se zgodi v vaših nastavitvah UEFI, zaslonu za nastavitev vdelane programske opreme, ki se je včasih imenoval BIOS. `systemctl reboot --firmware-setup` znova zažene naravnost vanj.

### Preden začnete

Vedite, čemu se odpoveste:

- Hibernacija ne deluje, dokler je Secure Boot vklopljen.
- Nekaterih starejših posnetkov ni mogoče obnoviti.

Nato preverite vsako od teh:

- **Windows z BitLockerjem?** [Začasno ustavite BitLocker](#windows-and-bitlocker), preden karkoli spremenite v nastavitvah UEFI.
- **Posodobljeno?** Zaženite `omarchy update` in znova zaženite, če vas prosi.
- **TPM 2.0 in IOMMU vklopljena?** V nastavitvah UEFI vklopite **TPM 2.0**, varnostni čip v vašem računalniku (pogosto imenovan Intel PTT ali AMD fTPM), in **IOMMU**, ki ograjuje, kaj lahko naprave dosežejo v pomnilniku (Intel VT-d ali AMD-Vi).
- **Ali lahko počistite ključe Secure Boot?** Vaše nastavitve UEFI vam morajo to dovoljevati. Nekateri prenosniki, kot so številni Razer Blade, tega ne dovoljujejo in Secure Boota še ne morejo uporabljati.
- **Še vedno na Limine z diskom MBR?** Preden lahko Omarchy preklopi na systemd-boot za Secure Boot, mora disk, na katerem je vaša sistemska particija EFI, uporabljati GPT. Preklop se ustavi, preden naredi spremembe, če najde MBR (`dos`).
- **Kateri zagonski nalagalnik?** Zaženite `omarchy boot backend`. Če pove `limine`, morate uporabiti meni namesto spodnjih korakov, ker najprej prestavi vaš računalnik na systemd-boot, zagonski nalagalnik, ki ga Secure Boot potrebuje. To zahteva dva ponovna zagona in tega ni mogoče razveljaviti. Prestavitev izbriše vaše starejše posnetke, Windows pa lahko odpade z zagonskega menija, zato se pred začetkom prepričajte, da lahko lastni zagonski meni vašega računalnika zažene Windows.

### Vklop Secure Boota

1. Preverite, ali je vaš računalnik pripravljen.

   ```bash
   sudo omarchy boot secure --check
   ```

   Če ne izpiše nič, ste pripravljeni. Če sporoči težavo, jo odpravite (glejte [Odpravljanje težav](#troubleshooting)) in znova zaženite preverjanje.

2. Če ste Omarchy Secure Boot že nastavili in obdržali njegove ključe ali svoje ključe upravljate s `sbctl`, preskočite na 3. korak. Če se zanašate na druge ključe Secure Boot po meri, se tukaj ustavite in se posvetujte s tistim, ki te ključe upravlja. Njihovo brisanje lahko drugemu operacijskemu sistemu prepreči zagon. Sicer se znova zaženite v nastavitve UEFI s `systemctl reboot --firmware-setup`, počistite vse ključe Secure Boot, kot je prikazano v spodnji tabeli, nato shranite in zaprite.

3. Nazaj v Omarchy vpišite ključe Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 se znova zaženite naravnost v nastavitve UEFI s `systemctl reboot --firmware-setup` in nastavite **Secure Boot** na **Enabled**, preden zaženete Omarchy. Ob prvem zagonu neposredno po **Clear All Secure Boot Keys** lahko vdelana programska oprema HP enkrat izbriše na novo vpisane ključe (tudi ob neposrednem vstopu v UEFI); če UEFI še vedno pokaže **Platform Key: Not Enrolled**, zaprite brez shranjevanja, znova vpišite še enkrat, nato v UEFI omogočite **Secure Boot**. Na drugih modelih se znova zaženite običajno.

4. Večina računalnikov po tem Secure Boot sama vklopi. Če vaš tega ne naredi, ga vklopite v nastavitvah UEFI. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**.

   Na ploščah MSI, če imajo vaše nastavitve UEFI možnost **Secure Boot Preset**, se prepričajte, da je nastavljena na **Maximum Security**, tudi če se je Secure Boot vklopil samodejno. To naredite, preden nadaljujete BitLocker, če ste ga začasno ustavili. Prednastavitev **Hardware/OS Compatibility** lahko dovoli zagonske komponente, ki ne prestanejo preverjanja podpisa.

5. Preverite, da deluje. Vsaka vrstica mora povedati `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Če ste začasno ustavili BitLocker, se zaženite v Windows in ga [znova vklopite](#windows-and-bitlocker).

### Brisanje ključev Secure Boot

Izberite možnost, ki počisti **vse** ključe. Ne izberite **Restore Factory Keys**, **Reset All Keys** ali **Reset BIOS Defaults**. Imena menijev se med modeli razlikujejo, zato preverite priročnik svojega računalnika, če ga ne najdete.

| Znamka | Kje to najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogočite **Custom Mode**, nato **Delete All Keys**. Pustite Custom Mode vklopljen. Na modelih z menijem _Security_ InsydeH2O (kot je XPS 13 DX13260) nastavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, nato pod _Expert Key Management_ omogočite **Custom Mode** in nastavite **Delete all Keys** na **YES**; sprejmite vsako potrditveno kodo, prikazano ob ponovnem zagonu. Glejte [Odpravljanje težav](#troubleshooting). Če zaslon po tem ob zagonu na namiznem računalniku z grafično kartico ostane črn, monitor priključite namesto tega na matično ploščo. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na nekaterih modelih **Reset to Setup Mode** ne počisti vseh. |
| **ASUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, izklopite **Provision Factory Default Keys**, nato _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Reset to Setup Mode_. Odgovorite ne, če ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ali _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, nato potrdite ob ponovnem zagonu. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Pustite **Enforce Secure Boot** vklopljen. |

### Windows in BitLocker

BitLocker je šifriranje diska v Windows in lahko zahteva svoj obnovitveni ključ, ko se zagonska nastavitev spremeni. Zato, če uporabljate tudi Windows z BitLockerjem, ga med nastavljanjem Secure Boota začasno ustavite. (Začasna ustavitev tukaj zadostuje. Namestitev Omarchy ob Windows je drugačna: za to mora biti BitLocker [popolnoma izklopljen](04-dual-boot-install.md#bitlocker).)

Najprej svoj 48-mestni obnovitveni ključ shranite nekje drugje, ne na tem računalniku. Nato, preden spremenite katere koli nastavitve UEFI, v Windows odprite terminal kot skrbnik in zaženite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ko ste pripravljeni BitLocker znova vklopiti, zaženite Windows iz lastnega zagonskega menija svojega računalnika in to zaženite v skrbniškem terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Izklop Secure Boota

1. Če uporabljate Windows z BitLockerjem, ga najprej [začasno ustavite](#windows-and-bitlocker).
2. Znova se zaženite v nastavitve UEFI s `systemctl reboot --firmware-setup` in nastavite **Secure Boot** na **Disabled**.
3. Nazaj v Omarchy zaženite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Če ste začasno ustavili BitLocker, se zaženite v Windows in ga [znova vklopite](#windows-and-bitlocker).

### Odpravljanje težav

| Težava | Rešitev |
|---|---|
| Preverjanje omenja module DKMS | Moduli DKMS so gonilniki, ki jih je vaš računalnik zgradil sam, in Secure Boot jih ne more naložiti. Odstranite paket `-dkms`, ki ga imenuje, in njegovo preostalo mapo v `/var/lib/dkms` ali ga zamenjajte s podpisano različico Omarchy, kot je `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za krmilnike Xbox zaženite `omarchy install gaming xbox-controllers`. Podpisani gonilniki potrebujejo, da je `linux-omarchy` vaše edino jedro in da ni zadržano pred posodobitvami. |
| TPM 2.0 manjka | V nastavitvah UEFI vklopite **TPM 2.0** (Intel PTT ali AMD fTPM). Če obstaja nastavitev za banko PCR, izberite **SHA-256**. |
| IOMMU ni na voljo | V nastavitvah UEFI vklopite **Intel VT-d** ali **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Zaženite `sudo omarchy boot rebuild` in znova zaženite. |
| Napaka `immutable` pri ključu med vpisom | Vaša vdelana programska oprema je morda počistila samo en ključ. Če nastavljate z novimi ključi, uporabite možnost, ki počisti **vse** ključe Secure Boot. |
| Nastavitev vas nenehno prosi, da počistite ključe, ali UEFI ponuja samo **Audit Mode** | Na prizadeti vdelani programski opremi Dell počistite vse ključe Secure Boot in v UEFI izberite **Audit Mode**. Na vdelani programski opremi XPS 13 DX13260 InsydeH2O (zavihek _Security_) nastavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, nato pod _Expert Key Management_ nastavite **Custom Mode** na **Enabled** in **Delete all Keys** na **YES** ter sprejmite potrditveno kodo, prikazano ob ponovnem zagonu. Uveljavljanje Secure Boota ostane izklopljeno, dokler je vdelana programska oprema v Audit Mode. Zaženite Omarchy in odprite _Nastavitev > Varnost > Secure Boot_. Izberite **Re-enroll Secure Boot keys**, če je ponujeno, nato potrdite **Enable Secure Boot now?** in sledite navodilom čarovnika za ponovni zagon. |
| `SecureBoot=0` po ponovnem zagonu | V nastavitvah UEFI vklopite **Secure Boot**. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**. |
| Napaka `extra signature` | Drugo orodje, kot je `sbctl sign`, je znova podpisalo zagonske datoteke Omarchy. Zaženite `sudo omarchy boot secure status` in uporabite `sudo sbctl remove-file <path>` za vsako pot, navedeno v vrstici `sbctl tracking`. Če napaka imenuje jedro, ga znova namestite s `sudo pacman -S linux-omarchy`. Če imenuje nalagalnik, zaženite `sudo pacman -S systemd-boot-omarchy-signed`. Nato zaženite `sudo omarchy boot rebuild`. Na datotekah Omarchy ne uporabljajte `sbctl sign`. |
| Ponastavitev na tovarniške nastavitve ali obnovitev posnetka zavrne zagon | Najprej [izklopite Secure Boot](#turn-off-secure-boot). |
