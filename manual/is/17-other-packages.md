# Að setja upp og fjarlægja hugbúnað

Omarchy er byggt á Arch, sem býr yfir ótrúlegu úrvali af hugbúnaði sem er pakkaður og tilbúinn til uppsetningar. Það eru tvær uppsprettur: opinberu Arch-hugbúnaðarsöfnin og Arch User Repository (AUR), þar sem samfélagið pakkar næstum öllu öðru.

Allt fer í gegnum Omarchy-valmyndina (`Super + Space`):

| Þú vilt | Valmynd | Terminal |
| --- | --- | --- |
| Setja upp opinberan pakka | _Setja upp > Pakki_ | `omarchy pkg add [package]` |
| Setja upp úr AUR | _Setja upp > AUR_ | |
| Fjarlægja pakka | _Fjarlægja > Pakki_ | `omarchy pkg drop [package]` |

Hver valmyndarfærsla opnar lista yfir pakka og síar hann með óljósri leit um leið og þú skrifar. Til að fjarlægja forrit sem þú sérð í forritayfirlitinu er til fljótlegri leið: sjá [að fjarlægja forrit](#uninstalling-an-app). Þegar pakki er fjarlægður eru líka fjarlægðar kerfisvíðu stillingarskrárnar sem hann setti upp og allur sjálfkrafa uppsettur fylgihugbúnaður sem enginn annar pakki þarf á að halda. Þínar eigin stillingar fyrir hann, í heimamöppunni þinni, verða eftir.

Hafðu bara í huga að AUR er ekki yfirfarið af Arch-teyminu. Það er eins og RubyGems eða npm. Hver sem er getur hlaðið upp.

Valmyndin _Setja upp_ býður líka upp á uppsetningarforrit með einum smelli fyrir algengustu kostina, sett upp þannig að þau passi við Omarchy: sjá [vafra](18-browsers.md), [þróunartól](31-development-tools.md), [AI](32-ai.md), [forrit og þjónustur í atvinnuskyni](22-commercial-apps-services.md), [vefforrit](19-web-apps.md) og [tölvuleiki](23-gaming.md). Til að hreinsa út hugbúnaðinn sem fylgdi Omarchy, sjá [algengar spurningar](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy setur Flatpak ekki upp sjálfgefið, því næstum allt er þegar til sem Arch- eða AUR-pakki, og þeim er haldið uppfærðum með sömu uppfærslu og restin af kerfinu. En sum forrit koma aðeins sem Flatpak, og það tekur eina skipun að bæta því við:

```
omarchy install flatpak
```

Eftir það virkar `flatpak install` eins og annars staðar, og forritin birtast í Omarchy-valmyndinni og forritayfirlitinu við hliðina á öllu öðru. Uppfærslur Omarchy sjálfs snerta þau ekki, svo keyrðu `flatpak update` sjálfur af og til. NVIDIA GeForce NOW, undir _Setja upp > Tölvuleikir_, kemur sem Flatpak og setur þetta upp fyrir þig.

## AppImages

AppImage er ein skrá sem er allt forritið. Það er ekkert að setja upp: gerðu hana keyranlega og keyrðu hana.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Ef það kvartar yfir FUSE skaltu keyra það með `--appimage-extract-and-run` bætt við, eða setja upp hlutann sem vantar með `omarchy pkg add fuse2`.

Það verður ekki í Omarchy-valmyndinni eða forritayfirlitinu, og það uppfærir sig sjálft eða alls ekki. Ef sama forrit er í AUR er það yfirleitt betri leiðin.

## Að fjarlægja forrit

Fljótlegasta leiðin til að fjarlægja forrit er úr forritayfirlitinu (`Super + Alt + Space`): hægrismelltu á forritið, eða veldu það og ýttu á `Delete`. Það virkar hvort sem það kom úr pakka, Flatpak, eða er eitt af [vefforritunum þínum](19-web-apps.md).

Flest af því sem þú setur upp í gegnum valmyndina _Setja upp_ er með samsvarandi færslu undir _Fjarlægja_, og _Fjarlægja > Pakki_ sér um allt annað. Þegar forrit er fjarlægt ertu beðinn um lykilorðið þitt og látinn vita þegar það er horfið.
