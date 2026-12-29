# Cluichíocht

Ní hamháin le haghaidh _pRoDUcTiVItY_ atá Omarchy, tá sé le haghaidh spraoi freisin, agus cad is mó spraoi ná cluichíocht? A bhuí le hobair dochreidte Valve ar [an tsraith comhoiriúnachta Proton](https://en.wikipedia.org/wiki/Proton_(software)), a ligeann do chluichí Windows rith ar Linux, tá na deicheanna mílte de chluichí nua-aimseartha insheinmte anseo anois. Ó, agus an raibh a fhios agat go ritheann an [Steam Deck](https://store.steampowered.com/steamdeck/) Arch i ndáiríre!

Tá gach suiteálaí cluichíochta faoi _Install > Gaming_ sa roghchlár Omarchy (`Super + Space`), agus déanann _Remove > Gaming_ aon cheann acu a chealú. Nuair a bheidh sé suiteáilte, tosóidh tú gach ceann acu trína ainm a chlóscríobh ansin, mar a dhéanfá le haon aip eile.

| Suiteálaí | Cad chuige é | Meaisíní |
| --- | --- | --- |
| [Steam](#steam) | Do leabharlann Steam, le cluichí Windows ag rith trí Proton | Gach ceann |
| [Epic Games](#epic-games) | An Epic Games Launcher, Fortnite san áireamh | x86 amháin |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | x86 amháin |
| [Lutris](#lutris-windows-games) | Cluichí Windows ó shiopaí mar EA agus Ubisoft Connect | x86 amháin |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming, agus do leabharlann Epic | x86 amháin |
| [RetroArch](#retroarch) | Aithris ar na córais clasaiceacha | Gach ceann |
| [Minecraft](#minecraft) | Minecraft | x86 amháin |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Néalsruthú ó Microsoft | Gach ceann |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Néalsruthú ó NVIDIA | x86 amháin |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Sruthú ó do ríomhaire cluichíochta féin | Gach ceann |
| [Xbox Controllers](#xbox-controllers) | Deisiú do rialtáin gan sreang nach bpéireálfaidh | Gach ceann |

Fad a bhíonn fócas ag cluiche, imíonn cúrsóir na luiche as an mbealach: folaíonn sé tar éis cúpla soicind de bheith socair, agus tagann sé ar ais nuair a bhogann tú an luch. Áisiúil nuair a imríonn tú le rialtán.

## Steam

Suiteáil [Steam](https://store.steampowered.com/) le _Install > Gaming > Steam_.

Tabhair faoi deara go bhféadfadh sé 10-20 soicind a thógáil ar Steam tosú, agus nach dtabharfaidh sé aon aiseolas amhairc go bhfuil sé á lódáil.

![Stór Steam ag rith ar Omarchy](images/gaming-steam.webp)

## Epic Games

Suiteáil an [Epic Games Launcher](https://launcher.epicgames.com/) le _Install > Gaming > Epic Games_.

### Fortnite

Ritheann Fortnite ar Omarchy i mbéite Linux Epic, ar ríomhairí Intel agus AMD a bhfuil Secure Boot socraithe suas acu:

1. Socraigh [Secure Boot](49-security.md#secure-boot).
2. Suiteáil an Epic Games Launcher, sínigh isteach, agus suiteáil Fortnite.
3. Tosaigh Fortnite agus lean aon leideanna Easy Anti-Cheat.

Níl comórtais ar fáil sa bhéite Linux fós. Féach [Ceisteanna Coitianta béite Linux Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Suiteáil [Battle.net](https://eu.shop.battle.net/en-us) le _Install > Gaming > Battle.net_. Tugann sé seo teidil duit mar Diablo, Starcraft, agus World of Warcraft mar shuiteáil neamhspleách a ritheann faoi GE-Proton (leagan pobail de Proton), mar sin níl Steam, Lutris, ná Heroic ag teastáil.

![StarCraft ag rith trí Battle.net](images/gaming-starcraft.webp)

## Lutris (cluichí Windows)

Suiteáil [Lutris](https://lutris.net/) le _Install > Gaming > Lutris_. Is é Lutris an bealach le cluichí Windows a imirt ó shiopaí mar EA agus Ubisoft Connect nach bhfuil a suiteálaí féin acu anseo.

Tá an tsuiteáil rud beag corrach agus is cosúil nach bhfuil aon rud ag tarlú uaireanta. Bí foighneach, tá sé ag obair sa chúlra.

## Heroic Launcher

Suiteáil an [Heroic Launcher](https://heroicgameslauncher.com/) le _Install > Gaming > Heroic Launcher_. Is lainseálaí foinse oscailte é Heroic do chluichí ó GOG agus Amazon Prime Gaming, agus is féidir leis do leabharlann Epic Games a rith freisin.

Cosúil le Lutris, is féidir go mothaíonn sé mall agus corrach agus cluichí á suiteáil. Tabhair am dó.

## RetroArch

Suiteáil [RetroArch](https://www.retroarch.com/) le _Install > Gaming > RetroArch_. Tagann sé leis an tsraith iomlán de chroíleacáin libretro (na haithriseoirí féin), mar sin clúdaítear na córais clasaiceacha go léir.

Tá RetroArch réamhchumraithe go hiomlán leis an scáthaitheoir álainn CRT Royale don chuma retro foirfe sin. Is luí gréine pixel-art thar ghreille neon é a roghchlár, tarraingthe i ndathanna do théama reatha, le healaín bhosca in aice le gach cluiche nuair a bheidh do ROMs scanaithe agat. Athraigh téamaí agus leanfaidh an roghchlár an chéad uair eile a thosóidh tú RetroArch.

Chun tosú:

1. Cuir do chomhaid BIOS isteach i `~/Games/bios` agus do ROMs isteach i `~/Games/roms`.
2. Lainseáil RetroArch trí `Super + Space` a bhrú agus `retro` a chlóscríobh.
3. Scan an eolaire `~/Games/roms` agus beidh tú réidh le himirt.

Is féidir leat iontráil dá chuid féin a thabhairt do chluiche is fearr leat sa roghchlár Omarchy freisin le _Install > Gaming > RetroArch Game Launcher_, a ligeann duit croíleacán agus ROM a roghnú, agus léim díreach isteach sa chluiche ó `Super + Space`.

![Cluiche stuara ag rith i RetroArch le scagaire CRT](images/gaming-retroarch.webp)

## Minecraft

Suiteáil Minecraft le _Install > Gaming > Minecraft_.

Cosúil le Steam, féadfaidh sé tamall a thógáil tar éis logáil isteach nó tosú sula dtiocfaidh an chéad scáileán eile, agus ní bhfaighidh tú aon aiseolas fad a bheidh tú ag fanacht.

![An lainseálaí Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Suiteáil an aip gréasáin Xbox Cloud Gaming le _Install > Gaming > Xbox Cloud Gaming_. Is aip gréasáin "díreach" í don tseirbhís, ach tá sí gasta le tosú agus ritheann sí go hiontach ag 1080p.

I gcás ina bhfuil an tseirbhís ar fáil, sruthlaíonn Fortnite saor in aisce le cuntas Microsoft, agus osclaíonn pleananna Game Pass le himirt néil an chuid eile den chatalóg.

![Leabharlann Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Suiteáil an tseirbhís néalcluichíochta [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) le _Install > Gaming > NVIDIA GeForce NOW_. Bealach iontach eile le teidil a imirt nach bhfuil ar fáil go dúchasach ar Linux.

![Leabharlann cluichí NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (Sruthú cluichí ó ríomhaire)

Suiteáil an cliant [Moonlight](https://github.com/moonlight-stream/moonlight-qt) le _Install > Gaming > Moonlight_, agus is féidir leat cluichí a shruthú ó ríomhaire Windows a ritheann [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Má tá an dá mheaisín sreangaithe, mothaíonn an sruth mar rud áitiúil. Socraigh an taifeach dúchasach, 120Hz, agus an ráta giotán uasta, agus is féidir leat cluichí Windows-amháin mar Valorant nó Call of Duty a imirt ó do dheasc Omarchy.

Is féidir leat meaisín Omarchy a thiontú ina óstach freisin trí `omarchy install service sunshine` a rith, a shuiteálann Sunshine agus a osclaíonn na poirt sruthaithe Moonlight do do LAN agus Tailscale.

## Ríomhairí glúine le dhá GPU

Tá GPU comhtháite a shúann beagán cumhachta agus ceann tiomnaithe do chluichí araon ag roinnt ríomhairí glúine cluichíochta, mar an ASUS ROG Zephyrus G14. Orthusan, tá lasc sa roghchlár Omarchy faoi _Trigger > Hardware_ (`Super + Ctrl + H`):

- Úsáideann _Switch to iGPU_ an GPU comhtháite amháin, agus coinníonn sé an ceann tiomnaithe as. Sin an ceann don saol ceallraí.
- Téann _Switch to dGPU_ ar ais go mód hibrideach, áit a bhfuil an GPU tiomnaithe ar fáil do chluichí.

Ní thaispeántar ach an ceann nach bhfuil tú ann. Má roghnaíonn tú é iarrtar ort deimhniú, ansin atosaíonn sé, ós rud é nach dtagann an t-athrú i bhfeidhm ach ar thosú úr. An chéad uair, suiteálann sé an uirlis `supergfxctl` freisin a dhéanann an lascadh.

Ó theirminéal, déanann `omarchy device gpu hybrid` an rud céanna. Ar mheaisín le GPU amháin, níl an iontráil sa roghchlár ar chor ar bith.

## Xbox Controllers

Oibríonn rialtáin Xbox gan stró. Plugáil ceann isteach le cábla USB, nó péireáil thar Bluetooth é (`Super + Ctrl + B`).

Má leanann rialtán gan sreang ag splancadh tar éis péireála, rith _Install > Gaming > Xbox Controllers_ má tá sé ann, ansin déan dearmad ar an rialtán agus péireáil arís é. B'fhéidir go mbeidh gá feistí Bluetooth eile a phéireáil arís freisin.

Má tá eithne eile suiteáilte agat nó má choinnigh tú eithne Omarchy siar ó nuashonruithe, cuireann _Install > Gaming > Xbox Controllers_ tacaíocht Bluetooth leis nach n-oibríonn ach amháin le [Secure Boot](49-security.md#secure-boot) as. Chun aistriú go dtí an tiománaí sínithe, téigh ar ais go heithne Omarchy amháin, lig di nuashonrú, ansin rith `omarchy install gaming xbox-controllers`.
