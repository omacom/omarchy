# Varnost

Omarchy jemlje varnost izjemno resno. To naj bi bil operacijski sistem, ki ga lahko uporabljate za _Resno delo_ v _Resničnem svetu_, kjer izguba prenosnika ne sme povzročiti varnostne krize. Takoj po namestitvi, brez da bi morali kar koli nastaviti:

- **Trenutna ISO-podoba Omarchy šifrira vaš sistem in datoteke.** Uporablja LUKS, standardno Linuxovo šifriranje diska. Vaše geslo za disk ščiti vaše datoteke, če računalnik izgubite ali vam ga ukradejo. Starejše namestitve so morda bile nastavljene brez šifriranja.
- **Požarni zid je vklopljen.** Ves dohodni promet je blokiran, razen tistega malo, kar domače omrežje potrebuje. Glejte [požarni zid](#the-firewall).
- **Varnostni popravki prispejo hitro.** Arch, distribucija, na kateri temelji Omarchy, je sprotno posodabljana distribucija, zato je popravek za vsako ranljivost na voljo takoj, ko je zapakiran. Zaženite `omarchy update` in ga imate.
- **Vaša programska oprema prihaja s kratkega seznama virov.** Glejte [od kod prihaja vaša programska oprema](#where-your-software-comes-from).

Preostanek tega poglavja govori o tem, kaj lahko spremenite: vaša gesla, kdaj vas računalnik vpraša zanje, kako računalnik predati naprej in Secure Boot. Za prijavo s prstnim odtisom in FIDO2 glejte [strojno preverjanje pristnosti](38-hardware-authentication.md).

## Spreminjanje gesel

Šifrirana namestitev ima dve gesli: eno ob zagonu odklene pogon, drugo je za prijavo in `sudo`. Namestitev ju nastavi enaki, _Update > Password_ v meniju Omarchy (`Super + Space`) pa ju spremeni skupaj, tako da ostaneta enaki. Vpraša vas za trenutno geslo pogona, nato za novo, spremeni geslo pogona in nato nastavi vaše prijavno geslo, da se ujema.

- Na računalniku brez šifriranja pogona spremeni samo vaše prijavno geslo.
- Če je sprememba prekinjena, znova zaženite _Update > Password_. Vpraša za geslo, ki zdaj odklene pogon, dokonča spremembo in nastavi vaše prijavno geslo nanj.
- Za spremembo gesla drugega šifriranega pogona v terminalu zaženite `omarchy drive password`.

## Sudo brez gesla

Včasih želite, da `sudo` neha spraševati, najpogosteje takrat, ko agent umetne inteligence za vas opravlja daljše obdobje sistemskega dela. _Setup > Security > Passwordless Sudo_ vas vpraša, kako dolgo naj bo dostop dovoljen: **15 minut**, **1 ura**, **1 dan** ali **Trajno**. Dokler je dostop aktiven, se poleg drugih kazalnikov v zgornji vrstici prikaže rdeča opozorilna ikona. Kliknite jo ali znova zaženite ukaz, da dostop izklopite. Z ukazom `omarchy sudo passwordless 30` lahko podate tudi svoje število minut (od 1 do 1440) ali uporabite `omarchy sudo passwordless permanent`.

Časovno omejen dostop samodejno poteče, tudi takoj po prebujanju iz stanja mirovanja, ki je prečkalo rok. Ponovni zagon računalnika ga konča predčasno. Trajni dostop preživi ponovne zagone in ostane omogočen, dokler ga ne onemogočite.

Posodobitev Omarchy lahko časovno omejen dostop konča predčasno. In če ukaz javi napako pri avtorizaciji ali čiščenju, jo odpravite, preden poskusite znova: napaka ne pomeni, da je dostop brez gesla izklopljen.

Pri tem imejte odprte oči: dokler je vklopljen, lahko vse, kar teče kot vaš uporabnik, brez vprašanja naredi karkoli kot root. To je celoten smisel in to je tudi celotno tveganje.

## Prijava brez gesla

Nekateri računalniki se morajo zagnati brez koga, ki bi vnesel geslo diska: oddaljen računalnik, domači strežnik ali tak, ki ste ga predali agentu. _Setup > Security > Passwordless Login_ vstavi ključ, ki odklene disk, v zagonsko podobo, tako da se računalnik zažene naravnost na vaše namizje, za **Naslednji zagon**, **Naslednje 3 zagone** ali **Vedno**. Tudi prebujanje iz spanja neha spraševati po vašem geslu. Zaženite ga znova, da ga izklopite, kar odstrani ključ z diska.

Dokler je vklopljena, šifriranje računalnika ne ščiti več pred nekom, ki ga vzame: ključ potuje z njim. Vklopite jo samo za toliko časa, kolikor jo potrebujete. (Za namestitve takih računalnikov brez nadzora glejte [namestitve brez nadzora](06-unattended-installs.md).)

## SSH agent

Če ima vaš ključ SSH geslo, vas vpraša zanj vsakič, ko uporabite `ssh` ali `git push`. SSH agent za vas hrani odklenjen ključ, tako da geslo vnesete enkrat. Omarchy ga privzeto ne poganja, vendar ga vklopite v enem koraku:

1. V meniju Omarchy izberite _Setup > Security > SSH Agent_.
2. Odjavite se in znova prijavite, da vsaka aplikacija ve zanj.

Prvič, ko uporabite ključ z geslom, vas pogovorno okno vpraša zanj, z možnostjo, da si ga zapomni v vaši zbirki ključev, tako da vas ne vpraša znova.

Če ga želite izklopiti, izberite _Remove > Services > SSH Agent_ in se odjavite ter znova prijavite.

Če za svoje ključe SSH uporabljate 1Password, tega ne potrebujete. 1Password ima svojega agenta.

## Požarni zid

Požarni zid je privzeto vklopljen in blokira ves dohodni promet, z nekaj izjemami:

| Dovoljeni dohodni promet | Zakaj |
| --- | --- |
| Vrata 53317 | Deljenje datotek z [LocalSend](https://localsend.org/) |
| Multicast DNS (vrata 5353) | Omogoča tiskalnikom in drugim napravam v vašem omrežju, da se med seboj najdejo. Tam tudi objavi ime vašega računalnika. |
| Ping, DHCP in odkrivanje UPnP | Standardne dovolitve UFW, vključno s pridobivanjem naslova od vašega usmerjevalnika |
| Poizvedbe DNS iz vsebnikov Docker | Sprejete samo na naslovu mostu Docker (172.17.0.1), računalnikovem lastnem razreševalniku, iz zasebnih obsegov naslovov, ki jih Docker dodeli svojim vsebnikom |

Dve dodatni stvari sta zaklenjeni, za kateri bi morda pričakovali, da sta odprti:

- **SSH je izklopljen**, dokler ga ne vklopite prek _Setup > Security > SSHD_, kar avtorizira vaš ključ SSH, izklopi prijave z geslom in šele nato odpre vrata 22 (s hitrostno omejitvijo proti napadom s surovo silo).
- **Docker ne more po nesreči odpreti vrat svetu.** Omarchy uporablja namestitev [ufw-docker](https://github.com/chaifeng/ufw-docker), da vaši vsebniki niso izpostavljeni.

## Od kod prihaja vaša programska oprema

Privzeto se Omarchy opira samo na pakete iz Archovih lastnih repozitorijev core/extra/multilib (na računalnikih ARM iz repozitorijev Arch Linux ARM) in svojega lastnega repozitorija paketov Omarchy. Programsko opremo lahko namestite iz AUR, vendar osnovna namestitev tega ne počne. Le nekaj izbirnih namestitev, kot so brskalniki tretjih oseb, vleče iz AUR.

Distribucijska infrastruktura Omarchy (ISO-podobe, paketi Omarchy, Archovo zrcalo) gostuje na omrežju CDN podjetja Cloudflare, za njegovo zaščito pred DDoS, ki ohranja njeno razpoložljivost. Vse je podpisano, glejte [ključi za podpisovanje](#signing-keys).

## Predaja računalnika, ki ste ga že uporabljali

Če svoj računalnik predajate nekomu drugemu, vam ga ni treba znova namestiti. V meniju Omarchy zaženite _Remove > Factory Reset_, vnesite `reset` za potrditev, vnesite geslo za šifriranje pogona, če vas vpraša, in znova zaženite.

To izbriše vsak uporabniški račun in vse v `/home`, zavrže vse pakete in sistemske spremembe, ki ste jih naredili od namestitve, in počisti identiteto računalnika: omrežne povezave, gostiteljske ključe in vse. Kar se znova zažene, je čarovnik za nastavitev s prvega zagona, pripravljen, da njegov novi lastnik vnese svoje ime in geslo, ki odklene tudi pogon, če je šifriran.

Tri stvari, ki jih morate vedeti prej:

- Deluje tako, da obnovi osnovni [posnetek](48-system-snapshots.md), ki ga namestitveni program naredi, zato je na voljo samo na računalnikih, nameščenih z ISO-podobe Omarchy.
- Ponastavitev na tovarniške nastavitve ni varno brisanje. Na nešifriranem pogonu izbriše vaše datoteke, na šifriranem pa spremeni geslo, ne da bi znova šifriral tisto, kar je bilo tam. Če so bili podatki občutljivi, pred ponovno namestitvijo in predajo računalnika uporabite postopek varnega brisanja proizvajalca pogona.
- Če ste vklopili Secure Boot, ga [izklopite](#turn-off-secure-boot) pred ponastavitvijo. Računalnik, ki je bil zaradi Secure Boot prestavljen na systemd-boot, se vrne na svoj izvirni zagonski nalagalnik, zato njegov naslednji lastnik Secure Boot nastavi od začetka.

## Ključi za podpisovanje

Vsaka ISO-podoba in paket Omarchy sta podpisana, tako da lahko preverite, da je to, kar ste prenesli, to, kar je Omarchy objavil. Javni ključ za vse podpise ISO-podobe in pakete iz repozitorija Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([preverite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Vsebuje ga tudi paket `omarchy/omarchy-keyring` in je način, kako vsaka prihodnja sprememba ključa doseže vaš računalnik.

Podpis za katero koli izdajo ISO najdete tako, da njenemu URL-ju dodate `.sig`, kot je `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ali `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-podobe kitajske izdaje se namesto tega začnejo z `omarchy-cn`, kot je `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot poskrbi, da vaš računalnik preveri, ali sta zagonski nalagalnik (majhen program, ki zažene Omarchy) in jedro podpisana, preden ju zažene, tako da se ob zagonu ne more naložiti nič prirejenega. Za vsakodnevno uporabo ga ne potrebujete, nekatere igre pa ga, kot je [Fortnite](23-gaming.md#fortnite).

Deluje na večini računalnikov Intel in AMD. Ni na voljo na računalnikih ARM (prenosniki RTX Spark, DGX Spark, prenosniki Snapdragon, Raspberry Pi), računalnikih Mac, Steam Deck ali HP ZBook Ultra G3a 16. ZBook potrebuje rešitev za spanje, ki je v nasprotju s Secure Boot.

Najlažji način nastavitve je _Setup > Security > Secure Boot_ v meniju Omarchy (`Super + Space`), ki vas vodi skozi vse spodaj in se po vsakem ponovnem zagonu znova odpre. Če te menijske postavke ni, Secure Boot na tej namestitvi ni na voljo. Spodnji koraki so ista stvar, opravljena ročno.

Več korakov se zgodi v vaših nastavitvah UEFI, zaslonu za nastavitev vdelane programske opreme, ki se je včasih imenoval BIOS. `systemctl reboot --firmware-setup` znova zažene naravnost vanj.

### Preden začnete

Vedite, čemu se odpoveste:

- Hibernacija ne deluje, dokler je Secure Boot vklopljen.
- Nekaterih starejših posnetkov ni mogoče obnoviti.

Nato preverite vsako od teh:

- **Windows z BitLocker?** [Začasno ustavite BitLocker](#windows-and-bitlocker) pred spreminjanjem karkoli v nastavitvah UEFI.
- **Posodobljeno?** Zaženite `omarchy update` in znova zaženite, če vas k temu pozove.
- **TPM 2.0 in IOMMU vklopljena?** V nastavitvah UEFI vklopite **TPM 2.0**, varnostni čip v vašem računalniku (pogosto imenovan Intel PTT ali AMD fTPM), in **IOMMU**, ki omejuje, kaj lahko naprave dosežejo v pomnilniku (Intel VT-d ali AMD-Vi).
- **Ali lahko počistite ključe Secure Boot?** Vaše nastavitve UEFI vam morajo to omogočati. Nekateri prenosniki, kot mnogi Razer Blade, tega ne omogočajo in Secure Boot še ne morejo uporabljati.
- **Kateri zagonski nalagalnik?** Zaženite `omarchy boot backend`. Če piše `limine`, morate uporabiti meni namesto spodnjih korakov, ker najprej prestavi vaš računalnik na systemd-boot, zagonski nalagalnik, ki ga Secure Boot potrebuje. To zahteva dva ponovna zagona in tega ni mogoče razveljaviti. Premik izbriše vaše starejše posnetke, Windows pa lahko izpade iz zagonskega menija, zato se pred začetkom prepričajte, da lahko računalnikov lastni zagonski meni zažene Windows.

### Vklop Secure Boot

1. Preverite, ali je vaš računalnik pripravljen.

   ```bash
   sudo omarchy boot secure --check
   ```

   Če ne izpiše ničesar, ste pripravljeni. Če javi težavo, jo odpravite (glejte [Odpravljanje težav](#troubleshooting)) in znova zaženite preverjanje.

2. Če ste Omarchy Secure Boot že nastavili in obdržali njegove ključe ali svoje ključe upravljate z `sbctl`, preskočite na korak 3. Če se zanašate na druge ključe Secure Boot po meri, se tukaj ustavite in preverite pri tistem, ki te ključe upravlja. Njihovo brisanje lahko drugemu operacijskemu sistemu prepreči zagon. Sicer znova zaženite v nastavitve UEFI z `systemctl reboot --firmware-setup`, počistite vse ključe Secure Boot, kot je prikazano v spodnji tabeli, nato shranite in zaprite.

3. Nazaj v Omarchy vklopite Secure Boot in znova zaženite:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Večina računalnikov po tem sama preklopi Secure Boot na vklopljeno. Če vaš ne, ga vklopite v nastavitvah UEFI. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**.

5. Preverite, da deluje. Vsaka vrstica mora reči `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Če ste začasno ustavili BitLocker, zaženite Windows in ga [znova vklopite](#windows-and-bitlocker).

### Brisanje ključev Secure Boot

Izberite možnost, ki počisti **vse** ključe. Ne izberite **Restore Factory Keys**, **Reset All Keys** ali **Reset BIOS Defaults**. Imena menijev se med modeli razlikujejo, zato preverite priročnik svojega računalnika, če ga ne najdete.

| Znamka | Kje ga najdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogočite **Custom Mode**, nato **Delete All Keys**. Pustite Custom Mode vklopljen. Če zaslon po tem ob zagonu ostane črn na namiznem računalniku z grafično kartico, priključite monitor namesto tega v matično ploščo. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na nekaterih modelih **Reset to Setup Mode** ne počisti vseh. |
| **ASUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, izklopite **Provision Factory Default Keys**, nato _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Reset to Setup Mode_. Odgovorite ne, če ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavite **Secure Boot Mode** na **Custom**, nato _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, nato potrdite ob ponovnem zagonu. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Pustite **Enforce Secure Boot** vklopljen. |

### Windows in BitLocker

BitLocker je Windowsovo šifriranje diska in lahko zahteva svojo obnovitveno kodo, ko se zagonska namestitev spremeni. Torej, če uporabljate tudi Windows z BitLocker, ga med nastavljanjem Secure Boot začasno ustavite. (Začasna ustavitev tukaj zadostuje. Namestitev Omarchy ob Windows je drugačna: za to mora biti BitLocker [popolnoma izklopljen](04-dual-boot-install.md#bitlocker).)

Najprej shranite svojo 48-mestno obnovitveno kodo nekam drugam kot na ta računalnik. Nato pred spreminjanjem kakršnih koli nastavitev UEFI odprite terminal kot skrbnik v Windows in zaženite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ko ste pripravljeni znova vklopiti BitLocker, zaženite Windows iz računalnikovega lastnega zagonskega menija in to zaženite v skrbniškem terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Izklop Secure Boot

1. Če uporabljate Windows z BitLocker, ga najprej [začasno ustavite](#windows-and-bitlocker).
2. Znova zaženite v nastavitve UEFI s `systemctl reboot --firmware-setup` in nastavite **Secure Boot** na **Disabled**.
3. Nazaj v Omarchy zaženite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Če ste začasno ustavili BitLocker, zaženite Windows in ga [znova vklopite](#windows-and-bitlocker).

### Odpravljanje težav

| Težava | Popravek |
|---|---|
| Preverjanje omenja module DKMS | Moduli DKMS so gonilniki, ki jih je vaš računalnik zgradil sam, in Secure Boot jih ne more naložiti. Odstranite paket `-dkms`, ki ga navede, in njegovo ostalo mapo v `/var/lib/dkms`, ali ga zamenjajte s podpisano različico Omarchy, kot je `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za krmilnike Xbox zaženite `omarchy install gaming xbox-controllers`. Podpisani gonilniki potrebujejo, da je `linux-omarchy` vaše edino jedro in da ni zadržano pred posodobitvami. |
| Manjka TPM 2.0 | V nastavitvah UEFI vklopite **TPM 2.0** (Intel PTT ali AMD fTPM). Če obstaja nastavitev banke PCR, izberite **SHA-256**. |
| IOMMU ni na voljo | V nastavitvah UEFI vklopite **Intel VT-d** ali **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Zaženite `sudo omarchy boot rebuild` in znova zaženite. |
| Napaka `immutable` ključa med vpisom | Vaša vdelana programska oprema je morda počistila samo en ključ. Če nastavljate z novimi ključi, uporabite možnost, ki počisti **vse** ključe Secure Boot. |
| `SecureBoot=0` po ponovnem zagonu | V nastavitvah UEFI vklopite **Secure Boot**. Na ploščah ASUS nastavite tudi **OS Type** na **Windows UEFI Mode**. |
| Napaka `extra signature` | Drugo orodje, kot je `sbctl sign`, je znova podpisalo zagonske datoteke Omarchy. Zaženite `sudo omarchy boot secure status` in uporabite `sudo sbctl remove-file <path>` za vsako pot, navedeno v vrstici `sbctl tracking`. Če napaka navede jedro, ga znova namestite s `sudo pacman -S linux-omarchy`. Če navede nalagalnik, zaženite `sudo pacman -S systemd-boot-omarchy-signed`. Nato zaženite `sudo omarchy boot rebuild`. Ne uporabljajte `sbctl sign` na datotekah Omarchy. |
| Ponastavitev na tovarniške nastavitve ali obnovitev posnetka zavrne zagon | Najprej [izklopite Secure Boot](#turn-off-secure-boot). |
