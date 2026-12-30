# Varnost

Omarchy varnost jemlje izjemno resno. Ta operacijski sistem je namenjen opravljanju _Resničnega Dela_ v _Resničnem Svetu_, kjer izguba prenosnika ne sme povzročiti varnostne krize. Že takoj po namestitvi, brez kakršnega koli vašega nastavljanja:

- **Trenutni ISO Omarchy šifrira vaš sistem in datoteke.** Uporablja LUKS, standardno šifriranje diska v Linuxu. Geslo za disk varuje vaše datoteke, če računalnik izgubite ali vam ga ukradejo. Starejše namestitve so bile morda nastavljene brez šifriranja.
- **Požarni zid je vklopljen.** Ves dohodni promet je blokiran, razen tistega malo, ki ga domače omrežje potrebuje. Glejte [požarni zid](#the-firewall).
- **Varnostni popravki prispejo hitro.** Arch, distribucija, na kateri temelji Omarchy, je sproti posodabljana distribucija, zato je popravek za vsako ranljivost na voljo takoj, ko je zapakiran. Zaženite `omarchy update` in ga imate.
- **Vaša programska oprema prihaja s kratkega seznama virov.** Glejte [od kod prihaja vaša programska oprema](#where-your-software-comes-from).

Preostanek tega poglavja opisuje, kaj lahko spremenite: vaša gesla, kdaj jih naprava zahteva, kako napravo predati naprej in Secure Boot. Za prijavo s prstnim odtisom in FIDO2 glejte [strojno preverjanje pristnosti](38-hardware-authentication.md).

## Spreminjanje gesel

Šifrirana namestitev ima dve gesli: eno ob zagonu odklene pogon, drugo je za prijavo in `sudo`. Namestitev ju nastavi na isto, _Update > Password_ v meniju Omarchy (`Super + Space`) pa spremeni obe skupaj, tako da ostaneta enaki. Zahteva trenutno geslo za pogon, nato novo, spremeni geslo pogona in nato vašemu prijavnemu geslu nastavi isto vrednost.

- Na napravi brez šifriranja pogona spremeni samo vaše prijavno geslo.
- Če je sprememba prekinjena, znova zaženite _Update > Password_. Zahteva geslo, ki pogon odklene zdaj, dokonča spremembo in vaše prijavno geslo nastavi nanj.
- Za spremembo gesla drugega šifriranega pogona v terminalu zaženite `omarchy drive password`.

## sudo brez gesla

Včasih želite, da `sudo` neha zahtevati geslo, najpogosteje takrat, ko AI agent za vas opravlja dolgo sistemsko delo. _Setup > Security > Passwordless Sudo_ to vklopi in ostane vklopljeno, tudi čez ponovne zagone, dokler ga ne izklopite. Ikona z opozorilom, v večini tem rdeča, je ves čas ob drugih kazalnikih v zgornji vrstici. Kliknite jo ali znova zaženite ukaz, da sudo brez gesla izklopite. Iz terminala je to `omarchy security passwordless sudo`.

Če ukaz poroča o napaki pri pooblastilu ali čiščenju, jo odpravite, preden poskusite znova: napaka ne pomeni, da je sudo brez gesla izklopljen.

Pri tem imejte odprte oči: medtem ko je vklopljeno, lahko vse, kar teče kot vaš uporabnik, brez vprašanja naredi kar koli kot root. To je ves smisel in to je tudi vse tveganje.

## Zaklepanje diska

Na računalniku z varnostnim čipom TPM 2.0 _Setup > Security > Disk Lock_ vaš šifrirani disk veže na ta računalnik. Ob zagonu še vedno vtipkate isto geslo za disk, vendar deluje samo skupaj s čipom, zato nekdo, ki disk vzame ven ali ga kopira, ga ne more odpreti samo z geslom. Nova namestitev to običajno sama vklopi, kadar računalnik to podpira, na šifriranem disku, ki ste ga pripravili sami, pa pusti izklopljeno.

Vklop vam da obnovitveni ključ, razen če ga disk že ima. Shranite ga v upravitelja gesel: odpre disk, če čip kdaj ponastavijo ali zamenjajo. Znova izberite Disk Lock, da ga izklopite, kar naredite, preden disk premaknete v drug računalnik ali zamenjate matično ploščo. V terminalu enako naredi `omarchy security tpm`.

## Prijava brez gesla

Nekatere naprave se morajo zagnati, ko ni nikogar, ki bi vtipkal geslo za disk: oddaljena naprava, domači strežnik ali naprava, ki ste jo predali agentu. _Setup > Security > Passwordless Login_ v zagonsko sliko vstavi ključ, ki odklene disk, zato se naprava zažene naravnost na vaše namizje. Tudi prebujanje iz spanja neha zahtevati vaše geslo. Ostane vklopljeno, z ikono z opozorilom v zgornji vrstici, dokler ne kliknete te ikone ali ga znova ne zaženete, da ga izklopite, kar odstrani ključ z diska.

Medtem ko je vklopljeno, šifriranje naprave ne varuje več pred nekom, ki jo vzame: ključ potuje z njo. Vklopite ga samo za toliko časa, kolikor ga potrebujete. (Za nenadzorovane namestitve takšnih naprav glejte [nenadzorovane namestitve](06-unattended-installs.md).)

## Ključi SSH

Vsak računalnik s TPM, varnostnim čipom, vgrajenim v večino prenosnikov od leta 2016, ima lahko svoj ključ SSH, vezan na ta čip. Med vašimi računalniki se nikoli ne kopira nič tajnega, izguba prenosnika pa pomeni odstranitev enega ključa. Zaženite `omarchy security ssh key`, da vidite javni ključ tega računalnika. Prvič ga ustvari.

Ključ deluje brez geselne fraze ali poziva, njegova datoteka pa je na kateri koli drugi napravi neuporabna, zato ga ni mogoče kopirati drugam in tam uporabiti. Program, ki na tem računalniku teče kot vi, ga lahko med delovanjem še vedno uporablja. Ključi TPM so ECDSA, ne Ed25519, kar GitHub in OpenSSH oba sprejemata.

Računalnik brez TPM, na primer Mac z Apple Silicon, od Omarchy ne dobi ključa. Prinesite svojega, z geselno frazo.

Za uporabo ključa med vašimi računalniki se prijavite z `gh auth login`, da v meniju SSH pokažete Publish in Revoke.

1. Na vsakem računalniku izberite _Setup > Security > SSH > Publish Key to GitHub_ ali zaženite `omarchy security ssh publish`. Ustvari ključ, če ga še ni, ga kopira in odpre GitHubovo stran za njegovo dodajanje. Poimenujte ga z imenom računalnika, da jih ločite med seboj. To vam omogoča tudi `git push` prek SSH.
2. Na računalniku, v katerega se želite prijaviti, izberite _Setup > Security > SSH > Allow Logins_ in izberite, da svoje ključe vzamete z GitHuba.
3. Ko računalnik dodate ali umaknete, na tistih, v katere se prijavljate, izberite _Setup > Security > SSH > Sync Keys from GitHub_ (ali zaženite `omarchy security ssh sync`). Doda ključe, objavljene od takrat, in odstrani tiste, ki ste jih izbrisali z GitHuba. Ključi, ki ste jih dodali ročno, ostanejo nedotaknjeni. Vsak račun je pripet na svoj ID računa GitHub, zato sinhronizacija zavrne, namesto da bi spustila noter njihove ključe, če nekdo drug kdaj prevzame vaše uporabniško ime. Po preimenovanju svojega računa sinhronizirajte novo ime.

Če želite računalnik umakniti ali odrezati tistega, ki ste ga izgubili, izberite _Setup > Security > SSH > Revoke Key on GitHub_ (ali zaženite `omarchy security ssh revoke`). Odpre GitHubovo stran vaših ključev in pokaže prstni odtis tega računalnika, da lahko izbrišete pravega, nato sinhronizirajte kot v 3. koraku. Če izbrišete zadnji ključ na svojem računu GitHub, sinhronizacija zavrne, namesto da bi vas zaklenila ven, zato njegovo vrstico `github:` iz `~/.ssh/authorized_keys` odstranite ročno.

Če ima vsak ključ na sinhroniziranem računu že lokalne omejitve SSH, sinhronizacija zapiše njegov ID računa GitHub v komentar `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstranite ta komentar, da prenehate sinhronizirati in hkrati obdržite svoje omejene ključe.

GitHub odstrani ključe, ki z njim niso bili uporabljeni eno leto. Računalnik, ki se prijavlja samo v vaše druge računalnike, bo na ta način odpadel, naslednja sinhronizacija pa mu odstrani dostop.

## Agent SSH

Na računalniku s TPM Omarchy že takoj poganja agenta SSH: agenta TPM, ki drži ključ tega računalnika. Drugi ključi, ki jih dodate s `ssh-add`, gredo naprej do OpenSSHjevega lastnega agenta za njim, zato en agent streže oba, geselno frazo ključa pa vtipkate enkrat na prijavo.

Če ste prej nastavili starejšega agenta gcr, ga je Omarchy pustil pri miru. Izberite _Setup > Security > SSH > Switch to TPM_, da preklopite, nato se odjavite in znova prijavite. Ustvari ključ tega računalnika, in če `~/.ssh/config` ssh pošilja k gcr, to vrstico usmeri na agenta TPM, staro datoteko pa obdrži kot `~/.ssh/config.bak`. Po vsaki prijavi zaženite `ssh-add path/to/private-key`, da odklenete ključ, ki ga je gcr včasih odklenil iz vaše shrambe ključev.

Če za SSH uporabljate 1Password, njegova vrstica `IdentityAgent` v `~/.ssh/config` ssh pošlje mimo ključa tega računalnika in `omarchy security ssh key` vam to pove. To vrstico odstranite, da uporabite ključ TPM, ali obdržite oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokaže, kako poskrbeti, da agent TPM doseže tudi ključe 1Password.

## Požarni zid

Požarni zid je privzeto vklopljen in blokira ves dohodni promet, z nekaj izjemami:

| Dovoljeno noter | Zakaj |
| --- | --- |
| Vrata 53317 | Deljenje datotek z [LocalSend](https://localsend.org/) |
| Multicast DNS (vrata 5353) | Omogoča tiskalnikom in drugim napravam v vašem omrežju, da se najdejo. Tam objavi tudi ime vašega računalnika. |
| Ping, DHCP in odkrivanje UPnP | Standardne dovoljbe UFW, vključno s pridobivanjem naslova od usmerjevalnika |
| Poizvedbe DNS iz vsebnikov Docker | Sprejete samo na naslovu mostu Docker (172.17.0.1), lastnem razreševalniku računalnika, iz obsegov zasebnih naslovov, ki jih Docker daje svojim vsebnikom |

Še dve stvari sta zaklenjeni, za kateri bi morda pričakovali, da sta odprti:

- **SSH je izklopljen**, dokler ga ne vklopite prek _Setup > Security > SSH > Allow Logins_, kar pooblasti vaš ključ SSH, izklopi prijave z geslom in šele nato odpre vrata 22 (z omejitvijo hitrosti proti silovitemu ugibanju). _Stop Logins_ v istem meniju ga znova izklopi.
- **Docker ne more po nesreči odpreti vrat svetu.** Omarchy uporablja nastavitev [ufw-docker](https://github.com/chaifeng/ufw-docker), da vaši vsebniki ostanejo neizpostavljeni.

## Od kod prihaja vaša programska oprema

Omarchy privzeto sloni samo na paketih iz Archovih lastnih repozitorijev core/extra/multilib (na napravah ARM iz repozitorijev Arch Linux ARM) in iz svojega lastnega Omarchy Package Repository. Programsko opremo lahko namestite iz AUR, vendar osnovna namestitev tega ne počne. Samo nekaj izbirnih namestitev, na primer brskalniki tretjih strani, vleče iz AUR.

Distribucijska infrastruktura Omarchy (ISO-ji, paketi Omarchy, ogledalo Arch) gostuje na CDN Cloudflare, za njegovo zaščito DDoS, ki jo ohranja na voljo. Vse je podpisano, glejte [podpisne ključe](#signing-keys).

## Predaja naprave, ki ste jo že uporabljali

Če svojo napravo predajate nekomu drugemu, je ni treba znova namestiti. V meniju Omarchy zaženite _Remove > Factory Reset_, vtipkajte `reset` za potrditev, vnesite geslo za šifriranje pogona, če vas vpraša, in znova zaženite.

To izbriše vsak uporabniški račun in vse v `/home`, zavrže vse pakete in sistemske spremembe, ki ste jih naredili od namestitve, in počisti identiteto naprave: omrežne povezave, gostiteljske ključe in vse drugo. Kar se znova zažene, je čarovnik za nastavitev s prvega zagona, pripravljen, da novi lastnik vnese svoje ime in geslo, ki odklene tudi pogon, če je šifriran.

Pred tem morate vedeti tri stvari:

- Deluje tako, da obnovi osnovni [posnetek](48-system-snapshots.md), ki ga naredi namestitveni program, zato je na voljo samo na napravah, nameščenih iz ISO Omarchy.
- Ponastavitev na tovarniške nastavitve ni varno brisanje. Na nešifriranem pogonu izbriše vaše datoteke, na šifriranem pa spremeni geslo, ne da bi znova šifriral, kar je bilo tam. Če so bili podatki občutljivi, pred ponovno namestitvijo in predajo naprave uporabite postopek varnega brisanja proizvajalca pogona.
- Če ste vklopili Secure Boot, ga pred ponastavitvijo [izklopite](#turn-off-secure-boot). Naprava, ki je bila zaradi Secure Boot premaknjena na systemd-boot, se vrne na prvotni zagonski nalagalnik, zato njen naslednji lastnik Secure Boot nastavi od začetka.

## Podpisni ključi

Vsak ISO in paket Omarchy je podpisan, zato lahko preverite, da je to, kar ste prenesli, to, kar je Omarchy objavil. Javni ključ za vse podpise ISO in pakete iz repozitorija Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([preverite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Vsebuje ga tudi paket `omarchy/omarchy-keyring`, ki je način, kako vsaka prihodnja sprememba ključa doseže vašo napravo.

Podpis za vsako izdajo ISO najdete tako, da njenemu URL-ju dodate `.sig`, na primer `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ali `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-ji kitajske izdaje se namesto tega začnejo z `omarchy-cn`, na primer `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot poskrbi, da vaš računalnik pred zagonom preveri, ali sta zagonski nalagalnik (majhen program, ki zažene Omarchy) in jedro podpisana, zato se ob zagonu ne more naložiti nič prirejenega. Za vsakdanjo uporabo ga ne potrebujete, nekatere igre pa ga, na primer [Fortnite](23-gaming.md#fortnite).

Deluje na večini osebnih računalnikov Intel in AMD ter na napravah UEFI ARM64 s TPM 2.0, ARM SMMU in podpisanim jedrom ARM64 (`linux-omarchy-efi-signed`, na primer podprti prenosniki Snapdragon). Ni na voljo na Macih, Raspberry Pi, Steam Decku ali napravah ARM brez TPM 2.0 ali upravljanja ključev UEFI Secure Boot.

Najlažji način nastavitve je _Setup > Security > Secure Boot_ v meniju Omarchy (`Super + Space`), ki vas vodi skozi nastavitev in se po vsakem ponovnem zagonu znova odpre. Če te postavke menija ni, Secure Boot na tej namestitvi ni na voljo. Spodnji koraki so ista stvar, opravljena ročno. Na ploščah MSI preverite tudi prednastavitev vdelane programske opreme v 4. koraku razdelka [Vklop Secure Boot](#turn-on-secure-boot).

Več korakov se zgodi v vaših nastavitvah UEFI, zaslonu za nastavitev vdelane programske opreme, ki se je včasih imenoval BIOS. `systemctl reboot --firmware-setup` znova zažene naravnost vanj.

### Preden začnete

Vedite, čemu se odpoveste:

- Mirovanje ne deluje, medtem ko je Secure Boot vklopljen.
- Nekaterih starejših posnetkov ni mogoče obnoviti.

Nato preverite vsako od teh stvari:

- **Windows z BitLocker?** Preden karkoli spremenite v nastavitvah UEFI, [začasno zaustavite BitLocker](#windows-and-bitlocker).
- **Posodobljeno?** Zaženite `omarchy update` in znova zaženite, če vas k temu pozove.
- **TPM 2.0 in IOMMU vklopljena?** V nastavitvah UEFI vklopite **TPM 2.0**, varnostni čip v vašem računalniku (pogosto imenovan Intel PTT ali AMD fTPM), in **IOMMU**, ki omejuje, do česa lahko naprave dosežejo v pomnilniku (Intel VT-d ali AMD-Vi).
- **Ali lahko počistite ključe Secure Boot?** Vaše nastavitve UEFI vam morajo to omogočati. Nekateri prenosniki, na primer številni Razer Blade, tega ne omogočajo in Secure Boot še ne morejo uporabljati.
- **Še vedno na Limine z diskom MBR?** Preden lahko Omarchy za Secure Boot preklopi na systemd-boot, mora disk, na katerem je vaša sistemska particija EFI, uporabljati GPT. Preklop se ustavi, preden naredi spremembe, če najde MBR (`dos`).
- **Kateri zagonski nalagalnik?** Zaženite `omarchy boot backend`. Če pove `limine`, morate uporabiti meni namesto spodnjih korakov, ker najprej premakne vaš računalnik na systemd-boot, zagonski nalagalnik, ki ga Secure Boot potrebuje. To zahteva dva ponovna zagona in tega ni mogoče razveljaviti. Premik izbriše vaše starejše posnetke, Windows pa lahko odpade iz zagonskega menija, zato se pred začetkom prepričajte, da lahko lastni zagonski meni vašega računalnika zažene Windows.

### Vklop Secure Boot

1. Preverite, ali je vaš računalnik pripravljen.

   ```bash
   sudo omarchy boot secure --check
   ```

   Če ne izpiše ničesar, ste pripravljeni. Če poroča o težavi, jo odpravite (glejte [Odpravljanje težav](#troubleshooting)) in preverjanje zaženite znova.

2. Če ste Omarchy Secure Boot že nastavili in obdržali njegove ključe ali svoje ključe upravljate s `sbctl`, preskočite na 3. korak. Če se zanašate na druge ključe Secure Boot po meri, se tukaj ustavite in se posvetujte s tistim, ki te ključe upravlja. Njihova sprememba lahko drugemu operacijskemu sistemu prepreči zagon. Sicer se z `systemctl reboot --firmware-setup` znova zaženite v nastavitve UEFI in sledite spodnjim korakom za svojo vdelano programsko opremo, da vstopite v Setup Mode. Shranite končne spremembe in zaženite Omarchy.

3. Nazaj v Omarchy vpišite ključe Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 se z `systemctl reboot --firmware-setup` znova zaženite naravnost v nastavitve UEFI in **Secure Boot** nastavite na **Enabled**, preden zaženete Omarchy. Ob prvem zagonu takoj po **Clear All Secure Boot Keys** lahko vdelana programska oprema HP enkrat izbriše na novo vpisane ključe (tudi ob neposrednem vstopu v UEFI); če UEFI še vedno kaže **Platform Key: Not Enrolled**, zaprite brez shranjevanja, enkrat znova vpišite, nato v UEFI omogočite **Secure Boot**. Na drugih modelih znova zaženite običajno.

4. Večina računalnikov po tem Secure Boot sama vklopi. Če vaš tega ne naredi, ga vklopite v nastavitvah UEFI. Na ploščah ASUS **OS Type** nastavite tudi na **Windows UEFI Mode**.

   Na ploščah MSI, če imajo vaše nastavitve UEFI možnost **Secure Boot Preset**, se prepričajte, da je nastavljena na **Maximum Security**, tudi če se je Secure Boot samodejno vklopil. To naredite, preden nadaljujete BitLocker, če ste ga začasno zaustavili. Prednastavitev **Hardware/OS Compatibility** lahko dovoli zagonske komponente, ki ne prestanejo preverjanja podpisa.

5. Preverite, da deluje. Vsaka vrstica mora povedati `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Če ste začasno zaustavili BitLocker, se zaženite v Windows in ga [znova vklopite](#windows-and-bitlocker).

### Čiščenje ključev Secure Boot

Za vstop v Setup Mode uporabite korake za svojo vdelano programsko opremo. Pri drugih znamkah izberite možnost, ki počisti **vse** ključe Secure Boot. **Restore Factory Keys** izberite samo, kadar ti koraki to zahtevajo. Izogibajte se **Reset All Keys** in **Reset BIOS Defaults**. Imena menijev se med modeli razlikujejo, zato preverite priročnik svojega računalnika, če možnosti ne najdete.

| Znamka | Kje ga najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogočite **Custom Mode**, nato **Delete All Keys**. Custom Mode pustite vklopljen. Pri modelih z menijem _Security_ InsydeH2O (na primer XPS 13 DX13260) nastavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, nato pod _Expert Key Management_ omogočite **Custom Mode** in nastavite **Delete all Keys** na **YES**; sprejmite vsako potrditveno kodo, prikazano ob ponovnem zagonu. Glejte [Odpravljanje težav](#troubleshooting). Če zaslon po tem ob zagonu na namiznem računalniku z grafično kartico ostane črn, monitor priklopite na matično ploščo namesto tega. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Pri nekaterih modelih **Reset to Setup Mode** ne počisti vseh. |
| **ASUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, izklopite **Provision Factory Default Keys**, nato _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Reset to Setup Mode_. Odgovorite ne, če ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ali _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, nato ob ponovnem zagonu potrdite. |
| **Framework** | _Security > Secure Boot > PK Options_: izbrišite samo **Platform Key (PK)**. Med brisanjem PK pustite **Enforce Secure Boot**, kot je. Izogibajte se **Erase all Secure Boot Settings**, ki lahko na prizadeti vdelani programski opremi stanje Secure Boot skrije pred Linuxom. Če ste ključe že izbrisali, izklopite **Enforce Secure Boot**, izberite **Restore Secure Boot to Factory Settings**, nato shranite in enkrat zaženite Omarchy. Vrnite se v vdelano programsko opremo, da izbrišete PK, in pustite **Enforce Secure Boot** izklopljen, dokler Omarchy ne vpiše svojih ključev. Po vpisu in ponovnem zagonu v UEFI znova vklopite **Enforce Secure Boot**, če Secure Boot ostane izklopljen. |

### Windows in BitLocker

BitLocker je šifriranje diska v Windows in lahko ob spremembi zagonske nastavitve zahteva svoj obnovitveni ključ. Zato, če uporabljate tudi Windows z BitLocker, ga med nastavljanjem Secure Boot začasno zaustavite. (Začasna zaustavitev tukaj zadostuje. Namestitev Omarchy ob Windows je drugačna: za to mora biti BitLocker [popolnoma izklopljen](04-dual-boot-install.md#bitlocker).)

Najprej svoj 48-mestni obnovitveni ključ shranite nekam drugam, ne na ta računalnik. Nato, preden spremenite kakršne koli nastavitve UEFI, v Windows kot skrbnik odprite terminal in zaženite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ko ste pripravljeni BitLocker znova vklopiti, Windows zaženite iz lastnega zagonskega menija računalnika in to zaženite v skrbniškem terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Izklop Secure Boot

1. Če uporabljate Windows z BitLocker, ga najprej [začasno zaustavite](#windows-and-bitlocker).
2. Z `systemctl reboot --firmware-setup` se znova zaženite v nastavitve UEFI in **Secure Boot** nastavite na **Disabled**.
3. Nazaj v Omarchy zaženite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Če ste začasno zaustavili BitLocker, se zaženite v Windows in ga [znova vklopite](#windows-and-bitlocker).

### Odpravljanje težav

| Težava | Popravek |
|---|---|
| Preverjanje omenja module DKMS | Moduli DKMS so gonilniki, ki jih je vaš računalnik zgradil sam, in Secure Boot jih ne more naložiti. Odstranite paket `-dkms`, ki ga navede, in njegovo preostalo mapo v `/var/lib/dkms` ali ga zamenjajte s podpisano različico Omarchy, na primer `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za krmilnike Xbox zaženite `omarchy install gaming xbox-controllers`. Podpisani gonilniki zahtevajo, da je `linux-omarchy` vaše edino jedro in da ni zadržano pred posodobitvami. |
| Manjka TPM 2.0 | V nastavitvah UEFI vklopite **TPM 2.0** (Intel PTT ali AMD fTPM). Če obstaja nastavitev banke PCR, izberite **SHA-256**. |
| IOMMU ni na voljo | V nastavitvah UEFI vklopite **Intel VT-d** ali **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Zaženite `sudo omarchy boot rebuild` in znova zaženite. |
| Napaka ključa `immutable` med vpisom | Obstoječi ključ vdelane programske opreme morda blokira vpis. Če nastavljate z novimi ključi, sledite [navodilom za svojo vdelano programsko opremo](#clearing-secure-boot-keys), da vstopite v Setup Mode. |
| Nastavitev vas nenehno prosi, da počistite ključe, ali UEFI ponuja samo **Audit Mode** | Na prizadeti vdelani programski opremi Dell počistite vse ključe Secure Boot in v UEFI izberite **Audit Mode**. Na vdelani programski opremi XPS 13 DX13260 InsydeH2O (zavihek _Security_) nastavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, nato pod _Expert Key Management_ nastavite **Custom Mode** na **Enabled** in **Delete all Keys** na **YES** ter sprejmite potrditveno kodo, prikazano ob ponovnem zagonu. Uveljavljanje Secure Boot ostane izklopljeno, medtem ko je vdelana programska oprema v Audit Mode. Zaženite Omarchy in odprite _Setup > Security > Secure Boot_. Izberite **Re-enroll Secure Boot keys**, če je ponujeno, nato potrdite **Enable Secure Boot now?** in sledite navodilom čarovnika za ponovni zagon. |
| `SecureBoot=0` po ponovnem zagonu | V nastavitvah UEFI vklopite **Secure Boot**. Na ploščah ASUS **OS Type** nastavite tudi na **Windows UEFI Mode**. |
| Napaka `extra signature` | Drugo orodje, na primer `sbctl sign`, je znova podpisalo zagonske datoteke Omarchy. Zaženite `sudo omarchy boot secure status` in uporabite `sudo sbctl remove-file <path>` za vsako pot, navedeno v vrstici `sbctl tracking`. Če napaka navede jedro, ga znova namestite s `sudo pacman -S linux-omarchy`. Če navede nalagalnik, zaženite `sudo pacman -S systemd-boot-omarchy-signed`. Nato zaženite `sudo omarchy boot rebuild`. Na datotekah Omarchy ne uporabljajte `sbctl sign`. |
| Ponastavitev na tovarniške nastavitve ali obnova posnetka se noče zagnati | Najprej [izklopite Secure Boot](#turn-off-secure-boot). |
