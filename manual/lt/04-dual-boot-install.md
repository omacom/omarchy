# Dviguba įkrova su Windows

Galite įdiegti Omarchy šalia Windows (ar kitos OS) tame pačiame diske ir pasirinkti tarp jų, kai kompiuteris paleidžiamas. Omarchy reikia tik nepaskirstytos vietos, kurią sukuriate sumažindami Windows. Omarchy pusė užšifruojama lygiai taip pat, kaip diegiant į visą diską, naudojant LUKS – standartinį Linux diskų šifravimą.

Viskas susideda iš keturių žingsnių:

1. Išjunkite [BitLocker](#bitlocker) sistemoje Windows, jei jis įjungtas.
2. [Sukurkite vietos](#making-space-on-windows) sumažindami Windows skaidinį.
3. [Įdiekite Omarchy](#installing-omarchy) į laisvą vietą.
4. Paleidimo metu [pasirinkite savo OS](#choosing-your-os-at-boot).

Prieš pradėdami pasidarykite atsarginę kopiją visko, ko negalite sau leisti prarasti. Skaidinių dydžio keitimas yra įprasta procedūra, bet tai vis tiek yra jūsų disko operacija.

## BitLocker

BitLocker yra Windows diskų šifravimas, o Omarchy diegimo programa sustoja, jei diskas vis dar jį naudoja. Taigi pirmiausia jį išjunkite:

1. Sistemoje Windows išjunkite BitLocker kiekvienam tame diske esančiam diskui skiltyje **Control Panel > BitLocker Drive Encryption** arba išjunkite **Settings > Privacy & security > Device encryption**.
2. Palaukite, kol jis baigs iššifruoti, prieš mažindami tomą.

BitLocker sustabdyti čia nepakanka. (Sustabdymas yra tai, ką darote prieš [nustatydami Secure Boot](49-security.md#windows-and-bitlocker), o tai yra kitas darbas.)

![Windows Settings, kai Device encryption išjungta](images/dual-boot-7.webp)

## Vietos kūrimas sistemoje Windows

1. Start meniu įveskite `disk management` ir pasirinkite parinktį **Create and format hard disk partitions**.

   ![Windows Start meniu ieškoma „disk management“](images/dual-boot-1.webp)

2. Dešiniuoju pelės mygtuku spustelėkite Windows skaidinį ir pasirinkite **Shrink Volume**.

   ![Dešiniuoju pelės mygtuku spustelėjus C: skaidinį programoje Disk Management ir pasirinkus Shrink Volume](images/dual-boot-2.webp)

3. Įveskite kiekį, kuriuo norite sumažinti tomą. Tai bus jūsų būsimo Omarchy diegimo dydis, įskaitant jo įkrovos skaidinį.

   ![Dialogas Shrink, kuriame kaip sumažinimo kiekis įvesta 51200 MB](images/dual-boot-3.webp)

Kai baigsite, turėtumėte pamatyti kažką panašaus į tai, kur 50 GB skirsnis šiame pavyzdyje yra vieta, kurioje bus įdiegta Omarchy.

![Disk Management rodo 50 GB nepaskirstytos vietos po C: skaidinio](images/dual-boot-4.webp)

## Omarchy diegimas

Paleiskite iš Omarchy USB atmintinės ir pereikite diegimo programą, kaip aprašyta skyriuje [Omarchy diegimas](02-getting-started.md). Vienintelis skirtumas atsiranda po to, kai pasirenkate diską: jums suteikiama parinktis **Free space install**. Pasirinkite ją, kad diegimo programa neištrintų viso disko.

![Diegimo programa, kurioje pasirinkta „Free space install (alongside existing data)“](images/dual-boot-5.webp)

Patvirtinkite, kad viskas atrodo gerai, ir palaukite, kol diegimas baigsis kaip įprasta.

![Diegimo programa prašo patvirtinti Omarchy diegimą 50 GB laisvos vietos](images/dual-boot-6.webp)

## OS pasirinkimas paleidimo metu

Kaip pasirinksite tarp Omarchy ir Windows, priklauso nuo jūsų įkrovos tvarkyklės – mažos programos, kuri paleidžia operacinę sistemą. Paleiskite `omarchy boot backend`, kad pamatytumėte, kurią turite:

| Ką ji išveda | Kaip patekti į Windows |
| --- | --- |
| `systemd-boot` | Windows pati atsiranda įkrovos meniu. Jei meniu nepasirodo, kompiuteriui startuojant laikykite nuspaudę `Space`. Jei Windows nėra sąraše, vietoj to iš savo kompiuterio įkrovos meniu pasirinkite Windows Boot Manager. |
| `limine` | Paleiskite `limine-scan`, kad pridėtumėte Windows į meniu. Paspauskite bet kurį klavišą, kai tik paleidžiama Limine, kad atidarytumėte meniu. |

## BitLocker vėl įjungimas

Jei vėliau vėl įjungsite BitLocker, paleiskite Windows iš savo kompiuterio įkrovos meniu, o ne iš Omarchy meniu. Paleista iš Omarchy meniu, Windows paprašys savo BitLocker atkūrimo rakto.

O jei po to nustatysite Secure Boot, prieš tai [sustabdykite BitLocker](49-security.md#windows-and-bitlocker).

## Windows diegimas iš naujo

Jei šis kompiuteris buvo pristatytas su Windows, jo produkto raktas yra saugomas firmware. Paleiskite `omarchy windows key`, kad jį išspausdintumėte, kad galėtumėte vėl aktyvuoti Windows, jei kada nors iš naujo ją įdiegsite šiame kompiuteryje.
