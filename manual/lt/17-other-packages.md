# Programinės įrangos diegimas ir šalinimas

Omarchy sukurta Arch pagrindu, o Arch turi nuostabiai daug programinės įrangos, supakuotos ir paruoštos diegti. Yra du šaltiniai: oficialios Arch saugyklos ir Arch User Repository (AUR), kur bendruomenė supakuoja beveik viską kita.

Viskas vyksta per Omarchy meniu (`Super + Space`):

| Norite | Meniu | Terminalas |
| --- | --- | --- |
| Įdiegti oficialų paketą | _Įdiegti > Paketas_ | `omarchy pkg add [package]` |
| Įdiegti iš AUR | _Įdiegti > AUR_ | |
| Pašalinti paketą | _Pašalinti > Paketas_ | `omarchy pkg drop [package]` |

Kiekvienas meniu įrašas atidaro paketų sąrašą ir, jums rašant, jį filtruoja negriežtos paieškos principu. Jei norite pašalinti programą, kurią matote programų tinklelyje, yra greitesnis būdas: žr. [programos pašalinimas](#uninstalling-an-app). Pašalinus paketą, taip pat pašalinami jo įdiegti visos sistemos konfigūracijos failai ir visos automatiškai įdiegtos priklausomybės, kurių nebereikia jokiam kitam paketui. Jūsų paties jo nustatymai, esantys jūsų namų kataloge, lieka.

Tik nepamirškite, kad AUR netikrina Arch komanda. Tai kaip RubyGems ar npm. Įkelti gali bet kas.

Meniu _Įdiegti_ taip pat turi vienu spustelėjimu paleidžiamus diegiklius dažniausiems pasirinkimams, paruoštus taip, kad tiktų Omarchy: žr. [naršykles](18-browsers.md), [kūrimo įrankius](31-development-tools.md), [DI](32-ai.md), [komercines programas ir paslaugas](22-commercial-apps-services.md), [žiniatinklio programas](19-web-apps.md) ir [žaidimus](23-gaming.md). Norėdami išvalyti programinę įrangą, su kuria atėjo Omarchy, žr. [DUK](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy iš karto nenustato Flatpak, nes beveik viskas jau yra kaip Arch arba AUR paketas, o tie atnaujinami tuo pačiu atnaujinimu kaip ir likusi sistema. Tačiau kai kurios programos tiekiamos tik kaip Flatpak, o jį pridėti užtenka vienos komandos:

```
omarchy install flatpak
```

Po to `flatpak install` veikia kaip ir bet kur kitur, o programos atsiranda Omarchy meniu ir programų tinklelyje greta visų kitų. Omarchy atnaujinimai jų neliečia, todėl retkarčiais patys paleiskite `flatpak update`. NVIDIA GeForce NOW, esantis _Įdiegti > Žaidimai_, tiekiamas kaip Flatpak ir tai sutvarko už jus.

## AppImages

AppImage yra vienas failas, kuris ir yra visa programa. Nereikia nieko diegti: padarykite jį vykdomąjį ir paleiskite.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Jei jis skundžiasi dėl FUSE, paleiskite jį pridėję `--appimage-extract-and-run` arba įdiekite trūkstamą dalį su `omarchy pkg add fuse2`.

Jo nebus Omarchy meniu ar programų tinklelyje, o jis atsinaujins pats arba visai neatsinaujins. Jei ta pati programa yra AUR, tai paprastai yra geresnis kelias.

## Programos pašalinimas

Greičiausias būdas pašalinti programą yra iš programų tinklelio (`Super + Alt + Space`): dešiniuoju pelės mygtuku spustelėkite programą arba ją pasirinkite ir paspauskite `Delete`. Tai veikia nesvarbu, ar ji atėjo iš paketo, ar iš Flatpak, ar yra viena iš jūsų [žiniatinklio programų](19-web-apps.md).

Dauguma to, ką įdiegiate per meniu _Įdiegti_, turi atitinkamą įrašą skiltyje _Pašalinti_, o _Pašalinti > Paketas_ sutvarko visa kita. Šalinant programą paprašoma jūsų slaptažodžio ir pranešama, kai jos nebelieka.
