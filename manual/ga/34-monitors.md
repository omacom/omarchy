# Monatóirí

Beagnach gach rud faoi do scáileáin, tá sé socraithe in aon áit amháin: an painéal taispeána sa bharra barr, a osclaíonn tú trí chliceáil ar an deilbhín taispeána nó trí `Super + Ctrl + D` a bhrú. Socraíonn sé scála, gile, taifeach, ráta athnuachana, rothlú agus suíomh gach monatóra, móide méid an téacs don deasc ar fad. Clúdaíonn an chaibidil seo an painéal, na heochracha te a théann leis, agus an comhad cumraíochta do na rudaí beaga nach sroicheann an painéal.

![An painéal taispeána le sleamhnán méid téacs, cnaipí scála ó 1x go 4x, agus leagan amach de dhá mhonatóir](images/monitors-display-panel.webp)

### Scálú

Is é an scála cé chomh mór is a tharraingítear gach rud. Ligeann Omarchy do Hyprland scála a roghnú do gach monatóir, mar sin ní chuirtear iallach ar thaispeáint le dlús níos ísle 2x a úsáid. Mura bhfuil an rogha de réir do thaitnimh, abair ar 27" nó 32" 4K, athraigh é:

- Roghnaigh scála sa phainéal taispeána (`Super + Ctrl + D`), nó
- Téigh céim ar chéim trí na cinn mhóra (1x, 1.25x, 1.6x, 2x, 3x, 4x) le `Super + /` chun dul níos airde agus `Super + Alt + /` chun dul níos ísle.

Pé scéal é, ní bhaineann an t-athrú ach leis an monatóir a bhfuil d'fhócas air, mar sin is féidir a scála féin a bheith ag scáileán ríomhaire glúine agus ag taispeáint sheachtrach araon.

Sábháiltear do roghanna sa phainéal in aghaidh gach monatóra fhisiciúil in `~/.local/state/omarchy/monitors/settings`, mar sin maireann siad tar éis atosaigh agus leanann siad an monatóir go dtí cibé port nó duga a phlugáiltear isteach ann ina dhiaidh sin é.

#### Nuair a thagann roinnt aipeanna amach ró-mhór

Is iad aipeanna GTK agus X11 an eisceacht maidir le scálú in aghaidh an monatóra. Roinneann siad scála amháin do na scáileáin go léir, socraithe ag athróg timpeallachta darb ainm `GDK_SCALE`, agus tosaíonn siad tarraingthe do thaispeáint 2x go dtí go roghnaíonn tú scála sa phainéal taispeána. Mar sin ar thaispeáint 1080p nó 1440p is féidir leo teacht amach ró-mhór.

Is é an réiteach ná 1x a roghnú don monatóir sin sa phainéal, ansin na haipeanna ró-mhóra a scor agus a athoscailt, mar ní shroicheann an t-athrú ach feidhmchláir a thosaítear ina dhiaidh. (Is féidir leat na fuinneoga go léir a dhúnadh ag an am céanna le `Ctrl + Alt + Del`!)

Nuair a bhíonn scála roghnaithe agat, leanann `GDK_SCALE` an monatóir leis an scála is ísle, mar sin le dhá scáileán éagsúla, tagann na haipeanna seo amach beagán beag ar an gceann is dlúithe seachas ró-mhór ar an gceann eile.

### Téacs a dhéanamh níos mó nó níos lú

Athraíonn scálú monatóra méid gach rud. Más é _téacs_ níos mó nó níos lú amháin atá uait, bain úsáid as an sleamhnán méid téacs sa phainéal taispeána, nó as an ordú atá taobh thiar de:

```
omarchy display text size 14
```

