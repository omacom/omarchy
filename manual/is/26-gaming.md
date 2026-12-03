# Tölvuleikir

Omarchy er ekki bara fyrir _pRoDUcTiVItY_, það er líka til að skemmta sér, og hvað er skemmtilegra en tölvuleikir? Omarchy kemur með heilan flokk tölvuleikjamöguleika — Steam og RetroArch fyrir innfædda og retro-leiki, Epic Games Launcher, Battle.net, Lutris og Heroic fyrir verslanir utan Steam, Moonlight fyrir streymi frá PC, Xbox Cloud Gaming + NVIDIA GeForce NOW fyrir skýjaleiki, auk hins sígræna Minecraft.

Þökk sé ótrúlegu starfi Valve við [proton-samhæfingarlagið](https://en.wikipedia.org/wiki/Proton_(software)) eru nú tugþúsundir nútíma leikja spilanlegir á Linux. Ó, og vissir þú að [Steam Deck](https://store.steampowered.com/steamdeck/) keyrir í raun Arch!

Öll uppsetningarforrit fyrir tölvuleiki eru undir _Install > Gaming_ í Omarchy-valmyndinni (`Super + Space`). Ef þú vilt einhvern tíma afturkalla eitt þeirra skaltu nota _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris og Heroic eru aðeins í boði á x86-vélum.

## Steam

Settu upp [Steam](https://store.steampowered.com/) með því að velja _Install > Gaming > Steam_ í Omarchy-valmyndinni (`Super + Space`).

Eftir að þú hefur sett það upp getur þú ræst Steam með `Super + Space`.

Athugaðu að Steam getur tekið 10-20 sekúndur að ræsast og það gefur engin sjónræn merki um að það sé að hlaðast.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Settu upp [Epic Games Launcher](https://launcher.epicgames.com/) með því að velja _Install > Gaming > Epic Games_ í Omarchy-valmyndinni (`Super + Space`). Þetta er eigin Linux-ræsir Epic, enn í forskoðun, og hann setur upp Proton sjálfur í fyrsta skipti sem Windows-leikur þarf á því að halda. Leikir sem reiða sig á svindlvörn, eins og Fortnite, keyra ekki á Linux ennþá.

## RetroArch

Settu upp [RetroArch](https://www.retroarch.com/) með því að velja _Install > Gaming > RetroArch_ í Omarchy-valmyndinni (`Super + Space`). Það kemur með öllu safninu af libretro-kjörnum, svo öll klassísku kerfin eru þakin.

RetroArch er fullkomlega forstillt með hinum fallega CRT Royale shader fyrir fullkomið retro-útlit.

Til að byrja:

1. Settu BIOS-skrárnar þínar í `~/Games/bios` og ROM-in þín í `~/Games/roms`.
2. Ræstu RetroArch með `Super + Space` og skrifaðu `retro`.
3. Skannaðu `~/Games/roms` möppuna og þú ert tilbúinn að spila.

Þú getur líka gefið uppáhaldsleiknum þínum sína eigin færslu í forritaræsinum með _Install > Gaming > RetroArch Game Launcher_, sem lætur þig velja kjarna og ROM og hoppa beint inn í leikinn úr `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Settu upp Xbox Cloud Gaming vefforritið með því að velja _Install > Gaming > Xbox Cloud Gaming_ í Omarchy-valmyndinni (`Super + Space`). Þetta er „bara“ vefforrit fyrir þjónustuna, en það ræsist hratt og keyrir frábærlega í 1080p.

Ef þú ert nú þegar með Xbox Game Pass er þetta traust leið til að spila Fortnite og aðra titla sem þú getur ekki keyrt innfætt á Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Settu upp skýjaleikjaþjónustuna [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) með því að velja _Install > Gaming > NVIDIA GeForce NOW_ í Omarchy-valmyndinni (`Super + Space`). Önnur frábær leið til að spila titla sem eru ekki fáanlegir innfætt á Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Settu upp Minecraft með því að velja _Install > Gaming > Minecraft_ í Omarchy-valmyndinni (`Super + Space`).

Eins og með Steam skaltu athuga að það getur tekið smá tíma eftir innskráningu eða ræsingu þar til næsti skjár birtist og þú færð enga endurgjöf á meðan þú bíður.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox-stýringar

Settu upp stuðning við Bluetooth Xbox-stýringar með því að velja _Install > Gaming > Xbox Controllers_ í Omarchy-valmyndinni (`Super + Space`). Paraðu stýringarnar í gegnum Bluetooth (`Super + Ctrl + B`) og þær virka í öllum leikjunum þínum. Þú þarft þetta ekki ef þú tengir stýringuna bara með snúru í gegnum USB-C.

## Moonlight (Leikjastreymi frá PC)

Settu upp [Moonlight-forritið](https://github.com/moonlight-stream/moonlight-qt) með því að velja _Install > Gaming > Moonlight_ í Omarchy-valmyndinni (`Super + Space`) og þú getur streymt leikjum frá Windows PC sem keyrir [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ef bæði Omarchy-vélin þín og fjarleikja-PC-vélin eru tengdar með snúru er upplifunin óaðgreinanleg frá því að spila á staðnum. Skrúfaðu upplausnina upp í innfædda upplausn, stilltu endurnýjunartíðnina á 120Hz og hámarkaðu bitahraðann — þetta er besta leiðin til að spila keppnisskotleiki eins og Fortnite á Linux.

Þú getur líka breytt Omarchy-vél í gestgjafa með því að keyra `omarchy install service sunshine`, sem setur upp Sunshine og opnar Moonlight-streymisportin fyrir LAN og Tailscale.

## Battle.net

Settu upp [Battle.net](https://eu.shop.battle.net/en-us) með því að velja _Install > Gaming > Battle.net_ í Omarchy-valmyndinni (`Super + Space`). Þetta gefur þér titla eins og Diablo, Starcraft og World of Warcraft sem sjálfstæða uppsetningu sem keyrir undir GE-Proton — engin þörf á Steam, Lutris eða Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-leikir)

Settu upp [Lutris](https://lutris.net/) með því að velja _Install > Gaming > Lutris_ í Omarchy-valmyndinni (`Super + Space`). Lutris er leiðin til að spila Windows-leiki frá verslunum eins og EA og Ubisoft Connect sem hafa ekki eigið uppsetningarforrit hér að ofan.

Uppsetningin er dálítið hökkt og lítur út fyrir að ekkert sé að gerast stundum — vertu bara þolinmóður, hún vinnur í bakgrunninum.

## Heroic Launcher

Settu upp [Heroic Launcher](https://heroicgameslauncher.com/) með því að velja _Install > Gaming > Heroic Launcher_ í Omarchy-valmyndinni (`Super + Space`). Heroic er opinn hugbúnaðarræsir fyrir leiki frá GOG og Amazon Prime Gaming og hann getur líka keyrt Epic Games safnið þitt.

Eins og Lutris getur það virst hægt og hökkt við uppsetningu leikja. Gefðu því tíma.
