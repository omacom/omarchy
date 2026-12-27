# Dvigubas paleidimas kartu su Windows

Galite įdiegti Omarchy greta Windows (ar kitos OS) tame pačiame diske ir paleisdami kompiuterį pasirinkti vieną iš jų. Omarchy reikia tik nepaskirstytos vietos, kurią sukursite sumažindami Windows. Omarchy pusė užšifruojama lygiai taip pat kaip diegiant į visą diską, naudojant LUKS, standartinį Linux disko šifravimą.

Viskas susideda iš keturių žingsnių:

1. Išjunkite [BitLocker](#bitlocker) sistemoje Windows, jei jis įjungtas.
2. [Padarykite vietos](#making-space-on-windows), sumažindami Windows skaidinį.
3. [Įdiekite Omarchy](#installing-omarchy) į laisvą vietą.
4. Paleisdami kompiuterį [pasirinkite savo OS](#choosing-your-os-at-boot).

Prieš pradėdami pasidarykite atsarginę kopiją visko, ko negalite sau leisti prarasti. Skaidinių dydžio keitimas yra įprasta procedūra, bet tai vis tiek yra jūsų disko operacija.

## BitLocker

BitLocker yra Windows disko šifravimas, o Omarchy diegimo programa sustos, jei diskas jį vis dar naudoja. Taigi pirmiausia jį išjunkite:

1. Sistemoje Windows išjunkite BitLocker kiekvienam to disko įrenginiui skiltyje **Valdymo skydas > „BitLocker“ disko šifravimas** arba išjunkite **Nustatymai > Privatumas ir sauga > Įrenginio šifravimas**.
2. Palaukite, kol iššifravimas bus baigtas, prieš mažindami tomą.

Vien BitLocker pristabdymo čia nepakanka. (Pristabdyti reikia prieš [nustatant Secure Boot](49-security.md#windows-and-bitlocker), o tai yra kitas darbas.)

![Windows nustatymai su išjungtu įrenginio šifravimu](images/dual-boot-7.webp)

## Vietos padarymas sistemoje Windows

1. Pradžios meniu įveskite `disk management` ir pasirinkite parinktį **Kurti ir formatuoti standžiojo disko skaidinius**.

![Windows pradžios meniu ieškoma „disk management“](images/dual-boot-1.webp)

2. Dešiniuoju pelės mygtuku spustelėkite Windows skaidinį ir pasirinkite **Sumažinti tomą**.

![Dešiniuoju pelės mygtuku spustelėjamas C: skaidinys disko valdyme ir pasirenkamas Sumažinti tomą](images/dual-boot-2.webp)

3. Įveskite dydį, kuriuo norite sumažinti tomą. Tai bus jūsų būsimo Omarchy diegimo dydis, įskaitant jo paleidimo skaidinį.

![Sumažinimo dialogo langas, kuriame kaip mažinimo dydis įvestas 51200 MB](images/dual-boot-3.webp)

Baigę turėtumėte pamatyti maždaug tokį vaizdą, kuriame 50 GB skiltis šiame pavyzdyje yra vieta, kurioje bus įdiegta Omarchy.

![Disko valdymas, rodantis 50 GB nepaskirstytos vietos po C: skaidinio](images/dual-boot-4.webp)

## Omarchy diegimas

Paleiskite kompiuterį iš Omarchy USB atmintinės ir pereikite diegimo programą, kaip aprašyta skyriuje [Omarchy diegimas](02-getting-started.md). Vienintelis skirtumas atsiranda pasirinkus diską: jums bus pasiūlyta parinktis **Free space install**. Pasirinkite ją, kad diegimo programa neištrintų viso disko.

![Diegimo programa, kurioje pasirinkta „Free space install (alongside existing data)“](images/dual-boot-5.webp)

Patvirtinkite, kad viskas atrodo gerai, ir palaukite, kol diegimas baigsis kaip įprasta.

![Diegimo programa, prašanti patvirtinti Omarchy diegimą 50 GB laisvoje vietoje](images/dual-boot-6.webp)

## Operacinės sistemos pasirinkimas paleidžiant

Kaip pasirinksite tarp Omarchy ir Windows, priklauso nuo jūsų įkrovos tvarkyklės, mažos programos, kuri paleidžia operacinę sistemą. Paleiskite `omarchy boot backend`, kad sužinotumėte, kurią turite:

| Ką ji išveda | Kaip patekti į Windows |
| --- | --- |
| `systemd-boot` | Windows pati pasirodo paleidimo meniu. Jei meniu nepasirodo, paleisdami kompiuterį laikykite nuspaudę `Space`. Jei Windows sąraše nėra, vietoj to savo kompiuterio paleidimo meniu pasirinkite Windows Boot Manager. |
| `limine` | Paleiskite `limine-scan`, kad pridėtumėte Windows į meniu. Vos tik paleidžiama Limine, paspauskite bet kurį klavišą, kad atidarytumėte meniu. |

## BitLocker įjungimas iš naujo

Jei vėliau vėl įjungsite BitLocker, paleiskite Windows iš savo kompiuterio paleidimo meniu, o ne iš Omarchy meniu. Paleista iš Omarchy meniu, Windows paprašys savo BitLocker atkūrimo rakto.

Ir jei vėliau nustatysite Secure Boot, prieš tai [pristabdykite BitLocker](49-security.md#windows-and-bitlocker).

## Windows diegimas iš naujo

Jei šis kompiuteris buvo parduotas su Windows, jo produkto raktas saugomas mikroprograminėje įrangoje. Paleiskite `omarchy windows key`, kad jį išspausdintumėte, kad galėtumėte vėl suaktyvinti Windows, jei kada nors šiame kompiuteryje ją diegsite iš naujo.
