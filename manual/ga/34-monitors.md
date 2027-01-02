# Monatóirí

Tá beagnach gach rud faoi do scáileáin socraithe in aon áit amháin: an painéal taispeána sa bharra uachtarach, a osclaíonn tú trí chliceáil ar an deilbhín taispeána nó trí `Super + Ctrl + D` a bhrú. Socraíonn sé scála, gile, taifeach, ráta athnuachana, rothlú agus suíomh gach monatóra, móide méid an téacs don deasc ar fad. Clúdaíonn an chaibidil seo an painéal, na heochracha te a théann leis, agus an comhad cumraíochta do na cúpla rud nach sroicheann an painéal.

![An painéal taispeána le sleamhnán do mhéid téacs, cnaipí scála ó 1x go 4x, agus leagan amach de dhá mhonatóir](images/monitors-display-panel.webp)

### Scálú

Is é an scála cé chomh mór is a tharraingítear gach rud. Ligeann Omarchy do Hyprland scála a roghnú do gach monatóir, mar sin ní chuirtear iallach ar thaispeáint le dlús níos ísle dul go 2x. Mura bhfuil an rogha de réir do thola, abair ar 27" nó 32" 4K, athraigh é:

- Roghnaigh scála sa phainéal taispeána (`Super + Ctrl + D`), nó
- Téigh trí na cinn mhóra (1x, 1.25x, 1.5x, 2x, 3x, 4x) le `Super + /` chun dul níos airde agus `Super + Alt + /` chun dul níos ísle.

Ar an dá bhealach, ní bhaineann an t-athrú ach leis an monatóir a bhfuil d'fhócas air, mar sin is féidir scála ar leith a bheith ag scáileán ríomhaire glúine agus ag taispeáint sheachtrach araon.

Sábháiltear do roghanna sa phainéal in aghaidh gach monatóra fhisiciúil in `~/.local/state/omarchy/monitors/settings`, mar sin fanann siad tar éis atosaigh agus leanann siad an monatóir go dtí cibé port nó dug a phlugáiltear isteach ann ina dhiaidh sin é.

#### Nuair a thagann roinnt aipeanna amach rómhór

Roinneann aipeanna GTK agus X11 scála amháin do na scáileáin ar fad. Socraíonn Omarchy `GDK_SCALE` ón scála monatóra nasctha is ísle, slánaithe go dtí uimhir iomlán, fiú sula n-osclaíonn tú an painéal taispeána. Ar dhá scáileán éagsúla, is féidir leis na haipeanna sin breathnú rud beag beag ar an gceann is dlúithe.

Má tá an scála uathoibríoch mícheart do do thaispeáint, roghnaigh scála sa phainéal agus atosaigh na haipeanna a bhfuil cuma mhícheart orthu. Má úsáideann aipeanna a osclaíodh ón tosaitheoir an scála níos luaithe fós, sínigh amach agus ar ais isteach. Is féidir leat `GDK_SCALE` a shocrú freisin le líne ar nós `hl.env("GDK_SCALE", "1")` in `~/.config/hypr/monitors.lua`. Tá tosaíocht ag scála a shábháiltear sa phainéal do mhonatóir nasctha.

### Téacs a dhéanamh níos mó nó níos lú

Athraíonn scálú monatóra méid gach ruda. Más é _téacs_ níos mó nó níos lú amháin atá uait, úsáid an sleamhnán do mhéid téacs sa phainéal taispeána, nó an t-ordú atá taobh thiar de:

```
omarchy display text size 14
```

Glacann sé sin le méid picteilíní idir 9 agus 20, agus bogann sé blaosc Omarchy, feidhmchláir GTK, agus do theirminéal le chéile, mar sin fanann an deasc ar fad i gcomhréir. Rith gan argóint é chun a fheiceáil cá bhfuil tú, agus `omarchy display text size reset` chun dul ar ais go dtí an réamhshocrú. Is é Foot an t-aon cheann a fhanann ar gcúl: níl aon bhealach aige a chumraíocht a athlódáil, mar sin coinníonn teirminéil atá ar siúl a seanmhéid go dtí go n-osclaíonn tú ceann nua.

