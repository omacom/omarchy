# Sistemski posnetki

Posnetke ustvarjamo samodejno ob vsaki posodobitvi sistema Omarchy, vendar če želite ustvariti svojega, lahko uporabite `omarchy-snapshot create`.

Kako posnetek zaženete in obnovite, je odvisno od zagonskega nalagalnika, s katerim se vaš računalnik zažene. Nove namestitve UEFI uporabljajo systemd-boot; starejše namestitve, računalniki z BIOS in računalniki Intel Mac uporabljajo Limine. `omarchy-boot-backend` vam pove, katerega imate. Starejša namestitev se premakne na systemd-boot, ko zaženete _Setup > Security > Secure Boot_ (glejte [Secure Boot](48-security.md#secure-boot)). Tega premika ni mogoče razveljaviti in izbriše posnetke, posnete pred njim, zato se najprej prepričajte, da nobenega od njih ne potrebujete.

## S systemd-boot

V meniju Omarchy izberite _System > Snapshots_ in izberite posnetek, v katerega se želite zagnati. Računalnik se enkrat znova zažene vanj. Lahko pa med zaganjanjem računalnika držite Space, da vidite zagonski meni, kjer je vsak posnetek naveden od najnovejšega do najstarejšega, skupaj z različico sistema Omarchy in datumom.

Posnetek se zažene z začasno plastjo na vrhu, tako da ga lahko uporabljate kot običajno, vendar vse, kar spremenite, izgine ob naslednjem ponovnem zagonu. Če ga želite obdržati, ga naredite za svoj sistem: kliknite obvestilo, ki se prikaže ob prijavi, izberite _System > Snapshots > Restore This Snapshot_ ali zaženite `omarchy-snapshot restore`. Obnovitev poteka med ponovnim zagonom računalnika. Sistem, kakršen je bil prej, ostane v zagonskem meniju kot _Before restore_, `omarchy-snapshot restore backup` pa ga vrne nazaj.

Iz terminala:

- `omarchy-snapshot list` navede posnetke, ki jih lahko zaženete;
- `omarchy-snapshot boot 12` enkrat znova zažene v posnetek 12;
- `omarchy-snapshot restore 12` ob naslednjem ponovnem zagonu naredi posnetek 12 za sistem, `omarchy-snapshot restore --cancel` pa pred tem ponovnim zagonom spremeni vašo odločitev.

## Z Limine

Če želite posnetek zagnati in obnoviti, ga izberete v zagonskem nalagalniku Limine. Zagonski meni privzeto ostane skrit, zato takoj, ko se Limine zažene, pritisnite katero koli tipko, da ga prikažete.

Na tem zaslonu izberite posnetek, v katerega se želite zagnati, glede na datum in različico. Različico sistema Omarchy ob času posnetka lahko vidite v spodnjem levem kotu.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Ko pridete noter, se bo pojavilo obvestilo, ki vas opozori, da ste v zagonskem posnetku, in če ga kliknete, se bo začel postopek obnovitve. Druga možnost je, da uporabite `omarchy-snapshot restore`.

 ![snapshots-restore](images/snapshots-restore.webp)

## Kaj zajema obnovitev

Obnovitev vrne vaš korenski datotečni sistem, ne pa vašega `/home`. Zato deluje za razveljavitev pokvarjene sistemske posodobitve, ne pa za obnovitev izgubljenih osebnih datotek.

To pomeni tudi, da vaš imenik `~/.config` ostane tak, kot je. Če se torej vračate na starejšo različico knjižnice ali aplikacije, ki shranjuje konfiguracijske datoteke v novi obliki, boste morali to urediti ročno.

Enako velja za evidenco samega sistema Omarchy o tem, katere migracije so že bile izvedene: živi v vašem domačem imeniku, zato preživi obnovitev. Migracije, ki so se izvedle po tem, ko je bil posnetek posnet, ostanejo označene kot končane, čeprav so bile spremembe, ki so jih naredile v korenskem datotečnem sistemu, razveljavljene, in naslednji `omarchy update` jih ne bo znova izvedel. Če torej po obnovitvi znova posodobite in nekaj, kar je nastavila prejšnja posodobitev, še vedno manjka, je to verjetni razlog.
