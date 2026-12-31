# Varnost

Omarchy jemlje varnost izjemno resno. To naj bi bil operacijski sistem, ki ga lahko uporabljate za _Resnično delo_ v _resničnem svetu_, kjer izguba prenosnika ne sme povzročiti varnostne krize. Takoj po namestitvi, brez kakršnega koli nastavljanja z vaše strani:

- **Trenutni Omarchy ISO šifrira vaš sistem in datoteke.** Uporablja LUKS, standardno šifriranje diska v Linuxu. Vaše geslo za disk ščiti vaše datoteke, če računalnik izgubite ali vam ga ukradejo. Starejše namestitve so bile morda nastavljene brez šifriranja.
- **Požarni zid je vklopljen.** Ves dohodni promet je blokiran, razen tistega malo, ki ga domače omrežje potrebuje. Glejte [požarni zid](#the-firewall).
- **Varnostni popravki prispejo hitro.** Arch, distribucija, na kateri temelji Omarchy, je sproti posodabljana distribucija, zato je popravek za vsako ranljivost na voljo takoj, ko je zapakiran. Zaženite `omarchy update` in ga imate.
- **Vaša programska oprema prihaja s kratkega seznama virov.** Glejte [od kod prihaja vaša programska oprema](#where-your-software-comes-from).

Preostanek tega poglavja opisuje, kaj lahko spremenite: vaša gesla, kdaj vas naprava vpraša zanje, kako napravo predate naprej in Secure Boot. Za prijavo s prstnim odtisom in FIDO2 glejte [strojna avtentikacija](38-hardware-authentication.md).

## Spreminjanje gesel

Šifrirana namestitev ima dve gesli: eno ob zagonu odklene pogon, drugo je za prijavo in `sudo`. Namestitev ju nastavi enako, _Posodobi > Geslo_ v meniju Omarchy (`Super + Space`) pa ju spremeni skupaj, tako da ostaneta enaki. Vpraša vas za trenutno geslo pogona, nato za novo, spremeni geslo pogona in nato nastavi vaše prijavno geslo, da se ujema.

- Na napravi brez šifriranja pogona spremeni samo vaše prijavno geslo.
- Če je sprememba prekinjena, znova zaženite _Posodobi > Geslo_. Vpraša vas za geslo, ki pogon odklene zdaj, dokonča spremembo in nanj nastavi vaše prijavno geslo.
- Če želite spremeniti geslo drugega šifriranega pogona, v terminalu zaženite `omarchy drive password`.

## Deljenje računalnika

_Nastavi > Uporabniki > Dodaj_ da nekomu drugemu račun na vašem računalniku. Vsak si izbere svoje geslo in to geslo je vse, kar je treba, da poveste, kdo ste: ko se računalnik zažene, vnesite svojega in odpre se vaše namizje, vnesite njihovega in odpre se njihovo. Prijavni zaslon deluje enako.

Če želite zamenjati osebo, zaklenite zaslon in pustite, da vnese svoje geslo. Vaše namizje ostane odprto za njihovim in se vrne takšno, kot ste ga pustili, ko zaklenete njihovega in vnesete svojega. Ikona ljudi na desnem koncu zgornje vrstice pokaže, kdo je prijavljen in koliko prostora zasedajo datoteke posamezne osebe; izbira nekoga tam zaklene zaslon za vas. Zaustavitev ali ponovni zagon vas opozori, ko je še nekdo drug prijavljen.

- **Skrbniki** lahko spreminjajo sistem ter dodajajo ali brišejo ljudi. **Standardni** uporabniki tega ne morejo.
- Geslo vsake osebe mora biti drugačno od gesel vseh drugih. Skrbnik lahko vsakomur nastavi novega pod _Nastavi > Uporabniki_. Standardni uporabniki spremenijo svojega pod _Posodobi > Geslo_, razen če je računalnik šifriran, kjer to stori skrbnik.
- Na šifriranem računalniku geslo vsake osebe odpre disk, zato je disk varen samo toliko kot najšibkejše med njimi. Računi v vsakdanji uporabi ljudem preprečujejo dostop do datotek drug drugega, vendar lahko nekdo, ki zna odpreti disk in ve, kako, prebere vse na njem, zato računalnik delite z ljudmi, ki jim zaupate.
- Zaklepanje diska (spodaj) deluje za eno osebo. Dodajanje druge ga izklopi, skupaj z njegovim obnovitvenim ključem.
- Ko nekoga izbrišete, njegovo geslo preneha odpirati disk. Njihove datoteke lahko obdržite, takrat postanejo vaše.

## sudo brez gesla

Včasih želite, da `sudo` preneha spraševati, najpogosteje takrat, ko agent AI za vas opravlja daljše sistemsko delo. _Nastavi > Varnost > sudo brez gesla_ to vklopi in ostane vklopljeno, tudi po ponovnih zagonih, dokler ga ne izklopite. Ves čas je ob drugih kazalnikih v zgornji vrstici opozorilna ikona, v večini tem rdeča. Kliknite jo ali znova zaženite ukaz, da sudo brez gesla izklopite. Iz terminala je to `omarchy security passwordless sudo`.

Če ukaz sporoči napako pri avtorizaciji ali čiščenju, jo odpravite, preden poskusite znova: napaka ne pomeni, da je sudo brez gesla izklopljen.

Pri tej možnosti imejte odprte oči: medtem ko je vklopljena, lahko vse, kar teče kot vaš uporabnik, brez vprašanja stori vse kot root. To je ves smisel in to je tudi vse tveganje.

## Zaklepanje diska

Na računalniku z varnostnim čipom TPM 2.0 _Nastavi > Varnost > Zaklepanje diska_ poveže vaš šifrirani disk s tem računalnikom. Ob zagonu še vedno vnesete isto geslo za disk, vendar deluje samo skupaj s čipom, zato nekdo, ki disk vzame ven ali ga kopira, ga ne more odpreti samo z geslom. Nova namestitev to običajno sama vklopi, kadar računalnik to podpira, vendar pusti izklopljeno na šifriranem disku, ki ste ga pripravili sami.

Vklop vam da obnovitveni ključ, razen če ga disk že ima. Shranite ga v svoj upravitelj gesel: odpre disk, če čip kdaj ponastavijo ali zamenjajo. Znova izberite Zaklepanje diska, da ga izklopite, kar morate storiti, preden disk premaknete v drug računalnik ali zamenjate matično ploščo. V terminalu isto stori `omarchy security tpm`.

## Prijava brez gesla

Nekatere naprave se morajo zagnati, ne da bi bil kdo tam, da bi vnesel geslo za disk: oddaljena naprava, domači strežnik ali takšna, ki ste jo predali agentu. _Nastavi > Varnost > Prijava brez gesla_ vstavi ključ, ki odklene disk, v zagonsko sliko, zato se naprava zažene naravnost na vaše namizje. Tudi prebujanje iz spanja ali z nedejavnega zaslona preneha spraševati po vašem geslu, zato vas vpraša samo takrat, ko ste zaslon zaklenili sami. Ostane vklopljena, z opozorilno ikono v zgornji vrstici, dokler te ikone ne kliknete ali je znova ne zaženete, da jo izklopite, kar odstrani ključ z diska.

Medtem ko je vklopljena, šifriranje naprave ne ščiti več pred nekom, ki jo vzame: ključ potuje z njo. Vklopite jo samo za toliko časa, kolikor jo potrebujete. (Za nenadzorovane namestitve takšnih naprav glejte [nenadzorovane namestitve](06-unattended-installs.md).)

## Ključi SSH

Vsak računalnik s TPM-jem, varnostnim čipom, vgrajenim v večino prenosnikov od leta 2016, ima lahko svoj ključ SSH, vezan na ta čip. Med vašimi računalniki se nikoli ne kopira nič tajnega, izguba prenosnika pa pomeni odstranitev enega ključa. Zaženite `omarchy security ssh key`, da vidite javni ključ tega računalnika. Prvič ga ustvari.

Ključ deluje brez gesla za ključ ali poziva, njegova datoteka pa je na kateri koli drugi napravi neuporabna, zato je ni mogoče kopirati drugam in tam uporabiti. Program, ki na tem računalniku teče kot vi, ga med delovanjem še vedno lahko uporabi. Ključi TPM so ECDSA, ne Ed25519, kar GitHub in OpenSSH sprejemata.

Računalnik brez TPM-ja, kot je Mac z Apple Silicon, od Omarchy ne dobi ključa. Prinesite svojega, z geslom za ključ.

Če želite ključ uporabljati med svojimi računalniki, se prijavite z `gh auth login`, da v meniju SSH pokažete Objavi in Prekliči.

1. Na vsakem računalniku izberite _Nastavi > Varnost > SSH > Objavi ključ na GitHub_ ali zaženite `omarchy security ssh publish`. Ustvari ključ, če ga še ni, ga kopira in odpre stran GitHub za dodajanje. Naslovite ga z imenom računalnika, da jih boste lahko ločili. To je tudi tisto, kar vam omogoča `git push` prek SSH.
2. Na računalniku, v katerega se želite prijaviti, izberite _Nastavi > Varnost > SSH > Dovoli prijave_ in se odločite, da svoje ključe vzamete z GitHub.
3. Ko računalnik dodate ali umaknete, na tistih, v katere se prijavljate, izberite _Nastavi > Varnost > SSH > Sinhroniziraj ključe z GitHub_ (ali zaženite `omarchy security ssh sync`). Doda ključe, objavljene od takrat, in odstrani tiste, ki ste jih izbrisali z GitHub. Ključi, ki ste jih dodali ročno, ostanejo pri miru. Vsak račun je pripet na svoj ID računa GitHub, zato če nekdo drug kdaj prevzame vaše uporabniško ime, sinhronizacija zavrne, namesto da bi spustila noter njihove ključe. Po preimenovanju svojega računa sinhronizirajte novo ime.

Če želite računalnik umakniti ali odrezati izgubljenega, izberite _Nastavi > Varnost > SSH > Prekliči ključ na GitHub_ (ali zaženite `omarchy security ssh revoke`). Odpre stran GitHub z vašimi ključi in pokaže prstni odtis tega računalnika, da lahko izbrišete pravega, nato sinhronizirajte kot v 3. koraku. Če izbrišete zadnji ključ na svojem računu GitHub, sinhronizacija zavrne, namesto da bi vas zaklenila ven, zato njegovo vrstico `github:` iz `~/.ssh/authorized_keys` odstranite ročno.

Če ima vsak ključ na sinhroniziranem računu že lokalne omejitve SSH, sinhronizacija zabeleži njegov ID računa GitHub v komentar `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstranite ta komentar, da prenehate sinhronizirati, hkrati pa obdržite svoje omejene ključe.

GitHub odstrani ključe, ki z njim niso bili uporabljeni eno leto. Računalnik, ki se prijavlja samo v vaše druge računalnike, bo na ta način odpadel, naslednja sinhronizacija pa mu odstrani dostop.

## Agent SSH

Na računalniku s TPM-jem Omarchy kar takoj poganja agenta SSH: agenta TPM, ki hrani ključ tega računalnika. Drugi ključi, ki jih dodate z `ssh-add`, gredo naprej do lastnega agenta OpenSSH za njim, zato en agent služi obema, geslo za ključ pa vnesete enkrat na prijavo.

Če ste prej nastavili starejšega agenta gcr, ga je Omarchy pustil pri miru. Izberite _Nastavi > Varnost > SSH > Preklopi na TPM_, da se premaknete, nato se odjavite in znova prijavite. Ustvari ključ tega računalnika in če `~/.ssh/config` pošilja ssh do gcr, to vrstico usmeri na agenta TPM in obdrži staro datoteko kot `~/.ssh/config.bak`. Po vsaki prijavi zaženite `ssh-add path/to/private-key`, da odklenete ključ, ki ga je gcr odklepaval iz vaše obeske za ključe.

Če za SSH uporabljate 1Password, njegova vrstica `IdentityAgent` v `~/.ssh/config` pošilja ssh mimo ključa tega računalnika in `omarchy security ssh key` to pove. Odstranite to vrstico, da uporabite ključ TPM, ali obdržite oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokaže, kako agentu TPM omogočiti, da doseže tudi ključe 1Password.

## Požarni zid

Požarni zid je privzeto vklopljen in blokira ves dohodni promet, z nekaj izjemami:

| Dovoljeni dohodni promet | Zakaj |
| --- | --- |
| Vrata 53317 | [LocalSend](https://localsend.org/) deljenje datotek |
| Multicast DNS (vrata 5353) | Omogoča tiskalnikom in drugim napravam v vašem omrežju, da najdejo ena drugo. Tam tudi oznanja ime vašega računalnika. |
| Ping, DHCP in odkrivanje UPnP | Standardne dovoljene možnosti UFW, vključno s pridobivanjem naslova od vašega usmerjevalnika |
| Poizvedbe DNS iz vsebnikov Docker | Sprejete samo na naslovu mostu Docker (172.17.0.1), lastnem razreševalniku računalnika, iz zasebnih obsegov naslovov, ki jih Docker daje svojim vsebnikom |

Še dve stvari sta zaklenjeni, za kateri bi morda pričakovali, da sta odprti:

- **SSH je izklopljen**, dokler ga ne vklopite prek _Nastavi > Varnost > SSH > Dovoli prijave_, kar avtorizira vaš ključ SSH, izklopi prijave z geslom in šele nato odpre vrata 22 (z omejitvijo hitrosti proti grobi sili). _Ustavi prijave_ v istem meniju ga znova izklopi.
- **Docker ne more po nesreči odpreti vrat v svet.** Omarchy uporablja nastavitev [ufw-docker](https://github.com/chaifeng/ufw-docker), da vaših vsebnikov ne izpostavi.

## Od kod prihaja vaša programska oprema

Privzeto se Omarchy opira samo na pakete iz Archovih lastnih skladišč core/extra/multilib (na napravah ARM iz skladišč Arch Linux ARM) in svojega lastnega skladišča paketov Omarchy. Vgrajena namestitvena programa za brskalnik in urejevalnik uporabljata tudi ti skladišči. Programsko opremo iz AUR lahko še vedno namestite z _Namesti > AUR_.

Distribucijska infrastruktura Omarchy (ISO-ji, paketi Omarchy, zrcalo Arch) gostuje na CDN Cloudflare, za njegovo zaščito pred DDoS, ki jo ohranja na voljo. Vse je podpisano, glejte [podpisni ključi](#signing-keys).

## Predaja naprave, ki ste jo že uporabljali

Če svojo napravo predajate nekomu drugemu, je ni treba znova namestiti. Zaženite _Odstrani > Ponastavitev na tovarniške nastavitve_ v meniju Omarchy, vnesite `reset` za potrditev, vnesite geslo za šifriranje pogona, če vas vpraša, in znova zaženite.

To izbriše vsak uporabniški račun in vse v `/home`, zavrže vse pakete in sistemske spremembe, ki ste jih naredili od namestitve, in počisti identiteto naprave: omrežne povezave, gostiteljske ključe in vse. Kar se vrne, je čarovnik za nastavitev s prvega zagona, pripravljen, da novi lastnik vnese svoje ime in geslo, ki odklene tudi pogon, če je šifriran.

Najprej morate vedeti tri stvari:

- Deluje tako, da obnovi osnovni [posnetek](48-system-snapshots.md), ki ga posname namestitveni program, zato je na voljo samo na napravah, nameščenih z Omarchy ISO.
- Ponastavitev na tovarniške nastavitve ni varno brisanje. Na nešifriranem pogonu izbriše vaše datoteke, na šifriranem pa spremeni geslo brez ponovnega šifriranja tistega, kar je bilo tam. Če so bili podatki občutljivi, pred ponovno namestitvijo in predajo naprave uporabite postopek varnega brisanja proizvajalca pogona.
- Če ste vklopili Secure Boot, ga [izklopite](#turn-off-secure-boot) pred ponastavitvijo. Naprava, ki je bila zaradi Secure Boot premaknjena na systemd-boot, se vrne na svoj izvirni zagonski nalagalnik, zato njen naslednji lastnik Secure Boot nastavi od začetka.

## Podpisni ključi

Vsak Omarchy ISO in paket je podpisan, zato lahko preverite, da je to, kar ste prenesli, tisto, kar je Omarchy objavil. Javni ključ za vse podpise ISO in pakete skladišča Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([preverite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` ga tudi vsebuje in je način, kako vsaka prihodnja sprememba ključa doseže vašo napravo.

Podpis za katero koli izdajo ISO najdete tako, da njenemu URL-ju dodate `.sig`, na primer `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ali `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-ji kitajske izdaje se namesto tega začnejo z `omarchy-cn`, na primer `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot poskrbi, da vaš računalnik preveri, ali sta zagonski nalagalnik (majhen program, ki zažene Omarchy) in jedro podpisana, preden ju zažene, zato se ob zagonu ne more naložiti nič prirejenega. Za vsakdanjo uporabo ga ne potrebujete, nekatere igre pa ga, na primer [Fortnite](23-gaming.md#fortnite).

Deluje na večini računalnikov Intel in AMD ter na napravah UEFI ARM64 s TPM 2.0, ARM SMMU in podpisanim jedrom ARM64 (`linux-omarchy-efi-signed`, kot so podprti prenosniki Snapdragon). Ni na voljo na računalnikih Mac, Raspberry Pi, Steam Deck ali napravah ARM brez TPM 2.0 ali upravljanja ključev UEFI Secure Boot.

Najlažji način, da ga nastavite, je _Nastavi > Varnost > Secure Boot_ v meniju Omarchy (`Super + Space`), ki vas vodi skozi nastavitev in se po vsakem ponovnem zagonu znova odpre. Če tega elementa menija ni, Secure Boot na tej namestitvi ni na voljo. Spodnji koraki so ista stvar, opravljena ročno. Na ploščah MSI preverite tudi prednastavitev vdelane programske opreme v 4. koraku poglavja [Vklop možnosti Secure Boot](#turn-on-secure-boot).

Več korakov se zgodi v vaših nastavitvah UEFI, zaslonu za nastavitev vdelane programske opreme, ki se je včasih imenoval BIOS. `systemctl reboot --firmware-setup` znova zažene naravnost vanj.

### Preden začnete

Vedite, čemu se odrečete:

- Mirovanje ne deluje, medtem ko je Secure Boot vklopljen.
- Nekaterih starejših posnetkov ni mogoče obnoviti.

Nato preverite vsako od teh stvari:

- **Windows z BitLocker?** Pred spreminjanjem česar koli v nastavitvah UEFI [začasno ustavite BitLocker](#windows-and-bitlocker).
- **Posodobljeno?** Zaženite `omarchy update` in znova zaženite, če vas k temu pozove.
- **TPM 2.0 in IOMMU vklopljena?** V nastavitvah UEFI vklopite **TPM 2.0**, varnostni čip v vašem računalniku (pogosto imenovan Intel PTT ali AMD fTPM), in **IOMMU**, ki omejuje, kaj lahko naprave dosežejo v pomnilniku (Intel VT-d ali AMD-Vi).
- **Ali lahko počistite ključe Secure Boot?** Vaše nastavitve UEFI vam morajo to omogočati. Nekateri prenosniki, kot številni Razer Blades, tega ne omogočajo in Secure Boot še ne morejo uporabljati.
- **Še vedno na Limine z diskom MBR?** Preden lahko Omarchy za Secure Boot preklopi na systemd-boot, mora disk, na katerem je vaša sistemska particija EFI, uporabljati GPT. Preklop se ustavi, preden kaj spremeni, če najde MBR (`dos`).
- **Kateri zagonski nalagalnik?** Zaženite `omarchy boot backend`. Če pove `limine`, morate uporabiti meni namesto spodnjih korakov, ker najprej premakne vaš računalnik na systemd-boot, zagonski nalagalnik, ki ga Secure Boot potrebuje. To zahteva dva ponovna zagona in tega ni mogoče razveljaviti. Premik izbriše vaše starejše posnetke, Windows pa lahko odpade iz zagonskega menija, zato se pred začetkom prepričajte, da lahko lastni zagonski meni vašega računalnika zažene Windows.

### Vklop možnosti Secure Boot

1. Preverite, ali je vaš računalnik pripravljen.

   ```bash
   sudo omarchy boot secure --check
   ```

   Če ne izpiše ničesar, ste pripravljeni. Če sporoči težavo, jo odpravite (glejte [Odpravljanje težav](#troubleshooting)) in znova zaženite preverjanje.

2. Če ste Omarchy Secure Boot že nastavili in obdržali njegove ključe ali svoje ključe upravljate z `sbctl`, preskočite na 3. korak. Če se zanašate na druge ključe Secure Boot po meri, se tukaj ustavite in se posvetujte s tistim, ki te ključe upravlja. Spreminjanje teh ključev lahko drugemu operacijskemu sistemu prepreči zagon. Sicer znova zaženite v nastavitve UEFI z `systemctl reboot --firmware-setup` in sledite spodnjim korakom za svojo vdelano programsko opremo, da vstopite v Setup Mode. Shranite končne spremembe in zaženite Omarchy.

3. Nazaj v Omarchy vpišite ključe Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 znova zaženite naravnost v nastavitve UEFI z `systemctl reboot --firmware-setup` in nastavite **Secure Boot** na **Enabled**, preden zaženete Omarchy. Ob prvem zagonu takoj po **Clear All Secure Boot Keys** lahko vdelana programska oprema HP enkrat izbriše na novo vpisane ključe (tudi ob neposrednem vstopu v UEFI); če UEFI še vedno pokaže **Platform Key: Not Enrolled**, izstopite brez shranjevanja, enkrat znova vpišite, nato v UEFI omogočite **Secure Boot**. Na drugih modelih znova zaženite običajno.

4. Večina računalnikov po tem sama vklopi Secure Boot. Če vaš tega ne stori, ga vklopite v nastavitvah UEFI. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**.

   Na ploščah MSI se, če imajo vaše nastavitve UEFI možnost **Secure Boot Preset**, prepričajte, da je nastavljena na **Maximum Security**, tudi če se je Secure Boot vklopil samodejno. To storite, preden nadaljujete BitLocker, če ste ga začasno ustavili. Prednastavitev **Hardware/OS Compatibility** lahko dovoli zagonske komponente, ki ne prestanejo preverjanja podpisa.

5. Preverite, ali deluje. Vsaka vrstica mora povedati `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Če ste začasno ustavili BitLocker, zaženite Windows in [ga znova vklopite](#windows-and-bitlocker).

### Brisanje ključev Secure Boot

Uporabite korake za svojo vdelano programsko opremo, da vstopite v Setup Mode. Na drugih znamkah izberite možnost, ki počisti **vse** ključe Secure Boot. **Restore Factory Keys** izberite samo takrat, ko ti koraki to zahtevajo. Izogibajte se **Reset All Keys** in **Reset BIOS Defaults**. Imena menijev se med modeli razlikujejo, zato preverite priročnik svojega računalnika, če možnosti ne najdete.

| Znamka | Kje to najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogočite **Custom Mode**, nato **Delete All Keys**. Pustite Custom Mode vklopljen. Na modelih z menijem _Security_ InsydeH2O (kot je XPS 13 DX13260) nastavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, nato pod _Expert Key Management_ omogočite **Custom Mode** in nastavite **Delete all Keys** na **YES**; sprejmite vsako potrditveno kodo, prikazano ob ponovnem zagonu. Glejte [Odpravljanje težav](#troubleshooting). Če zaslon po tem ob zagonu na namiznem računalniku z grafično kartico ostane črn, monitor priključite namesto tega v matično ploščo. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na nekaterih modelih **Reset to Setup Mode** ne počisti vseh. |
| **ASUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, izklopite **Provision Factory Default Keys**, nato _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Reset to Setup Mode_. Odgovorite ne, če ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ali _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, nato potrdite ob ponovnem zagonu. |
| **Framework** | _Security > Secure Boot > PK Options_: izbrišite samo **Platform Key (PK)**. Med brisanjem PK pustite **Enforce Secure Boot** takšen, kot je. Izogibajte se **Erase all Secure Boot Settings**, kar lahko na prizadeti vdelani programski opremi skrije stanje Secure Boot pred Linuxom. Če ste ključe že izbrisali, izklopite **Enforce Secure Boot**, izberite **Restore Secure Boot to Factory Settings**, nato shranite in enkrat zaženite Omarchy. Vrnite se v vdelano programsko opremo, da izbrišete PK, in pustite **Enforce Secure Boot** izklopljen, dokler Omarchy ne vpiše svojih ključev. Po vpisu in ponovnem zagonu v UEFI znova vklopite **Enforce Secure Boot**, če Secure Boot ostane izklopljen. |

### Windows in BitLocker

BitLocker je šifriranje diska v Windows in lahko zahteva svoj obnovitveni ključ, ko se zagonska nastavitev spremeni. Zato, če uporabljate tudi Windows z BitLocker, ga med nastavljanjem Secure Boot začasno ustavite. (Začasna ustavitev tukaj zadostuje. Namestitev Omarchy ob Windows je drugačna: zanjo mora biti BitLocker [popolnoma izklopljen](04-dual-boot-install.md#bitlocker).)

Najprej shranite svoj 48-mestni obnovitveni ključ nekam drugam, ne na ta računalnik. Nato, preden spremenite kakršne koli nastavitve UEFI, v Windows odprite terminal kot skrbnik in zaženite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ko ste pripravljeni BitLocker znova vklopiti, zaženite Windows iz lastnega zagonskega menija svojega računalnika in to zaženite v skrbniškem terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Izklop možnosti Secure Boot

1. Če uporabljate Windows z BitLocker, ga najprej [začasno ustavite](#windows-and-bitlocker).
2. Znova zaženite v nastavitve UEFI z `systemctl reboot --firmware-setup` in nastavite **Secure Boot** na **Disabled**.
3. Nazaj v Omarchy zaženite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Če ste začasno ustavili BitLocker, zaženite Windows in [ga znova vklopite](#windows-and-bitlocker).

### Odpravljanje težav

| Težava | Rešitev |
|---|---|
| Preverjanje omenja module DKMS | Moduli DKMS so gonilniki, ki jih je vaš računalnik zgradil sam, in Secure Boot jih ne more naložiti. Odstranite paket `-dkms`, ki ga navede, in njegovo preostalo mapo v `/var/lib/dkms` ali ga zamenjajte s podpisano različico Omarchy, kot je `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za krmilnike Xbox zaženite `omarchy install gaming xbox-controllers`. Podpisani gonilniki potrebujejo `linux-omarchy` kot vaše edino jedro, ki ni zadržano pred posodobitvami. |
| Manjka TPM 2.0 | V nastavitvah UEFI vklopite **TPM 2.0** (Intel PTT ali AMD fTPM). Če obstaja nastavitev banke PCR, izberite **SHA-256**. |
| IOMMU ni na voljo | V nastavitvah UEFI vklopite **Intel VT-d** ali **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Zaženite `sudo omarchy boot rebuild` in znova zaženite. |
| Napaka ključa `immutable` med vpisom | Obstoječ ključ vdelane programske opreme morda blokira vpis. Če nastavljate z novimi ključi, sledite [navodilom za svojo vdelano programsko opremo](#clearing-secure-boot-keys), da vstopite v Setup Mode. |
| Nastavitev vas nenehno vpraša, da počistite ključe, ali UEFI ponuja samo **Audit Mode** | Na prizadeti vdelani programski opremi Dell počistite vse ključe Secure Boot in v UEFI izberite **Audit Mode**. Na vdelani programski opremi XPS 13 DX13260 InsydeH2O (zavihek _Security_) nastavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, nato pod _Expert Key Management_ nastavite **Custom Mode** na **Enabled** in **Delete all Keys** na **YES** ter sprejmite potrditveno kodo, prikazano ob ponovnem zagonu. Uveljavljanje Secure Boot ostane izklopljeno, medtem ko je vdelana programska oprema v Audit Mode. Zaženite Omarchy in odprite _Nastavi > Varnost > Secure Boot_. Izberite **Re-enroll Secure Boot keys**, če je ponujeno, nato potrdite **Enable Secure Boot now?** in sledite navodilom čarovnika za ponovni zagon. |
| `SecureBoot=0` po ponovnem zagonu | V nastavitvah UEFI vklopite **Secure Boot**. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**. |
| Napaka `extra signature` | Drugo orodje, kot je `sbctl sign`, je znova podpisalo zagonske datoteke Omarchy. Zaženite `sudo omarchy boot secure status` in uporabite `sudo sbctl remove-file <path>` za vsako pot, navedeno v vrstici `sbctl tracking`. Če napaka navede jedro, ga znova namestite s `sudo pacman -S linux-omarchy`. Če navede nalagalnik, zaženite `sudo pacman -S systemd-boot-omarchy-signed`. Nato zaženite `sudo omarchy boot rebuild`. Na datotekah Omarchy ne uporabljajte `sbctl sign`. |
| Ponastavitev na tovarniške nastavitve ali obnova posnetka noče teči | Najprej [izklopite Secure Boot](#turn-off-secure-boot). |
