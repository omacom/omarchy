# Spilun

Omarchy er ekki bara fyrir _pRoDUcTiVItY_, það er líka til að hafa gaman, og hvað er skemmtilegra en að spila tölvuleiki? Omarchy kemur með heilan flokk spilunarmöguleika — Steam og RetroArch fyrir innfædda og retro-spilun, Epic Games Launcher, Battle.net, Lutris og Heroic fyrir verslanir utan Steam, Moonlight fyrir streymi frá PC, Xbox Cloud Gaming + NVIDIA GeForce NOW fyrir skýjaspilun, auk hins sígræna Minecraft.

Þökk sé ótrúlegu starfi Valve við [Proton-samhæfnislagið](https://en.wikipedia.org/wiki/Proton_(software)) eru nú tugþúsundir nútíma leikja spilanlegir á Linux. Ó, og vissir þú að [Steam Deck](https://store.steampowered.com/steamdeck/) keyrir í raun Arch!

Allir uppsetningarvalkostir fyrir spilun eru undir _Setja upp > Spilun_ í Omarchy-valmyndinni (`Super + Space`). Ef þú vilt nokkurn tímann afturkalla einn þeirra skaltu nota _Fjarlægja > Spilun_. Epic Games Launcher, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris og Heroic eru aðeins í boði á x86-vélum.

## Steam

Settu upp [Steam](https://store.steampowered.com/) með því að velja _Setja upp > Spilun > Steam_ í Omarchy-valmyndinni (`Super + Space`).

Eftir að þú hefur sett það upp geturðu ræst Steam með `Super + Space`.

Athugaðu að Steam getur tekið 10-20 sekúndur að ræsa sig og það gefur engin sjónræn merki um að það sé að hlaðast.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Settu upp [Epic Games Launcher](https://launcher.epicgames.com/) með því að velja _Setja upp > Spilun > Epic Games Launcher_ í Omarchy-valmyndinni (`Super + Space`). Þetta er innfæddur Linux-ræsir Epic sjálfs, enn í forútgáfu, og hann setur Proton upp sjálfur í fyrsta skipti sem Windows-leikur þarf á því að halda. Leikir sem reiða sig á svindlvörn, eins og Fortnite, keyra ekki á Linux ennþá.

## RetroArch

Settu upp [RetroArch](https://www.retroarch.com/) með því að velja _Setja upp > Spilun > RetroArch_ í Omarchy-valmyndinni (`Super + Space`). Það kemur með öllum libretro-kjörnunum, svo öll klassísku kerfin eru studd.

RetroArch er að fullu forstillt með hinum fallega CRT Royale-shader fyrir fullkomið retro-útlit.

Til að komast af stað:

1. Settu BIOS-skrárnar þínar í `~/Games/bios` og ROM-in þín í `~/Games/roms`.
2. Ræstu RetroArch með `Super + Space` og sláðu inn `retro`.
3. Skannaðu möppuna `~/Games/roms` og þú ert tilbúinn að spila.

Þú getur líka gefið eftirlætisleik eigin færslu í forritaræsinum með _Setja upp > Spilun > RetroArch Game Launcher_, sem gerir þér kleift að velja kjarna og ROM og hoppa beint inn í leikinn frá `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Settu upp Xbox Cloud Gaming vefforritið með því að velja _Setja upp > Spilun > Xbox Cloud Gaming_ í Omarchy-valmyndinni (`Super + Space`). Þetta er „bara“ vefforrit fyrir þjónustuna, en það ræsist hratt og keyrir frábærlega í 1080p.

Ef þú ert nú þegar með Xbox Game Pass er þetta traust leið til að spila Fortnite og aðra titla sem þú getur ekki keyrt innfætt á Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Settu upp skýjaspilunarþjónustuna [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) með því að velja _Setja upp > Spilun > NVIDIA GeForce NOW_ í Omarchy-valmyndinni (`Super + Space`). Önnur frábær leið til að spila titla sem eru ekki fáanlegir innfætt á Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Settu upp Minecraft með því að velja _Setja upp > Spilun > Minecraft_ í Omarchy-valmyndinni (`Super + Space`).

Eins og með Steam skaltu athuga að það getur tekið smá tíma eftir innskráningu eða ræsingu þar til næsti skjár birtist, og þú færð engin merki á meðan þú bíður.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Settu upp stuðning við Bluetooth Xbox-stýringar með því að velja _Setja upp > Spilun > Xbox Controllers_ í Omarchy-valmyndinni (`Super + Space`). Paraðu stýringarnar í gegnum Bluetooth (`Super + Ctrl + B`) og þær virka í öllum leikjunum þínum. Þú þarft þetta ekki ef þú tengir stýringuna bara með USB-C snúru.

## Moonlight (Streymi leikja frá PC)

Settu upp [Moonlight-forritið](https://github.com/moonlight-stream/moonlight-qt) með því að velja _Setja upp > Spilun > Moonlight_ í Omarchy-valmyndinni (`Super + Space`), og þú getur streymt leikjum frá Windows PC sem keyrir [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ef bæði Omarchy-vélin þín og fjartengda leikja-PC vélin eru tengdar með snúru er upplifunin óaðgreinanleg frá því að spila á staðnum. Hækkaðu upplausnina í innfædda upplausn, stilltu endurnýjunartíðnina á 120Hz og hámarkaðu bitahraðann — þetta er besta leiðin til að spila keppnisskotleiki eins og Fortnite á Linux.

Þú getur líka breytt Omarchy-vél í hýsil með því að keyra `omarchy install service sunshine`, sem setur upp Sunshine og opnar Moonlight-streymisgáttirnar fyrir LAN og Tailscale þitt.

## Battle.net

Settu upp [Battle.net](https://eu.shop.battle.net/en-us) með því að velja _Setja upp > Spilun > Battle.net_ í Omarchy-valmyndinni (`Super + Space`). Þetta veitir þér titla eins og Diablo, Starcraft og World of Warcraft sem sjálfstæða uppsetningu sem keyrir undir GE-Proton — engin þörf á Steam, Lutris eða Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-leikir)

Settu upp [Lutris](https://lutris.net/) með því að velja _Setja upp > Spilun > Lutris_ í Omarchy-valmyndinni (`Super + Space`). Lutris er leiðin til að spila Windows-leiki frá verslunum eins og EA og Ubisoft Connect sem hafa ekki eigin uppsetningarvalkost hér að ofan.

Uppsetningin er svolítið hökkt og lítur út fyrir að ekkert sé að gerast á köflum — vertu bara þolinmóður, hún vinnur í bakgrunni.

## Heroic Launcher

Settu upp [Heroic Launcher](https://heroicgameslauncher.com/) með því að velja _Setja upp > Spilun > Heroic Launcher_ í Omarchy-valmyndinni (`Super + Space`). Heroic er ræsir í opnum hugbúnaði fyrir leiki frá GOG og Amazon Prime Gaming, og hann getur líka keyrt Epic Games-safnið þitt.

Eins og Lutris getur hann virst hægur og hökktur við uppsetningu leikja. Gefðu honum tíma.
