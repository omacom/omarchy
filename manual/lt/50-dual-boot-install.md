# Dvigubo įkrovimo diegimas

Galite įdiegti Omarchy į vieną skaidinį greta Windows ar kitų įdiegtų sistemų.

Šis diegimo būdas pagal numatytuosius nustatymus vis tiek naudoja LUKS šifravimą skaidiniui, todėl iš esmės nesiskiria nuo diegimo į visą diską ir tiesiog reikalauja, kad diske būtų laisvos vietos.

## Vietos atlaisvinimas Windows sistemoje

Norėdami įdiegti greta Windows, pradžios meniu įveskite `disk management` ir pasirinkite parinktį **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

Jei Windows naudoja BitLocker, pirmiausia [išjunkite jį](#bitlocker). Tada dešiniuoju pelės mygtuku spustelėkite skaidinį ir pasirinkite **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Įveskite dydį, kuriuo norite sumažinti tomą. Atkreipkite dėmesį, kad tai bus jūsų būsimo Omarchy diegimo dydis, įskaitant įkrovimo skaidinį.

 ![dual-boot-3](images/dual-boot-3.webp)

Kai baigsite, turėtumėte matyti maždaug tokį vaizdą, kuriame 50GB skiltis yra vieta, kurioje šiame pavyzdyje įdiegsime Omarchy.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy diegimas

Omarchy diegimo procesas iš esmės yra toks pat kaip įprastas. Pasirinkę diską, gausite parinktį **Free space install**. Pasirinkite šią parinktį, kad nebūtų ištrintas visas diskas.

 ![dual-boot-5](images/dual-boot-5.webp)

Patikrinkite, ar viskas atrodo gerai, ir laukite, kol diegimas baigsis kaip įprasta.
 ![dual-boot-6](images/dual-boot-6.webp)

## Operacinės sistemos pasirinkimas įkrovimo metu

Paleiskite `omarchy-boot-backend`, kad pamatytumėte, kokį įkrovimo meniu turite:

- **`systemd-boot`:** Windows meniu atsiranda savaime. Jei meniu nepasirodo, laikykite `Space`, kol kompiuteris paleidžiamas. Jei Windows nėra sąraše, vietoje to iš paties kompiuterio įkrovimo meniu pasirinkite Windows Boot Manager.
- **`limine`:** Paleiskite `limine-scan`, kad pridėtumėte Windows į meniu. Kai tik Limine paleidžiamas, paspauskite bet kurį klavišą, kad atidarytumėte meniu.

## BitLocker

Diegimo programa sustoja, jei diskas vis dar naudoja BitLocker. Windows sistemoje išjunkite BitLocker kiekvienam to disko diskui skiltyje **Control Panel > BitLocker Drive Encryption** arba išjunkite **Settings > Privacy & security > Device encryption**. Prieš mažindami tomą palaukite, kol iššifravimas bus baigtas. BitLocker pristabdymo nepakanka.

 ![dual-boot-7](images/dual-boot-7.webp)

Jei vėliau vėl įjungsite BitLocker, prieš nustatydami Secure Boot [pristabdykite jį](48-security.md#windows-and-bitlocker).

## Windows diegimas iš naujo

Jei šis kompiuteris buvo parduotas su Windows, jo produkto raktas yra saugomas programinėje aparatinėje įrangoje. Paleiskite `omarchy windows key`, kad jį atspausdintumėte, kad galėtumėte vėl suaktyvinti Windows, jei kada nors iš naujo įdiegsite ją šiame kompiuteryje.
