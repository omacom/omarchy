# Leikir

Omarchy er ekki bara fyrir _pRoDUcTiVItY_, það er líka til að hafa gaman, og hvað er skemmtilegra en að spila leiki? Omarchy fylgir heil röð af leikjavalkostum — Steam og RetroArch fyrir innbyggða og retro-leiki, Epic Games Launcher, Battle.net, Lutris og Heroic fyrir verslanir utan Steam, Moonlight fyrir streymi frá PC, Xbox Cloud Gaming + NVIDIA GeForce NOW fyrir skýjaleiki, auk hins sígilda Minecraft.

Þökk sé ótrúlegu starfi Valve við [Proton-samhæfingarlagið](https://en.wikipedia.org/wiki/Proton_(software)) eru nú tugþúsundir nútímaleikja spilanlegar á Linux. Ó, og vissir þú að [Steam Deck](https://store.steampowered.com/steamdeck/) keyrir í raun Arch!

Öll uppsetningarforrit fyrir leiki eru undir _Install > Gaming_ í Omarchy-valmyndinni (`Super + Space`). Ef þú vilt einhvern tíma afturkalla eitt þeirra skaltu nota _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris og Heroic eru aðeins í boði á x86-vélum.

Meðan leikur er í fókus hverfur músarbendillinn úr vegi: hann felur sig eftir nokkrar sekúndur af kyrrstöðu og kemur aftur þegar þú hreyfir músina. Þægilegt þegar þú spilar með stýripinna.

## Steam

Settu upp [Steam](https://store.steampowered.com/) með því að velja _Install > Gaming > Steam_ í Omarchy-valmyndinni (`Super + Space`).

Eftir að þú hefur sett það upp geturðu ræst Steam með `Super + Space`.

Athugaðu að Steam getur tekið 10-20 sekúndur að ræsa sig og það gefur engin sjónræn merki um að það sé að hlaðast.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Settu upp [Epic Games Launcher](https://launcher.epicgames.com/) með því að velja _Install > Gaming > Epic Games_ í Omarchy-valmyndinni (`Super + Space`).

### Fortnite

Fortnite keyrir á Omarchy í Linux-betaútgáfu Epic, á Intel- og AMD-tölvum með Secure Boot uppsett:

1. Settu upp [Secure Boot](48-security.md#secure-boot).
2. Settu upp Epic Games Launcher, skráðu þig inn og settu upp Fortnite.
3. Ræstu Fortnite og fylgdu öllum tilmælum frá Easy Anti-Cheat.

Mót eru ekki enn í boði í Linux-betaútgáfunni. Sjá [algengar spurningar Epic um Linux-betaútgáfuna](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Settu upp [RetroArch](https://www.retroarch.com/) með því að velja _Install > Gaming > RetroArch_ í Omarchy-valmyndinni (`Super + Space`). Það fylgir allt safnið af libretro-kjörnum, þannig að öll sígildu kerfin eru tekin með.

RetroArch er fullstillt fyrirfram með hinum fallega CRT Royale-shader fyrir hið fullkomna retro-útlit. Valmyndin er pixellist-sólsetur yfir neon-neti, teiknað í litum núverandi þema þíns, með kassaumslagi við hvern leik þegar þú hefur skannað ROM-in þín. Skiptu um þema og valmyndin fylgir í næstu ræsingu RetroArch.

Til að koma þér af stað:

1. Settu BIOS-skrárnar þínar í `~/Games/bios` og ROM-in þín í `~/Games/roms`.
2. Ræstu RetroArch með `Super + Space` og sláðu inn `retro`.
3. Skannaðu `~/Games/roms` möppuna og þú ert tilbúinn að spila.

Þú getur líka gefið uppáhaldsleiknum þínum sína eigin færslu í forritaræsinum með _Install > Gaming > RetroArch Game Launcher_, sem gerir þér kleift að velja kjarna og ROM og hoppa beint inn í leikinn úr `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Settu upp Xbox Cloud Gaming-vefforritið með því að velja _Install > Gaming > Xbox Cloud Gaming_ í Omarchy-valmyndinni (`Super + Space`). Það er „bara“ vefforrit fyrir þjónustuna, en það ræsist hratt og keyrir frábærlega í 1080p.

Þar sem þjónustan er í boði streymir Fortnite ókeypis með Microsoft-reikningi, og Game Pass-áskriftir með skýjaspilun opna restina af vörulistanum.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Settu upp skýjaleikjaþjónustuna [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) með því að velja _Install > Gaming > NVIDIA GeForce NOW_ í Omarchy-valmyndinni (`Super + Space`). Önnur frábær leið til að spila titla sem eru ekki í boði innbyggt á Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Settu upp Minecraft með því að velja _Install > Gaming > Minecraft_ í Omarchy-valmyndinni (`Super + Space`).

Eins og með Steam skaltu athuga að það getur tekið smá tíma eftir innskráningu eða ræsingu þangað til næsti skjár birtist, og þú færð engin merki á meðan þú bíður.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Xbox-stýripinnar virka bara. Tengdu einn með USB-snúru eða paraðu hann yfir Bluetooth (`Super + Ctrl + B`).

Ef þráðlaus stýripinni heldur áfram að blikka eftir pörun skaltu keyra _Install > Gaming > Xbox Controllers_ í Omarchy-valmyndinni (`Super + Space`) ef það er þar, gleyma síðan stýripinnanum og para hann aftur. Önnur Bluetooth-tæki gætu líka þurft að parast aftur.

Ef þú hefur sett upp annan kjarna eða haldið kjarna Omarchy frá uppfærslum bætir _Install > Gaming > Xbox Controllers_ við Bluetooth-stuðningi til notkunar með Secure Boot slökkt. Til að skipta yfir í undirritaða rekinn skaltu fara aftur í að nota aðeins kjarna Omarchy, leyfa honum að uppfærast og keyra síðan `omarchy install gaming xbox-controllers`.

## Gaming Tools

Settu upp MangoHud, Gamescope og GameMode í einu lagi með því að velja _Install > Gaming > Gaming Tools_ í Omarchy-valmyndinni (`Super + Space`). Notaðu þau í ræsingarstillingum leiks í Steam eða öðrum ræsi: `MANGOHUD=1 %command%` sýnir yfirlag með FPS og rammatímum, `gamemoderun %command%` gefur leiknum forgang í örgjörvanum og `gamescope -f -- %command%` keyrir hann í sínum eigin örsamsetjara. Skráðu þig út og inn aftur eftir uppsetningu svo GameMode geti beitt forgangshækkunum sínum.

## Moonlight (Leikjastreymi frá PC)

Settu upp [Moonlight-forritið](https://github.com/moonlight-stream/moonlight-qt) með því að velja _Install > Gaming > Moonlight_ í Omarchy-valmyndinni (`Super + Space`), og þú getur streymt leikjum frá Windows PC sem keyrir [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ef báðar vélarnar eru tengdar með snúru finnst streymið vera staðbundið. Stilltu á innbyggða upplausn, 120Hz og hámarksbitahraða, og þú getur spilað leiki sem eru aðeins fyrir Windows eins og Valorant eða Call of Duty af Omarchy-skjáborðinu þínu.

Þú getur líka breytt Omarchy-vél í hýsilinn með því að keyra `omarchy install service sunshine`, sem setur upp Sunshine og opnar Moonlight-streymisportin fyrir LAN og Tailscale.

## Battle.net

Settu upp [Battle.net](https://eu.shop.battle.net/en-us) með því að velja _Install > Gaming > Battle.net_ í Omarchy-valmyndinni (`Super + Space`). Þetta gefur þér titla eins og Diablo, Starcraft og World of Warcraft sem sjálfstæða uppsetningu sem keyrir undir GE-Proton — engin þörf á Steam, Lutris eða Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-leikir)

Settu upp [Lutris](https://lutris.net/) með því að velja _Install > Gaming > Lutris_ í Omarchy-valmyndinni (`Super + Space`). Lutris er leiðin til að spila Windows-leiki frá verslunum eins og EA og Ubisoft Connect sem hafa ekki sitt eigið uppsetningarforrit hér að ofan.

Uppsetningin er dálítið hökkt og lítur út fyrir að ekkert sé að gerast stundum — vertu bara þolinmóður, það er að vinna í bakgrunni.

## Heroic Launcher

Settu upp [Heroic Launcher](https://heroicgameslauncher.com/) með því að velja _Install > Gaming > Heroic Launcher_ í Omarchy-valmyndinni (`Super + Space`). Heroic er opinn ræsir fyrir leiki frá GOG og Amazon Prime Gaming, og hann getur líka keyrt Epic Games-safnið þitt.

Eins og Lutris getur hann virst hægur og hökktur við uppsetningu leikja. Gefðu honum tíma.
