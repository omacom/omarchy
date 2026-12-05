# Leikir

Omarchy er ekki bara fyrir _pRoDUcTiVItY_, það er líka til að skemmta sér, og hvað er skemmtilegra en leikir? Þökk sé ótrúlegu starfi Valve við [Proton-samhæfingarlagið](https://en.wikipedia.org/wiki/Proton_(software)), sem lætur Windows-leiki keyra á Linux, eru nú tugir þúsunda nútímaleikja spilanlegir hér. Ó, og vissir þú að [Steam Deck](https://store.steampowered.com/steamdeck/) keyrir í raun á Arch!

Sérhvert leikjauppsetningarforrit er undir _Setja upp > Leikir_ í Omarchy-valmyndinni (`Super + Space`), og _Fjarlægja > Leikir_ afturkallar hvert þeirra. Þegar það er sett upp byrjar þú hvert þeirra með því að slá inn nafn þess þar, eins og hvert annað forrit.

| Uppsetningarforrit | Til hvers það er | Vélar |
| --- | --- | --- |
| [Steam](#steam) | Steam-safnið þitt, með Windows-leikjum sem keyra í gegnum Proton | Öll |
| [Epic Games](#epic-games) | Epic Games Launcher, þar á meðal Fortnite | Aðeins x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Aðeins x86 |
| [Lutris](#lutris-windows-games) | Windows-leikir frá verslunum á borð við EA og Ubisoft Connect | Aðeins x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming og Epic-safnið þitt | Aðeins x86 |
| [RetroArch](#retroarch) | Eftirlíking klassísku kerfanna | Öll |
| [Minecraft](#minecraft) | Minecraft | Aðeins x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Skýjastraumspilun frá Microsoft | Öll |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Skýjastraumspilun frá NVIDIA | Aðeins x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Straumspilun frá eigin leikjatölvu | Öll |
| [Leikjatól](#gaming-tools) | MangoHud, Gamescope og GameMode | Öll |
| [Xbox-stýringar](#xbox-controllers) | Lagfæring fyrir þráðlausar stýringar sem vilja ekki parast | Öll |

Á meðan leikur er í forgrunni hverfur músarbendillinn úr vegi: hann felur sig eftir nokkrar sekúndur kyrrstöðu og kemur aftur þegar þú hreyfir músina. Þægilegt þegar þú spilar með stýringu.

## Steam

Settu upp [Steam](https://store.steampowered.com/) með _Setja upp > Leikir > Steam_.

Athugaðu að Steam getur tekið 10-20 sekúndur að ræsa sig og það gefur engin sjónræn merki um að það sé að hlaðast.

![Steam-verslunin í keyrslu á Omarchy](images/gaming-steam.webp)

## Epic Games

Settu upp [Epic Games Launcher](https://launcher.epicgames.com/) með _Setja upp > Leikir > Epic Games_.

### Fortnite

Fortnite keyrir á Omarchy í Linux-betaútgáfu Epic, á Intel- og AMD-tölvum með Secure Boot uppsett:

1. Settu upp [Secure Boot](49-security.md#secure-boot).
2. Settu upp Epic Games Launcher, skráðu þig inn og settu upp Fortnite.
3. Ræstu Fortnite og fylgdu öllum tilmælum Easy Anti-Cheat.

Mót eru ekki enn í boði í Linux-betaútgáfunni. Sjá [algengar spurningar um Linux-betaútgáfu Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Settu upp [Battle.net](https://eu.shop.battle.net/en-us) með _Setja upp > Leikir > Battle.net_. Þetta gefur þér leiki á borð við Diablo, Starcraft og World of Warcraft sem sjálfstæða uppsetningu sem keyrir undir GE-Proton (útgáfu af Proton sem samfélagið byggir), svo hvorki þarf Steam, Lutris né Heroic.

![StarCraft í keyrslu í gegnum Battle.net](images/gaming-starcraft.webp)

## Lutris (Windows-leikir)

Settu upp [Lutris](https://lutris.net/) með _Setja upp > Leikir > Lutris_. Lutris er leiðin til að spila Windows-leiki frá verslunum á borð við EA og Ubisoft Connect sem hafa ekki eigið uppsetningarforrit hér.

Uppsetningin er dálítið hökkt og lítur stundum út eins og ekkert sé að gerast. Vertu bara þolinmóður, hún vinnur í bakgrunni.

## Heroic Launcher

Settu upp [Heroic Launcher](https://heroicgameslauncher.com/) með _Setja upp > Leikir > Heroic Launcher_. Heroic er opinn hugbúnaður til að ræsa leiki frá GOG og Amazon Prime Gaming, og hann getur líka keyrt Epic Games-safnið þitt.

Eins og Lutris getur hann virst hægur og hökktur á meðan leikir eru settir upp. Gefðu honum tíma.

## RetroArch

Settu upp [RetroArch](https://www.retroarch.com/) með _Setja upp > Leikir > RetroArch_. Hann fylgir með öllu safni libretro-kjarna (hermunum sjálfum), svo öll klassísku kerfin eru með.

RetroArch er að fullu forstilltur með hinum fallega CRT Royale shader fyrir fullkomið retro-útlit. Valmynd hans er pixlamynduð sólsetursmynd yfir neonneti, teiknuð í litum núverandi þema þíns, með kassamyndlist við hvern leik þegar þú hefur skannað ROM-in þín. Skiptu um þema og valmyndin fylgir í næstu ræsingu RetroArch.

Til að byrja:

1. Settu BIOS-skrárnar þínar í `~/Games/bios` og ROM-in þín í `~/Games/roms`.
2. Ræstu RetroArch með því að ýta á `Super + Space` og slá inn `retro`.
3. Skannaðu `~/Games/roms` möppuna og þú ert tilbúinn að spila.

Þú getur líka gefið uppáhaldsleiknum þínum sína eigin færslu í Omarchy-valmyndinni með _Setja upp > Leikir > RetroArch Game Launcher_, sem lætur þig velja kjarna og ROM og hoppa beint inn í leikinn frá `Super + Space`.

![Borgarleikur í keyrslu í RetroArch með CRT-síu](images/gaming-retroarch.webp)

## Minecraft

Settu upp Minecraft með _Setja upp > Leikir > Minecraft_.

Eins og með Steam getur það tekið smástund eftir innskráningu eða ræsingu þangað til næsti skjár birtist, og þú færð engin merki á meðan þú bíður.

![Minecraft-ræsirinn](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Settu upp Xbox Cloud Gaming-vefforritið með _Setja upp > Leikir > Xbox Cloud Gaming_. Þetta er „bara“ vefforrit fyrir þjónustuna, en það ræsist fljótt og keyrir frábærlega í 1080p.

Þar sem þjónustan er í boði streymir Fortnite ókeypis með Microsoft-reikningi, og Game Pass-áskriftir með skýjaspilun opna restina af safninu.

![Xbox Cloud Gaming-safnið](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Settu upp skýjaleikjaþjónustuna [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) með _Setja upp > Leikir > NVIDIA GeForce NOW_. Önnur frábær leið til að spila leiki sem ekki eru fáanlegir sem innfæddir á Linux.

![NVIDIA GeForce NOW-leikjasafnið](images/gaming-geforce-now.webp)

## Moonlight (Leikjastraumpilun frá tölvu)

Settu upp [Moonlight-forritið](https://github.com/moonlight-stream/moonlight-qt) með _Setja upp > Leikir > Moonlight_, og þú getur streymt leikjum frá Windows-tölvu sem keyrir [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ef báðar vélarnar eru tengdar með snúru finnst straumurinn eins og hann sé staðbundinn. Stilltu innfædda upplausn, 120Hz og hámarksbitahraða, og þú getur spilað leiki sem eru aðeins fyrir Windows, á borð við Valorant eða Call of Duty, frá Omarchy-skjáborðinu þínu.

Þú getur líka breytt Omarchy-vél í gestgjafa með því að keyra `omarchy install service sunshine`, sem setur upp Sunshine og opnar Moonlight-streymisportin fyrir LAN og Tailscale þín.

## Leikjatól

Settu upp MangoHud, Gamescope og GameMode í einu lagi með _Setja upp > Leikir > Leikjatól_. Þú notar þau í ræsingarvalkostum leiks í Steam eða öðrum ræsi:

| Ræsingarvalkostur | Hvað hann gerir |
| --- | --- |
| `MANGOHUD=1 %command%` | Sýnir yfirlit með FPS og rammatímum |
| `gamemoderun %command%` | Gefur leiknum forgang á CPU |
| `gamescope -f -- %command%` | Keyrir leikinn á fullum skjá í sínum eigin litla compositor, einangraðan frá skjáborðinu |

Skráðu þig út og aftur inn eftir uppsetningu svo GameMode geti beitt forgangshækkunum sínum.

## Fartölvur með tvö GPU

Sumar leikjafartölvur, á borð við ASUS ROG Zephyrus G14, eru bæði með orkusparandi innbyggt GPU og sérstakt GPU fyrir leiki. Á þeim er rofi í Omarchy-valmyndinni undir _Aðgerðir > Vélbúnaður_ (`Super + Ctrl + H`):

- _Skipta yfir í iGPU_ notar aðeins innbyggða GPU-ið og heldur sérstaka GPU-inu slökktu. Það er valkosturinn fyrir rafhlöðuendingu.
- _Skipta yfir í dGPU_ fer aftur í blendingaham, þar sem sérstaka GPU-ið er í boði fyrir leiki.

Aðeins sá sem þú ert ekki í er sýndur. Ef þú velur hann ertu beðinn um staðfestingu og síðan endurræsir vélin, þar sem breytingin tekur aðeins gildi við nýja ræsingu. Í fyrsta skipti setur hann líka upp `supergfxctl` tólið sem sér um skiptin.

Í útstöð gerir `omarchy device gpu hybrid` það sama. Á vél með eitt GPU er færslan alls ekki í valmyndinni.

## Xbox-stýringar

Xbox-stýringar virka bara. Tengdu eina með USB-snúru eða paraðu hana yfir Bluetooth (`Super + Ctrl + B`).

Ef þráðlaus stýring heldur áfram að blikka eftir pörun skaltu keyra _Setja upp > Leikir > Xbox-stýringar_ ef hún er þar, gleyma síðan stýringunni og para hana aftur. Önnur Bluetooth-tæki gætu líka þurft að para aftur.

Ef þú hefur sett upp annan kjarna eða haldið kjarna Omarchy frá uppfærslum bætir _Setja upp > Leikir > Xbox-stýringar_ við Bluetooth-stuðningi sem virkar aðeins með [Secure Boot](49-security.md#secure-boot) slökkt. Til að skipta yfir í undirritaða rekilinn skaltu fara aftur í eingöngu kjarna Omarchy, leyfa honum að uppfæra og keyra síðan `omarchy install gaming xbox-controllers`.
