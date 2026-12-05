# Monatóirí

Tá Omarchy ar a fheabhas ar thaispeántas de chineál retina atá in ann 2x a dhéanamh. Seo a theastaíonn uait chun na clónna ríomhchláraitheora deasa, géara sin a fháil. Is é an rud a bhfuil beagnach gach ríomhaire glúine préimhe nua le scáileáin ardtaifigh optamaithe dó. Is é an rud a bheadh uait a rith ar 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) nó 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).

Ligeann Omarchy do Hyprland scála a roghnú do gach monatóir, mar sin ní chuirtear iallach ar thaispeántas a bhfuil dlús níos ísle aige 2x a úsáid. Mura dtaitníonn an rogha leat, abair ar 4K 27" nó 32", roghnaigh scála codánach ón bpainéal taispeántais sa bharra uachtarach (`Super + Ctrl + D`), nó socraigh an réamhshocrú do gach monatóir trí `~/.config/hypr/monitors.lua` a oscailt agus athrú go dtí an moladh don teaglaim sin:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

Is iad feidhmchláir GTK agus X11 an eisceacht: tosaíonn siad tarraingthe do thaispeántas 2x go dtí go roghnaíonn tú scála sa phainéal taispeántais. Má tá taispeántas 1080p nó 1440p in úsáid agat agus go dtagann siad amach rómhór, roghnaigh 1x sa phainéal, nó socraigh tú féin é:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

Baineann athruithe ar `GDK_SCALE` le feidhmchláir a thosaítear tar éis an athraithe (agus ní ghlacann GTK ach le huimhreacha iomlána, mar sin coinnigh ag an tslánuimhir is gaire do scála do mhonatóra é). Mar sin bí cinnte go bhfágann tú na fuinneoga atá agat atá rómhór tar éis an athraithe (nó dún gach fuinneog le `Ctrl + Alt + Del`!).

Is féidir leat céimniú go tapa freisin trí na príomhchóimheasa scálaithe monatóra (1x, 1.25x, 1.6x, 2x, 3x, 4x) ag baint úsáide as `Super + /` chun dul níos airde agus `Super + Alt + /` chun dul níos ísle, nó ceann a roghnú ón bpainéal taispeántais sa bharra uachtarach. Ní athraíonn siad seo ach an monatóir a bhfuil d'fhócas air, mar sin is féidir a scála féin a bheith ag scáileán ríomhaire glúine agus ag taispeántas seachtrach. Socraíonn an painéal gile, taifeach, ráta athnuachana agus rothlú gach monatóra freisin, agus tá an sleamhnán méid téacs a thuairiscítear thíos aige. Sábháiltear do roghanna don mhonatóir fisiciúil sin i `~/.local/state/omarchy/monitors/settings`, mar sin fanann siad tar éis athbhútála agus leanann siad an monatóir go dtí cibé port nó dug a phlugáiltear isteach ann ina dhiaidh sin. Tá tosaíocht acu ar aon riail don mhonatóir céanna i `~/.config/hypr/monitors.lua`, nach gcuireann Omarchy in eagar riamh. Más fearr leat do mhonatóirí a shocrú go hiomlán sa chomhad sin, cuir `omarchy_monitor_panel_settings = false` leis, agus ní mhairfidh athruithe an phainéil ach go dtí go n-athlódálfaidh Hyprland. Ós rud é gur luach amháin é `GDK_SCALE` do gach scáileán, socraíonn scála roghnaithe é ón monatóir a bhfuil an scála is ísle aige, mar sin tagann feidhmchláir X11 amach beagán beag ar an scáileán níos dlúithe seachas rómhór ar an gceann eile.

### Téacs a dhéanamh níos mó nó níos lú

Athraíonn scálú monatóra méid gach rud. Mura bhfuil uait ach _téacs_ níos mó nó níos lú, tá cnaipe amháin chuige sin:

```
omarchy display text size 14
```

Glacann sé sin le méid picteilín idir 9 agus 20, agus bogann sé blaosc Omarchy, feidhmchláir GTK, agus do theirminéal le chéile, mar sin fanann an deasc ar fad i gcomhréir. Rith gan argóint é chun a fheiceáil cá bhfuil tú, agus `omarchy display text size reset` chun dul ar ais go dtí an réamhshocrú. Is é Foot an t-aon mhoilleoir amháin: níl aon bhealach aige a chumraíocht a athlódáil, mar sin coinníonn teirminéil atá ag rith a seanmhéid go dtí go n-osclaíonn tú ceann nua.

### Taispeántais ríomhaire glúine a shíneadh agus a scáthánú

Nuair a nascann tú scáileán seachtrach le do ríomhaire glúine, síneann an taispeántas go huathoibríoch. Ach is féidir leat é sin a athrú go scáthánú ina ionad le _Extend_ | _Mirror_ sa phainéal taispeántais sa bharra uachtarach, _Trigger > Hardware_ i roghchlár Omarchy, nó `Super + Ctrl + Alt + Delete`. Tá sé seo cabhrach go háirithe más teilgeoir é an scáileán seachtrach sin, agus más mian leat rud éigin a thaispeáint agus tú ag obair.

Nuair atá tú ag síneadh, múchfaidh dúnadh an chlúdaigh ar an ríomhaire glúine an scáileán inmheánach go huathoibríoch. Casfaidh oscailt an chlúdaigh ar ais é. Is féidir leat é seo a rialú de láimh freisin ag baint úsáide as _Trigger > Hardware_ i roghchlár Omarchy nó `Super + Ctrl + Delete`.

