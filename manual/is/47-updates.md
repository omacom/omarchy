# Uppfærslur

Einn valmyndaratriði heldur öllu uppfærðu: _Uppfæra > Omarchy_ í Omarchy-valmyndinni (`Super + Space`), eða `omarchy update` í skipanalínunni. Það uppfærir Omarchy sjálft og hvern einasta pakka á kerfinu, og tekur [skyndimynd](48-system-snapshots.md) fyrst, svo slæm uppfærsla er aldrei lengra en ein endurræsing frá því að vera afturkölluð.

Þegar ný útgáfa er komin út birtist hringörvatákn hægra megin við klukkuna þína. Smelltu á það og uppfærsluferlið hefst.

![Uppfærslutáknið við hlið klukkunnar í efstu stikunni](images/update-available.webp)

### Hvað uppfærsla gerir

Omarchy sjálft er sett upp sem venjulegir pacman-pakkar (pacman er pakkastjóri Arch) frá [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs). Uppfærsla:

1. Tekur skyndimynd af kerfinu eins og það er.
2. Setur upp [nýjustu Omarchy-útgáfuna](https://github.com/omacom/omarchy/releases) og uppfærir alla kerfispakka frá [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror).
3. Keyrir allar yfirvofandi færslur, litlu forritin sem færa núverandi uppsetningu þína í takt við nýju útgáfuna.
4. Uppfærir pakka frá [AUR](https://aur.archlinux.org/), ef þú hefur sett einhverja upp.

### Ekki uppfæra með pacman eða yay beint

Ef þú þekkir Arch nú þegar gætirðu freistast til að keyra bara `pacman -Syu` eða `yay -Syu` sjálfur. En þá myndirðu missa af skyndimyndinni, færslunum og stillingaruppfærslunum sem Omarchy keyrir ásamt nýjum pökkum. Þess vegna stöðvar Omarchy beina kerfisuppfærslu og beinir þér í staðinn að `omarchy update`. (Ef þú veist virkilega hvað þú ert að gera segir vörðurinn þér hvernig þú ferð framhjá honum fyrir eina færslu.)

### Að afturkalla slæmar uppfærslur

Ef þú lendir í vanda eftir uppfærslu skaltu færa kerfið aftur í skyndimyndina sem tekin var rétt á undan henni. Veldu _Kerfi > Skyndimyndir_ í Omarchy-valmyndinni, eða haltu inni `Space` á meðan vélin ræsir sig, og veldu skyndimyndina frá því fyrir uppfærsluna. Á eldri uppsetningum sem ræsa með Limine skaltu ýta á einhvern lykil þegar Limine fer í gang og velja skyndimyndina þar. Sjá [skyndimyndir af kerfi](48-system-snapshots.md) fyrir alla aðferðina, þar með talið hvað á að gera þegar vélin ræsir sig alls ekki.

Ef það eru stillingarskrárnar þínar sem eru bilaðar frekar en uppfærslan, sjá [endurstilla í sjálfgefin gildi](44-dotfiles.md#resetting-to-the-defaults).

### Fastbúnaðaruppfærslur

Pakkar þínir eru ekki það eina sem úreldist. Margar fartölvur og jaðartæki senda út BIOS-, SSD- og dokkufastbúnað í gegnum Linux Vendor Firmware Service, og _Uppfæra > Fastbúnaður_ í Omarchy-valmyndinni sækir og setur upp það sem vélbúnaðurinn þinn á í bið. Það setur upp `fwupd` í fyrsta skipti sem þú keyrir það. Margan fastbúnað er aðeins hægt að skrifa við endurræsingu, svo ekki láta þér bregða þótt þú verðir beðinn um eina slíka.

Þegar þú þarft að breyta stillingu í BIOS-inu sjálfu skaltu halda inni `Alt` í kerfisvalmyndinni (`Super + Escape`) og _Endurræsa_ breytist í _Endurræsa í BIOS_, sem endurræsir beint inn í uppsetningu fastbúnaðarins án þess að þurfa að ná rétta lyklinum við ræsingu. Frá skipanalínunni er það `omarchy system firmware`.

### Fjórar uppfærslurásir

Uppfærslurás ákveður hversu ferskar uppfærslurnar þínar eru. Flestir ættu að halda sig við stable.

| Rás | Það sem þú færð | Fyrir hverja |
| --- | --- | --- |
| stable | [Opinberu útgáfurnar](https://github.com/omacom/omarchy/releases/), auk [stable Omarchy Arch mirror](https://github.com/omacom-io/omarchy-mirror), sem er einum mánuði á eftir nýjustu Arch-pökkunum svo nýr ósamrýmanleiki uppgötvist áður en hann veldur þér vandræðum | Alla. Nýjar uppsetningar byrja hér (edge á Apple Silicon, þar sem þú getur valið stable undir _Uppfæra > Rás_). |
| RC | Útgáfutilnefning næstu stórútgáfu, til lokaprófunar | Alla sem vilja hjálpa til við lokafráganginn. Komdu og spjallaðu í #omarchy-release-candidates á Discord. |
| edge | Nýjustu þróunarútgáfur Omarchy og nýjustu Arch-pakkarnir um leið og þeir verða tiltækir | Fólk með reynslu af Linux sem veit hvernig á að bjarga kerfi sem lendir í vandræðum og vill hjálpa til við að koma auga á vandamál snemma. |
| dev | Omarchy tengt beint við git-úttekt á frumkóðanum í `~/omarchy`, ásamt edge-pökkunum | Reynda Linux-notendur sem vinna beint í Omarchy og eru tilbúnir að þola bilanir. |

Skiptu á milli uppfærslurása með _Uppfæra > Rás_ í Omarchy-valmyndinni, eða `omarchy channel set <stable|rc|edge|dev>` í skipanalínunni, með `omarchy channel current` til að sjá hvar þú ert.

### Að skipta um kjarna

Kjarninn er kjarni Linux, hlutinn sem talar við vélbúnaðinn þinn. Omarchy ræsir sinn eigin `linux-omarchy` kjarna, en þú getur haft aðra uppsetta við hlið hans, eins og venjulega Arch `linux` kjarnann eða tilraunaútgáfu sem þú ert að prófa.

Þegar þeir eru fleiri en einn listar _Uppfæra > Kjarni_ í Omarchy-valmyndinni þá upp með hak við þann sem ræsir sjálfgefið. Veldu annan, sláðu inn lykilorðið þitt einu sinni, og hann ræsir eftir næstu endurræsingu. Hinir kjarnarnir verða áfram í rævivalmyndinni, svo þú getur samt valið einn handvirkt ef nýja sjálfgefna valið veldur þér vandræðum.

Í skipanalínunni:

- `omarchy kernel` sýnir núverandi sjálfgefna kjarnann.
- `omarchy kernel list` sýnir það sem er uppsett.
- `omarchy kernel set <kernel>` skiptir.