### Gile a rialú

Rialaítear gile an mhonatóra leis na heochracha feidhme tiomnaithe do ghile suas/síos. Coinnigh `Shift` síos agus tú á mbrú chun dul go dtí an ghile uasta nó íosta. Rialaíonn na heochracha an taispeáint a bhfuil d'fhócas uirthi, mar sin déantar monatóirí seachtracha a choigeartú ar an mbealach céanna leis an scáileán ríomhaire glúine, bíodh sé trí chúlsholas eithne a nochtann an monatóir nó trí DDC/CI (an caighdeán chun monatóir a rialú thar a chábla).

### Taispeántais ríomhaire glúine a shíneadh agus a scáthánú

Nuair a cheanglaíonn tú scáileán seachtrach le do ríomhaire glúine, síneann an taispeáint go huathoibríoch. Is féidir leat é sin a athrú go scáthánú ina ionad sin le _Síneadh_ | _Scáthánú_ sa phainéal taispeána, _Truicear > Crua-earraí_ i roghchlár Omarchy, nó `Super + Ctrl + Alt + Delete`. Tá sé seo an-chabhrach go háirithe más teilgeoir é an scáileán seachtrach sin, agus más mian leat rud éigin a thaispeáint agus tú ag obair.

Nuair atá tú ag síneadh, múchann dúnadh an chlúdaigh ar an ríomhaire glúine an scáileán inmheánach go huathoibríoch, agus casann oscailt an chlúdaigh ar ais air é. Is féidir leat é seo a rialú de láimh freisin trí _Truicear > Crua-earraí_ a úsáid i roghchlár Omarchy nó `Super + Ctrl + Delete`.

Braitheann an méid a dhéanann dúnadh an chlúdaigh ar chumhacht agus ar scáileáin:

| Staid | An clúdach a dhúnadh |
| --- | --- |
| Plugáilte isteach, scáileán seachtrach ceangailte | Fanann an ríomhaire glúine ina dhúiseacht, fiú má dhícheanglaíonn an scáileán seachtrach ar feadh tamaill bhig |
| Plugáilte isteach, gan scáileán seachtrach | Glasálann an ríomhaire glúine, ach ní chodlaíonn sé |
| Ar chadhnra | Cuirtear an ríomhaire glúine ar fionraí mar is gnách |

### Ilscáileáin a shocrú

Tarraingíonn an painéal taispeána do scáileáin san áit a bhfuil siad: tarraing ceann in aghaidh thaobh cinn eile chun é a bhogadh ann, agus sábháiltear an socrú le socruithe eile gach monatóra.

