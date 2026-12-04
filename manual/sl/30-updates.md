# Posodobitve

Omarchy in tvoji paketi se posodabljajo prek _Posodobitev > Omarchy_ v meniju Omarchy (`Super + Space`).

Sam Omarchy je nameščen kot običajni paketi pacman iz [skladišča paketov Omarchy](https://github.com/omacom-io/omarchy-pkgs), zato posodobitev namesti [najnovejšo izdajo Omarchy](https://github.com/omacom/omarchy/releases), zažene vse čakajoče migracije, da tvoj sistem uskladi z najnovejšim, in posodobi vse sistemske pakete iz [zrcala Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) in [AUR](https://aur.archlinux.org/) (če si namestil kakšne pakete AUR).

Ko so na voljo nove izdaje, se bo desno od ure pojavila ikona krožne puščice. Klikni jo in postopek posodobitve se bo začel.

![update-available](images/update-available.webp)

### Štirje kanali

Omarchy se posodablja po štirih kanalih: stable, RC, edge in dev. Nove namestitve se začnejo na kanalu stable (edge na Apple Silicon, kjer lahko izbereš stable pod _Posodobitev > Kanal_), ki sledi [uradnim izdajam](https://github.com/omacom/omarchy/releases/) ter [stabilnemu zrcalu Omarchy Arch](https://github.com/omacom-io/omarchy-mirror), ki za najnovejšim zaostaja en mesec, da lahko ujamemo vse nove nezdružljivosti, ki zahtevajo spremembe konfiguracije, preden ljudem povzročijo težave.

Če pa želiš pomagati odkriti te morebitne težave, lahko uporabljaš kanal edge. Tako bodo tvoji paketi Omarchy sledili najnovejšim razvojnim gradnjam in lahko boš posodobil na najnovejše pakete Arch, takoj ko so na voljo. To počni le, če imaš izkušnje z Linuxom in znaš obnoviti sistem, ki ima težave.

Pred vsako novo večjo izdajo bomo končno preverjanje opravili s kanalom RC. Če želiš pomagati pri končnem poliranju, pridi viset v #omarchy-release-candidates na Discordu.

Nazadnje je tu še kanal dev, ki Omarchy poveže neposredno z izvodom izvorne kode git v `~/omarchy`, v kombinaciji s paketi edge. Ta kanal uporabljaj le, če si izkušen uporabnik Linuxa, delaš neposredno na Omarchyju in si pripravljen prenašati okvare.

Med kanali lahko preklapljaš z _Posodobitev > Kanal_ v meniju Omarchy (ali `omarchy channel set <stable|rc|edge|dev>` v terminalu, z `omarchy channel current` pa vidiš, kje si).

### Preklapljanje jeder

Omarchy zaganja svoje lastno jedro `linux-omarchy`, lahko pa imaš ob njem nameščena tudi druga, kot je privzeto jedro Arch `linux` ali poskusna gradnja, ki jo preizkušaš. Ko jih je več kot eno, jih _Posodobitev > Jedro_ v meniju Omarchy navede s kljukico ob tistem, ki se privzeto zažene. Izberi drugo, enkrat vnesi geslo in zagnalo se bo po naslednjem vnovičnem zagonu. Druga jedra ostanejo v zagonskem meniju, tako da lahko eno še vedno izbereš ročno, če ti novo privzeto povzroča težave. V terminalu z `omarchy kernel` vidiš trenutno privzeto, z `omarchy kernel list`, kaj je nameščeno, in z `omarchy kernel set <kernel>` preklopiš.

### Posodobitve vdelane programske opreme

Tvoji paketi niso edina stvar, ki zastara. Številni prenosniki in zunanje naprave pošiljajo vdelano programsko opremo za BIOS, SSD in priklopne postaje prek Linux Vendor Firmware Service, _Posodobitev > Vdelana programska oprema_ v meniju Omarchy pa bo prenesla in namestila vse, kar za tvojo strojno opremo čaka. Ob prvem zagonu namesti `fwupd`. Veliko vdelane programske opreme je mogoče zapisati le med vnovičnim zagonom, zato se ne čudi, če boš pozvan k njemu.

Ko moraš spremeniti nastavitev v samem BIOS-u, drži `Alt` v sistemskem meniju (`Super + Escape`) in _Vnovični zagon_ se spremeni v _Vnovični zagon v BIOS_, kar znova zažene neposredno v nastavitev vdelane programske opreme, ne da bi moral ob zagonu ujeti pravo tipko. Iz terminala je to `omarchy system firmware`.

### Opozorilo o neposrednih posodobitvah pacman/yay

Če Arch že poznaš, te bo morda zamikalo, da bi sam zagnal `pacman -Syu` ali `yay -Syu`, a če to storiš, boš izpustil posnetek, migracije in posodobitve konfiguracije, ki jih Omarchy zažene skupaj z novimi paketi. Zato bo Omarchy neposredno nadgradnjo sistema pravzaprav ustavil in te usmeril na `omarchy update`. (Če res veš, kaj počneš, ti bo varovalo povedalo, kako ga obideš za eno samo transakcijo.)

### Vrnitev slabih posodobitev

Če imaš po posodobitvi kdaj težavo, lahko sistem vrneš na posnetek, ustvarjen pred posodobitvijo. Pri novih namestitvah izberi _Sistem > Posnetki_ v meniju Omarchy ali drži `Space`, medtem ko se naprava zaganja, in izberi posnetek izpred posodobitve. Pri starejših namestitvah, ki se zaganjajo z Limine, pritisni katero koli tipko, ko se Limine zažene, in tam izberi posnetek. Glej [sistemski posnetki](47-system-snapshots.md) za to, kako posnetek spet postane tvoj sistem.

![bootloader](images/bootloader.webp)

Če so se tvoje konfiguracijske datoteke nekako poškodovale, lahko z `omarchy reinstall` v terminalu opraviš tudi vnovično namestitev Omarchyja. To bo znova namestilo vse privzete pakete Omarchy, te postavilo na stable (edge na Apple Silicon), znižalo vse pakete, ki so preveč novi, in ponastavilo vse konfiguracijske datoteke. Upoštevaj, da bodo pri tem prepisane vse tvoje uporabniške spremembe konfiguracije privzetih nastavitev Omarchyja!
