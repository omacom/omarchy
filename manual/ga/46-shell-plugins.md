# Breiseáin Bhlaosc

Is breiseán é nach mór gach rud a fheiceann tú ar dheasc Omarchy: an barra barr agus gach giuirléid air, na painéil a thiteann anuas uaidh, na forleaganacha lánscáileáin cosúil leis an roghnóir emoji agus bainisteoir na gearrthaisce, roghchlár Omarchy féin, an scáileán glais, agus na seirbhísí cúlra a fhaireann do cheallra agus a théann do scáileán san oíche. Ritheann siad go léir taobh istigh de chlár amháin fadsaolach ar a dtugtar `omarchy-shell`, atá tógtha ar Quickshell.

Tá tábhacht leis sin duitse mar ciallaíonn sé gur féidir leat codanna den deasc a mhúchadh, iad a mhalartú, cinn a rinne daoine eile a chur leis, nó do chinn féin a scríobh, gan lámh a leagan ar líne amháin de fhoinse Omarchy.

Tá dhá chineál ann:

- Tagann **breiseáin ionsuite** le Omarchy agus cónaíonn siad in `$OMARCHY_PATH/shell/plugins/`. Tosaíonn a n-aitheantais go léir le `omarchy.`, cosúil le `omarchy.clock`, `omarchy.network`, agus `omarchy.notifications`. Tá an réimír sin in áirithe, mar sin ní féidir le breiseán aon duine eile é a éileamh.
- Is iad **breiseáin tríú páirtí** aon rud a chuireann tú féin leis, do thurgnaimh féin nó rud a fuair tú ar líne. Cónaíonn siad in `~/.config/omarchy/plugins/`, agus faigheann siad radharc níos teoranta ar an mblaosc ná mar a fhaigheann na cinn ionsuite.

## Na rudaí atá agat a fheiceáil

```
omarchy plugin list
```

Priontálann sé sin gach breiseán lena aitheantas, cibé acu atá sé cumasaithe, cibé acu is ionsuite nó tríú páirtí é, a chineálacha, agus a ainm taispeána. Cuir `--json` leis má tá tú á bheathú chuig rud éigin eile.

## Iad a chur ar siúl agus a mhúchadh

Úsáid _Socrú > Breiseáin_ i roghchlár Omarchy (`Super + Space`), a bhfuil Cumasaigh, Díchumasaigh, Cuir Leis, Clónáil, agus Bain ann, gach ceann le roghnóir nach dtairgeann ach na breiseáin a bhfuil ciall leo don ghníomh sin. Nó ón teirminéal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Is breiseán é an barra féin gan staid mhúchta. Bíonn barra amháin ann i gcónaí go beacht, mar sin cuireann tú ceann eile ina áit trí cheann eile a chumasú. Clúdaítear san [an barra barr](09-the-top-bar.md) an áit a suíonn giuirléidí ar an mbarra.

Teastaíonn an scáileán glais ó leideanna údaraithe deisce Omarchy (Polkit) chun a dheimhniú go bhfuil tú díghlasáilte. Má dhíchumasaíonn tú `omarchy.lock` gan athsholáthar a oibríonn, diúltaíonn an deasc d'iarratais gan leid a thaispeáint, fiú agus tú ag úsáid na deisce. Rith `omarchy plugin enable omarchy.lock` agus bain triail eile as an ngníomh. Ní athraíonn sé sin mar a oibríonn `sudo` i dteirminéal.

## Breiseán a rinne duine eile a chur leis

