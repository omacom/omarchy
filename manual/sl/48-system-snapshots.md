# Posnetki sistema

Posnetek je shranjena kopija vašega sistema, v katero se lahko znova zaženete, ko gre kaj narobe. Omarchy ga samodejno ustvari pred vsako posodobitvijo, zato slabe posodobitve nikoli ni več kot en ponovni zagon oddaljene od razveljavitve. Svojega lahko kadar koli ustvarite z `omarchy snapshot create`.

Posnetek zajema sistem, ne vaših lastnih datotek. Vrne korenski datotečni sistem, kjer živita operacijski sistem in njegovi paketi, ne pa `/home`. Torej je popravek za pokvarjeno posodobitev sistema in ne način za obnovitev izgubljenih osebnih datotek. Za te potrebujete lastno varnostno kopijo: glejte [posnetki niso varnostne kopije](#snapshots-are-not-backups).

## Kateri zagonski nalagalnik imate?

Zagonski nalagalnik je majhen program, ki zažene Omarchy ob vklopu računalnika, in tam so ob zagonu navedeni tudi posnetki. Omarchy uporablja enega od dveh, koraki pa se razlikujejo. Zaženite `omarchy boot backend`, da vidite, katerega imate:

| Kaj izpiše | Kaj imate | Kje ga najdete |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Nove namestitve UEFI |
| `limine` | Limine | Starejše namestitve, računalniki z BIOS in Intel Maci |

## S systemd-boot

1. **Zaženite posnetek.** V meniju Omarchy (`Super + Space`) izberite _Sistem > Posnetki_ in izberite posnetek, v katerega se želite zagnati. Računalnik se enkrat znova zažene vanj. Če se sistem ne zažene dovolj daleč za to, med zagonom računalnika držite `Space`, da se prikaže zagonski meni, kjer je vsak posnetek naveden od najnovejšega do najstarejšega z različico Omarchy in datumom.
2. **Preizkusite ga.** Posnetek se zažene z začasno plastjo na vrhu, zato ga lahko uporabljate kot običajno, vendar bo vse, kar spremenite, ob naslednjem ponovnem zagonu izginilo.
3. **Naredite ga za svoj sistem.** Kliknite obvestilo, ki se prikaže ob prijavi, izberite _Sistem > Posnetki > Obnovi ta posnetek_ ali zaženite `omarchy snapshot restore`. Obnovitev se izvede med ponovnim zagonom računalnika.

Sistem, kakršen je bil pred obnovitvijo, ostane v zagonskem meniju kot _Pred obnovitvijo_, `omarchy snapshot restore backup` pa ga vrne nazaj.

Iz terminala:

| Ukaz | Kaj naredi |
| --- | --- |
| `omarchy snapshot list` | Navede posnetke, v katere se lahko zaženete |
| `omarchy snapshot boot 12` | Enkrat se znova zažene v posnetek 12 |
| `omarchy snapshot restore 12` | Ob naslednjem ponovnem zagonu naredi posnetek 12 za sistem |
| `omarchy snapshot restore --cancel` | Pred tem ponovnim zagonom si premislite |

## Z Limine

1. **Odprite zagonski meni.** Privzeto ostane skrit, zato takoj ob zagonu Limine pritisnite katero koli tipko, da ga prikažete.
2. **Zaženite posnetek.** Izberite posnetek, v katerega se želite zagnati, glede na datum in različico. Različica Omarchy v času posnetka je prikazana v spodnjem levem kotu.

![Zagonski meni Limine s seznamom datiranih posnetkov pod Omarchy](images/snapshots-bootloader.webp)

3. **Naredite ga za svoj sistem.** Ko ste prijavljeni, se pojavi obvestilo, ki vam pove, da ste v zagonskem posnetku. Kliknite ga, da začnete obnovitev, ali zaženite `omarchy snapshot restore`.

![Obvestilo, da ste v posnetku in ga morate obnoviti pred ponovnim zagonom](images/snapshots-restore.webp)

Namestitev Limine se premakne na systemd-boot, ko zaženete _Nastavitev > Varnost > Varen zagon_ (glejte [Varen zagon](49-security.md#secure-boot)). Tega premika ni mogoče razveljaviti in izbriše posnetke, ustvarjene pred njim, zato se najprej prepričajte, da nobenega od njih ne potrebujete.

## Česa se obnovitev ne dotakne

Ker `/home` ni povrnjen, vas lahko po obnovitvi presenetita dve stvari:

- **Vaš imenik `~/.config` ostane tak, kot je.** Če se vračate na starejšo različico knjižnice ali aplikacije, ki svoje konfiguracijske datoteke shranjuje v novejši obliki, boste to morali urediti ročno.
- **Tudi Omarchyjev zapis o tem, katere migracije so bile že izvedene, se ohrani.** Živi v vašem domačem imeniku, zato migracije, ki so se izvedle po ustvarjanju posnetka, ostanejo označene kot opravljene, čeprav so bile spremembe, ki so jih naredile v korenskem datotečnem sistemu, povrnjene, in jih naslednji `omarchy update` ne bo znova zagnal. Če torej po obnovitvi znova posodobite in nekaj, kar je nastavila prejšnja posodobitev, še vedno manjka, je to verjeten razlog.

## Posnetki niso varnostne kopije

Posnetki ščitijo sistem, ne vašega dela. Ne vključujejo vašega domačega imenika in živijo na istem pogonu kot vse ostalo, zato ne morejo vrniti datoteke, ki ste jo izbrisali, in izginejo, če pogon odpove ali vam ukradejo prenosnik. Omarchy vaših datotek ne varnostno kopira namesto vas. Način morate izbrati in nastaviti sami.

Stvari, ki jih je vredno obdržati, so vse v vašem domačem imeniku: vaši dokumenti, slike in projekti, vaše nastavitve v `~/.config` in vaši ključi v `~/.ssh`. Trije preprosti načini za hranjenje druge kopije:

- **Sinhronizacija v oblak.** Namestite Dropbox z _Namesti > Storitev > Dropbox_ in svoje dokumente hranite v njegovi mapi. Glejte [komercialne aplikacije in storitve](22-commercial-apps-services.md).
- **Kopiranje na zunanji pogon.** Priključite ga in v Datotekah preverite, kje se pojavi. Če se priklopi na `/run/media/$USER/Backup`, zaženite `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Poznejša izvajanja kopirajo spremenjene datoteke in ohranijo datoteke, ki ste jih izbrisali s prenosnika. Če kopirate občutljive datoteke, kot so ključi SSH, uporabite šifriran pogon.
- **Kopiranje na drug računalnik.** Isti `rsync` deluje prek SSH: `rsync -a ~/Work/ nas:Work/`. Za mapo, ki jo želite med delom stalno zrcaliti, glejte `rsw` v [funkcije lupine](28-shell-functions.md).

Koda je najvarnejša, ko je potisnjena v oddaljeni git. Katere nastavitvene datoteke so vaše, da jih obdržite, glejte [dotfiles](44-dotfiles.md).

Katero koli možnost izberete, varnostna kopija, ki je v isti torbi kot prenosnik, pokriva le polovico tega, kar lahko gre narobe.
