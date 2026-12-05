# Breiseáin Blaosc

Ritheann deasc Omarchy mar phróiseas aonair fadsaolach Quickshell ar a dtugtar `omarchy-shell`, agus is breiseán taobh istigh de gach rud beagnach a fheiceann tú ar an scáileán. Is breiseán é an barra. Is breiseáin iad na painéil a thiteann anuas uaidh freisin, na forleagan lánscáileáin amhail an roghnóir emoji agus an bainisteoir gearrthaisce, roghchlár Omarchy féin, an scáileán glasála, an dialóg polkit, agus na seirbhísí gan chomhéadan a fhaireann do cheallra agus a théann do scáileán suas san oíche.

Ní sonra cur chun feidhme amháin é sin. Ciallaíonn sé gur féidir leat codanna den deasc a mhúchadh, iad a mhalartú amach, nó do chinn féin a scríobh gan lámh a chur ar líne amháin de chód foinse Omarchy.

Tagann na breiseáin chéadpháirtí le Omarchy agus cónaíonn siad in `$OMARCHY_PATH/shell/plugins/`. Cónaíonn aon rud a chuireann tú féin leis — do thurgnaimh féin, nó rud éigin a fuair tú ar GitHub — in `~/.config/omarchy/plugins/`. Faightear an dá chineál ar an mbealach céanna ag an am tosaithe, ach faigheann na cinn ionsuite comhéadain iontaofa blaosc agus faigheann breiseáin tríú páirtí comhéadan teoranta a bhaineann lena seirbhís agus lena saolré féin. Ní choinníonn clónacha de bhreiseáin ionsuite ach an chumraíocht a bhaineann go sonrach leis an bhfoinse agus na glaonna UI a theastaíonn don iompar bunaidh.

## Féachaint ar a bhfuil agat

```
omarchy plugin list
```

Priontálann sin gach breiseán a aimsíodh lena id, cé acu atá sé cumasaithe nó nach bhfuil, cé acu is chéadpháirtí nó tríú páirtí é, a chineálacha, agus a ainm taispeána. Cuir `--json` leis má tá tú á bheathú isteach i rud éigin eile.