Le haghaidh aon rud nach gclúdaíonn an painéal, cuir iontrálacha `hl.monitor` le `~/.config/hypr/monitors.lua`. Tagann an comhad le samplaí tráchtaithe chun monatóir a choinneáil múchta, modhanna nach dtairgeann an painéal, dath 10 ngiotán, agus ráta athnuachana athraitheach, agus tá an chuid eile ag [doiciméadacht monatóirí Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/). Is féidir leat [Hyprmon](https://github.com/erans/hyprmon/) a sheiceáil freisin, más mian leat TUI chun cabhrú leat ilscáileáin a shuíomh.

Ní chuireann Omarchy `monitors.lua` in eagar riamh, agus tá tosaíocht ag roghanna a dhéantar sa phainéal thar aon riail don mhonatóir céanna ann. Más fearr leat do mhonatóirí a shocrú go hiomlán sa chomhad sin, cuir `omarchy_monitor_panel_settings = false` leis, agus ní mhairfidh athruithe an phainéil ach go dtí go n-athlódálann Hyprland.

### Bogadh idir scáileáin

Oibríonn na heochracha saighde trasna monatóirí a roinneann imeall i do leagan amach. Ní comharsana iad scáileáin nach dteagmhaíonn ach ag cúinne, nó a bhfuil bearna eatarthu, mar sin úsáid `Ctrl + Alt + Tab` chun dul eatarthu.

| Eochair the | Trasna monatóirí |
| --- | --- |
| `Super + Arrow` | Bogann sé an fócas go dtí an monatóir ar an taobh sin a luaithe nach bhfuil fuinneog fágtha sa treo sin |
| `Super + Shift + Arrow` | Babhtálann sé le fuinneog ar an monatóir ar an taobh sin |
| `Super + Alt + Arrow` | Bogann sé an fhuinneog isteach i ngrúpa ar an monatóir ar an taobh sin |
| `Super + Shift + Ctrl + Arrow` | Bogann sé an fhuinneog go dtí an monatóir ar an taobh sin, ar an spás oibre atá á thaispeáint aige |
| `Super + Shift + Alt + Arrow` | Bogann sé an spás oibre go dtí an monatóir ar an taobh sin, ag coinneáil a uimhreach má tá sí saor |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Bogann sé an fócas go dtí an chéad mhonatóir eile nó an monatóir roimhe, is cuma cén leagan amach atá ann |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Fanann siad ar an monatóir a bhfuil tú air |

### Spásanna oibre ar gach monatóir

Tá spásanna oibre 1 go 10 dá gcuid féin ag gach monatóir, mar sin ciallaíonn `Super + 1` i gcónaí an chéad spás oibre den mhonatóir a bhfuil tú air.

Ní theastaíonn an chuid eile de seo uait ach amháin má scríobhann tú [rialacha spáis oibre](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) Hyprland nó rialacha fuinneoige do mhonatóir ar leith. Taobh thiar de na cúlraí, uimhritheann Hyprland spásanna oibre trasna na monatóirí ar fad fós: faigheann scáileán do ríomhaire glúine (nó an chéad mhonatóir) 1–10, faigheann an chéad mhonatóir eile 11–20, agus mar sin de, agus coinníonn gach monatóir a bhloc gach uair a phlugálann tú isteach é. Úsáid na huimhreacha sin i do rialacha, mar sin is é spás oibre 12 an dara spás oibre de do dhara monatóir. Liostaíonn `~/.local/state/omarchy/monitors/workspaces` cén bloc atá ag gach monatóir.

### Taispeántais Apple

Má tá taispeáint Apple in úsáid agat, oibríonn na gnátheochracha méarchláir do ghile go huathoibríoch freisin nuair a bhíonn d'fhócas uirthi. Déantar é seo tríd an gcúlsholas eithne nuair a nochtann an taispeáint ceann, agus tríd an ordú `asdcontrol` murab amhlaidh.

Ar mheaisíní Intel, ceangail le taispeántais Apple trí ghnáthchábla Thunderbolt a úsáid. Ar mheaisíní eile gan Thunderbolt, de ghnáth beidh ort [cábla DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) a úsáid chun go n-oibreoidh sé. Is é an cábla sin freisin a chuireann cainteoirí agus ceamara gréasáin Studio Display ag obair go hiontaofa.

Má tá taispeáint Apple 6K XDR in úsáid agat, b'fhéidir go bhfeicfeá scáileán bréige i do liostú `hyprctl monitors`. Is féidir leat é seo a mhúchadh le rud ar nós `hl.monitor({ output = "DP-2", disabled = true })` in `~/.config/hypr/monitors.lua`.

### Cén monatóir ba cheart a cheannach

Bíonn Omarchy ar a fheabhas ar thaispeáint den aicme reitine atá in ann dul go 2x. Is é seo a theastaíonn uait chun na clónna ríomhchláraitheora deasa, géara sin a fháil, agus is é a bhfuil beagnach gach ríomhaire glúine préimhe nua le scáileáin ardtaifigh optamaithe ina chomhair. Ar an deasc, ciallaíonn sé sin 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) nó 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
