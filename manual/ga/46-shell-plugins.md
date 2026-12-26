# Breiseáin na Blaoisce

Is breiseán é beagnach gach rud a fheiceann tú ar dheasc Omarchy: an barra barr agus gach giuirléid atá air, na painéil a thiteann anuas uaidh, na forleaganacha lánscáileáin cosúil leis an roghnóir emoji agus bainisteoir na gearrthaisce, roghchlár Omarchy féin, an scáileán glais, agus na seirbhísí cúlra a fhaireann do cheallra agus a théann do scáileán san oíche. Ritheann siad go léir taobh istigh de chlár amháin fadsaolach ar a dtugtar `omarchy-shell`, atá tógtha ar Quickshell.

Tá tábhacht leis sin duitse mar ciallaíonn sé gur féidir leat codanna den deasc a mhúchadh, iad a mhalartú, cinn a rinne daoine eile a chur leis, nó do chinn féin a scríobh, gan teagmháil a dhéanamh le líne amháin de chód foinse Omarchy.

Tá dhá chineál ann:

- **Breiseáin ionsuite** a thagann le Omarchy agus a chónaíonn in `$OMARCHY_PATH/shell/plugins/`. Tosaíonn a n-aitheantais go léir le `omarchy.`, cosúil le `omarchy.clock`, `omarchy.network`, agus `omarchy.notifications`. Tá an réimír sin curtha in áirithe, agus mar sin ní féidir le breiseán aon duine eile í a éileamh.
- **Breiseáin tríú páirtí** is ea aon rud a chuireann tú féin leis, do thurgnaimh féin nó rud a fuair tú ar líne. Cónaíonn siad in `~/.config/omarchy/plugins/`, agus faigheann siad radharc níos teoranta ar an mblaosc ná mar a fhaigheann na cinn ionsuite.

## Ag féachaint ar a bhfuil agat

```
omarchy plugin list
```

Priontálann sé sin gach breiseán lena aitheantas, cibé an bhfuil sé cumasaithe, cibé an breiseán ionsuite nó tríú páirtí é, a chineálacha, agus a ainm taispeána. Cuir `--json` leis má tá tú á bheathú chuig rud éigin eile.

## Iad a chur ar siúl agus a mhúchadh

Úsáid _Setup > Plugins_ i roghchlár Omarchy (`Super + Space`), a bhfuil Enable, Disable, Add, Clone, agus Remove ann, gach ceann acu le roghnóir nach dtairgeann ach na breiseáin a bhfuil ciall leo don ghníomh sin. Nó ón teirminéal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Is breiseán é an barra féin nach bhfuil staid mhúchta aige. Bíonn barra amháin go díreach ann i gcónaí, agus mar sin cuireann tú ceann eile ina áit trí cheann eile a chumasú. Tá an áit a shuíonn giuirléidí ar an mbarra clúdaithe in [an barra barr](09-the-top-bar.md).

Teastaíonn an scáileán glais ó leideanna údaraithe deisce Omarchy (Polkit) chun a dheimhniú go bhfuil tú díghlasáilte. Má dhíchumasaíonn tú `omarchy.lock` gan athsholáthar oibre, diúltaíonn an deasc d’iarratais gan leid a thaispeáint, fiú agus tú ag úsáid na deisce. Rith `omarchy plugin enable omarchy.lock` agus bain triail eile as an ngníomh. Ní athraíonn sé sin an chaoi a n-oibríonn `sudo` i dteirminéal.

## Breiseán a rinne duine eile a chur leis

