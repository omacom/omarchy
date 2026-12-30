# Atnaujinimai

Vienas meniu punktas palaiko viską naujausią: _Atnaujinimas > Omarchy_ Omarchy meniu (`Super + Space`) arba `omarchy update` terminale. Jis atnaujina pačią Omarchy ir kiekvieną sistemos paketą, o prieš tai padaro [momentinę kopiją](48-system-snapshots.md), todėl nuo blogo atnaujinimo panaikinimo visada skiria tik vienas paleidimas iš naujo.

Kai pasirodo nauja laida, dešinėje laikrodžio pusėje atsiranda apskritos rodyklės piktograma. Spustelėkite ją ir atnaujinimo procesas prasidės.

![Atnaujinimo piktograma šalia laikrodžio viršutinėje juostoje](images/update-available.webp)

### Ką daro atnaujinimas

Pati Omarchy yra įdiegta kaip įprasti pacman paketai (pacman yra Arch paketų tvarkyklė) iš [Omarchy paketų saugyklos](https://github.com/omacom-io/omarchy-pkgs). Atnaujinimas:

1. Padaro dabartinės sistemos momentinę kopiją.
2. Įdiegia [naujausią Omarchy laidą](https://github.com/omacom/omarchy/releases) ir atnaujina visus sistemos paketus iš [Omarchy Arch veidrodžio](https://github.com/omacom-io/omarchy-mirror).
3. Paleidžia visas laukiančias migracijas, mažus scenarijus, kurie suderina jūsų esamą sąranką su nauja laida.
4. Atnaujina paketus iš [AUR](https://aur.archlinux.org/), jei esate tokių įdiegę.

### Neatnaujinkite tiesiogiai su pacman ar yay

Jei jau pažįstate Arch, gali kilti pagunda tiesiog pačiam paleisti `pacman -Syu` arba `yay -Syu`. Tačiau tada praleistumėte momentinę kopiją, migracijas ir konfigūracijos atnaujinimus, kuriuos Omarchy paleidžia kartu su naujais paketais. Todėl Omarchy sustabdo tiesioginį sistemos atnaujinimą ir vietoj to nukreipia jus į `omarchy update`. (Jei tikrai žinote, ką darote, apsauga pasakys, kaip ją apeiti vienai operacijai.)

### Blogų atnaujinimų atšaukimas

Jei po atnaujinimo kyla problema, grąžinkite sistemą į momentinę kopiją, padarytą prieš pat jį. Omarchy meniu pasirinkite _Sistema > Momentinės kopijos_ arba mašinai paleidžiantis laikykite nuspaudę `Space` ir pasirinkite momentinę kopiją, padarytą prieš atnaujinimą. Senesnėse instaliacijose, kurios paleidžiamos su Limine, paspauskite bet kurį klavišą, kai Limine paleidžiama, ir pasirinkite momentinę kopiją ten. Visą procedūrą, įskaitant tai, ką daryti, kai mašina visai nepasileidžia, žr. [sistemos momentinės kopijos](48-system-snapshots.md).

Jei sugedo ne atnaujinimas, o jūsų konfigūracijos failai, žr. [numatytųjų reikšmių atkūrimą](44-dotfiles.md#resetting-to-the-defaults).

### Programinės aparatinės įrangos atnaujinimai

Ne tik jūsų paketai pasensta. Daugelis nešiojamųjų kompiuterių ir išorinių įrenginių BIOS, SSD ir doko programinę aparatinę įrangą tiekia per Linux Vendor Firmware Service, o _Atnaujinimas > Programinė aparatinė įranga_ Omarchy meniu suras ir įdiegs viską, ko laukia jūsų aparatinė įranga. Pirmą kartą paleidus, jis įdiegia `fwupd`. Daug programinės aparatinės įrangos gali būti įrašyta tik perkrovimo metu, todėl nenustebkite, jei būsite paprašyti perkrauti.

Kai pačioje BIOS reikia pakeisti nustatymą, sistemos meniu (`Super + Escape`) laikykite nuspaudę `Alt` ir _Perkrauti_ virs _Perkrauti į BIOS_, kas paleis iš naujo tiesiai į programinės aparatinės įrangos sąranką ir nereikės paleidimo metu gaudyti tinkamo klavišo. Iš terminalo tai yra `omarchy system firmware`.

### Keturi kanalai

Kanalas nusprendžia, kokio šviežumo atnaujinimus gausite. Dauguma žmonių turėtų likti stable kanale.

| Kanalas | Ką gaunate | Kam jis skirtas |
| --- | --- | --- |
| stable | [Oficialias laidas](https://github.com/omacom/omarchy/releases/) ir [stabilų Omarchy Arch veidrodį](https://github.com/omacom-io/omarchy-mirror), kuris vienu mėnesiu atsilieka nuo naujausių Arch paketų, kad nauji nesuderinamumai būtų pastebėti, kol dar nesukėlė jums problemų | Visiems. Naujos instaliacijos prasideda čia (edge Apple Silicon, kur stable galite pasirinkti skiltyje _Atnaujinimas > Kanalas_). |
| RC | Kitos didelės laidos kandidatę į laidas, skirtą galutiniam patvirtinimui | Visiems, kurie nori padėti su galutiniu poliravimu. Ateikite pabendrauti į #omarchy-release-candidates Discord serveryje. |
| edge | Naujausius Omarchy kūrimo rinkinius ir naujausius Arch paketus, vos tik jie pasirodo | Žmonėms, patyrusiems su Linux, kurie moka atkurti problemų turinčią sistemą ir nori padėti anksti pastebėti problemas. |
| dev | Omarchy, tiesiogiai susietą su git saugyklos kopija iš šaltinio kodo aplanke `~/omarchy`, kartu su edge paketais | Patyrusiems Linux naudotojams, tiesiogiai dirbantiems su Omarchy ir pasiruošusiems toleruoti gedimus. |

Tarp kanalų perjunkite naudodami _Atnaujinimas > Kanalas_ Omarchy meniu arba `omarchy channel set <stable|rc|edge|dev>` terminale, o su `omarchy channel current` pažiūrėkite, kur esate.

### Branduolių perjungimas

Branduolys yra Linux šerdis, dalis, kuri bendrauja su jūsų aparatine įranga. Omarchy paleidžia savo `linux-omarchy` branduolį, bet šalia galite laikyti įdiegtus ir kitus, pavyzdžiui, standartinį Arch `linux` branduolį ar eksperimentinį rinkinį, kurį bandote.

Kai yra daugiau nei vienas, _Atnaujinimas > Branduolys_ Omarchy meniu juos išvardija su varnele šalia to, kuris paleidžiamas pagal numatytuosius nustatymus. Pasirinkite kitą, vieną kartą įveskite slaptažodį ir jis bus paleistas po kito perkrovimo. Kiti branduoliai liks įkrovos meniu, todėl vis tiek galėsite pasirinkti rankomis, jei naujasis numatytasis sukels bėdų.

Terminale:

- `omarchy kernel` parodo dabartinį numatytąjį.
- `omarchy kernel list` parodo, kas įdiegta.
- `omarchy kernel set <kernel>` perjungia.
