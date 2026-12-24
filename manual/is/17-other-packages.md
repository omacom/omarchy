# Að setja upp og fjarlægja hugbúnað

Omarchy er byggt á Arch, sem býr yfir ótrúlegum fjölda hugbúnaðar sem er pakkaður og tilbúinn til uppsetningar. Það eru tvær uppsprettur: opinberu Arch-hugbúnaðarsöfnin og Arch User Repository (AUR), þar sem samfélagið pakkar næstum öllu öðru.

Allt fer í gegnum Omarchy-valmyndina (`Super + Space`):

| Það sem þú vilt | Valmynd | Flugstöð |
| --- | --- | --- |
| Setja upp opinberan pakka | _Setja upp > Pakki_ | `omarchy pkg add [package]` |
| Setja upp úr AUR | _Setja upp > AUR_ | |
| Fjarlægja pakka | _Fjarlægja > Pakki_ | `omarchy pkg drop [package]` |

Hver valmyndarfærsla opnar lista yfir pakka og síar hann óljóst eftir því sem þú skrifar. Til að fjarlægja forrit sem þú sérð í forritagriddinu er til fljótlegri leið: sjá [að fjarlægja forrit](#uninstalling-an-app). Að fjarlægja pakka fjarlægir líka kerfisvíðu stillingaskrárnar sem hann setti upp og öll sjálfvirkt uppsett fylgihugbúnað sem enginn annar pakki þarf. Þínar eigin stillingar fyrir hann, í heimasvæðinu þínu, haldast.

Mundu bara að AUR er ekki yfirfarið af Arch-teyminu. Það er eins og RubyGems eða npm. Hver sem er getur hlaðið upp.

_Setja upp_-valmyndin er líka með eins smellis uppsetningarforritum fyrir algengustu valkostina, sett upp til að passa við Omarchy: sjá [vafra](18-browsers.md), [þróunartól](31-development-tools.md), [AI](32-ai.md), [viðskiptaforrit og þjónustur](22-commercial-apps-services.md), [vefforrit](19-web-apps.md) og [tölvuleiki](23-gaming.md). Til að hreinsa út hugbúnaðinn sem Omarchy kom með, sjá [algengar spurningar](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy setur ekki upp Flatpak úr kassanum, því næstum allt er þegar til sem Arch- eða AUR-pakki, og þeim er haldið uppfærðum með sömu uppfærslu og afganginum af kerfinu. En sum forrit koma aðeins sem Flatpak, og að bæta því við tekur eina skipun:

```
omarchy install flatpak
```

Eftir það virkar `flatpak install` eins og annars staðar, og forritin birtast í Omarchy-valmyndinni og forritagriddinu við hliðina á öllu öðru. Uppfærslur Omarchy snerta þau ekki, svo keyrðu `flatpak update` sjálfur af og til. NVIDIA GeForce NOW, undir _Setja upp > Tölvuleikir_, kemur sem Flatpak og setur þetta upp fyrir þig.

## AppImages

AppImage er ein skrá sem er allt forritið. Það er ekkert að setja upp: gerðu hana keyranlega og keyrðu hana.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Ef það kvartar yfir FUSE skaltu keyra það með `--appimage-extract-and-run` bætt við, eða setja upp hlutann sem vantar með `omarchy pkg add fuse2`.

Það verður ekki í Omarchy-valmyndinni eða forritagriddinu, og það uppfærir sig sjálft eða alls ekki. Ef sama forrit er í AUR er það yfirleitt betri leiðin.

## Að fjarlægja forrit

Fljótlegasta leiðin til að fjarlægja forrit er úr forritagriddinu (`Super + Alt + Space`): hægrismelltu á forritið, eða veldu það og ýttu á `Delete`. Það virkar hvort sem það kom úr pakka, Flatpak, eða er eitt af [vefforritunum þínum](19-web-apps.md).

Flest af því sem þú setur upp í gegnum _Setja upp_-valmyndina er með samsvarandi færslu undir _Fjarlægja_, og _Fjarlægja > Pakki_ sér um allt annað.