Glacann sé sin le méid picteilín idir 9 agus 20, agus bogann sé blaosc Omarchy, feidhmchláir GTK, agus do theirminéal le chéile, mar sin fanann an deasc ar fad i gcomhréir. Rith gan argóint é chun a fháil amach cá bhfuil tú, agus `omarchy display text size reset` chun dul ar ais go dtí an réamhshocrú. Is é Foot an t-aon mhoilleoir amháin: níl aon bhealach aige a chumraíocht a athlódáil, mar sin coinníonn teirminéil atá ag rith a seana-mhéid go dtí go n-osclaíonn tú ceann nua.

### Gile a rialú

Rialaítear gile an monatóra leis na heochracha feidhme tiomnaithe do ghile suas/síos. Coinnigh `Shift` síos agus tú á mbrú chun dul go dtí an ghile uasta nó íosta. Rialaíonn na heochracha an taispeáint a bhfuil d'fhócas air, mar sin coigeartaítear monatóirí seachtracha a labhraíonn DDC/CI (an caighdeán chun monatóir a rialú thar a chábla) ar an mbealach céanna le scáileán an ríomhaire glúine.

### Taispeáintí ríomhaire glúine a shíneadh agus a scáthánú

Nuair a cheanglaíonn tú scáileán seachtrach le do ríomhaire glúine, síntear an taispeáint go huathoibríoch. Is féidir leat é sin a athrú go scáthánú ina ionad le _Extend_ | _Mirror_ sa phainéal taispeána, _Trigger > Hardware_ sa roghchlár Omarchy, nó `Super + Ctrl + Alt + Delete`. Tá sé sin thar a bheith cabhrach más teilgeoir atá sa scáileán seachtrach sin, agus más mian leat rud a thaispeáint agus tú ag obair.

Nuair a bhíonn tú ag síneadh, múchann dúnadh chlúdach an ríomhaire glúine an scáileán inmheánach go huathoibríoch, agus casann oscailt an chlúdaigh ar ais é. Is féidir leat é seo a rialú de láimh freisin ag úsáid _Trigger > Hardware_ sa roghchlár Omarchy nó `Super + Ctrl + Delete`.

Braitheann an méid a dhéanann dúnadh an chlúdaigh ar chumhacht agus ar scáileáin:

| Staid | An clúdach a dhúnadh |
| --- | --- |
| Plugáilte isteach, scáileán seachtrach ceangailte | Fanann an ríomhaire glúine ina dhúiseacht, fiú má dhícheanglaíonn an scáileán seachtrach ar feadh tamaill bhig |
| Plugáilte isteach, gan scáileán seachtrach | Glasaíonn an ríomhaire glúine, ach ní chodlaíonn sé |
| Ar cheallra | Fionraíonn an ríomhaire glúine mar is gnách |

### Scáileáin iolracha a shocrú

Tarraingíonn an painéal taispeána do scáileáin san áit ina suíonn siad: tarraing ceann in aghaidh thaoibh cinn eile chun é a bhogadh ann, agus sábháiltear an socrú le socruithe eile gach monatóra.

