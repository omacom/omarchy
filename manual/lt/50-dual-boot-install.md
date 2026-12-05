# Diegimas su dviguba įkrova

Galite įdiegti Omarchy į vieną skaidinį greta Windows ar kitų įdiegtų sistemų.

Šis diegimo būdas vis tiek šifruoja skaidinį naudojant LUKS, todėl jis iš esmės nesiskiria nuo diegimo į visą diską ir tiesiog reikalauja, kad diske būtų laisvos vietos.

## Vietos atlaisvinimas sistemoje Windows

Norėdami įdiegti greta Windows, pradžios meniu įveskite `disk management` ir pasirinkite parinktį **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

Jei Windows naudoja BitLocker, pirmiausia [ją išjunkite](#bitlocker). Tada dešiniuoju pelės mygtuku spustelėkite skaidinį ir pasirinkite **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Įveskite kiekį, kuriuo norite sumažinti tomą. Atkreipkite dėmesį, kad tai bus jūsų būsimo Omarchy diegimo dydis, įskaitant įkrovos skaidinį.

 ![dual-boot-3](images/dual-boot-3.webp)

Baigę turėtumėte matyti kažką panašaus į tai, kur 50GB skirsnyje šiame pavyzdyje įdiegsime Omarchy.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy diegimas

Omarchy diegimo procesas iš esmės yra toks pat, kaip įprastas. Pasirinkę diską, gausite parinktį **Free space install**. Pasirinkite tą parinktį, kad neištrintumėte viso disko.

 ![dual-boot-5](images/dual-boot-5.webp)

Patvirtinkite, kad viskas atrodo gerai, ir įprastai palaukite, kol diegimas baigsis.
 ![dual-boot-6](images/dual-boot-6.webp)

## OS pasirinkimas įkrovos metu

Paleiskite `omarchy-boot-backend`, kad pamatytumėte, kokį įkrovos meniu turite:

- **`systemd-boot`:** Windows pati pasirodo meniu. Jei meniu nepasirodo, laikykite nuspaudę `Space`, kai kompiuteris paleidžiamas. Jei Windows nėra sąraše, vietoje to pasirinkite Windows Boot Manager iš savo kompiuterio įkrovos meniu.
- **`limine`:** Paleiskite `limine-scan`, kad pridėtumėte Windows į meniu. Paspauskite bet kurį klavišą, kai tik paleidžiamas Limine, kad atidarytumėte meniu.

## BitLocker

Diegimo programa sustoja, jei diskas vis dar naudoja BitLocker. Sistemoje Windows išjunkite BitLocker kiekvienam to disko diskui skiltyje **Control Panel > BitLocker Drive Encryption** arba išjunkite **Settings > Privacy & security > Device encryption**. Prieš suspausdami tomą, palaukite, kol iššifravimas baigsis. BitLocker pristabdymo nepakanka.

 ![dual-boot-7](images/dual-boot-7.webp)

Jei vėliau vėl įjungsite BitLocker, paleiskite Windows iš savo kompiuterio įkrovos meniu, o ne iš Omarchy. Paleista iš Omarchy meniu, Windows prašo BitLocker atkūrimo rakto. Ir [pristabdykite BitLocker](48-security.md#windows-and-bitlocker) prieš nustatydami Secure Boot.

## Windows diegimas iš naujo

Jei šis kompiuteris buvo parduotas su Windows, jos produkto raktas yra saugomas programinėje aparatinėje įrangoje. Paleiskite `omarchy windows key`, kad jį išspausdintumėte, kad galėtumėte vėl suaktyvinti Windows, jei kada nors ją iš naujo įdiegsite šiame kompiuteryje.
