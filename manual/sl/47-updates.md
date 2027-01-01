# Posodobitve

En vnos v meniju poskrbi, da je vse posodobljeno: _Posodobitev > Omarchy_ v meniju Omarchy (`Super + Space`) ali `omarchy update` v terminalu. Posodobi sam Omarchy in vse pakete v sistemu, pred tem pa naredi [posnetek](48-system-snapshots.md), tako da slabo posodobitev lahko vedno razveljaviš že z enim ponovnim zagonom.

Ko je na voljo nova izdaja, se desno od ure prikaže ikona s krožno puščico. Klikni jo in postopek posodobitve se bo začel.

![Ikona za posodobitev ob uri v zgornji vrstici](images/update-available.webp)

### Kaj naredi posodobitev

Omarchy sam je nameščen kot običajni paketi pacman (pacman je upravitelj paketov v Archu) iz [repozitorija paketov Omarchy](https://github.com/omacom-io/omarchy-pkgs). Posodobitev:

1. Naredi posnetek sistema v trenutnem stanju.
2. Namesti [najnovejšo izdajo Omarchy](https://github.com/omacom/omarchy/releases) in posodobi vse sistemske pakete iz [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror).
3. Zažene vse čakajoče migracije, majhne skripte, ki tvojo obstoječo namestitev uskladijo z novo izdajo.
4. Posodobi pakete iz [AUR](https://aur.archlinux.org/), če si kakšne namestil.

### Ne posodabljaj neposredno s pacman ali yay

Če Arch že poznaš, te bo morda zamikalo, da bi sam preprosto zagnal `pacman -Syu` ali `yay -Syu`. A potem bi izpustil posnetek, migracije in posodobitve konfiguracije, ki jih Omarchy zažene skupaj z novimi paketi. Zato Omarchy neposredno nadgradnjo sistema ustavi in te namesto tega usmeri na `omarchy update`. (Če res veš, kaj počneš, ti bo varovalo povedalo, kako ga lahko obideš za eno samo transakcijo.)

### Vrnitev na stanje pred slabimi posodobitvami

Če imaš po posodobitvi težave, vrni sistem na posnetek, narejen tik pred njo. Izberi _Sistem > Posnetki_ v meniju Omarchy ali med zagonom računalnika drži `Space` in izberi posnetek iz časa pred posodobitvijo. Pri starejših namestitvah, ki se zaganjajo z Limine, med zagonom Limine pritisni katero koli tipko in tam izberi posnetek. Celoten postopek, vključno s tem, kaj storiti, ko se računalnik sploh noče zagnati, najdeš v [sistemskih posnetkih](48-system-snapshots.md).

Če so pokvarjene tvoje konfiguracijske datoteke in ne posodobitev, glej [ponastavitev na privzete vrednosti](44-dotfiles.md#resetting-to-the-defaults).

### Posodobitve vdelane programske opreme

Tvoji paketi niso edina stvar, ki zastara. Številni prenosniki in zunanje naprave prek Linux Vendor Firmware Service dobavljajo vdelano programsko opremo za BIOS, SSD in priklopne postaje, _Posodobitev > Vdelana programska oprema_ v meniju Omarchy pa bo prenesla in namestila vse, kar čaka na tvojo strojno opremo. Ob prvem zagonu namesti `fwupd`. Veliko vdelane programske opreme je mogoče zapisati le med ponovnim zagonom, zato se ne čudi, če boš pozvan k njemu.

Ko moraš spremeniti nastavitev v samem BIOS-u, v sistemskem meniju (`Super + Escape`) drži `Alt` in _Ponovni zagon_ se bo spremenil v _Ponovni zagon v BIOS_, kar računalnik znova zažene naravnost v nastavitve vdelane programske opreme, ne da bi ti bilo treba ob zagonu ujeti pravo tipko. Iz terminala je to `omarchy system firmware`.

### Štirje kanali

Kanal določa, kako sveže so tvoje posodobitve. Večina ljudi naj ostane na stable.

| Kanal | Kaj dobiš | Za koga je |
| --- | --- | --- |
| stable | [Uradne izdaje](https://github.com/omacom/omarchy/releases/) ter [stabilno Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror), ki za najnovejšimi paketi Arch zaostaja en mesec, tako da se nove nezdružljivosti odkrijejo, preden ti povzročijo težave | Vsi. Nove namestitve se začnejo tukaj (edge na Apple Silicon, kjer lahko pod _Posodobitev > Kanal_ izbereš stable). |
| RC | Kandidat za izdajo naslednje večje izdaje za končno preverjanje | Vsi, ki želijo pomagati pri končnem piljenju. Pridi se družit v #omarchy-release-candidates na Discordu. |
| edge | Najnovejše razvojne gradnje Omarchy in najnovejši paketi Arch, takoj ko so na voljo | Ljudje z izkušnjami z Linuxom, ki znajo obnoviti sistem s težavami in želijo pomagati pri zgodnjem odkrivanju težav. |
| dev | Omarchy, neposredno povezan z git izvodom izvorne kode v `~/omarchy`, v kombinaciji s paketi edge | Izkušeni uporabniki Linuxa, ki delajo neposredno na Omarchyju in so pripravljeni prenašati okvare. |

Med kanali preklapljaš z _Posodobitev > Kanal_ v meniju Omarchy ali z `omarchy channel set <stable|rc|edge|dev>` v terminalu, s `omarchy channel current` pa preveriš, kje si.

### Preklapljanje jeder

Jedro je srce Linuxa, del, ki komunicira s tvojo strojno opremo. Omarchy zaganja svoje jedro `linux-omarchy`, ob njem pa lahko imaš nameščena tudi druga, na primer privzeto jedro Arch `linux` ali poskusno gradnjo, ki jo preizkušaš.

Ko jih je več kot eno, jih _Posodobitev > Jedro_ v meniju Omarchy prikaže na seznamu s kljukico ob tistem, ki se privzeto zažene. Izberi drugo, enkrat vnesi geslo in po naslednjem ponovnem zagonu se bo zagnalo to. Druga jedra ostanejo v zagonskem meniju, tako da lahko eno še vedno izbereš ročno, če ti novo privzeto povzroča težave.

V terminalu:

- `omarchy kernel` prikaže trenutno privzeto jedro.
- `omarchy kernel list` prikaže, kaj je nameščeno.
- `omarchy kernel set <kernel>` preklopi.
