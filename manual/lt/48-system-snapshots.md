# Sistemos momentinės kopijos

Momentinė kopija yra išsaugota jūsų sistemos kopija, į kurią galite paleisti kompiuterį iš naujo, kai kas nors sugenda. Omarchy tokią kopiją automatiškai sukuria prieš kiekvieną atnaujinimą, todėl blogą atnaujinimą visada galima atšaukti tiesiog paleidus kompiuterį iš naujo. Savąją galite sukurti bet kada su `omarchy snapshot create`.

Momentinė kopija apima sistemą, o ne jūsų pačių failus. Ji grąžina šakninę failų sistemą, kurioje yra operacinė sistema ir jos paketai, bet ne `/home`. Taigi tai yra vaistas nuo sugedusio sistemos atnaujinimo, o ne būdas atgauti prarastus asmeninius failus. Jiems reikia jūsų pačių atsarginės kopijos: žr. [momentinės kopijos nėra atsarginės kopijos](#snapshots-are-not-backups).

## Kurią įkrovos tvarkyklę turite?

Įkrovos tvarkyklė yra maža programa, kuri paleidžia Omarchy, kai įsijungia kompiuteris, ir būtent joje įkrovos metu išvardijamos momentinės kopijos. Omarchy naudoja vieną iš dviejų, ir veiksmai skiriasi. Paleiskite `omarchy boot backend`, kad pamatytumėte, kurią turite:

| Ką išveda | Ką turite | Kur randama |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Nauji UEFI įdiegimai |
| `limine` | Limine | Senesni įdiegimai, BIOS kompiuteriai ir Intel Mac kompiuteriai |

## Su systemd-boot

1. **Paleiskite momentinę kopiją.** Omarchy meniu (`Super + Space`) pasirinkite _Sistema > Momentinės kopijos_ ir pasirinkite momentinę kopiją, iš kurios norite paleisti kompiuterį. Kompiuteris vieną kartą persikraus į ją. Jei sistema neįsijungia tiek, kad tai galėtumėte padaryti, kompiuteriui įsijungiant laikykite `Space`, kad pamatytumėte įkrovos meniu, kuriame visos momentinės kopijos išvardytos nuo naujausios iki seniausios, su jų Omarchy versija ir data.
2. **Išbandykite ją.** Momentinė kopija paleidžiama su laikinu sluoksniu viršuje, todėl galite ja naudotis kaip įprastai, bet viskas, ką pakeisite, dings kitą kartą paleidus kompiuterį iš naujo.
3. **Padarykite ją savo sistema.** Spustelėkite pranešimą, kuris pasirodo jums prisijungus, pasirinkite _Sistema > Momentinės kopijos > Atkurti šią momentinę kopiją_ arba paleiskite `omarchy snapshot restore`. Atkūrimas vyksta kompiuteriui persikraunant.

Sistema, kokia ji buvo prieš atkūrimą, lieka įkrovos meniu kaip _Prieš atkūrimą_, o `omarchy snapshot restore backup` ją grąžina atgal.

Iš terminalo:

| Komanda | Ką ji daro |
| --- | --- |
| `omarchy snapshot list` | Išvardija momentines kopijas, iš kurių galite paleisti kompiuterį |
| `omarchy snapshot boot 12` | Vieną kartą paleidžia kompiuterį iš naujo į 12 momentinę kopiją |
| `omarchy snapshot restore 12` | Kitą kartą paleidžiant kompiuterį iš naujo padaro 12 momentinę kopiją sistema |
| `omarchy snapshot restore --cancel` | Pakeičia jūsų apsisprendimą prieš tą paleidimą iš naujo |

## Su Limine

1. **Atidarykite įkrovos meniu.** Pagal numatytuosius nustatymus jis lieka paslėptas, todėl, kai tik paleidžiama Limine, paspauskite bet kurį klavišą, kad jį iškviestumėte.
2. **Paleiskite momentinę kopiją.** Pasirinkite momentinę kopiją, iš kurios norite paleisti kompiuterį, pagal datą ir versiją. Omarchy versija momentinės kopijos sukūrimo metu rodoma apatiniame kairiajame kampe.

   ![Limine įkrovos meniu su datuotų momentinių kopijų sąrašu po Omarchy](images/snapshots-bootloader.webp)

3. **Padarykite ją savo sistema.** Kai prisijungsite, pasirodys pranešimas, sakantis, kad esate paleidžiamoje momentinėje kopijoje. Spustelėkite jį, kad pradėtumėte atkūrimą, arba paleiskite `omarchy snapshot restore`.

   ![Pranešimas, sakantis, kad esate momentinėje kopijoje ir turėtumėte ją atkurti prieš paleisdami kompiuterį iš naujo](images/snapshots-restore.webp)

Limine įdiegimas persikelia į systemd-boot, kai paleidžiate _Sąranka > Saugumas > Saugi įkrova_ (žr. [Saugi įkrova](49-security.md#secure-boot)). Šio perkėlimo negalima atšaukti ir jis ištrina momentines kopijas, sukurtas prieš jį, todėl pirmiausia įsitikinkite, kad jums nereikia nė vienos iš jų.

## Ko atkūrimas nepaliečia

Kadangi `/home` neatšaukiama, du dalykai po atkūrimo gali jus nustebinti:

- **Jūsų `~/.config` katalogas lieka toks, koks yra.** Jei grįžtate prie ankstesnės bibliotekos ar programos versijos, kuri savo konfigūracijos failus saugo naujesniu formatu, turėsite tai sutvarkyti rankiniu būdu.
- **Omarchy įrašas apie tai, kurios migracijos jau buvo įvykdytos, taip pat išlieka.** Jis yra jūsų namų kataloge, todėl migracijos, kurios buvo įvykdytos po momentinės kopijos sukūrimo, lieka pažymėtos kaip atliktos, net nors jų padaryti pakeitimai šakninėje failų sistemoje buvo atšaukti, ir kitas `omarchy update` jų vėl nepaleis. Taigi, jei po atkūrimo atnaujinsite dar kartą ir vis dar trūksta kažko, ką buvo parengęs ankstesnis atnaujinimas, tai greičiausiai ir yra priežastis.

## Momentinės kopijos nėra atsarginės kopijos

Momentinės kopijos saugo sistemą, o ne jūsų darbą. Jos neapima jūsų namų katalogo ir yra tame pačiame diske kaip ir visa kita, todėl jos negali grąžinti failo, kurį ištrynėte, ir jų nebeliks, jei diskas suges arba nešiojamasis kompiuteris bus pavogtas. Omarchy nedaro jūsų failų atsarginių kopijų už jus. Turite pasirinkti būdą ir jį susitvarkyti.

Visi verti išsaugoti dalykai yra jūsų namų kataloge: jūsų dokumentai, nuotraukos ir projektai, jūsų nustatymai `~/.config` ir jūsų raktai `~/.ssh`. Trys paprasti būdai antrai kopijai išsaugoti:

- **Sinchronizuoti į debesį.** Įdiekite Dropbox per _Įdiegti > Paslauga > Dropbox_ ir laikykite savo dokumentus jo aplanke. Žr. [komercinės programos ir paslaugos](22-commercial-apps-services.md).
- **Kopijuoti į išorinį diską.** Prijunkite jį ir patikrinkite, kur jis pasirodo Files. Jei jis prijungiamas ties `/run/media/$USER/Backup`, paleiskite `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Vėlesni paleidimai nukopijuoja pakeistus failus ir išsaugo failus, kuriuos ištrynėte iš nešiojamojo kompiuterio. Naudokite užšifruotą diską, jei kopijuojate jautrius failus, pavyzdžiui, SSH raktus.
- **Kopijuoti į kitą kompiuterį.** Tas pats `rsync` veikia per SSH: `rsync -a ~/Work/ nas:Work/`. Aplankui, kurį norite nuolat veidrodiniu būdu kopijuoti dirbdami, žr. `rsw` skiltyje [apvalkalo funkcijos](28-shell-functions.md).

Kodas saugiausias, kai jis nusiųstas į git nuotolinę saugyklą. Kurie nustatymų failai yra jūsų ir verti išsaugoti, žr. [dotfiles](44-dotfiles.md).

Kad ir kurį pasirinktumėte, atsarginė kopija, kuri guli tame pačiame krepšyje kaip ir nešiojamasis kompiuteris, apima tik pusę to, kas gali nutikti ne taip.
