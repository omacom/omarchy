# Cluichíocht

Ní hamháin le haghaidh _pRoDUcTiVItY_ atá Omarchy, tá sé le haghaidh spraoi freisin, agus cad atá níos spraíúla ná cluichíocht? A bhuí le hobair dochreidte Valve ar [an gciseal comhoiriúnachta Proton](https://en.wikipedia.org/wiki/Proton_(software)), a ligeann do chluichí Windows rith ar Linux, tá na mílte cluiche nua-aimseartha inimeartha anseo anois. Ó, agus an raibh a fhios agat go rithann an [Steam Deck](https://store.steampowered.com/steamdeck/) Arch i ndáiríre!

Tá gach suiteálaí cluichíochta faoi _Suiteáil > Cluichíocht_ i roghchlár Omarchy (`Super + Space`), agus cúlghaireann _Bain > Cluichíocht_ aon cheann acu. Nuair a bheidh sé suiteáilte, tosaíonn tú gach ceann acu trína ainm a chlóscríobh ansin, díreach mar aon aip eile.

| Suiteálaí | Cad chuige é | Meaisíní |
| --- | --- | --- |
| [Steam](#steam) | Do leabharlann Steam, le cluichí Windows ag rith trí Proton | Gach ceann |
| [Epic Games](#epic-games) | An Epic Games Launcher, Fortnite san áireamh | x86 amháin |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | x86 amháin |
| [Lutris](#lutris-windows-games) | Cluichí Windows ó shiopaí ar nós EA agus Ubisoft Connect | x86 amháin |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming, agus do leabharlann Epic | x86 amháin |
| [RetroArch](#retroarch) | Aithris ar na córais chlasaiceacha | Gach ceann |
| [Minecraft](#minecraft) | Minecraft | x86 amháin |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Sruthú néil ó Microsoft | Gach ceann |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Sruthú néil ó NVIDIA | x86 amháin |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Sruthú ó do ríomhaire cluichíochta féin | Gach ceann |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope, agus GameMode | Gach ceann |
| [Xbox Controllers](#xbox-controllers) | Réiteach do rialtáin gan sreang nach bpéireálfaidh | Gach ceann |

Fad a bhíonn fócas ag cluiche, imíonn an cúrsóir luiche as an mbealach: folaíonn sé tar éis cúpla soicind de bheith ina stad, agus tagann sé ar ais nuair a bhogann tú an luch. Áisiúil nuair a imríonn tú le rialtán.

## Steam

Suiteáil [Steam](https://store.steampowered.com/) le _Suiteáil > Cluichíocht > Steam_.

Tabhair faoi deara go bhféadfadh sé 10-20 soicind a thógáil ar Steam tosú, agus nach dtabharfaidh sé aon aiseolas amhairc go bhfuil sé á lódáil.

![Siopa Steam ag rith ar Omarchy](images/gaming-steam.webp)

## Epic Games

Suiteáil an [Epic Games Launcher](https://launcher.epicgames.com/) le _Suiteáil > Cluichíocht > Epic Games_.

### Fortnite

Ritheann Fortnite ar Omarchy i mbéite Linux Epic, ar ríomhairí Intel agus AMD a bhfuil Secure Boot socraithe suas acu:

1. Socraigh [Secure Boot](49-security.md#secure-boot).
2. Suiteáil an Epic Games Launcher, sínigh isteach, agus suiteáil Fortnite.
3. Tosaigh Fortnite agus lean aon leideanna Easy Anti-Cheat.

Níl comórtais ar fáil sa béite Linux fós. Féach [Ceisteanna Coitianta faoi bhéite Linux Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Suiteáil [Battle.net](https://eu.shop.battle.net/en-us) le _Suiteáil > Cluichíocht > Battle.net_. Tugann sé seo teidil duit ar nós Diablo, Starcraft, agus World of Warcraft mar shuiteáil neamhspleách ag rith faoi GE-Proton (leagan pobail de Proton), mar sin ní theastaíonn Steam, Lutris, ná Heroic.

![StarCraft ag rith trí Battle.net](images/gaming-starcraft.webp)

## Lutris (cluichí Windows)

Suiteáil [Lutris](https://lutris.net/) le _Suiteáil > Cluichíocht > Lutris_. Is é Lutris an bealach le cluichí Windows a imirt ó shiopaí ar nós EA agus Ubisoft Connect nach bhfuil a suiteálaí féin anseo.

Tá an tsuiteáil rud beag corrach agus is cosúil nach bhfuil aon rud ag tarlú uaireanta. Bí foighneach, tá sé ag obair sa chúlra.

## Heroic Launcher

Suiteáil an [Heroic Launcher](https://heroicgameslauncher.com/) le _Suiteáil > Cluichíocht > Heroic Launcher_. Is tosaitheoir foinse oscailte é Heroic le haghaidh cluichí ó GOG agus Amazon Prime Gaming, agus is féidir leis do leabharlann Epic Games a rith freisin.

Cosúil le Lutris, is féidir go mbraithfidh sé mall agus corrach agus cluichí á suiteáil. Tabhair am dó.

## RetroArch

Suiteáil [RetroArch](https://www.retroarch.com/) le _Suiteáil > Cluichíocht > RetroArch_. Tagann sé leis an tacar iomlán croíleacán libretro (na haithriseoirí féin), mar sin clúdaítear na córais chlasaiceacha go léir.

Tá RetroArch réamhchumraithe go hiomlán leis an scáthlán álainn CRT Royale don chuma retro foirfe sin. Is é a roghchlár luí gréine ealaíne picteilíní thar ghreille neoin, tarraingthe i ndathanna do théama reatha, le healaín bosca in aice le gach cluiche nuair a bheidh do ROMs scanaithe agat. Athraigh téamaí agus leanann an roghchlár an chéad uair eile a thosaíonn tú RetroArch.

Chun tosú:

1. Buail do chomhaid BIOS isteach in `~/Games/bios` agus do ROMs isteach in `~/Games/roms`.
2. Lainseáil RetroArch trí `Super + Space` a bhrú agus `retro` a chlóscríobh.
3. Scan an eolaire `~/Games/roms` agus tá tú réidh le himirt.

Is féidir leat iontráil féin a thabhairt do chluiche is fearr leat i roghchlár Omarchy le _Suiteáil > Cluichíocht > RetroArch Game Launcher_, a ligeann duit croíleacán agus ROM a roghnú, agus léim díreach isteach sa chluiche ó `Super + Space`.

![Cluiche stuara ag rith i RetroArch le scagaire CRT](images/gaming-retroarch.webp)

## Minecraft

Suiteáil Minecraft le _Suiteáil > Cluichíocht > Minecraft_.

Cosúil le Steam, féadfaidh tamall a bheith ann tar éis síniú isteach nó tosú sula dtaispeántar an chéad scáileán eile, agus ní bhfaighidh tú aon aiseolas fad a bhíonn tú ag fanacht.

![An tosaitheoir Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Suiteáil an feidhmchlár gréasáin Xbox Cloud Gaming le _Suiteáil > Cluichíocht > Xbox Cloud Gaming_. Is feidhmchlár gréasáin "díreach" é don tseirbhís, ach tá sé tapa le tosú agus ritheann sé go hiontach ag 1080p.

Nuair atá an tseirbhís ar fáil, sruthlaíonn Fortnite saor in aisce le cuntas Microsoft, agus osclaíonn pleananna Game Pass le himirt néil an chuid eile den chatalóg.

![Leabharlann Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Suiteáil an tseirbhís cluichíochta néil [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) le _Suiteáil > Cluichíocht > NVIDIA GeForce NOW_. Bealach iontach eile le teidil a imirt nach bhfuil ar fáil go dúchasach ar Linux.

![Leabharlann cluichí NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (Sruthú cluichí ó ríomhaire)

Suiteáil an [cliant Moonlight](https://github.com/moonlight-stream/moonlight-qt) le _Suiteáil > Cluichíocht > Moonlight_, agus is féidir leat cluichí a shruthú ó ríomhaire Windows ag rith [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Má bhíonn an dá mheaisín sreangaithe, braitheann an sruth áitiúil. Socraigh taifeach dúchasach, 120Hz, agus an ráta giotáin uasta, agus is féidir leat cluichí Windows-amháin ar nós Valorant nó Call of Duty a imirt ó do dheasc Omarchy.

Is féidir leat meaisín Omarchy a thiontú ina óstach freisin trí `omarchy install service sunshine` a rith, a shuiteálann Sunshine agus a osclaíonn na poirt sruthaithe Moonlight do do LAN agus Tailscale.

## Uirlisí Cluichíochta

Suiteáil MangoHud, Gamescope, agus GameMode in aon turas amháin le _Suiteáil > Cluichíocht > Gaming Tools_. Úsáideann tú iad ó roghanna lainseála cluiche i Steam nó i dtosaitheoir eile:

| Rogha lainseála | Cad a dhéanann sí |
| --- | --- |
| `MANGOHUD=1 %command%` | Taispeánann sí forleagan le FPS agus amanna fráma |
| `gamemoderun %command%` | Tugann sí tosaíocht CPU don chluiche |
| `gamescope -f -- %command%` | Ritheann sí an cluiche ar lánscáileán ina chumadóir beag féin, scoite ón deasc |

Logáil amach agus isteach arís tar éis na suiteála ionas gur féidir le GameMode a threisiú tosaíochta a chur i bhfeidhm.

## Ríomhairí glúine le dhá GPU

Tá ag roinnt ríomhairí glúine cluichíochta, ar nós an ASUS ROG Zephyrus G14, GPU comhtháite a shúghann cumhacht agus ceann tiomnaithe do chluichí araon. Ar na cinn sin, tá lasc i roghchlár Omarchy faoi _Truicear > Crua-earraí_ (`Super + Ctrl + H`):

- Úsáideann _Athraigh go iGPU_ an GPU comhtháite amháin, agus coinníonn sé an ceann tiomnaithe múchta. Is é sin an ceann le haghaidh saol ceallraí.
- Téann _Athraigh go dGPU_ ar ais go mód hibrideach, áit a bhfuil an GPU tiomnaithe ar fáil do chluichí.

Ní thaispeántar ach an ceann nach bhfuil tú ann. Má roghnaíonn tú é iarrtar ort deimhniú, ansin atosaíonn sé, mar ní thagann an t-athrú i bhfeidhm ach ar thosú úr. An chéad uair, suiteálann sé an uirlis `supergfxctl` a dhéanann an t-athrú freisin.

Ó theirminéal, déanann `omarchy device gpu hybrid` an rud céanna. Ar mheaisín le GPU amháin, níl an iontráil sa roghchlár ar chor ar bith.

## Rialtáin Xbox

Oibríonn rialtáin Xbox díreach. Plugáil ceann isteach le cábla USB, nó péireáil thar Bluetooth é (`Super + Ctrl + B`).

Má leanann rialtán gan sreang ag splancadh tar éis péireála, rith _Suiteáil > Cluichíocht > Xbox Controllers_ má tá sé ann, ansin déan dearmad ar an rialtán agus péireáil arís é. B'fhéidir go mbeidh gá gléasanna Bluetooth eile a phéireáil arís freisin.

Má tá eithne eile suiteáilte agat nó má choinnigh tú eithne Omarchy siar ó nuashonruithe, cuireann _Suiteáil > Cluichíocht > Xbox Controllers_ tacaíocht Bluetooth leis nach n-oibríonn ach amháin le [Secure Boot](49-security.md#secure-boot) múchta. Chun athrú go dtí an tiománaí sínithe, téigh ar ais go dtí eithne Omarchy amháin, lig dó nuashonrú, ansin rith `omarchy install gaming xbox-controllers`.
