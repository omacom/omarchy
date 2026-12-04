# Leikir

Omarchy er ekki bara fyrir _fRaMLeIðNi_, það er líka til að hafa gaman, og hvað er skemmtilegra en að spila leiki? Omarchy fylgir heill pakki af leikjamöguleikum — Steam og RetroArch fyrir innfædda leiki og retro-leiki, Epic Games Launcher, Battle.net, Lutris og Heroic fyrir verslanir utan Steam, Moonlight fyrir streymi frá PC, Xbox Cloud Gaming + NVIDIA GeForce NOW fyrir skýjaleiki, auk hins sígilda Minecraft.

Þökk sé ótrúlegu starfi Valve við [Proton-samhæfnislagið](https://en.wikipedia.org/wiki/Proton_(software)) eru nú tugþúsundir nútímaleikja spilanlegir á Linux. Ó, og vissir þú að [Steam Deck](https://store.steampowered.com/steamdeck/) keyrir í raun og veru Arch!

Öll uppsetningarforrit fyrir leiki eru undir _Install > Gaming_ í Omarchy-valmyndinni (`Super + Space`). Ef þú vilt einhvern tíma afturkalla uppsetningu skaltu nota _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris og Heroic eru aðeins í boði á x86-vélum.

Á meðan leikur er í forgrunni heldur músarbendillinn sig til hlés: hann hverfur eftir nokkurra sekúndna kyrrstöðu og kemur aftur þegar þú hreyfir músina. Handhægt þegar þú spilar með stýripinna.

## Steam

Settu upp [Steam](https://store.steampowered.com/) með því að velja _Install > Gaming > Steam_ úr Omarchy-valmyndinni (`Super + Space`).

Eftir uppsetninguna geturðu ræst Steam með `Super + Space`.

Athugaðu að Steam getur tekið 10-20 sekúndur að ræsa og þú sérð engin sjónræn merki um að það sé að hlaðast.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Settu upp [Epic Games Launcher](https://launcher.epicgames.com/) með því að velja _Install > Gaming > Epic Games_ úr Omarchy-valmyndinni (`Super + Space`). Þetta er innfæddur Linux-ræsir frá Epic sjálfum, enn á forútgáfustigi, og hann setur Proton upp sjálfur í fyrsta skipti sem Windows-leikur þarf á því að halda. Leikir sem reiða sig á svindlvarnir, eins og Fortnite, keyra ekki á Linux ennþá.

## RetroArch

Settu upp [RetroArch](https://www.retroarch.com/) með því að velja _Install > Gaming > RetroArch_ úr Omarchy-valmyndinni (`Super + Space`). Því fylgir allt safn libretro-kjarna, svo öll klassísku kerfin eru studd.

RetroArch er fullstillt fyrirfram með hinum fallega CRT Royale-skyggni fyrir fullkomið retro-útlit. Valmynd þess er pixlalistarsólsetur yfir neonneti, teiknað í litum núverandi þema þíns, með umslagsmynd við hvern leik eftir að þú hefur skannað ROM-in þín. Skiptu um þema og valmyndin fylgir í næsta skipti sem þú ræsir RetroArch.

Svona kemstu af stað:

1. Settu BIOS-skrárnar þínar í `~/Games/bios` og ROM-in þín í `~/Games/roms`.
2. Ræstu RetroArch með `Super + Space` og skrifaðu `retro`.
3. Skannaðu `~/Games/roms` möppuna og þú ert tilbúinn að spila.

Þú getur líka gefið uppáhaldsleiknum þínum eigin færslu í forritaræsinum með _Install > Gaming > RetroArch Game Launcher_, þar sem þú getur valið kjarna og ROM og hoppað beint inn í leikinn frá `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Settu upp Xbox Cloud Gaming-vefforritið með því að velja _Install > Gaming > Xbox Cloud Gaming_ úr Omarchy-valmyndinni (`Super + Space`). Það er „bara“ vefforrit fyrir þjónustuna, en það ræsist hratt og keyrir frábærlega í 1080p.

Ef þú ert nú þegar með Xbox Game Pass er þetta traust leið til að spila Fortnite og aðra titla sem þú getur ekki keyrt beint á Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Settu upp skýjaleikjaþjónustuna [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) með því að velja _Install > Gaming > NVIDIA GeForce NOW_ úr Omarchy-valmyndinni (`Super + Space`). Önnur frábær leið til að spila titla sem fást ekki beint á Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Settu upp Minecraft með því að velja _Install > Gaming > Minecraft_ úr Omarchy-valmyndinni (`Super + Space`).

Eins og með Steam skaltu athuga að það getur tekið smá tíma eftir innskráningu eða ræsingu þar til næsti skjár birtist, og þú færð engin merki á meðan þú bíður.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Settu upp stuðning við Bluetooth Xbox-stýripinna með því að velja _Install > Gaming > Xbox Controllers_ úr Omarchy-valmyndinni (`Super + Space`). Paraðu stýripinnana með Bluetooth (`Super + Ctrl + B`) og þeir munu virka í öllum leikjunum þínum. Þú þarft þetta ekki ef þú tengir stýripinnann bara beint með USB-C snúru.

## Moonlight (Game streaming from a PC)

Settu upp [Moonlight-biðlarann](https://github.com/moonlight-stream/moonlight-qt) með því að velja _Install > Gaming > Moonlight_ úr Omarchy-valmyndinni (`Super + Space`), og þú getur streymt leikjum frá Windows PC sem keyrir [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ef bæði Omarchy-vélin þín og fjarlæga leikja-PC vélin eru tengdar með snúru er upplifunin óaðgreinanleg frá því að spila staðbundið. Skrúfaðu upplausnina upp í innfædda upplausn, stilltu endurnýjunartíðnina á 120Hz og hámarkaðu bitahraðann — þetta er besta leiðin til að spila keppnisskotleiki eins og Fortnite á Linux.

Þú getur líka breytt Omarchy-vél í gestgjafa með því að keyra `omarchy install service sunshine`, sem setur upp Sunshine og opnar Moonlight-streymisgáttirnar fyrir LAN og Tailscale.

## Battle.net

Settu upp [Battle.net](https://eu.shop.battle.net/en-us) með því að velja _Install > Gaming > Battle.net_ úr Omarchy-valmyndinni (`Super + Space`). Þetta gefur þér titla eins og Diablo, Starcraft og World of Warcraft sem sjálfstæða uppsetningu sem keyrir undir GE-Proton — engin þörf á Steam, Lutris eða Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

Settu upp [Lutris](https://lutris.net/) með því að velja _Install > Gaming > Lutris_ úr Omarchy-valmyndinni (`Super + Space`). Lutris er leiðin til að spila Windows-leiki frá verslunum eins og EA og Ubisoft Connect sem hafa ekki eigin uppsetningarforrit hér að ofan.

Uppsetningin er dálítið klaufaleg og stundum lítur út eins og ekkert sé að gerast — vertu bara þolinmóður, hún er að vinna í bakgrunni.

## Heroic Launcher

Settu upp [Heroic Launcher](https://heroicgameslauncher.com/) með því að velja _Install > Gaming > Heroic Launcher_ úr Omarchy-valmyndinni (`Super + Space`). Heroic er ræsir með opnum kóða fyrir leiki frá GOG og Amazon Prime Gaming, og hann getur líka keyrt Epic Games safnið þitt.

Eins og með Lutris getur hann verið hægur og klaufalegur við uppsetningu leikja. Gefðu honum tíma.
