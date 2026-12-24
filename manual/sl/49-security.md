# Varnost

Omarchy jemlje varnost izjemno resno. To naj bi bil operacijski sistem, ki ga lahko uporabljate za _resnično delo_ v _resničnem svetu_, kjer izguba prenosnika ne sme povzročiti varnostne krize. Takoj po namestitvi, brez da bi morali kar koli nastaviti:

- **Trenutni ISO sistema Omarchy šifrira vaš sistem in datoteke.** Uporablja LUKS, standardno šifriranje diska v Linuxu. Geslo za disk varuje vaše datoteke, če računalnik izgubite ali vam ga ukradejo. Starejše namestitve so bile morda nastavljene brez šifriranja.
- **Požarni zid je vklopljen.** Ves dohodni promet je blokiran, razen tistega malega, kar potrebuje domače omrežje. Glejte [požarni zid](#the-firewall).
- **Varnostni popravki prispejo hitro.** Arch, distribucija, na kateri temelji Omarchy, je sproti posodobljena distribucija, zato je popravek za vsako ranljivost na voljo takoj, ko je zapakiran. Zaženite `omarchy update` in ga imate.
- **Vaša programska oprema prihaja s kratkega seznama virov.** Glejte [od kod prihaja vaša programska oprema](#where-your-software-comes-from).

Preostanek tega poglavja opisuje, kaj lahko spremenite: vaša gesla, kdaj vas naprava vpraša zanje, kako napravo predati naprej in Secure Boot. Za prijavo s prstnim odtisom in FIDO2 glejte [strojno preverjanje pristnosti](38-hardware-authentication.md).

## Spreminjanje gesel

Šifrirana namestitev ima dve gesli: eno ob zagonu odklene pogon, drugo je za prijavo in `sudo`. Namestitev ju nastavi enaki, _Posodobi > Geslo_ v meniju Omarchy (`Super + Space`) pa ju spremeni skupaj, tako da ostaneta enaki. Vpraša vas za trenutno geslo pogona, nato za novo, spremeni geslo pogona in nato vaše prijavno geslo nastavi enako.

- Na napravi brez šifriranja pogona spremeni samo vaše prijavno geslo.
- Če je sprememba prekinjena, znova zaženite _Posodobi > Geslo_. Vpraša vas za geslo, ki zdaj odklene pogon, dokonča spremembo in vaše prijavno geslo nastavi nanj.
- Če želite spremeniti geslo drugega šifriranega pogona, v terminalu zaženite `omarchy drive password`.

## Sudo brez gesla

Včasih želite, da `sudo` neha spraševati, najpogosteje takrat, ko agent z umetno inteligenco za vas opravlja dolgo raztegnjeno sistemsko delo. _Nastavitev > Varnost > Sudo brez gesla_ to vklopi in ostane vklopljeno, tudi čez ponovne zagone, dokler ga ne izklopite. Rdeča opozorilna ikona ves čas sedi ob drugih kazalnikih v zgornji vrstici. Kliknite jo ali znova zaženite ukaz, da sudo brez gesla izklopite. Iz terminala je to `omarchy security passwordless sudo`.

Če ukaz sporoči napako pri pooblastilu ali čiščenju, jo odpravite, preden poskusite znova: napaka ne pomeni, da je sudo brez gesla izklopljen.

Pri tej možnosti imejte odprte oči: dokler je vklopljena, lahko vse, kar teče kot vaš uporabnik, brez vprašanja naredi karkoli kot root. To je ves smisel in to je tudi vse tveganje.

## Zaklepanje diska

Na računalniku z varnostnim čipom TPM 2.0 _Nastavitev > Varnost > Zaklepanje diska_ vaš šifrirani disk veže na ta računalnik. Ob zagonu še vedno vtipkate isto geslo za disk, vendar deluje samo skupaj s čipom, zato nekdo, ki disk vzame ven ali ga kopira, ga ne more odpreti samo z geslom. Nova namestitev to običajno sama vklopi, kadar računalnik to podpira, pusti pa izklopljeno na šifriranem disku, ki ste ga pripravili sami.

Vklop vam da obnovitveni ključ, razen če ga disk že ima. Shranite ga v svoj upravitelj gesel: odpre disk, če je čip kdaj ponastavljen ali zamenjan. Znova izberite Zaklepanje diska, da ga izklopite, kar morate narediti, preden disk premaknete v drug računalnik ali zamenjate matično ploščo. V terminalu isto naredi `omarchy security tpm`.

## Prijava brez gesla

Nekatere naprave se morajo zagnati, ko ni nikogar tam, ki bi vtipkal geslo za disk: oddaljena naprava, domači strežnik ali naprava, ki ste jo predali agentu. _Nastavitev > Varnost > Prijava brez gesla_ v zagonsko sliko vstavi ključ, ki odklene disk, tako da se naprava zažene naravnost na vaše namizje. Tudi prebujanje iz spanja neha spraševati po vašem geslu. Ostane vklopljeno, z rdečo opozorilno ikono v zgornji vrstici, dokler ne kliknete te ikone ali ga znova zaženete, da ga izklopite, kar ključ odstrani z diska.

Dokler je vklopljeno, šifriranje naprave ne varuje več pred nekom, ki jo vzame: ključ potuje z njo. Vklopite ga samo za toliko časa, kolikor ga potrebujete. (Za namestitve takšnih naprav brez človeškega posredovanja glejte [namestitve brez nadzora](06-unattended-installs.md).)

## Ključi SSH

Vsak računalnik s TPM, varnostnim čipom, vgrajenim v večino prenosnikov od leta 2016, ima lahko svoj ključ SSH, vezan na ta čip. Med vašimi računalniki se nikoli ne kopira nič tajnega, izguba prenosnika pa pomeni odstranitev enega ključa. Zaženite `omarchy security ssh key`, da vidite javni ključ tega računalnika. Prvič ga ustvari.

Ključ deluje brez geselne fraze ali poziva, njegova datoteka pa je na kateri koli drugi napravi neuporabna, zato ga ni mogoče kopirati drugam in uporabiti drugje. Program, ki na tem računalniku teče kot vi, ga lahko med svojim delovanjem še vedno uporablja. Ključi TPM so ECDSA, ne Ed25519, kar GitHub in OpenSSH oba sprejemata.

Računalnik brez TPM, kot je Mac z Apple Silicon, od sistema Omarchy ne dobi ključa. Prinesite svojega, z geselno frazo.

Če želite ključ uporabljati med svojimi računalniki, se prijavite z `gh auth login`, da v meniju SSH pokažete Objavi in Prekliči.

1. Na vsakem računalniku izberite _Nastavitev > Varnost > SSH > Objavi ključ SSH na GitHub_ ali zaženite `omarchy security ssh publish`. Ustvari ključ, če ga še ni, ga kopira in odpre stran GitHub za njegovo dodajanje. Poimenujte ga z imenom računalnika, da jih boste lahko ločili. To vam omogoča tudi `git push` prek SSH.
2. Na računalniku, v katerega se želite prijaviti, izberite _Nastavitev > Varnost > SSH > Dovoli prijave SSH_ in izberite, da svoje ključe vzamete z GitHub.
3. Ko računalnik dodate ali umaknete, na tistih, v katere se prijavljate, izberite _Nastavitev > Varnost > SSH > Sinhroniziraj ključe SSH z GitHub_ (ali zaženite `omarchy security ssh sync`). Doda ključe, objavljene od takrat, in odstrani tiste, ki ste jih izbrisali z GitHub. Ključi, ki ste jih dodali ročno, ostanejo nedotaknjeni. Vsak račun je pripet na svoj ID računa GitHub, zato če nekdo drug kdaj prevzame vaše uporabniško ime, sinhronizacija zavrne, namesto da bi spustila njegove ključe. Po preimenovanju svojega računa sinhronizirajte novo ime.

Če želite računalnik umakniti ali odrezati tistega, ki ste ga izgubili, izberite _Nastavitev > Varnost > SSH > Prekliči ključ SSH na GitHub_ (ali zaženite `omarchy security ssh revoke`). Odpre stran GitHub z vašimi ključi in pokaže prstni odtis tega računalnika, da lahko izbrišete pravega, nato pa sinhronizirajte kot v 3. koraku. Če izbrišete zadnji ključ na svojem računu GitHub, sinhronizacija zavrne, namesto da bi vas zaklenila ven, zato njegovo vrstico `github:` iz `~/.ssh/authorized_keys` odstranite ročno.

Če ima vsak ključ na sinhroniziranem računu že lokalne omejitve SSH, sinhronizacija njegov ID računa GitHub zapiše v komentar `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstranite ta komentar, da prenehate sinhronizirati, hkrati pa obdržite svoje omejene ključe.

GitHub odstrani ključe, ki z njim niso bili uporabljeni eno leto. Računalnik, ki se je vedno prijavil samo v vaše druge računalnike, bo tako odpadel in naslednja sinhronizacija mu bo odstranila dostop.

## Agent SSH

Na računalniku s TPM Omarchy takoj po namestitvi poganja agenta SSH: agenta TPM, ki hrani ključ tega računalnika. Drugi ključi, ki jih dodate z `ssh-add`, gredo naprej do lastnega agenta OpenSSH za njim, tako da en agent služi obema in geselno frazo ključa vtipkate enkrat na prijavo.

Če ste prej nastavili starejšega agenta gcr, ga je Omarchy pustil pri miru. Izberite _Nastavitev > Varnost > SSH > Preklopi SSH na TPM_, da se premaknete, nato se odjavite in znova prijavite. Ustvari ključ tega računalnika in če `~/.ssh/config` pošilja ssh na gcr, to vrstico usmeri na agenta TPM in staro datoteko obdrži kot `~/.ssh/config.bak`. Po vsaki prijavi zaženite `ssh-add path/to/private-key`, da odklenete ključ, ki ga je gcr včasih odklenil iz vaše shrambe ključev.

Če za SSH uporabljate 1Password, njegova vrstica `IdentityAgent` v `~/.ssh/config` pošilja ssh mimo ključa tega računalnika in `omarchy security ssh key` vam to pove. Odstranite to vrstico, da uporabite ključ TPM, ali obdržite oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokaže, kako agentu TPM dovoliti, da doseže tudi ključe 1Password.

## Požarni zid

Požarni zid je privzeto vklopljen in blokira ves dohodni promet, z nekaj izjemami:

| Dovoljeni dohodni | Zakaj |
| --- | --- |
| Vrata 53317 | Izmenjava datotek [LocalSend](https://localsend.org/) |
| Multicast DNS (vrata 5353) | Omogoča tiskalnikom in drugim napravam v vašem omrežju, da se med seboj najdejo. Tam tudi oznanja ime vašega računalnika. |
| Ping, DHCP in odkrivanje UPnP | Standardne dovoljitve UFW, vključno s pridobivanjem naslova od vašega usmerjevalnika |
| Poizvedbe DNS iz vsebnikov Docker | Sprejete samo na naslovu mostu Docker (172.17.0.1), lastnem razreševalniku računalnika, iz zasebnih obsegov naslovov, ki jih Docker daje svojim vsebnikom |

Še dve stvari sta zaklenjeni, za kateri bi morda pričakovali, da bosta odprti:

- **SSH je izklopljen**, dokler ga ne vklopite prek _Nastavitev > Varnost > SSH > Dovoli prijave SSH_, kar pooblasti vaš ključ SSH, izklopi prijave z geslom in šele nato odpre vrata 22 (z omejitvijo hitrosti proti grobi sili). _Ustavi prijave SSH_ v istem meniju ga znova izklopi.
- **Docker ne more po nesreči odpreti vrat v svet.** Omarchy uporablja nastavitev [ufw-docker](https://github.com/chaifeng/ufw-docker), da vaši vsebniki niso izpostavljeni.

## Od kod prihaja vaša programska oprema

Privzeto se Omarchy opira samo na pakete iz Archovih lastnih repozitorijev core/extra/multilib (na napravah ARM iz repozitorijev Arch Linux ARM) in svojega lastnega repozitorija paketov Omarchy. Programsko opremo lahko namestite iz AUR, vendar osnovna namestitev tega ne naredi. Samo nekaj izbirnih namestitev, kot so brskalniki tretjih strani, vleče iz AUR.

Infrastruktura za distribucijo sistema Omarchy (ISO-ji, paketi Omarchy, ogledalo Arch) gostuje na CDN Cloudflare, za njegovo zaščito pred DDoS, kar jo ohranja na voljo. Vse je podpisano, glejte [podpisni ključi](#signing-keys).

## Predaja naprave, ki ste jo že uporabljali

Če napravo predajate nekomu drugemu, vam je ni treba znova namestiti. V meniju Omarchy zaženite _Odstrani > Tovarniška ponastavitev_, za potrditev vtipkajte `reset`, po potrebi vnesite geslo za šifriranje pogona in znova zaženite računalnik.

To pobriše vsak uporabniški račun in vse v `/home`, zavrže vse pakete in sistemske spremembe, ki ste jih naredili od namestitve, in počisti identiteto naprave: omrežne povezave, ključe gostitelja in vse. Kar se znova dvigne, je čarovnik za namestitev iz prvega zagona, pripravljen, da njegov novi lastnik vnese svoje ime in geslo, ki tudi odklene pogon, če je šifriran.

Tri stvari, ki jih morate vedeti prej:

- Deluje tako, da obnovi osnovni [posnetek](48-system-snapshots.md), ki ga naredi namestitveni program, zato je na voljo samo na napravah, nameščenih z ISO sistema Omarchy.
- Tovarniška ponastavitev ni varno brisanje. Na nešifriranem pogonu izbriše vaše datoteke, na šifriranem pa spremeni geslo, ne da bi znova šifriral, kar je bilo tam. Če so bili podatki občutljivi, pred ponovno namestitvijo in predajo naprave uporabite proizvajalčev postopek varnega brisanja pogona.
- Če ste vklopili Secure Boot, ga pred ponastavitvijo [izklopite](#turn-off-secure-boot). Naprava, ki je bila zaradi Secure Boot premaknjena na systemd-boot, gre nazaj na svoj izvirni zagonski nalagalnik, tako da njen naslednji lastnik Secure Boot nastavi od začetka.

## Podpisni ključi

Vsak ISO in paket sistema Omarchy je podpisan, tako da lahko preverite, ali je to, kar ste prenesli, to, kar je Omarchy objavil. Javni ključ za vse podpise ISO in pakete repozitorija Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([preverite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Vsebuje ga tudi paket `omarchy/omarchy-keyring`, in tako vsaka prihodnja sprememba ključa doseže vašo napravo.

Podpis za katerokoli izdajo ISO najdete tako, da njenemu URL dodate `.sig`, na primer `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ali `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-ji kitajske izdaje se namesto tega začnejo z `omarchy-cn`, na primer `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot poskrbi, da vaš računalnik pred zagonom preveri, ali sta zagonski nalagalnik (majhen program, ki zažene Omarchy) in jedro podpisana, tako da se ob zagonu ne more naložiti nič prirejenega. Za vsakodnevno uporabo ga ne potrebujete, nekatere igre pa ga, na primer [Fortnite](23-gaming.md#fortnite).

Deluje na večini računalnikov Intel in AMD ter na napravah UEFI ARM64 s TPM 2.0, ARM SMMU in podpisanim jedrom ARM64 (`linux-omarchy-efi-signed`, kot so podprti prenosniki Snapdragon). Na voljo ni na Macih, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ali napravah ARM brez TPM 2.0 ali upravljanja ključev UEFI Secure Boot. ZBook potrebuje obvoz za spanje, ki je v nasprotju s Secure Boot.

Najlažji način nastavitve je _Nastavitev > Varnost > Secure Boot_ v meniju Omarchy (`Super + Space`), ki vas vodi skozi nastavitev in se po vsakem ponovnem zagonu znova odpre. Če te menijske postavke ni, Secure Boot na tej namestitvi ni na voljo. Spodnji koraki so ista stvar, opravljena ročno. Na ploščah MSI preverite tudi prednastavitev vdelane programske opreme v 4. koraku poglavja [Vklop Secure Boot](#turn-on-secure-boot).

Več korakov se zgodi v vaših nastavitvah UEFI, zaslonu za nastavitev vdelane programske opreme, ki se je včasih imenoval BIOS. `systemctl reboot --firmware-setup` znova zažene naravnost vanj.

### Preden začnete

Vedite, čemu se odpoveste:

- Mirovanje ne deluje, dokler je Secure Boot vklopljen.
- Nekaterih starejših posnetkov ni mogoče obnoviti.

Nato preverite vsako od teh stvari:

- **Windows z BitLocker?** Preden kar koli spremenite v nastavitvah UEFI, [začasno zaustavite BitLocker](#windows-and-bitlocker).
- **Ažurno?** Zaženite `omarchy update` in znova zaženite računalnik, če vas prosi.
- **TPM 2.0 in IOMMU vklopljena?** V nastavitvah UEFI vklopite **TPM 2.0**, varnostni čip v vašem računalniku (pogosto imenovan Intel PTT ali AMD fTPM), in **IOMMU**, ki ograjuje, kaj lahko naprave dosežejo v pomnilniku (Intel VT-d ali AMD-Vi).
- **Ali lahko izbrišete ključe Secure Boot?** Vaše nastavitve UEFI vam morajo to dovoliti. Nekateri prenosniki, kot je veliko modelov Razer Blade, tega ne dovolijo in Secure Boot še ne morejo uporabljati.
- **Še vedno na Limine z diskom MBR?** Preden lahko Omarchy preklopi na systemd-boot za Secure Boot, mora disk, na katerem je vaša sistemska particija EFI, uporabljati GPT. Preklop se ustavi, preden naredi spremembe, če najde MBR (`dos`).
- **Kateri zagonski nalagalnik?** Zaženite `omarchy boot backend`. Če pove `limine`, morate namesto spodnjih korakov uporabiti meni, ker vaš računalnik najprej premakne na systemd-boot, zagonski nalagalnik, ki ga Secure Boot potrebuje. To zahteva dva ponovna zagona in tega ni mogoče razveljaviti. Premik izbriše vaše starejše posnetke, Windows pa lahko odpade z zagonskega menija, zato se pred začetkom prepričajte, da lahko lastni zagonski meni vašega računalnika zažene Windows.

### Vklop Secure Boot

1. Preverite, ali je vaš računalnik pripravljen.

   ```bash
   sudo omarchy boot secure --check
   ```

   Če ne izpiše ničesar, ste pripravljeni. Če sporoči težavo, jo odpravite (glejte [Odpravljanje težav](#troubleshooting)) in znova zaženite preverjanje.

2. Če ste Secure Boot sistema Omarchy že nastavili in obdržali njegove ključe ali svoje ključe upravljate z `sbctl`, preskočite na 3. korak. Če se zanašate na druge ključe Secure Boot po meri, se tukaj ustavite in preverite pri tistem, ki te ključe upravlja. Njihovo brisanje lahko prepreči zagon drugega operacijskega sistema. Sicer znova zaženite računalnik v nastavitve UEFI z `systemctl reboot --firmware-setup`, izbrišite vse ključe Secure Boot, kot je prikazano v spodnji tabeli, nato pa shranite in zaprite.

3. Nazaj v Omarchy vpišite ključe Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 znova zaženite naravnost v nastavitve UEFI z `systemctl reboot --firmware-setup` in pred zagonom sistema Omarchy nastavite **Secure Boot** na **Enabled**. Ob prvem zagonu takoj po **Clear All Secure Boot Keys** lahko vdelana programska oprema HP enkrat pobriše novo vpisane ključe (tudi ob neposrednem vstopu v UEFI); če UEFI še vedno kaže **Platform Key: Not Enrolled**, zaprite brez shranjevanja, znova vpišite ključe in nato v UEFI omogočite **Secure Boot**. Na drugih modelih znova zaženite računalnik običajno.

4. Večina računalnikov po tem Secure Boot sama vklopi. Če vaš tega ne naredi, ga vklopite v nastavitvah UEFI. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**.

   Na ploščah MSI se, če imajo vaše nastavitve UEFI možnost **Secure Boot Preset**, prepričajte, da je nastavljena na **Maximum Security**, tudi če se je Secure Boot vklopil samodejno. To naredite, preden nadaljujete BitLocker, če ste ga začasno zaustavili. Prednastavitev **Hardware/OS Compatibility** lahko dovoli zagonske komponente, ki ne prestanejo preverjanja podpisa.

5. Preverite, ali deluje. Vsaka vrstica mora povedati `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Če ste začasno zaustavili BitLocker, se zaženite v Windows in [ga znova vklopite](#windows-and-bitlocker).

### Brisanje ključev Secure Boot

Izberite možnost, ki izbriše **vse** ključe. Ne izberite **Restore Factory Keys**, **Reset All Keys** ali **Reset BIOS Defaults**. Imena menijev se med modeli razlikujejo, zato preverite priročnik za vaš računalnik, če je ne najdete.

| Znamka | Kje ga najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogočite **Custom Mode**, nato **Delete All Keys**. Pustite Custom Mode vklopljen. Pri modelih z menijem _Security_ vdelane programske opreme InsydeH2O (na primer XPS 13 DX13260) nastavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, nato pod _Expert Key Management_ omogočite **Custom Mode** in nastavite **Delete all Keys** na **YES**; sprejmite morebitno potrditveno kodo, prikazano ob ponovnem zagonu. Glejte [Odpravljanje težav](#troubleshooting). Če zaslon po tem ob zagonu na namiznem računalniku z grafično kartico ostane črn, priključite monitor namesto tega na matično ploščo. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Pri nekaterih modelih **Reset to Setup Mode** ne izbriše vseh. |
| **ASUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, izklopite **Provision Factory Default Keys**, nato _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Reset to Setup Mode_. Odgovorite ne, če ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ali _Boot Options_ pri OmniBook): **Clear All Secure Boot Keys**, nato ob ponovnem zagonu potrdite. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Pustite **Enforce Secure Boot** vklopljen. |

### Windows in BitLocker

BitLocker je šifriranje diska sistema Windows in lahko zahteva svoj obnovitveni ključ, ko se spremeni zagonska nastavitev. Zato, če uporabljate tudi Windows z BitLocker, ga med nastavljanjem Secure Boot začasno zaustavite. (Začasna zaustavitev je tukaj dovolj. Namestitev sistema Omarchy ob Windows je drugačna: za to mora biti BitLocker [povsem izklopljen](04-dual-boot-install.md#bitlocker).)

Najprej svoj 48-mestni obnovitveni ključ shranite nekam drugam, ne na ta računalnik. Nato, preden spremenite katere koli nastavitve UEFI, v Windows odprite terminal kot skrbnik in zaženite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ko ste pripravljeni BitLocker znova vklopiti, zaženite Windows iz lastnega zagonskega menija računalnika in to zaženite v skrbniškem terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Izklop Secure Boot

1. Če uporabljate Windows z BitLocker, ga najprej [začasno zaustavite](#windows-and-bitlocker).
2. Znova zaženite računalnik v nastavitve UEFI z `systemctl reboot --firmware-setup` in nastavite **Secure Boot** na **Disabled**.
3. Nazaj v Omarchy zaženite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Če ste začasno zaustavili BitLocker, se zaženite v Windows in [ga znova vklopite](#windows-and-bitlocker).

### Odpravljanje težav

| Težava | Popravek |
|---|---|
| Preverjanje omenja module DKMS | Moduli DKMS so gonilniki, ki jih je vaš računalnik zgradil sam, in Secure Boot jih ne more naložiti. Odstranite paket `-dkms`, ki ga navede, in njegovo preostalo mapo v `/var/lib/dkms`, ali pa ga zamenjajte s podpisano različico sistema Omarchy, na primer `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za krmilnike Xbox zaženite `omarchy install gaming xbox-controllers`. Podpisani gonilniki zahtevajo, da je `linux-omarchy` vaše edino jedro in da ni zadržano pred posodobitvami. |
| Manjka TPM 2.0 | V nastavitvah UEFI vklopite **TPM 2.0** (Intel PTT ali AMD fTPM). Če obstaja nastavitev banke PCR, izberite **SHA-256**. |
| IOMMU ni na voljo | V nastavitvah UEFI vklopite **Intel VT-d** ali **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Zaženite `sudo omarchy boot rebuild` in znova zaženite računalnik. |
| Napaka `immutable` pri vpisu ključa | Vaša vdelana programska oprema je morda izbrisala samo en ključ. Če nastavljate z novimi ključi, uporabite možnost, ki izbriše **vse** ključe Secure Boot. |
| Nastavitev vas nenehno prosi, da izbrišete ključe, ali UEFI ponuja samo **Audit Mode** | Pri prizadeti vdelani programski opremi Dell izbrišite vse ključe Secure Boot in v UEFI izberite **Audit Mode**. Pri vdelani programski opremi InsydeH2O za XPS 13 DX13260 (zavihek _Security_) nastavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, nato pod _Expert Key Management_ nastavite **Custom Mode** na **Enabled** in **Delete all Keys** na **YES** ter sprejmite potrditveno kodo, prikazano ob ponovnem zagonu. Uveljavljanje Secure Boot ostane izklopljeno, dokler je vdelana programska oprema v načinu Audit Mode. Zaženite Omarchy in odprite _Nastavitev > Varnost > Secure Boot_. Izberite **Re-enroll Secure Boot keys**, če je možnost ponujena, nato potrdite **Enable Secure Boot now?** in sledite navodilom čarovnika za ponovni zagon. |
| `SecureBoot=0` po ponovnem zagonu | V nastavitvah UEFI vklopite **Secure Boot**. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**. |
| Napaka `extra signature` | Drugo orodje, na primer `sbctl sign`, je znova podpisalo zagonske datoteke sistema Omarchy. Zaženite `sudo omarchy boot secure status` in uporabite `sudo sbctl remove-file <path>` za vsako pot, navedeno v vrstici `sbctl tracking`. Če napaka navaja jedro, ga znova namestite z `sudo pacman -S linux-omarchy`. Če navaja nalagalnik, zaženite `sudo pacman -S systemd-boot-omarchy-signed`. Nato zaženite `sudo omarchy boot rebuild`. Ne uporabljajte `sbctl sign` na datotekah sistema Omarchy. |
| Tovarniška ponastavitev ali obnovitev posnetka se noče zagnati | Najprej [izklopite Secure Boot](#turn-off-secure-boot). |
