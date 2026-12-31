# Varnost

Omarchy varnost jemlje izjemno resno. To naj bo operacijski sistem, ki ga lahko uporabljate za _Real Work_ v _Real World_, kjer izguba prenosnika ne sme povzročiti varnostne krize. Takoj po namestitvi, brez kakršnega koli nastavljanja z vaše strani:

- **Trenutni Omarchy ISO šifrira vaš sistem in datoteke.** Uporablja LUKS, standardno šifriranje diska v Linuxu. Geslo za disk varuje vaše datoteke, če računalnik izgubite ali vam ga ukradejo. Starejše namestitve so bile morda nastavljene brez šifriranja.
- **Požarni zid je vklopljen.** Ves vhodni promet je blokiran, razen tistega malega, ki ga potrebuje domače omrežje. Glejte [požarni zid](#the-firewall).
- **Varnostni popravki prispejo hitro.** Arch, distribucija, na kateri temelji Omarchy, je sprotno posodabljana distribucija, zato je popravek za vsako ranljivost na voljo takoj, ko je zapakiran. Zaženite `omarchy update` in ga imate.
- **Vaša programska oprema prihaja s kratkega seznama virov.** Glejte [od kod prihaja vaša programska oprema](#where-your-software-comes-from).

Preostanek tega poglavja opisuje, kaj lahko spremenite: vaša gesla, kdaj vas naprava vpraša po njih, kako napravo predati naprej in Secure Boot. Za prijavo s prstnim odtisom in FIDO2 glejte [strojno preverjanje pristnosti](38-hardware-authentication.md).

## Spreminjanje gesel

Šifrirana namestitev ima dve gesli: eno ob zagonu odklene pogon, drugo je za prijavo in `sudo`. Namestitev ju nastavi enaki in _Update > Password_ v meniju Omarchy (`Super + Space`) spremeni obe skupaj, zato ostaneta enaki. Najprej vas vpraša za trenutno geslo za pogon, nato za novo, spremeni geslo pogona in nato temu ustrezno nastavi vaše prijavno geslo.

- Na napravi brez šifriranja pogona spremeni samo vaše prijavno geslo.
- Če je sprememba prekinjena, znova zaženite _Update > Password_. Vpraša vas za geslo, ki zdaj odklene pogon, dokonča spremembo in vaše prijavno geslo nastavi nanj.
- Če želite spremeniti geslo drugega šifriranega pogona, v terminalu zaženite `omarchy drive password`.

## `sudo` brez gesla

Včasih želite, da `sudo` preneha spraševati, najpogosteje takrat, ko agent umetne inteligence za vas opravlja daljše obdobje sistemskega dela. _Setup > Security > Passwordless Sudo_ to vklopi in ostane vklopljeno, tudi med ponovnimi zagoni, dokler ga ne izklopite. Ikona opozorila, v večini tem rdeča, je ves čas poleg drugih kazalnikov v zgornji vrstici. Kliknite jo ali znova zaženite ukaz, da `sudo` brez gesla izklopite. V terminalu je to `omarchy security passwordless sudo`.

Če ukaz javi napako pri avtorizaciji ali čiščenju, jo odpravite, preden poskusite znova: napaka ne pomeni, da je `sudo` brez gesla izklopljen.

Pri tej možnosti imejte odprte oči: medtem ko je vklopljena, lahko vse, kar teče kot vaš uporabnik, brez vprašanja naredi vse kot root. To je celoten smisel in tudi celotno tveganje.

## Zaklepanje diska

Na računalniku z varnostnim čipom TPM 2.0 _Setup > Security > Disk Lock_ vaš šifrirani disk veže na ta računalnik. Ob zagonu še vedno vtipkate isto geslo za disk, vendar deluje le skupaj s čipom, zato nekdo, ki disk vzame ven ali ga kopira, ga ne more odpreti samo z geslom. Nova namestitev to običajno sama vklopi, kadar računalnik to podpira, vendar pusti izklopljeno na šifriranem disku, ki ste ga pripravili sami.

Vklop vam da obnovitveni ključ, razen če ga disk že ima. Shranite ga v svoj upravitelj gesel: odpre disk, če čip kdaj ponastavijo ali zamenjajo. Znova izberite Disk Lock, da ga izklopite, kar morate storiti, preden disk prestavite v drug računalnik ali zamenjate matično ploščo. V terminalu enako stori `omarchy security tpm`.

## Prijava brez gesla

Nekatere naprave se morajo zagnati, ne da bi bil kdo tam in vtipkal geslo za disk: oddaljena naprava, domači strežnik ali naprava, ki ste jo predali agentu. _Setup > Security > Passwordless Login_ v zagonsko sliko vstavi ključ, ki odklene disk, zato se naprava zažene naravnost na vaše namizje. Tudi prebujanje iz spanja ali z neaktivnega zaslona vas preneha spraševati po geslu, zato vas vpraša le, kadar zaslon zaklenete sami. Ostane vklopljeno, z ikono opozorila v zgornji vrstici, dokler ne kliknete te ikone ali ga znova ne zaženete, da ga izklopite, kar ključ odstrani z diska.

Medtem ko je vklopljeno, šifriranje naprave ne varuje več pred nekom, ki jo vzame: ključ potuje z njo. Vklopite ga le za toliko časa, kolikor ga potrebujete. (Za nenadzorovane namestitve takšnih naprav glejte [nenadzorovane namestitve](06-unattended-installs.md).)

## Ključi SSH

Vsak računalnik s TPM, varnostnim čipom, vgrajenim v večino prenosnikov od leta 2016, ima lahko svoj ključ SSH, vezan na ta čip. Med vašimi računalniki se nikoli ne kopira nič tajnega, izguba prenosnika pa pomeni odstranitev enega ključa. Zaženite `omarchy security ssh key`, da vidite javni ključ tega računalnika. Prvič ga ustvari.

Ključ deluje brez geselne fraze ali poziva, njegova datoteka pa je na kateri koli drugi napravi neuporabna, zato ga ni mogoče kopirati drugam in tam uporabiti. Program, ki na tem računalniku teče kot vi, ga lahko med delovanjem še vedno uporablja. Ključi TPM so ECDSA, ne Ed25519, kar sprejemata tako GitHub kot OpenSSH.

Računalnik brez TPM, kot je Mac z Apple Silicon, od Omarchy ne dobi ključa. Prinesite svojega, z geselno frazo.

Če želite ključ uporabljati med svojimi računalniki, se prijavite z `gh auth login`, da v meniju SSH pokažete Publish in Revoke.

1. Na vsakem računalniku izberite _Setup > Security > SSH > Publish Key to GitHub_ ali zaženite `omarchy security ssh publish`. Ustvari ključ, če ga še ni, ga kopira in odpre stran GitHub za dodajanje. Poimenujte ga z imenom računalnika, da jih boste lahko ločili. To vam omogoča tudi `git push` prek SSH.
2. Na računalniku, v katerega se želite prijaviti, izberite _Setup > Security > SSH > Allow Logins_ in izberite, da svoje ključe prenesete z GitHub.
3. Ko dodate ali umaknete računalnik, na tistih, v katere se prijavljate, izberite _Setup > Security > SSH > Sync Keys from GitHub_ (ali zaženite `omarchy security ssh sync`). Doda ključe, objavljene od takrat, in odstrani tiste, ki ste jih izbrisali z GitHub. Ključi, ki ste jih dodali ročno, ostanejo nedotaknjeni. Vsak račun je pripet na svoj ID računa GitHub, zato če vaše uporabniško ime kdaj prevzame kdo drug, sinhronizacija zavrne, namesto da bi spustila notri njegove ključe. Po preimenovanju lastnega računa sinhronizirajte novo ime.

Če želite računalnik umakniti ali odrezati tistega, ki ste ga izgubili, izberite _Setup > Security > SSH > Revoke Key on GitHub_ (ali zaženite `omarchy security ssh revoke`). Odpre stran GitHub z vašimi ključi in pokaže prstni odtis tega računalnika, da lahko izbrišete pravega, nato sinhronizirajte kot v 3. koraku. Če izbrišete zadnji ključ na svojem računu GitHub, sinhronizacija zavrne, namesto da bi vas zaklenila ven, zato njegovo vrstico `github:` iz `~/.ssh/authorized_keys` odstranite ročno.

Če ima vsak ključ na sinhroniziranem računu že lokalne omejitve SSH, sinhronizacija njegov ID računa GitHub zabeleži v komentar `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstranite ta komentar, da prenehate sinhronizirati, hkrati pa obdržite svoje omejene ključe.

GitHub odstrani ključe, ki z njim niso bili uporabljeni eno leto. Računalnik, ki se prijavlja samo v vaše druge računalnike, bo tako odpadel, naslednja sinhronizacija pa mu odstrani dostop.

## Agent SSH

Na računalniku s TPM Omarchy takoj po namestitvi poganja agenta SSH: agenta TPM, ki hrani ključ tega računalnika. Drugi ključi, ki jih dodate z `ssh-add`, gredo naprej k lastnemu agentu OpenSSH za njim, zato en agent služi obema, geselno frazo ključa pa vtipkate enkrat na prijavo.

Če ste prej nastavili starejšega agenta gcr, ga je Omarchy pustil pri miru. Izberite _Setup > Security > SSH > Switch to TPM_, da preidete nanj, nato se odjavite in znova prijavite. Ustvari ključ tega računalnika in če `~/.ssh/config` ssh pošilja k gcr, to vrstico usmeri na agenta TPM, staro datoteko pa obdrži kot `~/.ssh/config.bak`. Po vsaki prijavi zaženite `ssh-add path/to/private-key`, da odklenete ključ, ki ga je gcr včasih odklepal iz vaše shrambe ključev.

Če za SSH uporabljate 1Password, njegova vrstica `IdentityAgent` v `~/.ssh/config` ssh pošilja mimo ključa tega računalnika in `omarchy security ssh key` to pove. Odstranite to vrstico, da uporabite ključ TPM, ali obdržite oboje: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokaže, kako agentu TPM omogočiti, da doseže tudi ključe 1Password.

## Požarni zid

Požarni zid je privzeto vklopljen in blokira ves vhodni promet, z nekaj izjemami:

| Dovoljeni vhodni promet | Zakaj |
| --- | --- |
| Port 53317 | Skupna raba datotek [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Omogoča tiskalnikom in drugim napravam v vašem omrežju, da se najdejo med seboj. Tam tudi objavi ime vašega računalnika. |
| Ping, DHCP in odkrivanje UPnP | Standardne dovoljene možnosti UFW, vključno s pridobivanjem naslova od vašega usmerjevalnika |
| Poizvedbe DNS iz vsebnikov Docker | Sprejete samo na naslovu mostu Docker (172.17.0.1), lastnem razreševalniku računalnika, iz zasebnih obsegov naslovov, ki jih Docker daje svojim vsebnikom |

Še dve stvari sta zaklenjeni, za kateri bi morda pričakovali, da sta odprti:

- **SSH je izklopljen**, dokler ga ne vklopite prek _Setup > Security > SSH > Allow Logins_, kar avtorizira vaš ključ SSH, izklopi prijave z geslom in šele nato odpre port 22 (s hitrostno omejitvijo proti napadom z grobo silo). _Stop Logins_ v istem meniju ga znova izklopi.
- **Docker ne more po nesreči odpreti portov v svet.** Omarchy uporablja nastavitev [ufw-docker](https://github.com/chaifeng/ufw-docker), da vaši vsebniki niso izpostavljeni.

## Od kod prihaja vaša programska oprema

Omarchy privzeto temelji le na paketih iz Archovih lastnih repozitorijev core/extra/multilib (na napravah ARM iz repozitorijev Arch Linux ARM) in iz lastnega repozitorija paketov Omarchy. Vgrajena namestitvena programa za brskalnik in urejevalnik uporabljata tudi ta repozitorija. Programsko opremo iz AUR lahko še vedno namestite z _Install > AUR_.

Distribucijska infrastruktura Omarchy (ISO-ji, paketi Omarchy, Archovo zrcalo) gostuje na CDN Cloudflare, za njegovo zaščito pred DDoS, kar jo ohranja na voljo. Vse je podpisano, glejte [podpisni ključi](#signing-keys).

## Predaja naprave, ki ste jo že uporabljali

Če napravo predajate nekomu drugemu, vam je ni treba znova namestiti. V meniju Omarchy zaženite _Remove > Factory Reset_, za potrditev vtipkajte `reset`, vnesite geslo za šifriranje pogona, če vas vpraša, in znova zaženite.

To pobriše vsak uporabniški račun in vse v `/home`, zavrže vse pakete in sistemske spremembe, ki ste jih naredili od namestitve, in počisti identiteto naprave: omrežne povezave, gostiteljske ključe in vse. Kar se znova zažene, je čarovnik za nastavitev s prvega zagona, pripravljen, da njegov novi lastnik vnese svoje ime in geslo, ki odklene tudi pogon, če je šifriran.

Tri stvari, ki jih morate vedeti prej:

- Deluje tako, da obnovi osnovni [posnetek](48-system-snapshots.md), ki ga naredi namestitveni program, zato je na voljo samo na napravah, nameščenih z Omarchy ISO.
- Ponastavitev na tovarniške nastavitve ni varno brisanje. Na nešifriranem pogonu izbriše vaše datoteke, na šifriranem pa spremeni geslo, ne da bi znova šifrirala, kar je bilo tam. Če so bili podatki občutljivi, pred ponovno namestitvijo in predajo naprave uporabite postopek varnega brisanja proizvajalca pogona.
- Če ste vklopili Secure Boot, ga [izklopite](#turn-off-secure-boot) pred ponastavitvijo. Naprava, ki je bila zaradi Secure Boot prestavljena na systemd-boot, se vrne na svoj izvirni zagonski nalagalnik, zato njen naslednji lastnik Secure Boot nastavi od začetka.

## Podpisni ključi

Vsak Omarchy ISO in paket je podpisan, zato lahko preverite, da je to, kar ste prenesli, to, kar je Omarchy objavil. Javni ključ za vse podpise ISO in pakete repozitorija Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([preverite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Vsebuje ga tudi paket `omarchy/omarchy-keyring`, ki je tudi način, kako vsaka prihodnja sprememba ključa doseže vašo napravo.

Podpis za katero koli izdajo ISO najdete tako, da njenemu URL-ju dodate `.sig`, kot `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ali `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-ji kitajske izdaje se namesto tega začnejo z `omarchy-cn`, kot `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot poskrbi, da računalnik pred zagonom preveri, ali sta zagonski nalagalnik (majhen program, ki zažene Omarchy) in jedro podpisana, zato se ob zagonu ne more naložiti nič prirejenega. Za vsakodnevno uporabo ga ne potrebujete, nekatere igre pa ga potrebujejo, kot [Fortnite](23-gaming.md#fortnite).

Deluje na večini računalnikov Intel in AMD ter na napravah UEFI ARM64 s TPM 2.0, ARM SMMU in podpisanim jedrom ARM64 (`linux-omarchy-efi-signed`, kot so podprti prenosniki Snapdragon). Ni na voljo na Macih, Raspberry Pi, Steam Deck ali napravah ARM brez TPM 2.0 ali upravljanja ključev UEFI Secure Boot.

Najlažji način nastavitve je _Setup > Security > Secure Boot_ v meniju Omarchy (`Super + Space`), ki vas vodi skozi nastavitev in se po vsakem ponovnem zagonu znova odpre. Če tega elementa menija ni, Secure Boot na tej namestitvi ni na voljo. Spodnji koraki so ista stvar, opravljena ročno. Na ploščah MSI preverite tudi prednastavitev vdelane programske opreme v 4. koraku [Vklop Secure Boot](#turn-on-secure-boot).

Več korakov se zgodi v vaših nastavitvah UEFI, zaslonu za nastavitev vdelane programske opreme, ki se je včasih imenoval BIOS. `systemctl reboot --firmware-setup` znova zažene naravnost vanj.

### Preden začnete

Vedite, čemu se odpoveste:

- Hibernacija ne deluje, medtem ko je Secure Boot vklopljen.
- Nekaterih starejših posnetkov ni mogoče obnoviti.

Nato preverite vsako od teh:

- **Windows z BitLocker?** Preden karkoli spremenite v nastavitvah UEFI, [začasno ustavite BitLocker](#windows-and-bitlocker).
- **Posodobljeno?** Zaženite `omarchy update` in znova zaženite, če vas prosi.
- **TPM 2.0 in IOMMU vklopljena?** V nastavitvah UEFI vklopite **TPM 2.0**, varnostni čip v vašem računalniku (pogosto imenovan Intel PTT ali AMD fTPM), in **IOMMU**, ki ograjuje, kaj lahko naprave dosežejo v pomnilniku (Intel VT-d ali AMD-Vi).
- **Ali lahko počistite ključe Secure Boot?** Vaše nastavitve UEFI vam morajo to dovoljevati. Nekateri prenosniki, kot mnogi Razer Blades, tega ne omogočajo in Secure Boot še ne morejo uporabljati.
- **Še vedno na Limine z diskom MBR?** Preden lahko Omarchy za Secure Boot preklopi na systemd-boot, mora disk, ki drži vašo sistemsko particijo EFI, uporabljati GPT. Preklop se ustavi, preden naredi spremembe, če najde MBR (`dos`).
- **Kateri zagonski nalagalnik?** Zaženite `omarchy boot backend`. Če piše `limine`, morate uporabiti meni namesto spodnjih korakov, ker najprej vaš računalnik prestavi na systemd-boot, zagonski nalagalnik, ki ga Secure Boot potrebuje. To zahteva dva ponovna zagona in tega ni mogoče razveljaviti. Prestavitev izbriše vaše starejše posnetke, Windows pa lahko odpade z zagonskega menija, zato se prepričajte, da lahko lastni zagonski meni vašega računalnika zažene Windows, preden začnete.

### Vklop Secure Boot

1. Preverite, ali je vaš računalnik pripravljen.

   ```bash
   sudo omarchy boot secure --check
   ```

   Če ne izpiše nič, ste pripravljeni. Če javi težavo, jo odpravite (glejte [Odpravljanje težav](#troubleshooting)) in znova zaženite preverjanje.

2. Če ste Omarchy Secure Boot že nastavili in obdržali njegove ključe ali svoje ključe upravljate s `sbctl`, preskočite na 3. korak. Če se zanašate na druge ključe Secure Boot po meri, se tukaj ustavite in preverite pri tistem, ki te ključe upravlja. Njihovo spreminjanje lahko ustavi zagon drugega operacijskega sistema. Sicer znova zaženite v nastavitve UEFI s `systemctl reboot --firmware-setup` in sledite spodnjim korakom za svojo vdelano programsko opremo, da vstopite v Setup Mode. Shranite končne spremembe in zaženite Omarchy.

3. Nazaj v Omarchy vpišite ključe Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 znova zaženite naravnost v nastavitve UEFI s `systemctl reboot --firmware-setup` in **Secure Boot** nastavite na **Enabled**, preden zaženete Omarchy. Ob prvem zagonu takoj po **Clear All Secure Boot Keys** lahko vdelana programska oprema HP enkrat pobriše novo vpisane ključe (tudi ob neposrednem vstopu v UEFI); če UEFI še vedno kaže **Platform Key: Not Enrolled**, izstopite brez shranjevanja, znova vpišite še enkrat in nato v UEFI omogočite **Secure Boot**. Na drugih modelih znova zaženite normalno.

4. Večina računalnikov po tem Secure Boot sama vklopi. Če ga vaš ne, ga vklopite v nastavitvah UEFI. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**.

   Na ploščah MSI, če imajo vaše nastavitve UEFI možnost **Secure Boot Preset**, poskrbite, da je nastavljena na **Maximum Security**, tudi če se Secure Boot samodejno vklopi. To storite, preden nadaljujete BitLocker, če ste ga začasno ustavili. Prednastavitev **Hardware/OS Compatibility** lahko dovoli zagonske komponente, ki ne prestanejo preverjanja podpisa.

5. Preverite, da deluje. Vsaka vrstica mora reči `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Če ste BitLocker začasno ustavili, zaženite Windows in ga [znova vklopite](#windows-and-bitlocker).

### Čiščenje ključev Secure Boot

Uporabite korake za svojo vdelano programsko opremo, da vstopite v Setup Mode. Na drugih znamkah izberite možnost, ki počisti **vse** ključe Secure Boot. **Restore Factory Keys** izberite le, kadar spodnji koraki to zahtevajo. Izogibajte se **Reset All Keys** in **Reset BIOS Defaults**. Imena menijev se med modeli razlikujejo, zato preverite priročnik računalnika, če možnosti ne najdete.

| Znamka | Kje to najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogočite **Custom Mode**, nato **Delete All Keys**. Custom Mode pustite vklopljen. Na modelih z menijem _Security_ InsydeH2O (kot je XPS 13 DX13260) nastavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, nato pod _Expert Key Management_ omogočite **Custom Mode** in **Delete all Keys** nastavite na **YES**; ob ponovnem zagonu sprejmite katero koli prikazano potrditveno kodo. Glejte [Odpravljanje težav](#troubleshooting). Če zaslon po tem med zagonom na namiznem računalniku z grafično kartico ostane črn, monitor namesto tega priključite na matično ploščo. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na nekaterih modelih **Reset to Setup Mode** ne počisti vseh. |
| **ASUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, izklopite **Provision Factory Default Keys**, nato _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Reset to Setup Mode_. Odgovorite ne, če ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ali _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, nato ob ponovnem zagonu potrdite. |
| **Framework** | _Security > Secure Boot > PK Options_: izbrišite samo **Platform Key (PK)**. Med brisanjem PK pustite **Enforce Secure Boot**, kot je. Izogibajte se **Erase all Secure Boot Settings**, kar lahko na prizadeti vdelani programski opremi stanje Secure Boot skrije pred Linuxom. Če ste ključe že izbrisali, izklopite **Enforce Secure Boot**, izberite **Restore Secure Boot to Factory Settings**, nato shranite in enkrat zaženite Omarchy. Vrnite se v vdelano programsko opremo, da izbrišete PK, in pustite **Enforce Secure Boot** izklopljen, dokler Omarchy ne vpiše svojih ključev. Po vpisu in ponovnem zagonu v UEFI znova vklopite **Enforce Secure Boot**, če Secure Boot ostane izklopljen. |

### Windows in BitLocker

BitLocker je šifriranje diska Windows in lahko zahteva svoj obnovitveni ključ, kadar se zagonska postavitev spremeni. Zato če uporabljate tudi Windows z BitLocker, ga med nastavljanjem Secure Boot začasno ustavite. (Začasna ustavitev tukaj zadostuje. Namestitev Omarchy ob Windows je drugačna: za to mora biti BitLocker [popolnoma izklopljen](04-dual-boot-install.md#bitlocker).)

Najprej shranite svoj 48-mestni obnovitveni ključ nekam drugam, ne na ta računalnik. Nato pred spreminjanjem katerih koli nastavitev UEFI v Windows kot skrbnik odprite terminal in zaženite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ko ste pripravljeni BitLocker znova vklopiti, zaženite Windows z lastnega zagonskega menija računalnika in to zaženite v skrbniškem terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Izklop Secure Boot

1. Če uporabljate Windows z BitLocker, ga najprej [začasno ustavite](#windows-and-bitlocker).
2. Znova zaženite v nastavitve UEFI s `systemctl reboot --firmware-setup` in **Secure Boot** nastavite na **Disabled**.
3. Nazaj v Omarchy zaženite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Če ste BitLocker začasno ustavili, zaženite Windows in ga [znova vklopite](#windows-and-bitlocker).

### Odpravljanje težav

| Težava | Rešitev |
|---|---|
| Preverjanje omenja module DKMS | Moduli DKMS so gonilniki, ki jih je vaš računalnik zgradil sam, in Secure Boot jih ne more naložiti. Odstranite paket `-dkms`, ki ga navede, in njegovo ostalo mapo v `/var/lib/dkms` ali ga zamenjajte s podpisano različico Omarchy, kot je `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za kontrolerje Xbox zaženite `omarchy install gaming xbox-controllers`. Podpisani gonilniki potrebujejo, da je `linux-omarchy` vaše edino jedro in da ni zadržano pred posodobitvami. |
| Manjka TPM 2.0 | V nastavitvah UEFI vklopite **TPM 2.0** (Intel PTT ali AMD fTPM). Če obstaja nastavitev banke PCR, izberite **SHA-256**. |
| IOMMU ni na voljo | V nastavitvah UEFI vklopite **Intel VT-d** ali **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Zaženite `sudo omarchy boot rebuild` in znova zaženite. |
| Napaka `immutable` pri ključu med vpisom | Obstoječi ključ vdelane programske opreme morda blokira vpis. Če nastavljate z novimi ključi, sledite [navodilom za svojo vdelano programsko opremo](#clearing-secure-boot-keys), da vstopite v Setup Mode. |
| Nastavitev vas vedno znova prosi, da počistite ključe, ali UEFI ponuja samo **Audit Mode** | Na prizadeti vdelani programski opremi Dell počistite vse ključe Secure Boot in v UEFI izberite **Audit Mode**. Na vdelani programski opremi XPS 13 DX13260 InsydeH2O (zavihek _Security_) nastavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, nato pod _Expert Key Management_ nastavite **Custom Mode** na **Enabled** in **Delete all Keys** na **YES** ter ob ponovnem zagonu sprejmite prikazano potrditveno kodo. Uveljavljanje Secure Boot ostane izklopljeno, medtem ko je vdelana programska oprema v Audit Mode. Zaženite Omarchy in odprite _Setup > Security > Secure Boot_. Izberite **Re-enroll Secure Boot keys**, če je ponujeno, nato potrdite **Enable Secure Boot now?** in sledite navodilom čarovnika za ponovni zagon. |
| `SecureBoot=0` po ponovnem zagonu | V nastavitvah UEFI vklopite **Secure Boot**. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**. |
| Napaka `extra signature` | Drugo orodje, kot je `sbctl sign`, je znova podpisalo zagonske datoteke Omarchy. Zaženite `sudo omarchy boot secure status` in uporabite `sudo sbctl remove-file <path>` za vsako pot, navedeno v vrstici `sbctl tracking`. Če napaka imenuje jedro, ga znova namestite s `sudo pacman -S linux-omarchy`. Če imenuje nalagalnik, zaženite `sudo pacman -S systemd-boot-omarchy-signed`. Nato zaženite `sudo omarchy boot rebuild`. Na datotekah Omarchy ne uporabljajte `sbctl sign`. |
| Ponastavitev na tovarniške nastavitve ali obnova posnetka zavrne zagon | Najprej [izklopite Secure Boot](#turn-off-secure-boot). |
