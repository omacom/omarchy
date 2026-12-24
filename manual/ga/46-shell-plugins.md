# Breiseáin Sheille

Is breiseán é beagnach gach rud a fheiceann tú ar dheasc Omarchy: an barra ar bharr agus gach giuirléid air, na painéil a thiteann anuas uaidh, na forleaganacha lánscáileáin cosúil leis an roghnóir emoji agus an bainisteoir gearrthaisce, roghchlár Omarchy féin, an scáileán glais, agus na seirbhísí cúlra a fhaireann do cheallra agus a théann do scáileán san oíche. Ritheann siad go léir taobh istigh de chlár amháin fadsaolach ar a dtugtar `omarchy-shell`, atá tógtha ar Quickshell.

Tá tábhacht leis sin duitse mar ciallaíonn sé gur féidir leat codanna den deasc a mhúchadh, iad a mhalartú, cinn a rinne daoine eile a chur leis, nó do chinn féin a scríobh, gan líne amháin de chód foinse Omarchy a athrú.

Tá dhá chineál ann:

- **Breiseáin ionsuite** a thagann le Omarchy agus a chónaíonn in `$OMARCHY_PATH/shell/plugins/`. Tosaíonn a n-aitheantais go léir le `omarchy.`, cosúil le `omarchy.clock`, `omarchy.network`, agus `omarchy.notifications`. Tá an réimír sin curtha in áirithe, mar sin ní féidir le breiseán aon duine eile é a éileamh.
- **Breiseáin tríú páirtí** is ea aon rud a chuireann tú féin leis, do thurgnaimh féin nó rud a fuair tú ar líne. Cónaíonn siad in `~/.config/omarchy/plugins/`, agus faigheann siad radharc níos teoranta ar an tseill ná na cinn ionsuite.

## Féachaint ar a bhfuil agat

```
omarchy plugin list
```

Cuireann sin i gcló gach breiseán lena aitheantas, cibé acu an bhfuil sé cumasaithe, cibé acu an ionsuite nó tríú páirtí é, a chineálacha, agus a ainm taispeána. Cuir `--json` leis má tá tú á bheathú do rud éigin eile.

## Iad a chasadh air agus as

Úsáid _Socrú > Breiseáin_ i roghchlár Omarchy (`Super + Space`), a bhfuil Cumasaigh, Díchumasaigh, Cuir Leis, Clónáil, agus Bain air, gach ceann le roghnóir nach dtairgeann ach na breiseáin a dhéanann ciall don ghníomh sin. Nó ón teirminéal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Is breiseán é an barra féin gan staid mhúchta. Bíonn barra amháin ann i gcónaí, mar sin cuirfidh tú ceann eile ina áit trí cheann eile a chumasú. Tá an áit a shuíonn giuirléidí ar an mbarra clúdaithe in [an barra ar bharr](09-the-top-bar.md).

## Breiseán a rinne duine eile a chur leis

