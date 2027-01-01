# Posnetki sistema

Posnetek je shranjena kopija vašega sistema, v katero se lahko ponovno zaženete, ko se kaj pokvari. Omarchy ga samodejno ustvari pred vsako posodobitvijo, tako da slabe posodobitve nikoli ni več kot en ponovni zagon oddaljeno od razveljavitve. Svojega lahko kadar koli ustvarite z `omarchy snapshot create`.

Posnetek zajema sistem, ne pa vaših lastnih datotek. Vrne korenski datotečni sistem, kjer živita operacijski sistem in njegovi paketi, ne pa `/home`. Zato je rešitev za pokvarjeno posodobitev sistema, ne pa način za obnovitev izgubljenih osebnih datotek. Za te potrebujete svojo varnostno kopijo: glejte [posnetki niso varnostne kopije](#snapshots-are-not-backups).

## Kateri zagonski nalagalnik imate?

Zagonski nalagalnik je majhen program, ki zažene Omarchy, ko se računalnik vklopi, in tam so ob zagonu navedeni tudi posnetki. Omarchy uporablja enega od dveh, koraki pa se razlikujejo. Zaženite `omarchy boot backend`, da vidite, katerega imate:

| Izpiše | Imate | Najdete ga pri |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Novih namestitvah UEFI |
| `limine` | Limine | Starejših namestitvah, računalnikih z BIOS in Intel Macih |

## S systemd-boot

1. **Zaženite posnetek.** V meniju Omarchy (`Super + Space`) izberite _System > Snapshots_ in izberite posnetek, v katerega se želite zagnati. Računalnik se bo enkrat ponovno zagnal vanj. Če se sistem ne zažene dovolj daleč za to, med zagonom računalnika držite `Space`, da se prikaže zagonski meni, v katerem je vsak posnetek naveden od najnovejšega do najstarejšega, skupaj z različico Omarchy in datumom.
2. **Preizkusite ga.** Posnetek se zažene z začasno plastjo na vrhu, tako da ga lahko uporabljate kot običajno, vendar vse, kar spremenite, ob naslednjem ponovnem zagonu izgine.
3. **Naredite ga za svoj sistem.** Kliknite obvestilo, ki se prikaže ob prijavi, izberite _System > Snapshots > Restore This Snapshot_ ali zaženite `omarchy snapshot restore`. Obnovitev se izvede med ponovnim zagonom računalnika.

Sistem, kakršen je bil pred obnovitvijo, ostane v zagonskem meniju kot _Before restore_, z `omarchy snapshot restore backup` pa ga vrnete nazaj.

Iz terminala:

| Ukaz | Kaj naredi |
| --- | --- |
| `omarchy snapshot list` | Navede posnetke, v katere se lahko zaženete |
| `omarchy snapshot boot 12` | Enkrat se ponovno zažene v posnetek 12 |
| `omarchy snapshot restore 12` | Ob naslednjem ponovnem zagonu naredi posnetek 12 za sistem |
| `omarchy snapshot restore --cancel` | Pred tem ponovnim zagonom si premislite |

## Z Limine

1. **Odprite zagonski meni.** Privzeto ostane skrit, zato pritisnite katero koli tipko takoj, ko se Limine zažene, da ga prikažete.
2. **Zaženite posnetek.** Izberite posnetek, v katerega se želite zagnati, glede na datum in različico. Različica Omarchy v času posnetka je prikazana v spodnjem levem kotu.

   ![Zagonski meni Limine s seznamom datiranih posnetkov pod Omarchy](images/snapshots-bootloader.webp)

3. **Naredite ga za svoj sistem.** Ko ste prijavljeni, se prikaže obvestilo, da ste v zagonskem posnetku. Kliknite ga, da začnete obnovitev, ali zaženite `omarchy snapshot restore`.

   ![Obvestilo, ki pravi, da ste v posnetku in da ga morate obnoviti pred ponovnim zagonom](images/snapshots-restore.webp)

Namestitev z Limine se premakne na systemd-boot, ko zaženete _Setup > Security > Secure Boot_ (glejte [Secure Boot](49-security.md#secure-boot)). Tega premika ni mogoče razveljaviti in izbriše posnetke, ustvarjene pred njim, zato se najprej prepričajte, da nobenega od njih ne potrebujete.

## Česa se obnovitev ne dotakne

Ker `/home` ni vrnjen nazaj, vas lahko po obnovitvi presenetita dve stvari:

- **Vaš imenik `~/.config` ostane tak, kot je.** Če se vračate na starejšo različico knjižnice ali aplikacije, ki svoje konfiguracijske datoteke shranjuje v novejši obliki, boste morali to urediti ročno.
- **Tudi Omarchyjev zapis o tem, katere migracije so bile izvedene, se ohrani.** Živi v vašem domačem imeniku, zato migracije, ki so se izvedle po ustvaritvi posnetka, ostanejo označene kot opravljene, čeprav so bile spremembe, ki so jih naredile v korenskem datotečnem sistemu, vrnjene nazaj, in naslednji `omarchy update` jih ne bo ponovno izvedel. Če torej po obnovitvi znova posodobite in še vedno manjka nekaj, kar je nastavila prejšnja posodobitev, je to verjetni razlog.

## Posnetki niso varnostne kopije

Posnetki varujejo sistem, ne vašega dela. Ne vključujejo vašega domačega imenika in živijo na istem pogonu kot vse ostalo, zato ne morejo vrniti datoteke, ki ste jo izbrisali, in izginejo, če pogon odpove ali prenosnik ukradejo. Omarchy vaših datotek ne varnostno kopira namesto vas. Sami morate izbrati način in ga nastaviti.

Stvari, ki jih je vredno obdržati, so vse v vašem domačem imeniku: vaši dokumenti, slike in projekti, vaše nastavitve v `~/.config` in vaši ključi v `~/.ssh`. Trije preprosti načini za hranjenje druge kopije:

- **Sinhronizacija v oblak.** Namestite Dropbox z _Install > Service > Dropbox_ in svoje dokumente hranite v njegovi mapi. Glejte [komercialne aplikacije in storitve](22-commercial-apps-services.md).
- **Kopiranje na zunanji pogon.** Priključite ga in preverite, kje se prikaže v Files. Če se priklopi na `/run/media/$USER/Backup`, zaženite `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Poznejša izvajanja kopirajo spremenjene datoteke in obdržijo datoteke, ki ste jih izbrisali s prenosnika. Če kopirate občutljive datoteke, kot so ključi SSH, uporabite šifriran pogon.
- **Kopiranje na drug računalnik.** Isti `rsync` deluje prek SSH: `rsync -a ~/Work/ nas:Work/`. Za mapo, ki jo želite med delom neprekinjeno zrcaliti, glejte `rsw` v [funkcijah lupine](28-shell-functions.md).

Koda je najvarnejša, ko jo potisnete na git remote. Katere nastavitvene datoteke so vaše in jih morate obdržati, glejte v [dotfiles](44-dotfiles.md).

Katero koli možnost izberete, varnostna kopija, ki leži v isti torbi kot prenosnik, pokriva le polovico tega, kar lahko gre narobe.
