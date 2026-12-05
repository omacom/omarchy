# Atnaujinimai

Omarchy ir jūsų paketai atnaujinami per _Atnaujinti > Omarchy_ Omarchy meniu (`Super + Space`).

Omarchy pati įdiegiama kaip įprasti pacman paketai iš [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs), todėl atnaujinimas įdiegia [naujausią Omarchy leidimą](https://github.com/omacom/omarchy/releases), paleidžia visas laukiančias migracijas, kad jūsų sistema atitiktų naujausią versiją, ir atnaujina visus sistemos paketus iš [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) bei [AUR](https://aur.archlinux.org/) (jei esate įdiegę kokių nors AUR paketų).

Kai išleidžiami nauji leidimai, laikrodžio dešinėje atsiras apskritos rodyklės piktograma. Spustelėkite ją ir atnaujinimo procesas prasidės.

![update-available](images/update-available.webp)

### Keturi kanalai

Omarchy atnaujinama keturiais kanalais: stable, RC, edge ir dev. Nauji diegimai prasideda stable kanale (edge – Apple Silicon įrenginiuose, kur stable galite pasirinkti skiltyje _Atnaujinti > Kanalas_), kuris seka [oficialius leidimus](https://github.com/omacom/omarchy/releases/), taip pat [stabilų Omarchy Arch veidrodį](https://github.com/omacom-io/omarchy-mirror), kuris atsilieka nuo naujausio mėnesiu, kad galėtume pastebėti visus naujus nesuderinamumus, kuriems reikia konfigūracijos pakeitimų, kol jie nesukėlė problemų žmonėms.

Bet jei norite padėti pastebėti tas galimas problemas, galite naudoti edge kanalą. Tada jūsų Omarchy paketai seks naujausias kūrimo versijas ir galėsite atnaujinti į naujausius Arch paketus, kai tik jie taps prieinami. Tai darykite tik jei turite Linux patirties ir žinote, kaip atkurti problemų turinčią sistemą.

Prieš kiekvieną naują pagrindinį leidimą galutinį patikrinimą atliksime naudodami RC kanalą. Jei norite padėti su galutiniu šlifavimu, užsukite į #omarchy-release-candidates kanalą Discord platformoje.

Galiausiai yra dev kanalas, kuris susieja Omarchy tiesiogiai su git išeities kodo kopija kataloge `~/omarchy`, kartu su edge paketais. Šį kanalą naudokite tik jei esate patyręs Linux naudotojas, dirbate tiesiogiai su Omarchy ir esate pasirengęs toleruoti gedimus.

Kanalus galite perjungti naudodami _Atnaujinti > Kanalas_ Omarchy meniu (arba `omarchy channel set <stable|rc|edge|dev>` terminale, o `omarchy channel current` parodys, kuriame esate).

### Branduolių perjungimas

Omarchy paleidžia savo `linux-omarchy` branduolį, bet šalia galite laikyti įdiegtus ir kitus, pavyzdžiui, standartinį Arch `linux` branduolį arba eksperimentinę versiją, kurią testuojate. Kai jų yra daugiau nei vienas, _Atnaujinti > Branduolys_ Omarchy meniu išvardija juos su varnele prie to, kuris paleidžiamas pagal numatytuosius nustatymus. Pasirinkite kitą, vieną kartą įveskite slaptažodį ir jis bus paleistas po kito perkrovimo. Kiti branduoliai lieka įkrovos meniu, todėl vis tiek galėsite pasirinkti vieną rankiniu būdu, jei naujasis numatytasis sukels problemų. Terminale `omarchy kernel` parodo dabartinį numatytąjį, `omarchy kernel list` – kas įdiegta, o `omarchy kernel set <kernel>` – perjungia.

### Programinės aparatinės įrangos atnaujinimai

Ne tik jūsų paketai pasensta. Daugelis nešiojamųjų kompiuterių ir periferinių įrenginių BIOS, SSD ir doko programinę aparatinę įrangą pateikia per Linux Vendor Firmware Service, o _Atnaujinti > Programinė aparatinė įranga_ Omarchy meniu atsisiųs ir įdiegs viską, kas laukia jūsų aparatinės įrangos. Pirmą kartą paleidus įdiegiama `fwupd`. Daug programinės aparatinės įrangos galima įrašyti tik perkrovimo metu, todėl nenustebkite, jei jūsų paprašys perkrauti.

Kai reikia pakeisti nustatymą pačioje BIOS, laikykite nuspaudę `Alt` sistemos meniu (`Super + Escape`) ir _Perkrauti_ pavirs į _Perkrauti į BIOS_, kas perkraus tiesiai į programinės aparatinės įrangos sąranką, nereikalaujant gaudyti tinkamo klavišo įkrovos metu. Terminale tai yra `omarchy system firmware`.

### Įspėjimas apie tiesioginius pacman/yay atnaujinimus

Jei jau esate susipažinę su Arch, gali kilti pagunda tiesiog patiems paleisti `pacman -Syu` arba `yay -Syu`, bet jei tai padarysite, praleisite momentinę kopiją, migracijas ir konfigūracijos atnaujinimus, kuriuos Omarchy paleidžia kartu su naujais paketais. Todėl Omarchy iš tikrųjų sustabdys tiesioginį sistemos atnaujinimą ir nukreips jus į `omarchy update`. (Jei tikrai žinote, ką darote, apsauga pasakys, kaip ją apeiti vienai operacijai.)

### Blogų atnaujinimų atšaukimas

Jei po atnaujinimo kada nors kils problemų, galite atkurti sistemą į momentinę kopiją, padarytą prieš atnaujinimą. Naujuose diegimuose pasirinkite _Sistema > Momentinės kopijos_ Omarchy meniu arba laikykite nuspaudę `Space`, kol kompiuteris paleidžiamas, ir pasirinkite momentinę kopiją iš laikotarpio prieš atnaujinimą. Senesniuose diegimuose, kurie paleidžiami su Limine, Limine paleidimo metu paspauskite bet kurį klavišą ir ten pasirinkite momentinę kopiją. Žr. [sistemos momentinės kopijos](47-system-snapshots.md), kaip vėl padaryti momentinę kopiją savo sistema.

![bootloader](images/bootloader.webp)

Jei kažkaip jūsų konfigūracijos failai buvo sugadinti, taip pat galite atlikti Omarchy diegimą iš naujo naudodami `omarchy reinstall` terminale. Tai iš naujo įdiegs visus numatytuosius Omarchy paketus, perjungs jus į stable (edge – Apple Silicon įrenginiuose) ir pažemins visus per naujus paketus bei atkurs visus konfigūracijos failus. Atkreipkite dėmesį, kad visi jūsų naudotojo konfigūracijos pakeitimai Omarchy numatytiesiems nustatymams tai darant bus perrašyti!
