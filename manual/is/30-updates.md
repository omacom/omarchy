# Uppfærslur

Omarchy og pakkarnir þínir eru haldnir uppfærðum í gegnum _Update > Omarchy_ í Omarchy-valmyndinni (`Super + Space`).

Omarchy sjálft er sett upp sem venjulegir pacman-pakkar frá [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs), svo uppfærsla setur upp [nýjustu Omarchy-útgáfuna](https://github.com/omacom/omarchy/releases), keyrir allar flutningsaðgerðir sem bíða til að samstilla kerfið þitt við það nýjasta og uppfærir alla kerfispakka frá [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) og [AUR](https://aur.archlinux.org/) (ef þú hefur sett upp einhverja AUR-pakka).

Þegar nýjar útgáfur koma út birtist tákn með hringör hægra megin við klukkuna þína. Smelltu á það og uppfærsluferlið hefst.

![update-available](images/update-available.webp)

### Fjórar rásir

Omarchy er uppfært eftir fjórum rásum: stable, RC, edge og dev. Nýjar uppsetningar byrja á stable-rásinni (edge á Apple Silicon, þar sem þú getur valið stable undir _Update > Channel_), sem fylgir [opinberu útgáfunum](https://github.com/omacom/omarchy/releases/), auk [stable Omarchy Arch mirror](https://github.com/omacom-io/omarchy-mirror) sem er einum mánuði á eftir því nýjasta, svo við getum gripið öll ný ósamrýmanleikavandamál sem krefjast breytinga á stillingum áður en þau valda fólki vandræðum.

En ef þú vilt hjálpa til við að koma auga á þessi hugsanlegu vandamál geturðu keyrt á edge-rásinni. Þannig fylgja Omarchy-pakkarnir þínir nýjustu þróunarútgáfunum og þú getur uppfært í nýjustu Arch-pakkana um leið og þeir verða fáanlegir. Þú ættir aðeins að gera þetta ef þú hefur reynslu af Linux og veist hvernig á að endurheimta kerfi sem lendir í vandræðum.

Fyrir hverja nýja stórútgáfu munum við framkvæma lokaúttekt með RC-rásinni. Ef þú hefur áhuga á að hjálpa til við lokafráganginn, komdu þá og vertu með í #omarchy-release-candidates á Discord.

Að lokum er dev-rásin, sem tengir Omarchy beint við git-úttekt á frumkóðanum í `~/omarchy`, ásamt edge-pökkunum. Þú ættir aðeins að nota þessa rás ef þú ert reyndur Linux-notandi, vinnur beint að Omarchy og ert tilbúinn að þola að hlutir bili.

Þú getur skipt á milli rása með _Update > Channel_ í Omarchy-valmyndinni (eða `omarchy channel set <stable|rc|edge|dev>` í skelinni, með `omarchy channel current` til að sjá hvar þú ert).

### Að skipta um kjarna

Omarchy ræsir sinn eigin `linux-omarchy`-kjarna, en þú getur haft aðra uppsetta við hliðina á honum, eins og venjulega Arch-`linux`-kjarnann eða tilraunaútgáfu sem þú ert að prófa. Þegar þeir eru fleiri en einn birtir _Update > Kernel_ í Omarchy-valmyndinni þá með hak við þann sem ræsist sjálfgefið. Veldu annan, sláðu inn lykilorðið þitt einu sinni og hann ræsist eftir næstu endurræsingu. Hinir kjarnarnir verða áfram í ræsivalmyndinni, svo þú getur enn valið einn handvirkt ef nýja sjálfgefna valið veldur þér vandræðum. Í skelinni er það `omarchy kernel` til að sjá núverandi sjálfgefna kjarnann, `omarchy kernel list` fyrir það sem er uppsett og `omarchy kernel set <kernel>` til að skipta.

### Uppfærslur á fastbúnaði

Pakkarnir þínir eru ekki það eina sem úreldist. Margar fartölvur og jaðartæki senda BIOS-, SSD- og dock-fastbúnað í gegnum Linux Vendor Firmware Service og _Update > Firmware_ í Omarchy-valmyndinni sækir og setur upp það sem vélbúnaðurinn þinn hefur í bið. Það setur upp `fwupd` í fyrsta skipti sem þú keyrir það. Mikið af fastbúnaði er aðeins hægt að skrifa við endurræsingu, svo ekki verða hissa ef þú verður beðinn um slíka.

Þegar þú þarft að breyta stillingu í BIOS-inu sjálfu skaltu halda `Alt` inni í kerfisvalmyndinni (`Super + Escape`) og _Reboot_ breytist í _Reboot to BIOS_, sem endurræsir beint inn í uppsetninguna á fastbúnaðinum án þess að þú þurfir að hitta á rétta takkann við ræsingu. Í skelinni er það `omarchy system firmware`.

### Viðvörun um beinar pacman/yay-uppfærslur

Ef þú þekkir Arch nú þegar gætirðu freistast til að keyra bara `pacman -Syu` eða `yay -Syu` sjálfur, en ef þú gerir það missirðu af skyndimyndinni, flutningsaðgerðunum og stillingaruppfærslunum sem Omarchy keyrir ásamt nýjum pökkum. Þess vegna mun Omarchy í raun stöðva beina kerfisuppfærslu og benda þér á `omarchy update` í staðinn. (Ef þú veist virkilega hvað þú ert að gera segir vörðurinn þér hvernig á að komast framhjá honum fyrir eina færslu.)

### Að bakfæra slæmar uppfærslur

Ef þú lendir einhvern tímann í vandræðum eftir uppfærslu geturðu bakfært kerfið þitt í skyndimyndina sem tekin var fyrir uppfærsluna. Í nýjum uppsetningum velurðu _System > Snapshots_ í Omarchy-valmyndinni eða heldur `Space` inni á meðan vélin ræsist og velur skyndimyndina frá því fyrir uppfærsluna. Í eldri uppsetningum sem ræsa með Limine ýtirðu á einhvern takka þegar Limine fer í gang og velur skyndimyndina þar. Sjá [system snapshots](47-system-snapshots.md) til að gera skyndimynd að kerfinu þínu aftur.

![bootloader](images/bootloader.webp)

Ef stillingarskrárnar þínar hafa einhvern veginn skemmst geturðu líka endursett Omarchy með `omarchy reinstall` í skelinni. Þetta mun endursetja alla sjálfgefna Omarchy-pakkana, setja þig á stable (edge á Apple Silicon) og lækka útgáfu allra pakka sem eru of nýir og endurstilla allar stillingarskrárnar. Athugaðu að allar breytingar þínar sem notandi á sjálfgefnum stillingum Omarchy verða yfirskrifaðar þegar þetta er gert!
