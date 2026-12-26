# Bogearraí a Shuiteáil agus a Bhaint

Tá Omarchy bunaithe ar Arch, a bhfuil saibhreas iontach bogearraí pacáistithe agus réidh le suiteáil aige. Tá dhá fhoinse ann: stórtha oifigiúla Arch, agus Stór Úsáideoirí Arch (AUR), áit a bpacáistíonn an pobal beagnach gach rud eile.

Téann gach rud tríd an roghchlár Omarchy (`Super + Space`):

| Ba mhaith leat | Roghchlár | Teirminéal |
| --- | --- | --- |
| Pacáiste oifigiúil a shuiteáil | _Suiteáil > Pacáiste_ | `omarchy pkg add [package]` |
| Suiteáil ón AUR | _Suiteáil > AUR_ | |
| Pacáiste a bhaint | _Bain > Pacáiste_ | `omarchy pkg drop [package]` |

Osclaíonn gach iontráil roghchláir liosta pacáistí agus déanann sí scagadh doiléir air de réir mar a chlóscríobhann tú. Chun aip is féidir leat a fheiceáil sa ghreille aipeanna a bhaint, tá bealach níos tapúla ann: féach [aip a dhíshuiteáil](#uninstalling-an-app). Baineann baint pacáiste freisin na comhaid chumraíochta ar fud an chórais a shuiteáil sé agus aon spleáchais a suiteáladh go huathoibríoch nach bhfuil ag teastáil ó aon phacáiste eile. Fanann do shocruithe féin dó, i d'eolaire baile.

Cuimhnigh amháin nach ndéanann foireann Arch grinnscrúdú ar an AUR. Tá sé cosúil le RubyGems nó npm. Is féidir le duine ar bith rud a uaslódáil.

Tá suiteálaithe aonchliceáil sa roghchlár _Suiteáil_ freisin do na roghanna coitianta, socraithe chun luí le Omarchy: féach [brabhsálaithe](18-browsers.md), [uirlisí forbartha](31-development-tools.md), [AI](32-ai.md), [aipeanna agus seirbhísí tráchtála](22-commercial-apps-services.md), [aipeanna gréasáin](19-web-apps.md), agus [cluicheoireacht](23-gaming.md). Chun na bogearraí a tháinig le Omarchy a ghlanadh amach, féach [na Ceisteanna Coitianta](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Ní shocraíonn Omarchy Flatpak as an mbosca, toisc go bhfuil beagnach gach rud ina phacáiste Arch nó AUR cheana féin, agus coimeádtar iad sin cothrom le dáta leis an nuashonrú céanna leis an gcuid eile den chóras. Ach ní thagann roinnt aip ach mar Flatpak, agus ní thógann sé ach ordú amháin é a chur leis:

```
omarchy install flatpak
```

Ina dhiaidh sin, oibríonn `flatpak install` mar a oibríonn sé in aon áit eile, agus taispeántar na haipeanna sa roghchlár Omarchy agus sa ghreille aipeanna in aice le gach rud eile. Ní dhéanann nuashonruithe Omarchy féin difear dóibh, mar sin rith `flatpak update` tú féin ó am go ham. Tagann NVIDIA GeForce NOW, faoi _Suiteáil > Cluicheoireacht_, mar Flatpak agus socraíonn sé seo duit.

## AppImages

Is comhad amháin é AppImage arb é an aip iomlán é. Níl aon rud le suiteáil: déan inrite é agus rith é.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Má dhéanann sé gearán faoi FUSE, rith é agus `--appimage-extract-and-run` curtha leis, nó suiteáil an píosa atá ar iarraidh air le `omarchy pkg add fuse2`.

Ní bheidh sé sa roghchlár Omarchy ná sa ghreille aipeanna, agus nuashonraíonn sé é féin nó ní nuashonraíonn sé ar chor ar bith. Má tá an aip chéanna san AUR, is é sin an bealach is fearr de ghnáth.

## Aip a dhíshuiteáil

Is é an bealach is tapúla chun aip a bhaint ná ón ngreille aipeanna (`Super + Alt + Space`): deaschliceáil ar an aip, nó roghnaigh í agus brúigh `Delete`. Oibríonn sé sin cibé acu ar tháinig sí ó phacáiste, ó Flatpak, nó ar ceann de do [aipeanna gréasáin](19-web-apps.md) í.

Tá iontráil chomhfhreagrach faoi _Bain_ ag an gcuid is mó den mhéid a shuiteálann tú tríd an roghchlár _Suiteáil_, agus láimhseálann _Bain > Pacáiste_ aon rud eile. Iarrtar do phasfhocal ort nuair a dhíshuiteálann tú aip agus cuirtear in iúl duit nuair a bhíonn sí imithe.
