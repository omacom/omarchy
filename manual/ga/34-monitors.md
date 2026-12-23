# Monatóirí

Socraítear beagnach gach rud faoi do scáileáin in aon áit amháin: an painéal taispeána sa bharra uachtarach, a osclaíonn tú trí chliceáil ar an deilbhín taispeána nó trí `Super + Ctrl + D` a bhrú. Socraíonn sé scála, gile, taifeach, ráta athnuachana, rothlú agus suíomh gach monatóra, móide méid an téacs don deasc ar fad. Clúdaíonn an chaibidil seo an painéal, na heochracha aicearra a théann leis, agus an comhad cumraíochta do na cúpla rud nach sroicheann an painéal.

![An painéal taispeána le sleamhnán méid téacs, cnaipí scála ó 1x go 4x, agus leagan amach de dhá mhonatóir](images/monitors-display-panel.webp)

### Scálú

Is éard is scála ann ná cé chomh mór is a tharraingítear gach rud. Ligeann Omarchy do Hyprland scála a roghnú do gach monatóir, mar sin ní chuirtear iallach ar thaispeáint le dlús níos ísle 2x a úsáid. Mura bhfuil an rogha de réir do thola, abair ar 4K 27" nó 32", athraigh é:

- Roghnaigh scála sa phainéal taispeána (`Super + Ctrl + D`), nó
- Téigh céim ar chéim trí na cinn mhóra (1x, 1.25x, 1.6x, 2x, 3x, 4x) le `Super + /` chun dul níos airde agus `Super + Alt + /` chun dul níos ísle.

Ar an dá bhealach, ní bhaineann an t-athrú ach leis an monatóir a bhfuil fócas agat air, mar sin is féidir a scála féin a bheith ag scáileán ríomhaire glúine agus ag taispeáint sheachtrach araon.

Sábháiltear do roghanna sa phainéal de réir monatóra fisiciúil in `~/.local/state/omarchy/monitors/settings`, mar sin maireann siad tar éis atosaigh agus leanann siad an monatóir cibé port nó duga a phlugáiltear isteach ann ina dhiaidh sin.

#### Nuair a thagann roinnt aipeanna amach rómhór

Is iad aipeanna GTK agus X11 an eisceacht maidir le scálú in aghaidh an mhonatóra. Roinneann siad scála amháin do na scáileáin go léir, arna shocrú ag athróg timpeallachta darb ainm `GDK_SCALE`, agus tosaíonn siad tarraingthe do thaispeáint 2x go dtí go roghnaíonn tú scála sa phainéal taispeána. Mar sin ar thaispeáint 1080p nó 1440p is féidir leo teacht amach rómhór.

Is é an réiteach ná 1x a roghnú don mhonatóir sin sa phainéal, ansin na haipeanna rómhóra a scor agus a athoscailt, mar ní shroicheann an t-athrú ach feidhmchláir a thosaítear ina dhiaidh. (Is féidir leat na fuinneoga go léir a dhúnadh ag an am céanna le `Ctrl + Alt + Del`!)

Nuair a bheidh scála roghnaithe agat, leanann `GDK_SCALE` an monatóir leis an scála is ísle, mar sin le dhá scáileán éagsúla, tagann na haipeanna seo amach beagán beag ar an gceann níos dlúithe seachas rómhór ar an gceann eile.

### Téacs a dhéanamh níos mó nó níos lú

Athraíonn scálú monatóra méid gach rud. Más é _téacs_ níos mó nó níos lú amháin atá uait, bain úsáid as an sleamhnán méid téacs sa phainéal taispeána, nó an t-ordú taobh thiar de:

```
omarchy display text size 14
```

Glacann sé sin le méid picteilíní idir 9 agus 20, agus bogann sé blaosc Omarchy, feidhmchláir GTK, agus do theirminéal le chéile, mar sin fanann an deasc ar fad i gcomhréir. Rith gan argóint é chun a fheiceáil cá bhfuil tú, agus `omarchy display text size reset` chun dul ar ais go dtí an réamhshocrú. Is é Foot an t-aon mhoilleoir amháin: níl aon bhealach aige a chumraíocht a athlódáil, mar sin coinníonn teirminéil atá ar siúl a seanmhéid go dtí go n-osclaíonn tú ceann nua.