Agus an ríomhaire glúine plugáilte isteach, ní chuireann dúnadh an chlúdaigh ina chodladh riamh é, mar sin fanann ríomhaire glúine dugáilte ina dhúiseacht fiú má dhícheanglaíonn an scáileán seachtrach ar feadh tamaill bhig. Gan aon scáileán seachtrach ceangailte, ní dhéanann dúnadh an chlúdaigh agus é ar chumhacht ach é a ghlasáil. Ar cheallra, cuireann dúnadh an chlúdaigh ar fionraí é mar is gnách.

### Ilscáileáin a shocrú

Oibríonn Hyprland go hiontach le hilscáileáin. Tarraingíonn an painéal taispeántais sa bharra uachtarach iad san áit a suíonn siad: tarraing ceann i gcoinne thaobh ceann eile chun é a bhogadh ann, agus sábháiltear an socrú le socruithe eile gach monatóra. Maidir le haon rud nach gclúdaíonn an painéal, léigh tuilleadh faoi conas iad a leagan amach in [doiciméadacht monatóra Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/). In Omarchy, téann siad seo i `~/.config/hypr/monitors.lua` mar iontrálacha `hl.monitor` — tagann samplaí tráchtaithe leis an gcomhad chun monatóir a choinneáil múchta, móid nach dtairgeann an painéal, dath 10-giotán, agus ráta athnuachana athraitheach.

Tá spásanna oibre 1 go 10 dá chuid féin ag gach monatóir, mar sin ciallaíonn `Super + 1` i gcónaí an chéad spás oibre den mhonatóir a bhfuil tú air. Taobh thiar de na cúlraí, uimhríonn Hyprland spásanna oibre thar gach monatóir fós: faigheann scáileán do ríomhaire glúine (nó an chéad mhonatóir) 1–10, an chéad mhonatóir eile 11–20, agus mar sin de, agus coinníonn gach monatóir a bhloc gach uair a phlugálann tú isteach é. Úsáid na huimhreacha sin má scríobhann tú [rialacha spáis oibre](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) nó rialacha fuinneoge do mhonatóir ar leith, mar sin is é spás oibre 12 an dara spás oibre de do dhara monatóir. Liostaíonn `~/.local/state/omarchy/monitors/workspaces` cén bloc atá ag gach monatóir.

Oibríonn na heochracha saighde thar mhonatóirí a roinneann imeall i do leagan amach. Ní comharsana iad scáileáin nach dteagmhaíonn ach ag cúinne, nó a bhfuil bearna eatarthu, mar sin úsáid `Ctrl + Alt + Tab` chun dul eatarthu.

| Eochair aicearra | Thar mhonatóirí |
| --- | --- |
| `Super + Arrow` | Bogann sé an fócas go dtí an monatóir ar an taobh sin a luaithe nach bhfuil fuinneog fágtha sa treo sin |
| `Super + Shift + Arrow` | Malartaíonn sé le fuinneog ar an monatóir ar an taobh sin |
| `Super + Alt + Arrow` | Bogann sé an fhuinneog isteach i ngrúpa ar an monatóir ar an taobh sin |
| `Super + Shift + Ctrl + Arrow` | Bogann sé an fhuinneog go dtí an monatóir ar an taobh sin, ar an spás oibre atá á thaispeáint aige |
| `Super + Shift + Alt + Arrow` | Bogann sé an spás oibre go dtí an monatóir ar an taobh sin, ag coinneáil a uimhreach má tá sí saor |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Bogann sé an fócas go dtí an chéad mhonatóir eile nó an monatóir roimhe, is cuma faoin leagan amach |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Fanann siad ar an monatóir a bhfuil tú air |

Is féidir leat [Hyprmon](https://github.com/erans/hyprmon/) a sheiceáil amach freisin, más mian leat TUI chun cabhrú leat ilscáileáin a shuíomh.

### Gile a rialú

Rialaítear gile an mhonatóra leis na heochracha feidhme tiomnaithe do ghile suas/síos. Má choinníonn tú shift síos agus na heochracha seo á mbrú agat, rachaidh tú go dtí an ghile uasta nó íosta. Rialaíonn na heochracha an taispeántas a bhfuil d'fhócas air, mar sin déantar monatóirí seachtracha a labhraíonn DDC/CI a choigeartú ar an mbealach céanna le scáileán an ríomhaire glúine.

### Taispeántais Apple

Má tá taispeántas Apple in úsáid agat, oibreoidh na heochracha gile rialta méarchláir go huathoibríoch freisin, má tá d'fhócas ar an taispeántas Apple. Déantar é seo tríd an ordú `asdcontrol`.

Tabhair faoi deara, má tá taispeántas Apple 6K XDR in úsáid agat, go bhféadfadh scáileán bréige a fheiceáil i do liostú `hyprctl monitors`. Is féidir leat é seo a mhúchadh le rud éigin cosúil le `hl.monitor({ output = "DP-2", disabled = true })` i `~/.config/hypr/monitors.lua`.

Ar mheaisíní Intel, ba cheart duit nascadh le taispeántais Apple ag baint úsáide as cábla Thunderbolt rialta. Ar mheaisíní eile gan Thunderbolt, de ghnáth beidh ort [cábla DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) a úsáid chun go n-oibreoidh sé.
