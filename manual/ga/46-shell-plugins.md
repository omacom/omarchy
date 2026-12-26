# Breiseáin Shell

Is breiseán é beagnach gach rud a fheiceann tú ar dheasc Omarchy: an barra barr agus gach giuirléid air, na painéil a thiteann anuas uaidh, na forleagan lánscáileáin ar nós an roghnóra emoji agus an bhainisteora gearrthaisce, roghchlár Omarchy féin, an scáileán glais, agus na seirbhísí cúlra a fhaireann do cheallra agus a théann do scáileán suas san oíche. Ritheann siad go léir taobh istigh de chlár amháin fadsaolach ar a dtugtar `omarchy-shell`, atá tógtha ar Quickshell.

Tá tábhacht leis sin duit mar ciallaíonn sé gur féidir leat codanna den deasc a mhúchadh, iad a mhalartú, cinn a rinne daoine eile a chur leis, nó do chinn féin a scríobh, gan lámh a leagan ar líne amháin de chód foinse Omarchy.

Tá dhá chineál ann:

- **Breiseáin ionsuite** a thagann le Omarchy agus a chónaíonn in `$OMARCHY_PATH/shell/plugins/`. Tosaíonn a n-aitheantais go léir le `omarchy.`, ar nós `omarchy.clock`, `omarchy.network`, agus `omarchy.notifications`. Tá an réimír sin forchoimeádta, mar sin ní féidir le breiseán aon duine eile í a éileamh.
- **Breiseáin tríú páirtí** is ea aon rud a chuireann tú féin leis, do thurgnaimh féin nó rud éigin a fuair tú ar líne. Cónaíonn siad in `~/.config/omarchy/plugins/`, agus faigheann siad radharc níos teoranta ar an shell ná mar a fhaigheann na cinn ionsuite.

## Ag féachaint ar a bhfuil agat

```
omarchy plugin list
```

Priontálann sin gach breiseán lena aitheantas, cibé acu an bhfuil sé cumasaithe, cibé acu ionsuite nó tríú páirtí é, a chineálacha, agus a ainm taispeána. Cuir `--json` leis má tá tú á bheathú chuig rud éigin eile.

## Ag cur ar siúl agus ag múchadh iad

Úsáid _Socrú > Breiseáin_ i roghchlár Omarchy (`Super + Space`), a bhfuil Cumasaigh, Díchumasaigh, Cuir leis, Clónáil, agus Bain air, gach ceann acu le roghnóir nach dtairgeann ach na breiseáin a bhfuil ciall leo don ghníomh sin. Nó ón teirminéal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Is breiseán é an barra féin gan staid mhúchta. Bíonn barra amháin go díreach ann i gcónaí, mar sin cuireann tú ceann eile ina áit trí cheann eile a chumasú. Clúdaítear an áit a shuíonn giuirléidí ar an mbarra in [an barra barr](09-the-top-bar.md).

## Ag cur breiseáin leis a rinne duine eile

