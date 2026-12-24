# Varnost

Omarchy jemlje varnost izjemno resno. To naj bo operacijski sistem, ki ga lahko uporabljate za _resnično delo_ v _resničnem svetu_, kjer izguba prenosnika ne sme povzročiti varnostne krize. Že v osnovi, ne da bi morali kar koli nastaviti:

- **Trenutna slika ISO sistema Omarchy šifrira vaš sistem in datoteke.** Uporablja LUKS, standardno šifriranje diska v Linuxu. Vaše geslo za disk ščiti vaše datoteke, če računalnik izgubite ali vam ga ukradejo. Starejše namestitve so bile morda nastavljene brez šifriranja.
- **Požarni zid je vklopljen.** Ves dohodni promet je blokiran, razen tistega malo, kar domače omrežje potrebuje. Glejte [požarni zid](#the-firewall).
- **Varnostni popravki prispejo hitro.** Arch, distribucija, na kateri temelji Omarchy, je sproti posodabljana distribucija, tako da je popravek za vsako ranljivost na voljo, takoj ko je zapakiran. Zaženite `omarchy update` in ga imate.
- **Vaša programska oprema prihaja s kratkega seznama virov.** Glejte [od kod prihaja vaša programska oprema](#where-your-software-comes-from).

Preostanek tega poglavja govori o tem, kaj lahko spremenite: vaša gesla, kdaj računalnik vpraša po njih, kako računalnik predati naprej in Secure Boot. Za prijavo s prstnim odtisom in FIDO2 glejte [strojno avtentikacijo](38-hardware-authentication.md).

## Spreminjanje gesel

Šifrirana namestitev ima dve gesli: eno ob zagonu odklene pogon, drugo je za prijavo in `sudo`. Nastavitev ju naredi enaki, _Update > Password_ v meniju Omarchy (`Super + Space`) pa spremeni obe hkrati, tako da ostaneta enaki. Vpraša za trenutno geslo pogona, nato za novo, spremeni geslo pogona in nato vaše prijavno geslo nastavi na isto.

- Na računalniku brez šifriranja pogona spremeni samo vaše prijavno geslo.
- Če je sprememba prekinjena, znova zaženite _Update > Password_. Vpraša za geslo, ki zdaj odklene pogon, dokonča spremembo in nanj nastavi vaše prijavno geslo.
- Za spremembo gesla drugega šifriranega pogona v terminalu zaženite `omarchy drive password`.

## Sudo brez gesla

Včasih želite, da `sudo` preneha spraševati, najpogosteje kadar agent umetne inteligence za vas opravlja dolg odsek sistemskega dela. _Setup > Security > Passwordless Sudo_ to vklopi in ostane vklopljeno, tudi po ponovnih zagonih, dokler ga ne izklopite. Rdeča opozorilna ikona ves čas sedi ob drugih kazalnikih v zgornji vrstici. Kliknite jo ali znova zaženite ukaz, da sudo brez gesla izklopite. V terminalu je to `omarchy security passwordless sudo`.

Če ukaz javi napako pri avtorizaciji ali čiščenju, jo odpravite, preden poskusite znova: napaka ne pomeni, da je sudo brez gesla izklopljen.

Bodite trezni glede tega: medtem ko je vklopljeno, lahko vse, kar teče kot vaš uporabnik, naredi vse kot root, ne da bi bilo vprašano. To je ves smisel in to je tudi vse tveganje.

## Prijava brez gesla

Nekateri računalniki se morajo zagnati, ko ni nikogar tam, da bi vnesel geslo za disk: oddaljeni računalnik, domači strežnik ali tak, ki ste ga predali agentu. _Setup > Security > Passwordless Login_ vstavi ključ, ki odklene disk, v zagonsko sliko, tako da se računalnik zažene naravnost na vaše namizje. Tudi prebujanje iz spanja preneha spraševati po vašem geslu. Ostane vklopljeno, z rdečo opozorilno ikono v zgornji vrstici, dokler ne kliknete te ikone ali ga znova zaženete, da ga izklopite, kar odstrani ključ z diska.

Medtem ko je vklopljeno, šifriranje računalnika ne ščiti več pred nekom, ki ga vzame: ključ potuje z njim. Vklopite ga samo za toliko časa, kolikor ga potrebujete. (Za nenadzorovane namestitve takih računalnikov glejte [nenadzorovane namestitve](06-unattended-installs.md).)

## Ključi SSH

Vsak računalnik s TPM, varnostnim čipom, vgrajenim v večino prenosnikov od leta 2016, ima lahko svoj ključ SSH, vezan na ta čip. Nič skrivnega se nikoli ne kopira med vašimi računalniki, izguba prenosnika pa pomeni odstranitev enega ključa. Zaženite `omarchy security ssh key`, da vidite javni ključ tega računalnika. Prvič ga ustvari.

Ključ deluje brez geselne fraze ali poziva, njegova datoteka pa je na katerem koli drugem računalniku neuporabna, tako da ga ni mogoče kopirati drugam in uporabiti drugje. Program, ki teče kot vi na tem računalniku, ga lahko med delovanjem še vedno uporablja. Ključi TPM so ECDSA, ne Ed25519, kar sprejemata tako GitHub kot OpenSSH.

Računalnik brez TPM, kot je Mac z Apple Silicon, od Omarchy ne dobi ključa. Prinesite svojega, z geselno frazo.

Če želite ključ uporabljati med svojimi računalniki, se prijavite z `gh auth login`, da se v meniju SSH prikažeta Publish in Revoke.

1. Izberite _Setup > Security > SSH > Publish SSH Key to GitHub_ na vsakem računalniku ali zaženite `omarchy security ssh publish`. Ustvari ključ, če ga še ni, ga kopira in odpre stran GitHub za njegovo dodajanje. Poimenujte ga z imenom računalnika, da jih boste lahko ločili. To vam omogoča tudi `git push` prek SSH.
2. Na računalniku, v katerega se želite prijaviti, izberite _Setup > Security > SSH > Allow SSH Logins_ in izberite prevzem svojih ključev z GitHub.
3. Ko dodate ali upokojite računalnik, izberite _Setup > Security > SSH > Sync SSH Keys from GitHub_ (ali zaženite `omarchy security ssh sync`) na tistih, v katere se prijavljate. Doda ključe, objavljene od takrat, in odstrani tiste, ki ste jih izbrisali z GitHub. Ključi, ki ste jih dodali ročno, ostanejo pri miru. Vsak račun je pripet na ID svojega računa GitHub, tako da če kdo drug kdaj prevzame vaše uporabniško ime, sinhronizacija zavrne, namesto da bi spustila njegove ključe. Po preimenovanju lastnega računa sinhronizirajte novo ime.

Za upokojitev računalnika ali odrezanje izgubljenega izberite _Setup > Security > SSH > Revoke SSH Key on GitHub_ (ali zaženite `omarchy security ssh revoke`). Odpre stran GitHub z vašimi ključi in pokaže prstni odtis tega računalnika, da lahko izbrišete pravega, nato sinhronizirajte kot v 3. koraku. Če izbrišete zadnji ključ na svojem računu GitHub, sinhronizacija zavrne, namesto da bi vas zaklenila ven, zato ročno odstranite njegovo vrstico `github:` iz `~/.ssh/authorized_keys`.

Če ima vsak ključ na sinhroniziranem računu že lokalne omejitve SSH, sinhronizacija zabeleži ID njegovega računa GitHub v komentar `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstranite ta komentar, da prenehate sinhronizirati, medtem ko ohranite svoje omejene ključe.

GitHub odstrani ključe, ki z njim niso bili uporabljeni eno leto. Računalnik, ki se prijavlja samo v vaše druge računalnike, bo tako odpadel, naslednja sinhronizacija pa mu odstrani dostop.

## Agent SSH

Na računalniku s TPM Omarchy že v osnovi poganja agenta SSH: agenta TPM, ki hrani ključ tega računalnika. Drugi ključi, ki jih dodate z `ssh-add`, gredo naprej k lastnemu agentu OpenSSH za njim, tako da en agent služi obema, vi pa geselno frazo ključa vnesete enkrat na prijavo.

Če ste prej nastavili starejšega agenta gcr, ga je Omarchy pustil pri miru. Izberite _Setup > Security > SSH > Switch SSH to TPM_, da se preselite, nato se odjavite in znova prijavite. Ustvari ključ tega računalnika, in če `~/.ssh/config` pošilja ssh k gcr, to vrstico usmeri na agenta TPM in staro datoteko ohrani kot `~/.ssh/config.bak`. Po vsaki prijavi zaženite `ssh-add path/to/private-key`, da odklenete ključ, ki ga je gcr včasih odklepaval iz vaše shrambe ključev.

Če uporabljate 1Password za SSH, njegova vrstica `IdentityAgent` v `~/.ssh/config` pošilja ssh mimo ključa tega računalnika in `omarchy security ssh key` to pove. Odstranite to vrstico, da uporabite ključ TPM, ali ohranite oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokaže, kako agentu TPM omogočiti, da doseže tudi ključe 1Password.

## Požarni zid

Požarni zid je privzeto vklopljen in blokira ves dohodni promet, z nekaj izjemami:

| Kaj je dovoljeno noter | Zakaj |
| --- | --- |
| Vrata 53317 | Souporaba datotek z [LocalSend](https://localsend.org/) |
| Multicast DNS (vrata 5353) | Omogoča, da tiskalniki in druge naprave v vašem omrežju najdejo druga drugo. Tam objavi tudi ime vašega računalnika. |
| Ping, DHCP in odkrivanje UPnP | Standardne dovoljitve UFW, vključno s pridobivanjem naslova od vašega usmerjevalnika |
| Poizvedbe DNS iz vsebnikov Docker | Sprejete samo na naslovu mostu Docker (172.17.0.1), lastnem razreševalniku računalnika, iz zasebnih obsegov naslovov, ki jih Docker daje svojim vsebnikom |

Še dve stvari sta zaklenjeni, za kateri bi morda pričakovali, da sta odprti:

- **SSH je izklopljen**, dokler ga ne vklopite prek _Setup > Security > SSH > Allow SSH Logins_, kar avtorizira vaš ključ SSH, izklopi prijave z geslom in šele nato odpre vrata 22 (z omejitvijo hitrosti proti napadom z grobo silo). _Stop SSH Logins_ v istem meniju ga znova izklopi.
- **Docker ne more po nesreči odpreti vrat v svet.** Omarchy uporablja nastavitev [ufw-docker](https://github.com/chaifeng/ufw-docker), da vaši vsebniki ne bodo izpostavljeni.

## Od kod prihaja vaša programska oprema

Privzeto se Omarchy opira samo na pakete iz Archovih lastnih repozitorijev core/extra/multilib (na računalnikih ARM iz repozitorijev Arch Linux ARM) in svojega lastnega repozitorija paketov Omarchy. Programsko opremo lahko namestite iz AUR, vendar osnovna namestitev tega ne počne. Samo nekaj izbirnih namestitev, kot so brskalniki tretjih ponudnikov, vleče iz AUR.

Distribucijska infrastruktura Omarchy (slike ISO, paketi Omarchy, zrcalo Arch) gostuje na CDN podjetja Cloudflare, za njegovo zaščito pred DDoS, kar jo ohranja na voljo. Vse je podpisano, glejte [podpisne ključe](#signing-keys).

## Predaja računalnika, ki ste ga že uporabljali

Če računalnik predajate nekomu drugemu, vam ga ni treba znova namestiti. Zaženite _Remove > Factory Reset_ v meniju Omarchy, vnesite `reset` za potrditev, vnesite geslo za šifriranje pogona, če ste pozvani, in znova zaženite.

To izbriše vsak uporabniški račun in vse v `/home`, zavrže vse pakete in sistemske spremembe, ki ste jih naredili od namestitve, in počisti identiteto računalnika: omrežne povezave, gostiteljske ključe in vse. Kar se vrne, je čarovnik za nastavitev s prvega zagona, pripravljen, da njegov novi lastnik vnese svoje ime in geslo, ki odklene tudi pogon, če je šifriran.

Tri stvari, ki jih morate vedeti prej:

- Deluje tako, da obnovi osnovni [posnetek](48-system-snapshots.md), ki ga naredi namestitveni program, zato je na voljo samo na računalnikih, nameščenih s slike ISO Omarchy.
- Tovarniška ponastavitev ni varno brisanje. Na nešifriranem pogonu izbriše vaše datoteke, na šifriranem pa spremeni geslo, ne da bi znova šifrirala, kar je bilo tam. Če so bili podatki občutljivi, pred ponovno namestitvijo in predajo računalnika uporabite postopek varnega brisanja proizvajalca pogona.
- Če ste vklopili Secure Boot, ga pred ponastavitvijo [izklopite](#turn-off-secure-boot). Računalnik, ki je bil zaradi Secure Boot preseljen na systemd-boot, se vrne na svoj izvirni zagonski nalagalnik, tako da njegov naslednji lastnik Secure Boot nastavi od začetka.

## Podpisni ključi

Vsaka slika ISO in paket Omarchy sta podpisana, tako da lahko preverite, da je to, kar ste prenesli, to, kar je objavil Omarchy. Javni ključ za vse podpise slik ISO in pakete repozitorija Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([preverite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` ga prav tako vsebuje in je način, kako vsaka prihodnja sprememba ključa doseže vaš računalnik.

Podpis za katero koli izdajo slike ISO najdete tako, da njenemu URL dodate `.sig`, kot `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ali `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Slike ISO kitajske izdaje se namesto tega začnejo z `omarchy-cn`, kot `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot poskrbi, da vaš računalnik preveri, ali sta zagonski nalagalnik (majhen program, ki zažene Omarchy) in jedro podpisana, preden ju zažene, tako da se ob zagonu ne more naložiti nič prirejenega. Za vsakodnevno uporabo ga ne potrebujete, nekatere igre pa ga, kot je [Fortnite](23-gaming.md#fortnite).

Deluje na večini osebnih računalnikov Intel in AMD ter na računalnikih UEFI ARM64 s TPM 2.0, ARM SMMU in podpisanim jedrom ARM64 (`linux-omarchy-efi-signed`, kot so podprti prenosniki Snapdragon). Ni na voljo na računalnikih Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ali računalnikih ARM brez TPM 2.0 ali upravljanja ključev UEFI Secure Boot. ZBook potrebuje obvoz za spanje, ki je v nasprotju s Secure Boot.

Najlažji način nastavitve je _Setup > Security > Secure Boot_ v meniju Omarchy (`Super + Space`), ki vas vodi skozi nastavitev in se po vsakem ponovnem zagonu znova odpre. Če tega menijskega elementa ni, Secure Boot na tej namestitvi ni na voljo. Spodnji koraki so ista stvar, opravljena ročno. Na ploščah MSI preverite tudi prednastavitev vdelane programske opreme v 4. koraku razdelka [Vklop Secure Boot](#turn-on-secure-boot).

Več korakov se zgodi v vaših nastavitvah UEFI, zaslonu za nastavitev vdelane programske opreme, ki se je včasih imenoval BIOS. `systemctl reboot --firmware-setup` znova zažene naravnost vanj.

### Preden začnete

Vedite, čemu se odpovedujete:

- Hibernacija ne deluje, medtem ko je Secure Boot vklopljen.
- Nekaterih starejših posnetkov ni mogoče obnoviti.

Nato preverite vsako od teh:

- **Windows z BitLocker?** Pred spreminjanjem česar koli v nastavitvah UEFI [začasno ustavite BitLocker](#windows-and-bitlocker).
- **Posodobljeno?** Zaženite `omarchy update` in znova zaženite, če to zahteva.
- **TPM 2.0 in IOMMU vklopljena?** V nastavitvah UEFI vklopite **TPM 2.0**, varnostni čip v vašem računalniku (pogosto imenovan Intel PTT ali AMD fTPM), in **IOMMU**, ki ograjuje, do česa lahko naprave dosežejo v pomnilniku (Intel VT-d ali AMD-Vi).
- **Ali lahko počistite ključe Secure Boot?** Vaše nastavitve UEFI vam morajo to omogočati. Nekateri prenosniki, kot mnogi Razer Blades, tega ne omogočajo in še ne morejo uporabljati Secure Boot.
- **Še vedno na Limine z diskom MBR?** Preden lahko Omarchy preklopi na systemd-boot za Secure Boot, mora disk, ki vsebuje vašo sistemsko particijo EFI, uporabljati GPT. Preklop se ustavi, preden naredi spremembe, če najde MBR (`dos`).
- **Kateri zagonski nalagalnik?** Zaženite `omarchy boot backend`. Če piše `limine`, morate uporabiti meni namesto spodnjih korakov, ker najprej preseli vaš računalnik na systemd-boot, zagonski nalagalnik, ki ga Secure Boot potrebuje. To zahteva dva ponovna zagona in tega ni mogoče razveljaviti. Selitev izbriše vaše starejše posnetke, Windows pa lahko odpade z zagonskega menija, zato se pred začetkom prepričajte, da lahko lastni zagonski meni vašega računalnika zažene Windows.

### Vklop Secure Boot

1. Preverite, ali je vaš računalnik pripravljen.

   ```bash
   sudo omarchy boot secure --check
   ```

   Če ne izpiše ničesar, ste pripravljeni. Če javi težavo, jo odpravite (glejte [Odpravljanje težav](#troubleshooting)) in preverjanje zaženite znova.

2. Če ste že nastavili Omarchy Secure Boot in ohranili njegove ključe ali upravljate svoje ključe z `sbctl`, preskočite na 3. korak. Če se zanašate na druge ključe Secure Boot po meri, se tukaj ustavite in preverite pri tistem, ki upravlja te ključe. Njihovo brisanje lahko prepreči zagon drugega operacijskega sistema. Sicer znova zaženite v nastavitve UEFI z `systemctl reboot --firmware-setup`, počistite vse ključe Secure Boot, kot je prikazano v spodnji tabeli, nato shranite in zapustite.

3. Nazaj v Omarchy vpišite ključe Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 znova zaženite naravnost v nastavitve UEFI z `systemctl reboot --firmware-setup` in nastavite **Secure Boot** na **Enabled**, preden zaženete Omarchy. Ob prvem zagonu takoj po **Clear All Secure Boot Keys** lahko vdelana programska oprema HP enkrat izbriše na novo vpisane ključe (tudi ob neposrednem vstopu v UEFI); če UEFI še vedno prikazuje **Platform Key: Not Enrolled**, zapustite brez shranjevanja, znova vpišite še enkrat in nato omogočite **Secure Boot** v UEFI. Na drugih modelih znova zaženite običajno.

4. Večina računalnikov Secure Boot po tem vklopi sama. Če vaš tega ne stori, ga vklopite v nastavitvah UEFI. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**.

   Na ploščah MSI, če imajo vaše nastavitve UEFI možnost **Secure Boot Preset**, se prepričajte, da je nastavljena na **Maximum Security**, tudi če se je Secure Boot vklopil samodejno. To storite, preden nadaljujete BitLocker, če ste ga začasno ustavili. Prednastavitev **Hardware/OS Compatibility** lahko dovoli zagonske komponente, ki ne prestanejo preverjanja podpisa.

5. Preverite, da deluje. Vsaka vrstica mora reči `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Če ste začasno ustavili BitLocker, zaženite Windows in ga [znova vklopite](#windows-and-bitlocker).

### Brisanje ključev Secure Boot

Izberite možnost, ki počisti **vse** ključe. Ne izberite **Restore Factory Keys**, **Reset All Keys** ali **Reset BIOS Defaults**. Imena menijev se med modeli razlikujejo, zato preverite priročnik svojega računalnika, če je ne najdete.

| Znamka | Kje ga najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogočite **Custom Mode**, nato **Delete All Keys**. Pustite Custom Mode vklopljen. Na modelih z menijem _Security_ InsydeH2O (kot je XPS 13 DX13260) nastavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, nato pod _Expert Key Management_ omogočite **Custom Mode** in nastavite **Delete all Keys** na **YES**; sprejmite vsako potrditveno kodo, prikazano ob ponovnem zagonu. Glejte [Odpravljanje težav](#troubleshooting). Če zaslon zatem ob zagonu na namiznem računalniku z grafično kartico ostane črn, monitor priključite namesto tega na matično ploščo. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na nekaterih modelih **Reset to Setup Mode** ne počisti vseh. |
| **ASUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, izklopite **Provision Factory Default Keys**, nato _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Reset to Setup Mode_. Odgovorite ne, če ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ali _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, nato potrdite ob ponovnem zagonu. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Pustite **Enforce Secure Boot** vklopljen. |

### Windows in BitLocker

BitLocker je šifriranje diska sistema Windows in lahko zahteva svojo obnovitveno kodo, ko se zagonska nastavitev spremeni. Torej če uporabljate tudi Windows z BitLocker, ga med nastavljanjem Secure Boot začasno ustavite. (Začasna ustavitev tukaj zadostuje. Namestitev Omarchy ob Windows je drugačna: za to mora biti BitLocker [popolnoma izklopljen](04-dual-boot-install.md#bitlocker).)

Najprej shranite svojo 48-mestno obnovitveno kodo nekam drugam, ne na ta računalnik. Nato pred spreminjanjem kakršnih koli nastavitev UEFI odprite terminal kot skrbnik v Windows in zaženite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ko ste pripravljeni znova vklopiti BitLocker, zaženite Windows iz lastnega zagonskega menija svojega računalnika in to zaženite v skrbniškem terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Izklop Secure Boot

1. Če uporabljate Windows z BitLocker, ga najprej [začasno ustavite](#windows-and-bitlocker).
2. Znova zaženite v nastavitve UEFI z `systemctl reboot --firmware-setup` in nastavite **Secure Boot** na **Disabled**.
3. Nazaj v Omarchy zaženite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Če ste začasno ustavili BitLocker, zaženite Windows in ga [znova vklopite](#windows-and-bitlocker).

### Odpravljanje težav

| Težava | Rešitev |
|---|---|
| Preverjanje omenja module DKMS | Moduli DKMS so gonilniki, ki jih je vaš računalnik zgradil sam, Secure Boot pa jih ne more naložiti. Odstranite paket `-dkms`, ki ga imenuje, in njegovo preostalo mapo v `/var/lib/dkms` ali ga zamenjajte s podpisano različico Omarchy, kot je `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za krmilnike Xbox zaženite `omarchy install gaming xbox-controllers`. Podpisani gonilniki potrebujejo, da je `linux-omarchy` vaše edino jedro in da ni zadržano pred posodobitvami. |
| Manjka TPM 2.0 | V nastavitvah UEFI vklopite **TPM 2.0** (Intel PTT ali AMD fTPM). Če obstaja nastavitev banke PCR, izberite **SHA-256**. |
| IOMMU ni na voljo | V nastavitvah UEFI vklopite **Intel VT-d** ali **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Zaženite `sudo omarchy boot rebuild` in znova zaženite. |
| Napaka `immutable` pri vpisu ključa | Vaša vdelana programska oprema je morda počistila samo en ključ. Če nastavljate z novimi ključi, uporabite možnost, ki počisti **vse** ključe Secure Boot. |
| Nastavitev vas nenehno prosi, da počistite ključe, ali UEFI ponuja samo **Audit Mode** | Na prizadeti vdelani programski opremi Dell počistite vse ključe Secure Boot in v UEFI izberite **Audit Mode**. Na vdelani programski opremi XPS 13 DX13260 InsydeH2O (zavihek _Security_) nastavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, nato pod _Expert Key Management_ nastavite **Custom Mode** na **Enabled** in **Delete all Keys** na **YES** ter sprejmite potrditveno kodo, prikazano ob ponovnem zagonu. Uveljavljanje Secure Boot ostane izklopljeno, medtem ko je vdelana programska oprema v Audit Mode. Zaženite Omarchy in odprite _Setup > Security > Secure Boot_. Izberite **Re-enroll Secure Boot keys**, če je ponujeno, nato potrdite **Enable Secure Boot now?** in sledite navodilom čarovnika za ponovni zagon. |
| `SecureBoot=0` po ponovnem zagonu | V nastavitvah UEFI vklopite **Secure Boot**. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**. |
| Napaka `extra signature` | Drugo orodje, kot je `sbctl sign`, je znova podpisalo zagonske datoteke Omarchy. Zaženite `sudo omarchy boot secure status` in uporabite `sudo sbctl remove-file <path>` za vsako pot, navedeno v vrstici `sbctl tracking`. Če napaka imenuje jedro, ga znova namestite s `sudo pacman -S linux-omarchy`. Če imenuje nalagalnik, zaženite `sudo pacman -S systemd-boot-omarchy-signed`. Nato zaženite `sudo omarchy boot rebuild`. Ne uporabljajte `sbctl sign` na datotekah Omarchy. |
| Tovarniška ponastavitev ali obnovitev posnetka noče teči | Najprej [izklopite Secure Boot](#turn-off-secure-boot). |
