# Leikir

Omarchy er ekki bara fyrir _pRoDUcTiVItY_, það er líka til að hafa gaman, og hvað er skemmtilegra en að spila leiki? Þökk sé ótrúlegu starfi Valve við [Proton-samhæfingarlagið](https://en.wikipedia.org/wiki/Proton_(software)), sem lætur Windows-leiki keyra á Linux, eru nú tugþúsundir nútímaleikja spilanlegir hér. Ó, og vissir þú að [Steam Deck](https://store.steampowered.com/steamdeck/) keyrir í raun á Arch!

Sérhvert uppsetningarforrit fyrir leiki er undir _Install > Gaming_ í Omarchy-valmyndinni (`Super + Space`), og _Remove > Gaming_ afturkallar hvert þeirra sem er. Þegar það hefur verið sett upp ræsir þú hvert þeirra með því að slá inn nafn þess þar, eins og hvert annað forrit.

| Uppsetningarforrit | Til hvers það er | Vélar |
| --- | --- | --- |
| [Steam](#steam) | Steam-safnið þitt, með Windows-leiki sem keyra í gegnum Proton | Allar |
| [Epic Games](#epic-games) | Epic Games Launcher, þar á meðal Fortnite | Aðeins x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Aðeins x86 |
| [Lutris](#lutris-windows-games) | Windows-leikir frá verslunum eins og EA og Ubisoft Connect | Aðeins x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming og Epic-safnið þitt | Aðeins x86 |
| [RetroArch](#retroarch) | Hermun á klassísku kerfunum | Allar |
| [Minecraft](#minecraft) | Minecraft | Aðeins x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Skýjastreymi frá Microsoft | Allar |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Skýjastreymi frá NVIDIA | Aðeins x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streymi frá eigin leikja-PC | Allar |
| [Xbox Controllers](#xbox-controllers) | Lagfæring fyrir þráðlaus stjórntæki sem vilja ekki parast | Allar |

Á meðan leikur er í forgrunni hverfur músarbendillinn úr vegi: hann felur sig eftir nokkrar sekúndur kyrrstöðu og kemur aftur þegar þú hreyfir músina. Þægilegt þegar þú spilar með stjórntæki.

## Steam

Settu upp [Steam](https://store.steampowered.com/) með _Install > Gaming > Steam_.

Athugaðu að Steam getur tekið 10-20 sekúndur að ræsa sig, og það gefur engin sjónræn merki um að það sé að hlaðast inn.

![Steam-verslunin í keyrslu á Omarchy](images/gaming-steam.webp)

## Epic Games

Settu upp [Epic Games Launcher](https://launcher.epicgames.com/) með _Install > Gaming > Epic Games_.

### Fortnite

Fortnite keyrir á Omarchy í Linux-beta útgáfu Epic, á Intel- og AMD-PC með Secure Boot sett upp:

1. Settu upp [Secure Boot](49-security.md#secure-boot).
2. Settu upp Epic Games Launcher, skráðu þig inn og settu upp Fortnite.
3. Ræstu Fortnite og fylgdu öllum leiðbeiningum frá Easy Anti-Cheat.

Mót eru ekki enn í boði í Linux-beta útgáfunni. Sjá [algengar spurningar um Linux-beta útgáfu Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Settu upp [Battle.net](https://eu.shop.battle.net/en-us) með _Install > Gaming > Battle.net_. Þetta gefur þér leiki eins og Diablo, Starcraft og World of Warcraft sem sjálfstæða uppsetningu sem keyrir undir GE-Proton (samfélagsbyggð útgáfa af Proton), svo hvorki Steam, Lutris né Heroic er þörf.

![StarCraft í keyrslu í gegnum Battle.net](images/gaming-starcraft.webp)

## Lutris (Windows-leikir)

Settu upp [Lutris](https://lutris.net/) með _Install > Gaming > Lutris_. Lutris er leiðin til að spila Windows-leiki frá verslunum eins og EA og Ubisoft Connect sem hafa ekki eigið uppsetningarforrit hér.

Uppsetningin er svolítið stirð og lítur stundum út eins og ekkert sé að gerast. Vertu bara þolinmóður, hún vinnur í bakgrunni.

## Heroic Launcher

Settu upp [Heroic Launcher](https://heroicgameslauncher.com/) með _Install > Gaming > Heroic Launcher_. Heroic er ræsir með opinn grunnkóða fyrir leiki frá GOG og Amazon Prime Gaming, og hann getur líka keyrt Epic Games-safnið þitt.

Eins og Lutris getur hann virst hægur og stirður við uppsetningu leikja. Gefðu honum tíma.

## RetroArch

Settu upp [RetroArch](https://www.retroarch.com/) með _Install > Gaming > RetroArch_. Hann kemur með fullu setti af libretro-kjörnum (hermunum sjálfum), svo öll klassísku kerfin eru studd.

RetroArch er að fullu forstillt með hinum fallega CRT Royale shader fyrir fullkomið retro-útlit. Valmynd þess er pixlalistarsólsetur yfir neon-grind, teiknað í litum núverandi þema þíns, með kassaumslagsmynd við hvern leik þegar þú hefur skannað ROM-in þín. Skiptu um þema og valmyndin fylgir í næsta skipti sem þú ræsir RetroArch.

Til að komast af stað:

1. Settu BIOS-skrárnar þínar í `~/Games/bios` og ROM-in þín í `~/Games/roms`.
2. Ræstu RetroArch með því að ýta á `Super + Space` og slá inn `retro`.
3. Skannaðu `~/Games/roms` möppuna og þú ert tilbúinn að spila.

Þú getur líka gefið uppáhaldsleiknum þínum sína eigin færslu í Omarchy-valmyndinni með _Install > Gaming > RetroArch Game Launcher_, sem lætur þig velja kjarna og ROM, og hoppa beint inn í leikinn frá `Super + Space`.

![Spilakassaleikur í keyrslu í RetroArch með CRT-síu](images/gaming-retroarch.webp)

## Minecraft

Settu upp Minecraft með _Install > Gaming > Minecraft_.

Eins og Steam getur tekið smá tíma eftir innskráningu eða ræsingu þar til næsti skjár birtist, og þú færð engin merki á meðan þú bíður.

![Minecraft-ræsirinn](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Settu upp Xbox Cloud Gaming-vefforritið með _Install > Gaming > Xbox Cloud Gaming_. Það er „bara“ vefforrit fyrir þjónustuna, en það ræsist hratt og keyrir frábærlega í 1080p.

Þar sem þjónustan er í boði streymir Fortnite ókeypis með Microsoft-reikningi, og Game Pass-áskriftir með skýjaspilun opna restina af safninu.

![Xbox Cloud Gaming-safnið](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Settu upp skýjaleikjaþjónustuna [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) með _Install > Gaming > NVIDIA GeForce NOW_. Önnur frábær leið til að spila leiki sem eru ekki í boði innfæddir á Linux.

![NVIDIA GeForce NOW-leikjasafnið](images/gaming-geforce-now.webp)

## Moonlight (Straumun leikja frá PC)

Settu upp [Moonlight-biðlarann](https://github.com/moonlight-stream/moonlight-qt) með _Install > Gaming > Moonlight_, og þú getur streymt leikjum frá Windows-PC sem keyrir [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ef báðar vélarnar eru tengdar með snúru finnst streymið eins og það sé staðbundið. Stilltu á innfædda upplausn, 120Hz og hámarks bitahraða, og þú getur spilað leiki sem eru aðeins fyrir Windows, eins og Valorant eða Call of Duty, frá Omarchy-skjáborðinu þínu.

Þú getur líka breytt Omarchy-vél í hýsil með því að keyra `omarchy install service sunshine`, sem setur upp Sunshine og opnar Moonlight-streymisgáttirnar fyrir LAN og Tailscale þitt.

## Fartölvur með tvö GPU

Sumar leikjafartölvur, eins og ASUS ROG Zephyrus G14, eru bæði með orkunýtið innbyggt GPU og sérstakt GPU fyrir leiki. Á þeim hefur Omarchy-valmyndin rofa undir _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ notar aðeins innbyggða GPU-ið og heldur sérstaka GPU-inu slökktu. Sá er fyrir rafhlöðuendingu.
- _Switch to dGPU_ fer aftur í blendingham, þar sem sérstaka GPU-ið er í boði fyrir leiki.

Aðeins sá sem þú ert ekki í er sýndur. Þegar þú velur hann ertu beðinn um að staðfesta, síðan endurræsir vélin, því breytingin tekur aðeins gildi við nýja ræsingu. Í fyrsta skipti setur hann líka upp `supergfxctl` tólið sem framkvæmir skiptin.

Frá skipanalínu gerir `omarchy device gpu hybrid` það sama. Á vél með eitt GPU er færslan alls ekki í valmyndinni.

## Xbox-stjórntæki

Xbox-stjórntæki virka bara. Tengdu eitt með USB-snúru, eða paraðu það yfir Bluetooth (`Super + Ctrl + B`).

Ef þráðlaust stjórntæki heldur áfram að blikka eftir pörun skaltu keyra _Install > Gaming > Xbox Controllers_ ef það er þar, gleyma síðan stjórntækinu og para það aftur. Önnur Bluetooth-tæki gætu líka þurft að parast aftur.

Ef þú hefur sett upp annan kjarna eða haldið kjarna Omarchy frá uppfærslum bætir _Install > Gaming > Xbox Controllers_ við Bluetooth-stuðningi sem virkar aðeins með [Secure Boot](49-security.md#secure-boot) slökkt. Til að skipta yfir í undirritaða rekilsútgáfuna skaltu fara aftur í aðeins kjarna Omarchy, láta hann uppfæra sig, og keyra síðan `omarchy install gaming xbox-controllers`.