Tá spásáinmneacha ar idanna na mbreiseán. Tosaíonn na cinn ionsuite go léir le `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — agus tá an spásáinm sin in áirithe, mar sin ní féidir le breiseán tríú páirtí é a éileamh choíche.

## Iad a chur ar siúl agus a mhúchadh

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Nó bain úsáid as an roghchlár: tá Enable, Disable, Add, Clone, agus Remove ag _Setup > Plugins_, gach ceann acu le roghnóir nach dtairgeann ach na breiseáin ar ciall dóibh don ghníomh sin.

Stóráiltear an staid chumasaithe in `~/.config/omarchy/shell.json`, agus tá an riail beagán éagsúil don dá chineál breiseáin. Bíonn breiseán tríú páirtí cumasaithe go díreach nuair a fheictear a id áit éigin sa chomhad sin — mar iontráil i leagan amach an bharra, mar iontráil in `plugins[]`, nó mar `bar.id`. Tá breiseáin chéadpháirtí nach giuirléidí barra iad ar an mbealach eile thart: bíonn siad ar siúl de réir réamhshocraithe agus ní mhúchtar iad ach nuair a liostaítear in `disabledPlugins[]` iad.

Níl staid mhúchta ar bith ag breiseán barra iomlán. Bíonn aon bharra amháin ann i gcónaí, mar sin cuireann tú ceann eile ina áit trí cheann eile a chumasú. Clúdaítear socrúchán giuirléidí barra in [an barra uachtarach](05-the-top-bar.md).

## Breiseán a chur leis ó git

Níl i mbreiseán tríú páirtí ach stór git le `manifest.json` ag a fhréamh.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Sula ndéanann sé aon rud, insíonn sé duit go neamhbhalbh go ritheann breiseáin mar chód treallach gan bhosca gainimh taobh istigh de do phróiseas fadsaolach blaosc, taispeánann sé an URL duit, agus iarrann sé ort é a dheimhniú. Glac dáiríre leis sin. Ní nochtann comhéadan na mbreiseán tríú páirtí seirbhísí fíordheimhnithe go díreach, agus ní fhaigheann barra athsholáthair ach cumais theoranta don UI neamh-fhíordheimhnithe cumraithe. Roinneann breiseáin amhairc radharc QML an blaosc go fóill agus is féidir leo gnáth-réada máthar a shiúl, cé go ritheann gach cód breiseáin le gach rud ar féidir le do chuntas úsáideora a rochtain. Cosnaítear staid fíordheimhnithe ar leithligh trí na seirbhísí sin a choinneáil lasmuigh de ghraf réad an óstaigh is féidir a rochtain. Ná cuir leis ach stórtha a bhfuil tú sásta iad a rith, agus léigh iad sula gcumasaíonn tú iad.

Is féidir le barra athsholáthair giuirléidí suiteáilte a rindreáil, ach d'fhéadfadh feidhmiúlacht laghdaithe a bheith ag giuirléidí tríú páirtí atá bunaithe ar sheirbhís ann toisc nach gceadaítear don bharra réad seirbhíse beo breiseáin eile a iarraidh. Athraigh ar ais go dtí an ceann ionsuite `omarchy.bar` má theastaíonn a sheirbhís chompánach ó ghiuirléid den sórt sin.

Ansin clónálann sé an stór isteach i gcomhadlann stáitsithe, bailíochtaíonn sé an manifest, diúltaíonn sé don tsuiteáil má éilíonn breiseán eile an id sin cheana, agus bogann sé isteach in `~/.config/omarchy/plugins/<id>/` é. Gan `--enable` fiafraíonn sé díot an mian leat é a chur ar siúl anois, agus is féidir leat diúltú agus dul a léamh an cód ar dtús. Chun a rá cá rachaidh giuirléid bharra, tabhair suíomh dó — `--section tray`, `--index 2`, nó `--before`/`--after` giuirléid eile — a chuireann ar siúl ansin é, gan aon cheist. Ní ritheann sé aon rud ón mbreiseán choíche, ní fhorghníomhaíonn sé crúca suiteála choíche, agus ní iarrann sé sudo choíche — clónálann sé comhaid, seiceálann sé an manifest, agus caitheann sé giotán thar IPC.

Is tarraingt ar aghaidh go tapa den tseiceáil amach chéanna é an nuashonrú:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Gan id nuashonraíonn sé gach breiseán arna bhainistiú ag git atá agat. Taispeánann sé an diff duit sula gcuireann sé i bhfeidhm é, diúltaíonn sé nuashonrú a dhéanamh má tá athruithe áitiúla agat nach féidir leis dul ar aghaidh go tapa tharstu, agus rollann sé ar ais má theipeann ar an athbhreithniú nua sa bhailíochtú.

```
omarchy plugin remove acme.weather
```

Díchumasaíonn an bhaint an breiseán ar dtús, ansin scriosann sí é más seiceáil amach git é (tá an stór fós suas an abhainn) nó dínascann sí é más nasc siombalach é. Bogtar fillteán breiseáin lámhdhéanta gan stór git chuig cúltaca le stampa ama taobh istigh de chomhadlann na mbreiseán in ionad é a scriosadh go hiomlán.

## Breiseán ionsuite a chlónáil chun é a mhodhnú

Is é seo an chuid is fearr liom. Más mian leat athrú a dhéanamh ar an gcaoi a n-iompraíonn giuirléid ionsuite í féin, ná cuir na comhaid faoi `$OMARCHY_PATH` in eagar — baineann siad sin leis an bpacáiste agus scríobhfidh an chéad nuashonrú eile tharstu iad. Clónáil ina ionad é:

```
omarchy plugin clone omarchy.clock
```

Cóipeálann sin an breiseán ar fad isteach in `~/.config/omarchy/plugins/dhh.clock` (d'ainm úsáideora, ní m'ainmse), athainmníonn sé go "Mo Chlog" é, cumasaíonn sé é, agus athraíonn sé an blaosc ón gceann ionsuite go dtí do chóip — ag coinneáil suíomh agus socruithe giuirléide barra atá ann cheana. Cuir `--edit` leis chun an chomhadlann nua a oscailt i do `$EDITOR` láithreach, agus sin a dhéanann _Setup > Plugins > Clone Plugin_ sa roghchlár duit.

Coinníonn an réimír ainm úsáideora id do chlóin mar d'id féin, mar sin ní imbhuaileann a roinnt le haon duine eile. Treoraítear glaonna a dhéantar chuig id bunaidh an bhreiseáin ionsuite chuig do chlón, mar sin ní gá aon rud a thagair do `omarchy.clock` a nuashonrú. Agus má dhéanann tú praiseach de, cuireann `omarchy plugin remove dhh.clock` an ceann ionsuite ar ais.

Athlódálann sábháil comhaid áit ar bith faoi `~/.config/omarchy/plugins/` cód an bhreiseáin go huathoibríoch, mar sin is féidir leat an t-eagarthóir a fhágáil ar oscailt agus féachaint ar do chuid athruithe ag teacht i bhfeidhm.

## Do cheann féin a scríobh

Is comhadlann le `manifest.json` agus roinnt QML é breiseán. Dearbhaíonn an manifest `schemaVersion: 1`, `id`, `name`, `version`, cineál amháin nó níos mó `kinds`, agus réad `entryPoints` a dhíríonn ar an gcomhad QML do gach cineál:

| Cineál | Cad é |
|------|------------|
| `bar-widget` | Comhpháirt is féidir leis an mbarra gníomhach a chur isteach i roinn |
| `panel` | Fuinneog ar snámh a fhanann ann nó a ghlaoitear |
| `overlay` | Forleagan lánscáileáin |
| `menu` | Dromchla roghchláir a ghlaoitear |
| `service` | Singiltón gan chomhéadan gan UI |
| `bar` | Barra iomlán a chuireann in áit an cheann ionsuite |

Is féidir le breiseán roinnt cineálacha a dhearbhú ag an am céanna — is `service` agus `bar-widget` araon é an breiseán meán. Faigheann giuirléidí barra bloc breise `barWidget` le hainm taispeána, catagóir, `defaultSection` roghnach, agus `allowMultiple`, a deir cé acu is ciall níos mó ná ceann amháin a bheith ar an mbarra. Socraíonn formhór na ngiuirléidí go `false` é; socraíonn spásálaithe agus táscairí go `true` é.

Sula bhfoilsíonn tú aon rud, seiceáil é:

```
omarchy plugin validate ./my-plugin
```

Ritheann sin na seiceálacha céanna a dhéanann an blaosc ag an am lódála: leagan na scéime, na réimsí riachtanacha, id nach bhfuil in áirithe, pointí iontrála ar conairí coibhneasta sábháilte iad agus atá ann i ndáiríre, pointe iontrála do gach cineál a d'éiligh tú, agus gan aon naisc shiombalacha áit ar bith taobh istigh den fhillteán.

Maidir le forbairt breiseán, féach [tagairt an blaosc](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) agus [catalóg na mbreiseán céadpháirtí](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Do cheann a roinnt leis an saol

Nuair atá rud éigin déanta agat a thaitníonn leat, cuir i stór poiblí git é. Sin an mheicníocht dáileacháin ar fad — is féidir le haon duine ansin `omarchy plugin add` a rith i gcoinne do URL agus é a bheith ar siúl laistigh de shoicindí.

Chun cabhrú le daoine é a aimsiú i ndáiríre, liostaigh ag [plugins.omarchy.org](https://plugins.omarchy.org) é. Sin margadh bhreiseáin blaosc Omarchy, agus is é an chéad áit le féachaint nuair atá tú ag fiafraí díot féin an bhfuil an ghiuirléid atá tú ar tí a scríobh tógtha ag duine éigin cheana. Brabhsáil é sula dtosaíonn tú!