Tosaigh ag [plugins.omarchy.org](https://plugins.omarchy.org), an margadh do bhreiseáin sheille Omarchy. Níl i mbreiseán tríú páirtí ach stór git le `manifest.json` ag a fhréamh, mar sin cuireann tú ceann leis lena URL, ó _Socrú > Breiseáin > Cuir Breiseán Leis_ nó ón teirminéal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Sula ndéanann sé rud ar bith, taispeánann sé an URL duit agus iarrann sé ort é a dheimhniú. Tabhair dáiríre faoi sin: is cód gan bhosca gainimh é breiseán a ritheann taobh istigh de do dheasc, le gach rud is féidir le do chuntas úsáideora a bhaint amach. Coinníonn Omarchy a sheirbhísí fíordheimhnithe amach ó shroicheadh breiseáin tríú páirtí, ach sin an t-aon bhalla amháin. Ná cuir leis ach stórtha a bhfuil tú sásta iad a rith, agus léigh iad sula gcumasaíonn tú iad.

Ní dhéanann breiseán a chur leis ach comhaid a chóipeáil. Íoslódálann sé an stór, seiceálann sé gur breiseán bailí é, diúltaíonn sé má éilíonn breiseán eile an t-aitheantas céanna cheana, agus bogann sé isteach in `~/.config/omarchy/plugins/<id>/` é. Ní ritheann sé rud ar bith ón mbreiseán riamh, ní fhorghníomhaíonn sé crúca suiteála riamh, agus ní iarrann sé sudo riamh. Gan `--enable` fiafraíonn sé an dteastaíonn uait é a bheith air anois, agus is féidir leat no a rá agus dul ag léamh an chóid ar dtús.

Chun a rá cá dtéann giuirléid barra, tabhair suíomh dó: `--section tray`, `--index 2`, nó `--before`/`--after` giuirléid eile. Casann sin air ansin díreach, gan fhiafraí.

### Nuashonrú

```
omarchy plugin update acme.weather
omarchy plugin update
```

Gan aitheantas nuashonraíonn sé gach breiseán a chuir tú leis ó git. Taispeánann sé an diff duit sula gcuireann sé i bhfeidhm é, diúltaíonn sé nuashonrú má tá athruithe áitiúla agat nach féidir leis dul ar aghaidh go gasta tharstu, agus rollann sé ar ais má theipeann ar an leagan nua sa bhailíochtú.

### Baint

```
omarchy plugin remove acme.weather
```

Díchumasaíonn baint an breiseán ar dtús, ansin scriosann sí é má tháinig sé ó git (tá an stór fós ar líne), nó dínascann sí é más nasc siombalach é. Bogtar fillteán breiseáin lámhdhéanta gan stór git chuig cúltaca le stampa ama taobh istigh d'eolaire na mbreiseán in ionad é a scriosadh glan amach.

## Breiseán ionsuite a chlónáil chun é a athrú

Is é seo an chuid is fearr liom. Más mian leat athrú a dhéanamh ar an gcaoi a n-iompraíonn giuirléid ionsuite í féin, ná cuir na comhaid faoi `$OMARCHY_PATH` in eagar. Baineann siadsan leis an bpacáiste agus scríobhfaidh an chéad nuashonrú eile tharstu. Clónáil ina ionad sin é:

```
omarchy plugin clone omarchy.clock
```

Cóipeálann sin an breiseán ar fad isteach in `~/.config/omarchy/plugins/dhh.clock` (d'ainm úsáideora féin, ní m'ainmse), athainmníonn sé go "Mo Chlog" é, cumasaíonn sé é, agus aistríonn sé an tseill ón gceann ionsuite go dtí do chóip, ag coinneáil suíomh agus socruithe giuirléide barra atá ann cheana. Cuir `--edit` leis chun an t-eolaire nua a oscailt i do `$EDITOR` láithreach, agus sin a dhéanann _Socrú > Breiseáin > Clónáil Breiseán_ an roghchláir ar do shon.

Coinníonn réimír an ainm úsáideora aitheantas do chlón mar aitheantas leatsa, mar sin ní bhuailfidh é a roinnt le haon duine eile. Cuirtear aon rud a thagair do `omarchy.clock` ar aghaidh chuig do chlón, mar sin ní gá aon rud eile a nuashonrú. Agus má dhéanann tú praiseach de, cuireann `omarchy plugin remove dhh.clock` an ceann ionsuite ar ais.

Má shábhálann tú comhad áit ar bith faoi `~/.config/omarchy/plugins/`, athlódáiltear an breiseán go huathoibríoch, mar sin is féidir leat an t-eagarthóir a fhágáil ar oscailt agus féachaint ar do chuid athruithe ag teacht i bhfeidhm.

## Do cheann féin a scríobh

Is eolaire é breiseán le `manifest.json` agus roinnt QML, an teanga ina scríobhtar comhéadain Quickshell. Dearbhaíonn an manifest `schemaVersion: 1`, `id`, `name`, `version`, cineál amháin nó níos mó `kinds`, agus réad `entryPoints` a dhíríonn ar an gcomhad QML do gach cineál:

| Cineál | Cad é |
|------|------------|
| `bar-widget` | Comhpháirt is féidir leis an mbarra gníomhach a scaoileadh isteach i rannóg |
| `panel` | Fuinneog ar snámh bhuan nó a ghlaoitear |
| `overlay` | Forleagan lánscáileáin |
| `menu` | Dromchla roghchláir a ghlaoitear |
| `service` | Singiltón gan cheann gan chomhéadan úsáideora |
| `bar` | Barra iomlán a thagann in áit an chinn ionsuite |

Is féidir le breiseán roinnt cineálacha a dhearbhú ag an am céanna: is `service` agus `bar-widget` araon é an breiseán meán. Faigheann giuirléidí barra bloc breise `barWidget` le hainm taispeána, catagóir, `defaultSection` roghnach, agus `allowMultiple`, a deir an ndéanann sé ciall níos mó ná ceann amháin a bheith ar an mbarra. Socraíonn formhór na ngiuirléidí go `false` é; socraíonn spásálaithe agus táscairí go `true` é.

Sula bhfoilsíonn tú rud ar bith, seiceáil é:

```
omarchy plugin validate ./my-plugin
```

Ritheann sin na seiceálacha céanna a ritheann an tseill ag am lódála: an leagan scéime, na réimsí riachtanacha, aitheantas nach bhfuil curtha in áirithe, pointí iontrála ar conairí coibhneasta sábháilte iad agus atá ann i ndáiríre, pointe iontrála do gach cineál a d'éiligh tú, agus gan aon nasc siombalach áit ar bith taobh istigh den fhillteán.

Le haghaidh forbairt breiseán, féach an [tagairt seille](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) agus an [catalóg breiseán céadpháirtí](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Cad is féidir agus nach féidir le breiseáin tríú páirtí a dhéanamh

- Faigheann breiseán tríú páirtí comhéadan atá teorannaithe dá sheirbhís agus dá shaolré féin, gan rochtain dhíreach ar sheirbhísí fíordheimhnithe. Roinneann breiseáin amhairc radharc QML an tsheille fós, agus ritheann gach cód breiseáin le gach rud is féidir le do chuntas úsáideora a bhaint amach.
- Coinníonn clón de bhreiseán ionsuite ach na glaonna cumraíochta agus comhéadan úsáideora a theastaigh óna bhunleagan.
- Is féidir le barra athsholáthair giuirléidí suiteáilte a thaispeáint, ach d'fhéadfadh feidhmiúlacht laghdaithe a bheith ag giuirléid tríú páirtí a bhraitheann ar a seirbhís chúlra féin ansin, mar nach gceadaítear don bharra seirbhís bheo breiseáin eile a iarraidh. Aistrigh ar ais go dtí an ceann ionsuite `omarchy.bar` má theastaíonn a seirbhís chompánach ó ghuiuirléid mar sin.

### Mar a stóráiltear an staid chumasaithe

Cónaíonn an staid chumasaithe in `~/.config/omarchy/shell.json`. Bíonn breiseán tríú páirtí cumasaithe go díreach nuair a fheictear a aitheantas áit éigin sa chomhad sin: mar iontráil leagan amach barra, mar iontráil in `plugins[]`, nó mar `bar.id`. Tá breiseáin ionsuite nach giuirléidí barra iad sa treo eile: bíonn siad air de réir réamhshocraithe agus ní mhúchann siad ach trí bheith liostaithe in `disabledPlugins[]`.

## Do cheann a roinnt leis an domhan

Nuair a bheidh rud éigin a thaitníonn leat déanta agat, cuir i stór git poiblí é. Sin an mheicníocht dáileacháin ar fad: is féidir le duine ar bith ansin `omarchy plugin add` a rith i gcoinne do URL agus é a bheith ar siúl aige laistigh de shoicindí.

Chun cabhrú le daoine é a aimsiú i ndáiríre, liostaigh ag [plugins.omarchy.org](https://plugins.omarchy.org) é. Is é an chéad áit é freisin le breathnú nuair a bhíonn tú ag smaoineamh an bhfuil duine éigin tar éis an giuirléid atá tú ar tí a scríobh a thógáil cheana féin. Brabhsáil é sula dtosaíonn tú!
