# Leikir

Omarchy er ekki bara fyrir _pRoDUcTiVItY_, það er líka til að skemmta sér, og hvað er skemmtilegra en tölvuleikir? Omarchy kemur með heila svítu af leikjamöguleikum — Steam og RetroArch fyrir innfædda spilun og retróspilun, Epic Games Launcher, Battle.net, Lutris og Heroic fyrir verslanir utan Steam, Moonlight fyrir PC-streymi, Xbox Cloud Gaming + NVIDIA GeForce NOW fyrir skýið, auk hins sígræna Minecraft.

Þökk sé ótrúlegu starfi Valve við [Proton-samhæfingarlagið](https://en.wikipedia.org/wiki/Proton_(software)) eru nú tugir þúsunda nútímaleikja spilanlegir á Linux. Ó, og vissir þú að [Steam Deck](https://store.steampowered.com/steamdeck/) keyrir í raun Arch!

Allir uppsetningarvalkostir fyrir leiki eru undir _Setja upp > Leikir_ í Omarchy-valmyndinni (`Super + Space`). Ef þú vilt einhvern tímann afturkalla einn þeirra skaltu nota _Fjarlægja > Leikir_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris og Heroic eru aðeins í boði á x86-vélum.

Á meðan leikur er í forgrunni víkur músarbendillinn úr vegi: hann felur sig eftir nokkrar sekúndur í kyrrstöðu og kemur aftur þegar þú hreyfir músina. Handhægt þegar þú spilar með leikjastýringu.

## Steam

Settu upp [Steam](https://store.steampowered.com/) með því að velja _Setja upp > Leikir > Steam_ í Omarchy-valmyndinni (`Super + Space`).

Þegar þú hefur sett það upp geturðu ræst Steam með `Super + Space`.

Athugaðu að Steam getur tekið 10-20 sekúndur að ræsa sig, og það gefur enga sjónræna vísbendingu um að það sé að hlaða.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Settu upp [Epic Games Launcher](https://launcher.epicgames.com/) með því að velja _Setja upp > Leikir > Epic Games_ í Omarchy-valmyndinni (`Super + Space`).

### Fortnite

Fortnite keyrir á Omarchy í Linux-beta frá Epic, á Intel- og AMD-PC-vélum með Secure Boot uppsett:

1. Settu upp [Secure Boot](48-security.md#secure-boot).
2. Settu upp Epic Games Launcher, skráðu þig inn og settu upp Fortnite.
3. Ræstu Fortnite og fylgdu öllum fyrirmælum frá Easy Anti-Cheat.

Mót eru ekki enn í boði í Linux-beta. Sjá [algengar spurningar um Linux-beta hjá Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Settu upp [RetroArch](https://www.retroarch.com/) með því að velja _Setja upp > Leikir > RetroArch_ í Omarchy-valmyndinni (`Super + Space`). Það kemur með öllu safninu af libretro-kjörnum, þannig að öll klassísku kerfin eru studd.

RetroArch er að fullu forstillt með hinum fallega CRT Royale shader fyrir fullkomið retróútlit. Valmynd þess er pixlalistarsólsetur yfir neon-rúðuneti, teiknað í litum núverandi þema þíns, með kassamynd við hvern leik þegar þú hefur skannað ROM-in þín. Skiptu um þema og valmyndin fylgir í næsta skipti sem þú ræsir RetroArch.

Til að koma þér af stað:

1. Settu BIOS-skrárnar þínar í `~/Games/bios` og ROM-in þín í `~/Games/roms`.
2. Ræstu RetroArch með `Super + Space` og skrifaðu `retro`.
3. Skannaðu `~/Games/roms` möppuna og þú ert tilbúinn að spila.

Þú getur líka gefið uppáhaldsleik eigin færslu í forritaræsinum með _Setja upp > Leikir > RetroArch Game Launcher_, sem gerir þér kleift að velja kjarna og ROM og hoppa beint inn í leikinn frá `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Settu upp Xbox Cloud Gaming-vefforritið með því að velja _Setja upp > Leikir > Xbox Cloud Gaming_ í Omarchy-valmyndinni (`Super + Space`). Það er „bara“ vefforrit fyrir þjónustuna, en það ræsist fljótt og keyrir frábærlega í 1080p.

Þar sem þjónustan er í boði streymir Fortnite ókeypis með Microsoft-reikningi, og Game Pass-áætlanir með skýspilun opna restina af safninu.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Settu upp skýjaleikjaþjónustuna [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) með því að velja _Setja upp > Leikir > NVIDIA GeForce NOW_ í Omarchy-valmyndinni (`Super + Space`). Önnur frábær leið til að spila titla sem ekki eru í boði innfæddir á Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Settu upp Minecraft með því að velja _Setja upp > Leikir > Minecraft_ í Omarchy-valmyndinni (`Super + Space`).

Eins og með Steam skaltu athuga að það getur tekið smá tíma eftir innskráningu eða ræsingu þar til næsti skjár birtist, og þú færð enga endurgjöf á meðan þú bíður.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox-leikjastýringar

Xbox-leikjastýringar virka bara. Tengdu eina með USB-snúru eða paraðu hana yfir Bluetooth (`Super + Ctrl + B`).

Ef þráðlaus stýring heldur áfram að blikka eftir pörun skaltu keyra _Setja upp > Leikir > Xbox Controllers_ í Omarchy-valmyndinni (`Super + Space`) ef það er þar, gleyma síðan stýringunni og para hana aftur. Önnur Bluetooth-tæki gætu líka þurft að para aftur.

Ef þú hefur sett upp annan kjarna eða haldið kjarna Omarchy frá uppfærslum bætir _Setja upp > Leikir > Xbox Controllers_ við Bluetooth-stuðningi til notkunar með Secure Boot slökkt. Til að skipta yfir í undirritaða rekilinn skaltu fara aftur í eingöngu kjarna Omarchy, leyfa honum að uppfæra sig og keyra síðan `omarchy install gaming xbox-controllers`.

## Moonlight (Leikjastreymi frá PC)

Settu upp [Moonlight-forritið](https://github.com/moonlight-stream/moonlight-qt) með því að velja _Setja upp > Leikir > Moonlight_ í Omarchy-valmyndinni (`Super + Space`), og þú getur streymt leikjum frá Windows-PC sem keyrir [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ef báðar vélarnar eru tengdar með snúru finnst streymið eins og það sé staðbundið. Stilltu á innfædda upplausn, 120Hz og hámarks bitahraða, og þú getur spilað leiki sem eru eingöngu fyrir Windows, eins og Valorant eða Call of Duty, frá Omarchy-skjáborðinu þínu.

Þú getur líka breytt Omarchy-vél í gestgjafa með því að keyra `omarchy install service sunshine`, sem setur upp Sunshine og opnar Moonlight-streymisgáttirnar fyrir LAN og Tailscale þitt.

## Battle.net

Settu upp [Battle.net](https://eu.shop.battle.net/en-us) með því að velja _Setja upp > Leikir > Battle.net_ í Omarchy-valmyndinni (`Super + Space`). Þetta gefur þér titla eins og Diablo, Starcraft og World of Warcraft sem sjálfstæða uppsetningu sem keyrir undir GE-Proton — engin þörf á Steam, Lutris eða Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-leikir)

Settu upp [Lutris](https://lutris.net/) með því að velja _Setja upp > Leikir > Lutris_ í Omarchy-valmyndinni (`Super + Space`). Lutris er leiðin til að spila Windows-leiki frá verslunum eins og EA og Ubisoft Connect sem ekki hafa eigið uppsetningarforrit hér að ofan.

Uppsetningin er dálítið hökkt og lítur stundum út eins og ekkert sé að gerast — vertu bara þolinmóður, hún vinnur í bakgrunni.

## Heroic Launcher

Settu upp [Heroic Launcher](https://heroicgameslauncher.com/) með því að velja _Setja upp > Leikir > Heroic Launcher_ í Omarchy-valmyndinni (`Super + Space`). Heroic er opinn hugbúnaðarræsir fyrir leiki frá GOG og Amazon Prime Gaming, og hann getur líka keyrt Epic Games-safnið þitt.

Eins og Lutris getur það fundist hægt og hökkt á meðan leikir eru settir upp. Gefðu því tíma.