Do rud ar bith nach gclúdaíonn an painéal, cuir iontrálacha `hl.monitor` le `~/.config/hypr/monitors.lua`. Tagann an comhad le samplaí tráchtaithe chun monatóir a choinneáil múchta, módanna nach dtairgeann an painéal, dath 10-ghiotán, agus ráta athnuachana athraitheach, agus tá an chuid eile i [doiciméadacht monatóirí Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/). Is féidir leat breathnú freisin ar [Hyprmon](https://github.com/erans/hyprmon/), más mian leat TUI chun cabhrú leat scáileáin iolracha a shuíomh.

Ní chuireann Omarchy `monitors.lua` in eagar riamh, agus tugtar tús áite do roghanna a dhéantar sa phainéal thar aon riail don monatóir céanna ann. Más fearr leat do mhonatóirí a shocrú go hiomlán sa chomhad sin, cuir `omarchy_monitor_panel_settings = false` leis, agus ní mhairfidh athruithe an phainéil ach go dtí go n-athlódálfaidh Hyprland.

### Bogadh idir scáileáin

Oibríonn na heochracha saighde trasna monatóirí a roinneann imeall i do leagan amach. Ní chomharsana iad scáileáin nach dteagmhaíonn ach ag cúinne, nó a bhfuil bearna eatarthu, mar sin bain úsáid as `Ctrl + Alt + Tab` chun dul eatarthu.

| Eochair the | Trasna monatóirí |
| --- | --- |
| `Super + Arrow` | Bogann sé fócas go dtí an monatóir ar an taobh sin nuair nach bhfuil fuinneog ar bith fágtha sa treo sin |
| `Super + Shift + Arrow` | Malartaíonn sé le fuinneog ar an monatóir ar an taobh sin |
| `Super + Alt + Arrow` | Bogann sé an fhuinneog isteach i ngrúpa ar an monatóir ar an taobh sin |
| `Super + Shift + Ctrl + Arrow` | Bogann sé an fhuinneog go dtí an monatóir ar an taobh sin, ar an spás oibre atá á thaispeáint aige |
| `Super + Shift + Alt + Arrow` | Bogann sé an spás oibre go dtí an monatóir ar an taobh sin, ag coinneáil a uimhreach má tá sé saor |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Bogann sé fócas go dtí an chéad mhonatóir eile nó an monatóir roimhe, is cuma faoin leagan amach |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Fanann siad ar an monatóir a bhfuil tú air |

### Spásanna oibre ar gach monatóir

Tá a spásanna oibre féin 1 go 10 ag gach monatóir, mar sin ciallaíonn `Super + 1` i gcónaí an chéad spás oibre den monatóir a bhfuil tú air.

Ní theastaíonn an chuid eile seo uait ach amháin má scríobhann tú [rialacha spáis oibre](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) Hyprland nó rialacha fuinneoige do mhonatóir ar leith. Taobh thiar den radharc, uimhíonn Hyprland spásanna oibre trasna na monatóirí go léir fós: faigheann scáileán do ríomhaire glúine (nó an chéad monatóir) 1–10, an chéad monatóir eile 11–20, agus mar sin de, agus coinníonn gach monatóir a bhloc gach uair a phlugálann tú isteach é. Bain úsáid as na huimhreacha sin i do rialacha, mar sin is é spás oibre 12 an dara spás oibre de do dhara monatóir. Liostaíonn `~/.local/state/omarchy/monitors/workspaces` cén bloc atá ag gach monatóir.

### Taispeáintí Apple

Má tá tú ag úsáid taispeáint Apple, oibríonn na gnátheochracha méarchláir gile go huathoibríoch freisin nuair a bhíonn d'fhócas air. Déantar é seo tríd an ordú `asdcontrol`.

Ar mheaisíní Intel, ceangail le taispeáintí Apple ag úsáid gnáthchábla Thunderbolt. Ar mheaisíní eile gan Thunderbolt, is gnách go gcaithfidh tú [cábla DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) a úsáid chun go n-oibreoidh sé. Is é an cábla sin freisin a chuireann callairí agus ceamara gréasáin Studio Display ag obair go hiontaofa.

Má tá tú ag úsáid taispeáint Apple 6K XDR, b'fhéidir go bhfeicfidh tú scáileán bréige i do liostú `hyprctl monitors`. Is féidir leat é seo a mhúchadh le rud éigin cosúil le `hl.monitor({ output = "DP-2", disabled = true })` in `~/.config/hypr/monitors.lua`.

### Cén monatóir le ceannach

Is ag a fheabhas atá Omarchy ar thaispeáint den aicme reitine atá in ann 2x a dhéanamh. Is é seo a theastaíonn uait chun na clónna ríomhchláraitheora deasa, brióra sin a fháil, agus is chuige sin atá beagnach gach ríomhaire glúine préimhe nua le scáileáin ardtaifigh optamaithe. Ar an deasc, ciallaíonn sé sin 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) nó 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