### Gile a rialú

Rialaítear gile an mhonatóra leis na heochracha feidhme tiomnaithe do ghile suas/síos. Coinnigh `Shift` agus tú á mbrú chun dul go dtí an ghile uasta nó íosta. Rialaíonn na heochracha an taispeáint a bhfuil fócas agat uirthi, mar sin coigeartaítear monatóirí seachtracha ar an mbealach céanna leis an scáileán ríomhaire glúine, bíodh sé trí chúlsolas núicléach a nochtann an monatóir nó trí DDC/CI (an caighdeán chun monatóir a rialú thar a chábla).

### Taispeántais ríomhaire glúine a shíneadh agus a scáthánú

Nuair a nascann tú scáileán seachtrach le do ríomhaire glúine, síneadh an taispeáint go huathoibríoch. Is féidir leat é sin a athrú go scáthánú ina ionad sin le _Extend_ | _Mirror_ sa phainéal taispeána, _Trigger > Hardware_ sa roghchlár Omarchy, nó `Super + Ctrl + Alt + Delete`. Tá sé sin an-chabhrach go háirithe más teilgeoir é an scáileán seachtrach sin, agus más mian leat rud éigin a thaispeáint agus tú ag obair.

Nuair atá tú ag síneadh, múchann dúnadh an chlúdaigh ar an ríomhaire glúine an scáileán inmheánach go huathoibríoch, agus casann oscailt an chlúdaigh air arís é. Is féidir leat é sin a rialú de láimh freisin ag baint úsáide as _Trigger > Hardware_ sa roghchlár Omarchy nó `Super + Ctrl + Delete`.

Braitheann an méid a dhéanann dúnadh an chlúdaigh ar chumhacht agus ar scáileáin:

| Staid | An clúdach a dhúnadh |
| --- | --- |
| Plugáilte isteach, scáileán seachtrach ceangailte | Fanann an ríomhaire glúine ina dhúiseacht, fiú má dhícheanglaíonn an scáileán seachtrach ar feadh tamaill bhig |
| Plugáilte isteach, gan scáileán seachtrach | Glasálann an ríomhaire glúine, ach ní chodlaíonn sé |
| Ar chadhnra | Cuirtear an ríomhaire glúine ar fionraí mar is gnách |

### Ilscáileáin a shocrú

Tarraingíonn an painéal taispeána do scáileáin san áit a bhfuil siad: tarraing ceann i gcoinne thaobh ceann eile chun é a bhogadh ann, agus sábháiltear an socrú le socruithe eile gach monatóra.

