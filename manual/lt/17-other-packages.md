# Programinės įrangos diegimas ir šalinimas

Omarchy yra paremta Arch, kurioje yra neįtikėtinai daug programinės įrangos, supakuotos ir paruoštos diegti. Yra du šaltiniai: oficialios Arch saugyklos ir Arch User Repository (AUR), kur bendruomenė supakuoja beveik viską kitą.

Viskas daroma per Omarchy meniu (`Super + Space`):

| Ko norite | Meniu | Terminalas |
| --- | --- | --- |
| Įdiegti oficialų paketą | _Diegti > Paketas_ | `omarchy pkg add [package]` |
| Įdiegti iš AUR | _Diegti > AUR_ | |
| Pašalinti paketą | _Šalinti > Paketas_ | `omarchy pkg drop [package]` |

Kiekvienas meniu įrašas atidaro paketų sąrašą ir jums rašant jį apytiksliai filtruoja. Programą, kurią matote programų tinklelyje, pašalinti galima greičiau: žr. [programos pašalinimą](#uninstalling-an-app). Pašalinus paketą, taip pat pašalinami jo įdiegti visos sistemos konfigūracijos failai ir visos automatiškai įdiegtos priklausomybės, kurių nebereikia jokiam kitam paketui. Jūsų asmeniniai jo nustatymai, esantys jūsų namų kataloge, lieka.

Tik atminkite, kad AUR netikrina Arch komanda. Tai kaip RubyGems ar npm. Įkelti gali bet kas.

_Diegti_ meniu taip pat yra vieno spustelėjimo diegimo programos įprastiems pasirinkimams, paruoštos taip, kad tiktų Omarchy: žr. [naršykles](18-browsers.md), [kūrimo įrankius](31-development-tools.md), [DI](32-ai.md), [komercines programas ir paslaugas](22-commercial-apps-services.md), [žiniatinklio programas](19-web-apps.md) ir [žaidimus](23-gaming.md). Norėdami išvalyti programinę įrangą, su kuria atkeliavo Omarchy, žr. [DUK](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy pagal numatytuosius nustatymus Flatpak nesukonfigūruoja, nes beveik viskas jau yra Arch arba AUR paketas, o jie atnaujinami tuo pačiu atnaujinimu kaip ir likusi sistemos dalis. Tačiau kai kurios programos pateikiamos tik kaip Flatpak, o jį pridėti užtenka vienos komandos:

```
omarchy install flatpak
```

Po to `flatpak install` veikia kaip ir bet kur kitur, o programos atsiranda Omarchy meniu ir programų tinklelyje šalia visų kitų. Omarchy atnaujinimai jų neliečia, todėl retkarčiais patys paleiskite `flatpak update`. NVIDIA GeForce NOW, esanti _Diegti > Žaidimai_, pateikiama kaip Flatpak ir viską jums sukonfigūruoja.

## AppImages

AppImage yra vienas failas, kuriame yra visa programa. Nieko diegti nereikia: padarykite jį vykdomąjį ir paleiskite.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Jei skundžiasi dėl FUSE, paleiskite jį pridėję `--appimage-extract-and-run` arba įdiekite trūkstamą dalį su `omarchy pkg add fuse2`.

Jo nebus Omarchy meniu ar programų tinklelyje, ir jis atsinaujins pats arba visai neatsinaujins. Jei ta pati programa yra AUR, tai paprastai yra geresnis kelias.

## Programos pašalinimas

Greičiausias būdas pašalinti programą – iš programų tinklelio (`Super + Alt + Space`): dešiniuoju pelės mygtuku spustelėkite programą arba ją pasirinkite ir paspauskite `Delete`. Tai veikia nesvarbu, ar ji atkeliavo iš paketo, Flatpak, ar yra viena iš jūsų [žiniatinklio programų](19-web-apps.md).

Dauguma to, ką įdiegiate per _Diegti_ meniu, turi atitinkamą įrašą _Šalinti_ meniu, o _Šalinti > Paketas_ pasirūpina visa kita.