Tosaigh ag [plugins.omarchy.org](https://plugins.omarchy.org), an margadh do bhreiseáin blaoisce Omarchy. Níl i mbreiseán tríú páirtí ach stór git le `manifest.json` ag a fhréamh, agus mar sin cuireann tú ceann leis lena URL, ó _Setup > Plugins > Add_ nó ón teirminéal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Sula ndéanann sé rud ar bith, taispeánann sé an URL duit agus iarrann sé ort é a dheimhniú. Glac leis sin dáiríre: is cód gan bhosca gainimh é breiseán a ritheann taobh istigh de do dheasc, le gach rud ar féidir le do chuntas úsáideora a bhaint amach. Coinníonn Omarchy a sheirbhísí fíordheimhnithe amach ó rochtain breiseáin tríú páirtí, ach sin an t-aon bhalla amháin. Ná cuir leis ach stórtha a bhfuil tú sásta a rith, agus léigh iad sula gcumasaíonn tú iad.

Ní dhéanann cur breiseáin leis ach comhaid a chóipeáil. Íoslódálann sé an stór, seiceálann sé gur breiseán bailí é, diúltaíonn sé má éilíonn breiseán eile an t-aitheantas céanna cheana féin, agus bogann sé isteach in `~/.config/omarchy/plugins/<id>/` é. Ní ritheann sé rud ar bith ón mbreiseán riamh, ní fhorghníomhaíonn sé crúca suiteála riamh, agus ní iarrann sé sudo riamh. Gan `--enable` iarrann sé an mian leat é a chur ar siúl anois, agus is féidir leat a rá nach mian agus dul agus an cód a léamh ar dtús.

Chun a rá cá rachaidh giuirléid barra, tabhair suíomh di: `--section tray`, `--index 2`, nó `--before`/`--after` giuirléid eile. Cuireann sé sin ar siúl í díreach ansin, gan ceist a chur.

### Ag nuashonrú

```
omarchy plugin update acme.weather
omarchy plugin update
```

Gan aitheantas nuashonraíonn sé gach breiseán a chuir tú leis ó git. Taispeánann sé an difríocht duit sula gcuireann sé i bhfeidhm í, diúltaíonn sé nuashonrú má tá athruithe áitiúla agat nach féidir leis dul ar aghaidh go tapa tharstu, agus rollann sé ar ais má theipeann ar an leagan nua sa bhailíochtú.

### Ag baint

```
omarchy plugin remove acme.weather
```

Díchumasaíonn an bhaint an breiseán ar dtús, ansin scriosann sí é má tháinig sé ó git (tá an stór fós ar líne), nó dínascann sí é más nasc siombalach é. Bogtar fillteán breiseáin lámhdhéanta gan stór git chuig cúltaca le stampa ama taobh istigh d’eolaire na mbreiseán in ionad é a scriosadh go hiomlán.

## Breiseán ionsuite a chlónáil chun é a mhodhnú

Is é seo an chuid is fearr liom. Más mian leat athrú a dhéanamh ar an gcaoi a n-iompraíonn giuirléid ionsuite, ná cuir na comhaid faoi `$OMARCHY_PATH` in eagar. Baineann siadsan leis an bpacáiste agus forscríobhfaidh an chéad nuashonrú eile iad. Clónáil é ina ionad sin:

```
omarchy plugin clone omarchy.clock
```

Cóipeálann sé sin an breiseán iomlán isteach in `~/.config/omarchy/plugins/dhh.clock` (d’ainm úsáideora, ní m’ainmse), athainmníonn sé mar "Mo Chlog" é, cumasaíonn sé é, agus aistríonn sé an bhlaosc ón gceann ionsuite go dtí do chóip, agus suíomh agus socruithe giuirléide barra atá ann cheana á gcoinneáil. Cuir `--edit` leis chun an t-eolaire nua a oscailt i do `$EDITOR` láithreach, agus sin a dhéanann _Setup > Plugins > Clone_ an roghchláir duit.

Coinníonn réimír an ainm úsáideora aitheantas do chlóin leatsa, agus mar sin ní thagann sé salach ar aitheantas aon duine eile nuair a roinneann tú é. Déantar aon rud a thagair do `omarchy.clock` a threorú chuig do chlón, agus mar sin ní gá aon rud eile a nuashonrú. Agus má dhéanann tú Praiseach de, cuireann `omarchy plugin remove dhh.clock` an ceann ionsuite ar ais.

Athlódálann sábháil comhaid in aon áit faoi `~/.config/omarchy/plugins/` an breiseán go huathoibríoch, agus mar sin is féidir leat an t-eagarthóir a fhágáil ar oscailt agus féachaint ar do chuid athruithe ag teacht i bhfeidhm.

## Do cheann féin a scríobh

Is eolaire é breiseán le `manifest.json` agus roinnt QML, an teanga ina scríobhtar comhéadain Quickshell. Dearbhaíonn an sainchomhad `schemaVersion: 1`, `id`, `name`, `version`, `kinds` amháin nó níos mó, agus réad `entryPoints` a dhíríonn ar an gcomhad QML do gach cineál:

| Cineál | Cad é |
|------|------------|
| `bar-widget` | Comhpháirt is féidir leis an mbarra gníomhach a chur isteach i rannóg |
| `panel` | Fuinneog ar snámh bhuan nó a ghlaoitear |
| `overlay` | Forleagan lánscáileáin |
| `menu` | Dromchla roghchláir a ghlaoitear |
| `service` | Singiltón gan cheann gan chomhéadan úsáideora |
| `bar` | Barra iomlán a thagann in áit an chinn ionsuite |

Is féidir le breiseán roinnt cineálacha a dhearbhú ag an am céanna: is `service` agus `bar-widget` araon é an breiseán meán. Faigheann giuirléidí barra bloc breise `barWidget` le hainm taispeána, catagóir, `defaultSection` roghnach, agus `allowMultiple`, a deir an bhfuil ciall leis níos mó ná ceann amháin a bheith ar an mbarra. Socraíonn an chuid is mó de na giuirléidí go `false` é; socraíonn spásálaithe agus táscairí go `true` é.

Sula bhfoilsíonn tú rud ar bith, seiceáil é:

```
omarchy plugin validate ./my-plugin
```

Ritheann sé sin na seiceálacha céanna a ritheann an bhlaosc ag am lódála: leagan na scéime, na réimsí riachtanacha, aitheantas nach bhfuil curtha in áirithe, pointí iontrála atá ina gcosáin choibhneasta shábháilte agus atá ann i ndáiríre, pointe iontrála do gach cineál a d’éiligh tú, agus gan aon naisc shiombalacha in aon áit taobh istigh den fhillteán.

D’fhorbairt breiseán, féach an [tagairt don bhlaosc](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) agus an [catalóg breiseán céadpháirtí](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Cad is féidir agus nach féidir le breiseáin tríú páirtí a dhéanamh

- Faigheann breiseán tríú páirtí comhéadan atá teorannaithe dá sheirbhís agus dá shaolré féin, gan rochtain dhíreach ar sheirbhísí fíordheimhnithe. Roinneann breiseáin amhairc radharc QML na blaoisce fós, agus ritheann gach cód breiseáin le gach rud ar féidir le do chuntas úsáideora a bhaint amach.
- Ní choinníonn clón de bhreiseán ionsuite ach na glaonna cumraíochta agus comhéadain úsáideora a bhí ag teastáil óna bhunleagan.
- Is féidir le barra athsholáthair giuirléidí suiteáilte a thaispeáint, ach d’fhéadfadh feidhmiúlacht laghdaithe a bheith ag giuirléid tríú páirtí a bhraitheann ar a seirbhís chúlra féin ansin, toisc nach gceadaítear don bharra seirbhís bheo breiseáin eile a iarraidh. Athraigh ar ais chuig an `omarchy.bar` ionsuite má theastaíonn a seirbhís compánach ó ghiuirléid dá leithéid.

### Mar a stóráiltear an staid chumasaithe

Cónaíonn an staid chumasaithe in `~/.config/omarchy/shell.json`. Cumasaítear breiseán tríú páirtí go díreach nuair a fheictear a aitheantas in áit éigin sa chomhad sin: mar iontráil leagan amach barra, mar iontráil in `plugins[]`, nó mar `bar.id`. Is é an bealach eile thart é le breiseáin ionsuite nach giuirléidí barra iad: bíonn siad ar siúl de réir réamhshocraithe agus ní mhúchtar iad ach trí iad a liostú in `disabledPlugins[]`.

## Do cheann a roinnt leis an domhan

Nuair a dhéanann tú rud éigin a thaitníonn leat, cuir i stór git poiblí é. Sin an mheicníocht dáileacháin iomlán: is féidir le duine ar bith `omarchy plugin add` a rith i gcoinne do URL ansin agus é a bheith ag rith laistigh de shoicindí.

Chun cabhrú le daoine é a aimsiú i ndáiríre, liostaigh é ag [plugins.omarchy.org](https://plugins.omarchy.org). Is é an chéad áit é freisin le breathnú nuair a bhíonn tú ag smaoineamh an bhfuil an ghiuirléid atá tú ar tí a scríobh tógtha ag duine éigin cheana féin. Brabhsáil é sula dtosaíonn tú!
