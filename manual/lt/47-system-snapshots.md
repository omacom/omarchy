# Sistemos momentinės kopijos

Automatiškai kuriame momentines kopijas kiekvieno Omarchy atnaujinimo metu, bet jei norite susikurti savąją, galite naudoti `omarchy-snapshot create`.

Kaip paleisite ir atkursite momentinę kopiją, priklauso nuo įkrovos tvarkyklės, su kuria paleidžiamas jūsų kompiuteris. Nauji UEFI įdiegimai naudoja systemd-boot; senesni įdiegimai, BIOS kompiuteriai ir Intel Mac kompiuteriai naudoja Limine. `omarchy-boot-backend` pasakys, kurią turite. Senesnis įdiegimas pereina prie systemd-boot, kai paleidžiate _Sąranka > Sauga > Saugus įkrovimas_ (žr. [Saugus įkrovimas](48-security.md#secure-boot)). Šio perėjimo negalima atšaukti ir jis ištrina momentines kopijas, sukurtas prieš jį, todėl prieš tai įsitikinkite, kad jums nereikia nė vienos iš jų.

## Su systemd-boot

Omarchy meniu pasirinkite _Sistema > Momentinės kopijos_ ir pasirinkite momentinę kopiją, į kurią norite paleisti kompiuterį. Kompiuteris vieną kartą bus paleistas iš naujo į ją. Arba kompiuteriui paleidžiantis laikykite nuspaudę Space, kad pamatytumėte įkrovos meniu, kuriame kiekviena momentinė kopija pateikiama nuo naujausios iki seniausios, kartu su jos Omarchy versija ir data.

Momentinė kopija paleidžiama su laikinu sluoksniu viršuje, todėl galite ja naudotis kaip įprastai, bet viskas, ką pakeisite, dings kitą kartą paleidus kompiuterį iš naujo. Kad ją išlaikytumėte, paverskite ją savo sistema: spustelėkite pranešimą, pasirodantį jums prisijungus, pasirinkite _Sistema > Momentinės kopijos > Atkurti šią momentinę kopiją_ arba paleiskite `omarchy-snapshot restore`. Atkūrimas įvyksta kompiuteriui paleidžiantis iš naujo. Sistema, kokia ji buvo prieš tai, lieka įkrovos meniu kaip _Prieš atkūrimą_, o `omarchy-snapshot restore backup` ją sugrąžina.

Iš terminalo:

- `omarchy-snapshot list` pateikia momentines kopijas, į kurias galite paleisti kompiuterį;
- `omarchy-snapshot boot 12` vieną kartą paleidžia kompiuterį iš naujo į 12 momentinę kopiją;
- `omarchy-snapshot restore 12` kitą kartą paleidžiant kompiuterį iš naujo padaro 12 momentinę kopiją sistema, o `omarchy-snapshot restore --cancel` leidžia persigalvoti prieš tą paleidimą iš naujo.

## Su Limine

Norėdami paleisti ir atkurti momentinę kopiją, pasirinkite ją Limine įkrovos tvarkyklėje. Įkrovos meniu pagal numatytuosius nustatymus lieka paslėptas, todėl vos tik Limine paleidžiama, paspauskite bet kurį klavišą, kad jį parodytumėte.

Tame ekrane pasirinkite momentinę kopiją, į kurią norite paleisti kompiuterį, pagal datą ir versiją. Omarchy versiją momentinės kopijos sukūrimo metu galima matyti apatiniame kairiajame kampe.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Kai pateksite į vidų, pasirodys pranešimas, įspėjantis, kad esate paleidžiantioje momentinėje kopijoje, ir jei jį spustelėsite, bus pradėtas atkūrimo procesas. Arba galite naudoti `omarchy-snapshot restore`.

 ![snapshots-restore](images/snapshots-restore.webp)

## Ką apima atkūrimas

Atkūrimas sugrąžina jūsų šakninę failų sistemą, bet ne jūsų `/home`. Taigi jis tinka sugadintam sistemos atnaujinimui atšaukti, bet ne prarastiems asmeniniams failams atkurti.

Tai taip pat reiškia, kad jūsų `~/.config` katalogas paliekamas toks, koks yra. Taigi jei grįžtate prie ankstesnės bibliotekos ar programos versijos, kuri konfigūracijos failus saugo nauju formatu, teks tai sutvarkyti rankiniu būdu.

Tas pats galioja ir pačios Omarchy įrašui apie tai, kurios migracijos jau įvykdytos: jis yra jūsų namų kataloge, todėl išlieka po atkūrimo. Migracijos, įvykdytos po momentinės kopijos sukūrimo, lieka pažymėtos kaip atliktos, net nors jų atlikti pakeitimai šakninėje failų sistemoje buvo atšaukti, ir kitas `omarchy update` jų nebevykdys. Taigi jei po atkūrimo vėl atnaujinsite ir vis dar trūks to, ką buvo nustatęs ankstesnis atnaujinimas, greičiausiai priežastis bus ši.
