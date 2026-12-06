# Bogearraí a Shuiteáil agus a Bhaint

Tá Omarchy tógtha ar Arch, a bhfuil saibhreas iontach bogearraí ann atá pacáistithe agus réidh le suiteáil. Tá dhá fhoinse ann: stórtha oifigiúla Arch, agus an Arch User Repository (AUR), áit a bpacáistíonn an pobal beagnach gach rud eile.

Téann gach rud tríd an roghchlár Omarchy (`Super + Space`):

| Ba mhaith leat | Roghchlár | Teirminéal |
| --- | --- | --- |
| Pacáiste oifigiúil a shuiteáil | _Suiteáil > Pacáiste_ | `omarchy pkg add [package]` |
| Suiteáil ón AUR | _Suiteáil > AUR_ | |
| Pacáiste a bhaint | _Bain > Pacáiste_ | `omarchy pkg drop [package]` |

Osclaíonn gach iontráil roghchláir liosta pacáistí agus déanann sí scagadh doiléir air de réir mar a chlóscríobhann tú. Chun aip a fheiceann tú sa ghreille aipeanna a bhaint, tá bealach níos tapúla ann: féach [aip a dhíshuiteáil](#uninstalling-an-app). Nuair a bhaineann tú pacáiste, baintear freisin na comhaid chumraíochta ar fud an chórais a shuiteáil sé agus aon spleáchais a suiteáladh go huathoibríoch nach bhfuil ag teastáil ó aon phacáiste eile. Fanann do shocruithe féin dó, i do eolaire baile.

Cuimhnigh amháin nach ndéanann foireann Arch grinnscrúdú ar an AUR. Tá sé cosúil le RubyGems nó npm. Is féidir le duine ar bith rud a uaslódáil.

Tá suiteálaithe aonchliceáil sa roghchlár _Suiteáil_ freisin do na roghanna coitianta, socraithe chun luí le Omarchy: féach [brabhsálaithe](18-browsers.md), [uirlisí forbartha](31-development-tools.md), [AI](32-ai.md), [aipeanna agus seirbhísí tráchtála](22-commercial-apps-services.md), [aipeanna gréasáin](19-web-apps.md), agus [cluichíocht](23-gaming.md). Chun na bogearraí a tháinig le Omarchy a ghlanadh amach, féach [na Ceisteanna Coitianta](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Ní shocraíonn Omarchy Flatpak as an mbosca, mar tá beagnach gach rud ar fáil cheana mar phacáiste Arch nó AUR, agus coimeádtar iad sin cothrom le dáta leis an nuashonrú céanna leis an gcuid eile den chóras. Ach ní thagann roinnt aipeanna ach mar Flatpak, agus is le hordú amháin a chuirtear leis é:

```
omarchy install flatpak
```

Ina dhiaidh sin, oibríonn `flatpak install` mar a oibríonn sé in áit ar bith eile, agus taispeántar na haipeanna sa roghchlár Omarchy agus sa ghreille aipeanna in aice le gach rud eile. Ní dhéanann nuashonruithe Omarchy féin difear dóibh, mar sin rith `flatpak update` tú féin ó am go ham. Tagann NVIDIA GeForce NOW, faoi _Suiteáil > Cluichíocht_, mar Flatpak agus socraíonn sé é seo duit.

## AppImages

Is comhad aonair é AppImage arb é an aip iomlán é. Níl aon rud le suiteáil: déan inrite é agus rith é.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Má ghearánann sé faoi FUSE, rith é agus `--appimage-extract-and-run` curtha leis, nó suiteáil an píosa atá ar iarraidh air le `omarchy pkg add fuse2`.

Ní bheidh sé sa roghchlár Omarchy ná sa ghreille aipeanna, agus nuashonraíonn sé é féin nó ní nuashonraíonn ar chor ar bith. Má tá an aip chéanna san AUR, is é sin an bealach is fearr de ghnáth.

## Aip a Dhíshuiteáil

Is é an bealach is tapúla chun aip a bhaint ná ón ngreille aipeanna (`Super + Alt + Space`): cliceáil ar dheis ar an aip, nó roghnaigh í agus brúigh `Delete`. Oibríonn sé sin cibé ar tháinig sí ó phacáiste, ó Flatpak, nó ar ceann de do [aipeanna gréasáin](19-web-apps.md) í.

Tá iontráil chomhoiriúnach faoi _Bain_ don chuid is mó den mhéid a shuiteálann tú tríd an roghchlár _Suiteáil_, agus láimhseálann _Bain > Pacáiste_ aon rud eile.