Do rud ar bith nach gclúdaíonn an painéal, cuir iontrálacha `hl.monitor` le `~/.config/hypr/monitors.lua`. Tagann samplaí tráchtaithe leis an gcomhad chun monatóir a choinneáil múchta, móid nach dtairgeann an painéal, dath 10-ghiotán, agus ráta athnuachana athraitheach, agus tá an chuid eile ag [doiciméadú monatóra Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/). Is féidir leat [Hyprmon](https://github.com/erans/hyprmon/) a sheiceáil freisin, más mian leat TUI chun cabhrú leat le suíomh ilscáileán.

Ní chuireann Omarchy `monitors.lua` in eagar riamh, agus bíonn tosaíocht ag roghanna a dhéantar sa phainéal thar aon riail don mhonatóir céanna ann. Más fearr leat do mhonatóirí a shocrú go hiomlán sa chomhad sin, cuir `omarchy_monitor_panel_settings = false` leis, agus ní mhairfidh athruithe an phainéil ach go dtí go n-athlódálann Hyprland.

### Bogadh idir scáileáin

Oibríonn na heochracha saighede trasna monatóirí a roinneann imeall i do leagan amach. Ní comharsana iad scáileáin nach dteagmhaíonn ach ag cúinne, nó a bhfuil bearna eatarthu, mar sin bain úsáid as `Ctrl + Alt + Tab` chun dul eatarthu.

| Eochair aicearra | Trasna monatóirí |
| --- | --- |
| `Super + Arrow` | Bogann sé fócas go dtí an monatóir ar an taobh sin nuair nach bhfuil fuinneog ar bith fágtha sa treo sin |
| `Super + Shift + Arrow` | Malartaíonn sé le fuinneog ar an monatóir ar an taobh sin |
| `Super + Alt + Arrow` | Bogann sé an fhuinneog isteach i ngrúpa ar an monatóir ar an taobh sin |
| `Super + Shift + Ctrl + Arrow` | Bogann sé an fhuinneog go dtí an monatóir ar an taobh sin, ar an spás oibre atá á thaispeáint aige |
| `Super + Shift + Alt + Arrow` | Bogann sé an spás oibre go dtí an monatóir ar an taobh sin, ag coinneáil a uimhreach má tá sí saor |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Bogann sé fócas go dtí an chéad mhonatóir eile nó an monatóir roimhe, cibé leagan amach atá ann |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Fanann siad ar an monatóir a bhfuil tú air |

### Spásanna oibre ar gach monatóir

Tá a spásanna oibre 1 go dtí 10 féin ag gach monatóir, mar sin ciallaíonn `Super + 1` an chéad spás oibre den mhonatóir a bhfuil tú air i gcónaí.

Níl an chuid eile de seo ag teastáil uait ach amháin má scríobhann tú [rialacha spáis oibre](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) Hyprland nó rialacha fuinneoige do mhonatóir ar leith. Taobh thiar de na radhairc, uimhíonn Hyprland spásanna oibre trasna na monatóirí go léir fós: faigheann scáileán do ríomhaire glúine (nó an chéad mhonatóir) 1–10, faigheann an chéad mhonatóir eile 11–20, agus mar sin de, agus coinníonn gach monatóir a bhloc gach uair a phlugálann tú isteach é. Bain úsáid as na huimhreacha sin i do rialacha, mar sin is é spás oibre 12 an dara spás oibre de do dhara monatóir. Liostaíonn `~/.local/state/omarchy/monitors/workspaces` cén bloc atá ag gach monatóir.

### Taispeántais Apple

Má tá taispeáint Apple in úsáid agat, oibríonn na heochracha gile méarchláir rialta go huathoibríoch freisin nuair a bhíonn fócas agat uirthi. Déantar é sin tríd an gcúlsolas núicléach nuair a nochtann an taispeáint ceann, agus tríd an ordú `asdcontrol` murab amhlaidh.

Ar mheaisíní Intel, nasc le taispeántais Apple ag baint úsáide as cábla Thunderbolt rialta. Ar mheaisíní eile gan Thunderbolt, de ghnáth beidh ort [cábla DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) a úsáid chun é a chur ag obair. Is é an cábla sin freisin a chuireann callairí agus ceamara gréasáin Studio Display ag obair go hiontaofa.

Má tá taispeáint Apple 6K XDR in úsáid agat, d'fhéadfá scáileán bréige a fheiceáil i do liostú `hyprctl monitors`. Is féidir leat é sin a mhúchadh le rud éigin cosúil le `hl.monitor({ output = "DP-2", disabled = true })` in `~/.config/hypr/monitors.lua`.

### Cén monatóir le ceannach

Tá Omarchy ar a fheabhas ar thaispeáint den aicme retina atá in ann 2x. Is é sin a theastaíonn uait chun na clónna ríomhchláraitheora deasa géara sin a fháil, agus is é sin a bhfuil beagnach gach ríomhaire glúine préimhe nua le scáileáin ardráta optamaithe dó. Ar an deasc, ciallaíonn sé sin [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) 5K 27" nó [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) 6K 32".