Tosaigh ag [plugins.omarchy.org](https://plugins.omarchy.org), an margadh do bhreiseáin bhlaosc Omarchy. Níl i mbreiseán tríú páirtí ach stór git le `manifest.json` ag a fhréamh, mar sin cuireann tú ceann leis lena URL, ó _Socrú > Breiseáin > Cuir Leis_ nó ón teirminéal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Sula ndéanann sé aon rud, taispeánann sé an URL duit agus iarrann sé ort é a dheimhniú. Tóg dáiríre é sin: is cód gan bhosca gainimh é breiseán a ritheann taobh istigh de do dheasc, le gach rud ar féidir le do chuntas úsáideora a bhaint amach. Coinníonn Omarchy a sheirbhísí fíordheimhnithe as aimsiú breiseáin tríú páirtí, ach is é sin an t-aon bhalla amháin. Ná cuir leis ach stórtha a bhfuil tú sásta iad a rith, agus léigh iad sula gcumasaíonn tú iad.

Ní dhéanann breiseán a chur leis ach comhaid a chóipeáil. Íoslódálann sé an stór, seiceálann sé gur breiseán bailí é, diúltaíonn sé má éilíonn breiseán eile an t-aitheantas céanna cheana, agus bogann sé isteach in `~/.config/omarchy/plugins/<id>/` é. Ní ritheann sé aon rud ón mbreiseán riamh, ní fhorghníomhaíonn sé crúca suiteála riamh, agus ní iarrann sé sudo riamh. Gan `--enable` iarrann sé an mian leat é a bheith ar siúl anois, agus is féidir leat a rá nach mian agus dul agus an cód a léamh ar dtús.

Chun a rá cá rachaidh giuirléid bharra, tabhair socrúchán dó: `--section tray`, `--index 2`, nó `--before`/`--after` giuirléid eile. Cuireann sé sin ar siúl é ceart ansin, gan fiafraí.

### Nuashonrú

```
omarchy plugin update acme.weather
omarchy plugin update
```

Gan aitheantas nuashonraíonn sé gach breiseán a chuir tú leis ó git. Taispeánann sé an diff duit sula gcuireann sé i bhfeidhm é agus diúltaíonn sé do nuashonruithe a scríobhfadh thar eagarthóireachtaí áitiúla nó comhaid neamhairdte. Bailíochtaíonn sé an nuashonrú mar aon le haon eagarthóireachtaí áitiúla coinnithe sula n-athraíonn sé an chóip shuiteáilte. Má theipeann ar an mbailíochtú, fanann an leagan suiteáilte agus na heagarthóireachtaí áitiúla mar a bhí siad.

### Baint

```
omarchy plugin remove acme.weather
```

Díchumasaíonn baint an breiseán ar dtús, ansin scriosann sí é má tháinig sé ó git (tá an stór fós ar líne), nó dínascann sí é más nasc siombalach é. Bogtar fillteán breiseáin lámhdhéanta gan stór git chuig cúltaca le stampa ama taobh istigh d'eolaire na mbreiseán in ionad é a scriosadh glan amach.

## Breiseán ionsuite a chlónáil chun é a mhodhnú

Is é seo an chuid is fearr liom. Más mian leat mar a iompraíonn giuirléid ionsuite a athrú, ná cuir eagar ar na comhaid faoi `$OMARCHY_PATH`. Baineann siadsan leis an bpacáiste agus scríobhfaidh an chéad nuashonrú eile tharstu. Clónáil ina ionad é:

```
omarchy plugin clone omarchy.clock
```

Cóipeálann sé sin an breiseán ar fad isteach in `~/.config/omarchy/plugins/dhh.clock` (d'ainm úsáideora, ní m'ainmse), athainmníonn sé go "My Clock" é, cumasaíonn sé é, agus aistríonn sé an blaosc ón gceann ionsuite go do chóip, ag coinneáil shuíomh agus socruithe giuirléide barra a bhí ann cheana. Cuir `--edit` leis chun an t-eolaire nua a oscailt i do `$EDITOR` láithreach, agus is é sin a dhéanann _Socrú > Breiseáin > Clónáil_ sa roghchlár duit.

Coinníonn réimír an ainm úsáideora aitheantas do chlóin leat féin, mar sin ní imbhuaileann é a roinnt le haon duine eile. Treoraítear aon rud a thagair do `omarchy.clock` chuig do chlón, mar sin ní gá aon rud eile a nuashonrú. Agus má dhéanann tú praiseach de, cuireann `omarchy plugin remove dhh.clock` an ceann ionsuite ar ais.

Athlódálann comhad a shábháil áit ar bith faoi `~/.config/omarchy/plugins/` an breiseán go huathoibríoch, mar sin is féidir leat an t-eagarthóir a fhágáil ar oscailt agus féachaint ar do chuid athruithe ag teacht i bhfeidhm.

## Do cheann féin a scríobh

Is eolaire é breiseán le `manifest.json` agus roinnt QML, an teanga ina scríobhtar comhéadain Quickshell. Dearbhaíonn an forógra `schemaVersion: 1`, `id`, `name`, `version`, cineál amháin nó níos mó `kinds`, agus réad `entryPoints` a dhíríonn ar an gcomhad QML do gach cineál:

| Cineál | Cad é |
|------|------------|
| `bar-widget` | Comhpháirt is féidir leis an mbarra gníomhach a scaoileadh isteach i roinn |
| `panel` | Fuinneog ar foluain leanúnach nó a ghlaoitear |
| `overlay` | Forleagan lánscáileáin |
| `menu` | Dromchla roghchláir a ghlaoitear |
| `service` | Singiltón gan cheann gan chomhéadan |
| `bar` | Barra iomlán a thagann in áit an chinn ionsuite |

Is féidir le breiseán roinnt cineálacha a dhearbhú ag an am céanna: is `service` agus `bar-widget` araon é an breiseán meán. Faigheann giuirléidí barra bloc breise `barWidget` le ainm taispeána, catagóir, `defaultSection` roghnach, agus `allowMultiple`, a deir an bhfuil ciall le níos mó ná ceann amháin a bheith ar an mbarra. Socraíonn formhór na ngiuirléidí go `false` é; socraíonn spásálaithe agus táscairí go `true` é.

Sula bhfoilsíonn tú aon rud, seiceáil é:

```
omarchy plugin validate ./my-plugin
```

Ritheann sé sin na seiceálacha céanna a ritheann an blaosc ag am lódála: leagan na scéime, na réimsí riachtanacha, aitheantas nach bhfuil in áirithe, pointí iontrála ar conairí coibhneasta sábháilte iad agus atá ann i ndáiríre, pointe iontrála do gach cineál a d'éiligh tú, agus gan aon naisc shiombalacha áit ar bith taobh istigh den fhillteán.

Le haghaidh forbairt breiseán, féach an [tagairt bhlaosc](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) agus [catalóg na mbreiseán céadpháirtí](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Cad is féidir agus nach féidir le breiseáin tríú páirtí a dhéanamh

- Faigheann breiseán tríú páirtí comhéadan atá scópáilte dá sheirbhís agus dá shaolré féin, gan rochtain dhíreach ar sheirbhísí fíordheimhnithe. Roinneann breiseáin amhairc radharc QML an bhlaosc fós, agus ritheann gach cód breiseáin le gach rud ar féidir le do chuntas úsáideora a bhaint amach.
- Ní choinníonn clón de bhreiseán ionsuite ach na glaonna cumraíochta agus UI a theastaigh óna bhunleagan.
- Is féidir le barra athsholáthair giuirléidí suiteáilte a thaispeáint, ach d'fhéadfadh feidhmiúlacht laghdaithe a bheith ag giuirléid tríú páirtí a bhraitheann ar a seirbhís cúlra féin ansin, mar nach bhfuil cead ag an mbarra seirbhís bheo breiseáin eile a iarraidh. Aistrigh ar ais chuig an `omarchy.bar` ionsuite má theastaíonn a seirbhís chompánaigh ó ghiuirléid mar sin.

### Mar a stóráiltear an staid chumasaithe

Cónaíonn an staid chumasaithe in `~/.config/omarchy/shell.json`. Bíonn breiseán tríú páirtí cumasaithe go beacht nuair a fheictear a aitheantas áit éigin sa chomhad sin: mar iontráil leagan amach barra, mar iontráil in `plugins[]`, nó mar `bar.id`. Is é a mhalairt atá i gceist le breiseáin ionsuite nach giuirléidí barra iad: bíonn siad ar siúl de réir réamhshocraithe agus ní mhúchtar iad ach trí iad a liostú in `disabledPlugins[]`.

## Do cheann a roinnt leis an saol mór

Nuair a bheidh rud éigin a thaitníonn leat déanta agat, cuir i stór git poiblí é. Sin é an mheicníocht dáileacháin ar fad: is féidir le haon duine ansin `omarchy plugin add` a rith i gcoinne do URL agus é a bheith ag rith i soicindí.

Chun cabhrú le daoine é a aimsiú i ndáiríre, liostaigh ag [plugins.omarchy.org](https://plugins.omarchy.org) é. Is é an chéad áit é freisin le breathnú nuair a bhíonn tú ag fiafraí díot féin an bhfuil an ghiuirléid a bhfuil tú ar tí í a scríobh tógtha ag duine éigin cheana. Brabhsáil é sula dtosaíonn tú!