Tosaigh ag [plugins.omarchy.org](https://plugins.omarchy.org), an margadh do bhreiseáin shell Omarchy. Níl i mbreiseán tríú páirtí ach stór git le `manifest.json` ag a fhréamh, mar sin cuireann tú ceann leis lena URL, ó _Socrú > Breiseáin > Cuir leis_ nó ón teirminéal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Sula ndéanann sé rud ar bith, taispeánann sé an URL duit agus iarrann sé ort é a dheimhniú. Glac dáiríre leis sin: is cód gan bhosca gainimh é breiseán a ritheann taobh istigh de do dheasc, le gach rud ar féidir le do chuntas úsáideora a bhaint amach. Coinníonn Omarchy a sheirbhísí fíordheimhnithe as aimsiú breiseáin tríú páirtí, ach sin an t-aon bhalla amháin. Ná cuir ach stórtha leis a bhfuil tú sásta iad a rith, agus léigh iad sula gcumasaíonn tú iad.

Ní dhéanann breiseán a chur leis ach comhaid a chóipeáil. Íoslódálann sé an stór, seiceálann sé gur breiseán bailí é, diúltaíonn sé má éilíonn breiseán eile an t-aitheantas céanna cheana féin, agus bogann sé isteach in `~/.config/omarchy/plugins/<id>/` é. Ní ritheann sé rud ar bith ón mbreiseán riamh, ní fhorghníomhaíonn sé crúca suiteála riamh, agus ní iarrann sé sudo riamh. Gan `--enable` fiafraíonn sé díot ar mhaith leat é ar siúl anois, agus is féidir leat a rá nach mian agus dul agus an cód a léamh ar dtús.

Chun a rá cá dtéann giuirléid barra, tabhair socrúchán di: `--section tray`, `--index 2`, nó `--before`/`--after` giuirléid eile. Cuireann sin ar siúl í díreach ansin, gan ceist a chur.

### Ag nuashonrú

```
omarchy plugin update acme.weather
omarchy plugin update
```

Gan aitheantas nuashonraíonn sé gach breiseán a chuir tú leis ó git. Taispeánann sé an diff duit sula gcuireann sé i bhfeidhm é, diúltaíonn sé nuashonrú má tá athruithe áitiúla agat nach féidir leis dul ar aghaidh go gasta tharstu, agus rollann sé ar ais má theipeann ar an leagan nua sa bhailíochtú.

### Ag baint

```
omarchy plugin remove acme.weather
```

Díchumasaíonn an bhaint an breiseán ar dtús, ansin scriosann sí é má tháinig sé ó git (tá an stór fós ar líne), nó dínascann sí é más nasc siombalach é. Bogtar fillteán breiseáin lámhdhéanta gan stór git chuig cúltaca le stampa ama taobh istigh den eolaire breiseán in ionad é a scriosadh glan amach.

## Ag clónáil breiseáin ionsuite chun é a mhodhnú

Is é seo an chuid is fearr liom. Más mian leat athrú a dhéanamh ar an gcaoi a n-iompraíonn giuirléid ionsuite í féin, ná cuir na comhaid faoi `$OMARCHY_PATH` in eagar. Baineann siadsan leis an bpacáiste agus forscríobhfaidh an chéad nuashonrú eile iad. Clónáil ina áit é:

```
omarchy plugin clone omarchy.clock
```

Cóipeálann sin an breiseán ar fad isteach in `~/.config/omarchy/plugins/dhh.clock` (d'ainm úsáideora féin, ní m'ainmse), athainmníonn sé mar "Mo Chlog" é, cumasaíonn sé é, agus aistríonn sé an shell ón gceann ionsuite go dtí do chóip, ag coinneáil ionad agus socruithe giuirléide barra atá ann cheana. Cuir `--edit` leis chun an t-eolaire nua a oscailt i do `$EDITOR` láithreach, agus sin a dhéanann _Socrú > Breiseáin > Clónáil_ sa roghchlár duit.

Coinníonn réimír an ainm úsáideora aitheantas do chlóin leatsa, mar sin ní bhuailfidh é a roinnt in aghaidh aon duine eile. Rútáiltear aon rud a thagair do `omarchy.clock` chuig do chlón, mar sin ní gá aon rud eile a nuashonrú. Agus má dhéanann tú praiseach de, cuireann `omarchy plugin remove dhh.clock` an ceann ionsuite ar ais.

Athlódálann comhad a shábháil áit ar bith faoi `~/.config/omarchy/plugins/` an breiseán go huathoibríoch, mar sin is féidir leat an t-eagarthóir a fhágáil ar oscailt agus féachaint ar do chuid athruithe ag teacht i bhfeidhm.

## Ag scríobh do bhreiseáin féin

Is eolaire é breiseán le `manifest.json` agus roinnt QML, an teanga ina scríobhtar comhéadain Quickshell. Dearbhaíonn an manifest `schemaVersion: 1`, `id`, `name`, `version`, cineál amháin nó níos mó `kinds`, agus réad `entryPoints` a dhíríonn ar an gcomhad QML do gach cineál:

| Cineál | Cad é |
|------|------------|
| `bar-widget` | Comhpháirt is féidir leis an mbarra gníomhach a chur isteach i rannóg |
| `panel` | Fuinneog ar foluain leanúnach nó a ghlaoitear |
| `overlay` | Forleagan lánscáileáin |
| `menu` | Dromchla roghchláir a ghlaoitear |
| `service` | Singiltón ceannfholach gan chomhéadan úsáideora |
| `bar` | Barra iomlán a thagann in áit an chinn ionsuite |

Is féidir le breiseán roinnt cineálacha a dhearbhú ag an am céanna: is `service` agus `bar-widget` araon é an breiseán meán. Faigheann giuirléidí barra bloc breise `barWidget` le hainm taispeána, catagóir, `defaultSection` roghnach, agus `allowMultiple`, a deir an ndéanann sé ciall níos mó ná ceann amháin a bheith ar an mbarra. Socraíonn an chuid is mó de na giuirléidí mar `false` é; socraíonn spásálaithe agus táscairí mar `true` é.

Sula bhfoilsíonn tú rud ar bith, seiceáil é:

```
omarchy plugin validate ./my-plugin
```

Ritheann sin na seiceálacha céanna a ritheann an shell ag am lódála: leagan an scéimre, na réimsí riachtanacha, aitheantas nach bhfuil forchoimeádta, pointí iontrála ar conairí coibhneasta sábháilte iad agus atá ann i ndáiríre, pointe iontrála do gach cineál a d'éiligh tú, agus gan aon naisc shiombalacha áit ar bith taobh istigh den fhillteán.

D'fhorbairt breiseán, féach [tagairt an shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) agus [catalóg na mbreiseán céadpháirtí](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Cad is féidir agus nach féidir le breiseáin tríú páirtí a dhéanamh

- Faigheann breiseán tríú páirtí comhéadan atá scóipeáilte dá sheirbhís agus dá shaolré féin, gan rochtain dhíreach ar sheirbhísí fíordheimhnithe. Roinneann breiseáin amhairc radharc QML an shell fós, agus ritheann gach cód breiseáin le gach rud ar féidir le do chuntas úsáideora a bhaint amach.
- Ní choinníonn clón de bhreiseán ionsuite ach na glaonna cumraíochta agus comhéadain úsáideora a theastaigh ón mbuncheann.
- Is féidir le barra athsholáthair giuirléidí suiteáilte a thaispeáint, ach d'fhéadfadh feidhmiúlacht laghdaithe a bheith ag giuirléid tríú páirtí a bhraitheann ar a seirbhís chúlra féin ansin, mar ní cheadaítear don bharra seirbhís bheo breiseáin eile a iarraidh. Aistrigh ar ais go dtí an `omarchy.bar` ionsuite má theastaíonn a seirbhís tionlacain ó ghiuirléid den sórt sin.

### Conas a stóráiltear an staid chumasaithe

Cónaíonn an staid chumasaithe in `~/.config/omarchy/shell.json`. Tá breiseán tríú páirtí cumasaithe go díreach nuair a fheictear a aitheantas áit éigin sa chomhad sin: mar iontráil leagan amach barra, mar iontráil in `plugins[]`, nó mar `bar.id`. Is é an bealach eile thart é le breiseáin ionsuite nach giuirléidí barra iad: bíonn siad ar siúl de réir réamhshocraithe agus ní mhúchtar iad ach trí iad a liostáil in `disabledPlugins[]`.

## Ag roinnt do chinn féin leis an domhan

Nuair a bheidh rud éigin déanta agat a thaitníonn leat, cuir i stór git poiblí é. Sin an mheicníocht dáileacháin ar fad: is féidir le duine ar bith ansin `omarchy plugin add` a rith i gcoinne do URL agus é a bheith ar siúl aige laistigh de shoicindí.

Chun cabhrú le daoine é a aimsiú i ndáiríre, liostaigh é ag [plugins.omarchy.org](https://plugins.omarchy.org). Is é an chéad áit é freisin le breathnú nuair a bhíonn tú ag fiafraí díot féin ar thóg duine éigin an ghiuirléid atá tú ar tí a scríobh cheana féin. Brabhsáil é sula dtosaíonn tú!
