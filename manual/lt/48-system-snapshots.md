# Sistemos momentinės kopijos

Momentinė kopija yra išsaugota jūsų sistemos kopija, iš kurios galite vėl paleisti sistemą, kai kas nors sugenda. Omarchy tokią kopiją automatiškai sukuria prieš kiekvieną atnaujinimą, todėl blogą atnaujinimą visada galima atšaukti vos vienu perkrovimu. Savo kopiją bet kada galite sukurti su `omarchy snapshot create`.

Momentinė kopija apima sistemą, o ne jūsų pačių failus. Ji atkuria šakninę failų sistemą, kurioje yra operacinė sistema ir jos paketai, bet ne `/home`. Taigi tai yra vaistas nuo sugadinto sistemos atnaujinimo, o ne būdas atkurti prarastus asmeninius failus. Tiems reikia jūsų pačių atsarginės kopijos: žr. [momentinės kopijos nėra atsarginės kopijos](#snapshots-are-not-backups).

## Kurią įkrovos tvarkyklę turite?

Įkrovos tvarkyklė yra maža programa, kuri paleidžia Omarchy įjungus kompiuterį, ir būtent joje įkrovos metu išvardijamos momentinės kopijos. Omarchy naudoja vieną iš dviejų, o veiksmai skiriasi. Paleiskite `omarchy boot backend`, kad pamatytumėte, kurią turite:

| Ką išveda | Ką turite | Kur randama |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Naujuose UEFI diegimuose |
| `limine` | Limine | Senesniuose diegimuose, BIOS kompiuteriuose ir Intel Mac kompiuteriuose |

## Su systemd-boot

1. **Paleiskite momentinę kopiją.** Omarchy meniu (`Super + Space`) pasirinkite _Sistema > Momentinės kopijos_ ir pasirinkite momentinę kopiją, iš kurios norite paleisti sistemą. Kompiuteris vieną kartą persikraus į ją. Jei sistema nepasileidžia tiek, kad tai galėtumėte padaryti, paleisdami kompiuterį laikykite nuspaudę `Space`, kad pamatytumėte įkrovos meniu, kuriame visos momentinės kopijos išvardytos nuo naujausios iki seniausios su jų Omarchy versija ir data.
2. **Išbandykite ją.** Momentinė kopija paleidžiama su laikinu sluoksniu viršuje, todėl galite ja naudotis kaip įprastai, bet viskas, ką pakeisite, dings kitą kartą perkrovus sistemą.
3. **Padarykite ją savo sistema.** Spustelėkite pranešimą, kuris pasirodo prisijungus, pasirinkite _Sistema > Momentinės kopijos > Atkurti šią momentinę kopiją_ arba paleiskite `omarchy snapshot restore`. Atkūrimas įvyksta kompiuteriui persikraunant.

Sistema, kokia ji buvo prieš atkūrimą, lieka įkrovos meniu kaip _Before restore_, o `omarchy snapshot restore backup` ją grąžina.

Iš terminalo:

| Komanda | Ką ji daro |
| --- | --- |
| `omarchy snapshot list` | Išvardija momentines kopijas, iš kurių galite paleisti sistemą |
| `omarchy snapshot boot 12` | Vieną kartą persikrauna į 12 momentinę kopiją |
| `omarchy snapshot restore 12` | Padaro 12 momentinę kopiją sistema kito perkrovimo metu |
| `omarchy snapshot restore --cancel` | Leidžia persigalvoti prieš tą perkrovimą |

## Su Limine

1. **Atidarykite įkrovos meniu.** Pagal numatytuosius nustatymus jis lieka paslėptas, todėl vos tik Limine pasileidžia, paspauskite bet kurį klavišą, kad jį parodytumėte.
2. **Paleiskite momentinę kopiją.** Pagal datą ir versiją pasirinkite momentinę kopiją, iš kurios norite paleisti sistemą. Omarchy versija momentinės kopijos sukūrimo metu rodoma apatiniame kairiajame kampe.

![Limine įkrovos meniu su datuotų momentinių kopijų sąrašu po Omarchy](images/snapshots-bootloader.webp)

3. **Padarykite ją savo sistema.** Prisijungus iššoka pranešimas, kad esate paleidžiamoje momentinėje kopijoje. Spustelėkite jį, kad pradėtumėte atkūrimą, arba paleiskite `omarchy snapshot restore`.

![Pranešimas, kad esate momentinėje kopijoje ir turėtumėte ją atkurti prieš perkraudami](images/snapshots-restore.webp)

Limine diegimas pereina prie systemd-boot, kai paleidžiate _Sąranka > Sauga > Saugusis paleidimas_ (žr. [Saugusis paleidimas](49-security.md#secure-boot)). Šio perėjimo negalima atšaukti ir jis ištrina iki jo sukurtas momentines kopijas, todėl pirmiausia įsitikinkite, kad nė vienos iš jų jums nereikia.

## Ko atkūrimas neliečia

Kadangi `/home` nėra grąžinamas į ankstesnę būseną, po atkūrimo du dalykai gali jus nustebinti:

- **Jūsų `~/.config` katalogas paliekamas toks, koks yra.** Jei grįžtate prie ankstesnės bibliotekos ar programos versijos, kuri savo konfigūracijos failus saugo naujesniu formatu, tai turėsite sutvarkyti rankiniu būdu.
- **Omarchy įrašas apie tai, kurios migracijos jau įvykdytos, taip pat išsaugomas.** Jis yra jūsų namų kataloge, todėl migracijos, įvykdytos po momentinės kopijos sukūrimo, lieka pažymėtos kaip atliktos, nors jų padaryti pakeitimai šakninėje failų sistemoje buvo atšaukti, ir kitas `omarchy update` jų iš naujo nevykdys. Taigi jei po atkūrimo vėl atnaujinsite ir vis tiek trūks kažko, ką ankstesnis atnaujinimas buvo nustatęs, tai yra tikėtina priežastis.

## Momentinės kopijos nėra atsarginės kopijos

Momentinės kopijos saugo sistemą, o ne jūsų darbą. Jos neapima jūsų namų katalogo ir yra tame pačiame diske kaip ir visa kita, todėl negali grąžinti ištrinto failo, o jei diskas suges ar nešiojamasis kompiuteris bus pavogtas, jų taip pat nebeliks. Omarchy už jus failų atsarginių kopijų nedaro. Turite pasirinkti būdą ir jį susitvarkyti.

Visi verti išsaugoti dalykai yra jūsų namų kataloge: jūsų dokumentai, paveikslėliai ir projektai, jūsų nustatymai `~/.config` ir jūsų raktai `~/.ssh`. Trys paprasti būdai antrai kopijai laikyti:

- **Sinchronizuokite į debesį.** Įdiekite Dropbox per _Įdiegti > Paslauga > Dropbox_ ir laikykite savo dokumentus jo aplanke. Žr. [komercinės programos ir paslaugos](22-commercial-apps-services.md).
- **Kopijuokite į išorinį diską.** Prijunkite jį ir pažiūrėkite, kur jis pasirodo programoje Files. Jei jis prijungiamas ties `/run/media/$USER/Backup`, paleiskite `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Vėlesni paleidimai nukopijuos pakeistus failus ir išsaugos failus, kuriuos ištrynėte iš nešiojamojo kompiuterio. Jei kopijuojate jautrius failus, pavyzdžiui, SSH raktus, naudokite šifruotą diską.
- **Kopijuokite į kitą kompiuterį.** Tas pats `rsync` veikia per SSH: `rsync -a ~/Work/ nas:Work/`. Jei norite, kad aplankas būtų nuolat veidrodiniu būdu kopijuojamas jums dirbant, žr. `rsw` skyriuje [apvalkalo funkcijos](28-shell-functions.md).

Kodas saugiausias, kai jis nusiųstas į nuotolinę git saugyklą. Kokie nustatymų failai yra jūsų ir verti išsaugoti, žr. [dotfiles](44-dotfiles.md).

Kad ir kurį pasirinktumėte, atsarginė kopija, kuri guli tame pačiame krepšyje kaip nešiojamasis kompiuteris, apsaugo tik nuo pusės to, kas gali nutikti blogai.
