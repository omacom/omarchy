# Scoráin, Díomhaointeas & an Sábhálaí Scáileáin

Ní suíomh i ndáiríre é cuid mhór den mhéid a athraíonn tú ó lá go lá. Is mód é a chasann tú air ar feadh uaire agus as arís: solas oíche agus tú ag obair go déanach, ná cuir isteach orm agus tú ag cur i láthair, fan i do dhúiseacht agus tú ag breathnú ar rud éigin. Scoráin a thugann Omarchy orthu sin, agus oibríonn siad go léir ar an mbealach céanna: eochair aicearra, iontráil roghchláir, agus ordú, iad go léir ag bualadh an lasc chéanna.

Clúdaíonn an chaibidil seo freisin an méid a tharlaíonn nuair a shiúlann tú uaidh: an sábhálaí scáileáin, an glas díomhaoin, agus an scáileán glais.

### Roghchlár na scorán

Osclaíonn `Super + Ctrl + O` _Trigger > Toggle_ go díreach, nó is féidir leat siúl ann ó roghchlár Omarchy (`Super + Space`). Suíonn lasca don chaoi a bhreathnaíonn an deasc in aice leis, faoi _Appearance_.

Ón teirminéal, is iad na lasca céanna `omarchy toggle <thing>`. Rith `omarchy toggle` leis féin chun an grúpa ar fad a fheiceáil.

| Scorán | Eochair aicearra | Ordú |
| ------ | ------ | ------- |
| Solas oíche | — | `omarchy toggle nightlight` |
| Ciúnaigh fógraí | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Fan i do dhúiseacht (gan glas díomhaoin) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Gabháil tuairte | — | `omarchy toggle crash-capture` |
| Sábhálaí scáileáin | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) sioncronú téama | — | `omarchy toggle theme sync` |
| Barra uachtarach | `Super + Shift + Space` | `omarchy toggle bar` |
| Deasc lánscáileáin (gan barra, gan bearnaí) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Beochan, doiléire agus scáthanna | — | `omarchy toggle animations` |
| Ceap tadhaill | `Touchpad Toggle` key | `omarchy device touchpad` |
| Scáileán tadhaill | — | `omarchy device touchscreen` |
| Fionraí | — | `omarchy toggle suspend` |
| GPU hibrideach | — | `omarchy device gpu hybrid` |

Cónaíonn lasca an cheap tadhaill, an scáileáin tadhaill, agus an GPU hibrideach faoi _Trigger > Hardware_ (`Super + Ctrl + H`) seachas faoi Toggle, mar ní thaispeántar iad ach amháin nuair a bhíonn na crua-earraí sin agat i ndáiríre. Fanann ceap tadhaill nó scáileán tadhaill a chas tú as múchta tar éis atosaithe.

Tá an barra uachtarach (faoi _Menu Bar_) agus beochan in _Appearance_, chomh maith le cúpla rud nach orduithe `omarchy toggle` iad ach a iompraíonn ar an mbealach céanna: céatadán na ceallra sa bharra uachtarach, leagan amach réamhshocraithe an spáis oibre, agus faoi _Windows_, bearnaí fuinneoige (`Super + Shift + Backspace`) agus an ghné chearnógach 1 fhuinneog (`Super + Ctrl + Backspace`).

Nuair nach bhfuil GPU ag an deasc le tarraingt leis agus go gcaithfidh sí tarraingt ar an CPU ina áit, mar a tharlaíonn ar ríomhairí Mac nach dtacaítear lena GPU go fóill, i bhformhór na meaisíní fíorúla, nó nuair a theipeann ar thiománaí grafaicí lódáil, casann Omarchy beochan, doiléire agus scáthanna as don seisiún sin agus insíonn sé duit é uair amháin le fógra. Tugann _Appearance > Animations On_ ar ais iad, agus cuimhníonn Omarchy air sin do sheisiúin níos déanaí freisin.

Chun scorán a sheiceáil ó script, úsáid `omarchy toggle enabled`, a fhreagraíonn lena chód fágála:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Is comhad brataí faoi `~/.local/state/omarchy/toggles/` iad formhór na scorán. Ainmnítear na bratacha don staid as (`screensaver-off`, `suspend-off`, `bar-off`), mar sin ciallaíonn a láithreacht go bhfuil an ghné díchumasaithe.

### Táscairí sa bharra uachtarach

Nuair a bhíonn mód air, faigheann tú giliog bheag i lár an bharra uachtair in aice leis an gclog. Cliceáil í chun an mód a chasadh as arís. Féach [táscairí](09-the-top-bar.md#indicators) chun a fháil amach cad a chiallaíonn gach ceann acu agus conas iad a choinneáil infheicthe i gcónaí.

### Solas oíche

Teasaíonn solas oíche an scáileán go 4000K, agus cuireann á scoránú arís ar ais go 6500K é. Scoránaigh é ó roghchlár na scorán (`Super + Ctrl + O`) nó le `omarchy toggle nightlight`. Is clár darb ainm hyprsunset a thiomáineann é, agus tosaíonn an scorán ar do shon é mura bhfuil sé ar siúl cheana.

De réir réamhshocraithe, fanann an scáileán gan athrú go dtí go n-iarrann tú teas. Más fearr leat é a athrú de réir an chloig, oscail _Setup > Config > Hyprsunset_ agus cuir próifíl ama in áit na próifíle:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Ansin tosaigh hyprsunset ag logáil isteach trí `o.launch_on_start("hyprsunset")` a chur le `~/.config/hypr/autostart.lua`. Tá an péire 4000K/6500K a úsáideann an scorán socraithe, mar sin is é _Setup > Config > Hyprsunset_ an áit a dtéann tú freisin más mian leat teocht dhifriúil.

### Ná cuir isteach orm

Ciúnaíonn `Super + Ctrl + Alt + ,` fógraí, agus suíonn an táscaire cloigín a bhfuil líne tríd sa bharra uachtarach agus é air. Ní chailltear tada: coinnítear fógraí ciúnaithe siar, agus cuireann `Super + Shift + Alt + ,` an cúpla ceann deireanach ar ais ar an scáileán. Féach [ciúnú fógraí](12-notices.md#silencing-notifications) chun a fháil amach cad a ligtear tríd fós.

### Díomhaointeas

Nuair a stopann tú ag úsáid an mheaisín, tosaíonn an sábhálaí scáileáin tar éis dhá nóiméad go leith agus glastar an scáileán tar éis cúig nóiméad. Is bloc `idle` ar an leibhéal uachtarach in `~/.config/omarchy/shell.json` iad na hamanna:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Is soicindí iad an dá uimhir a chomhairtear ón nóiméad a d'éirigh tú díomhaoin, ní óna chéile. Mar sin, leis na réamhshocruithe, glacann an scáileán glais seilbh ag cúig nóiméad, cibé a rith an sábhálaí scáileáin nó nár rith. Sábháil an comhad agus glacann an bhlaosc na hamanna nua suas ar an bpointe.

Má dhíbheann tú an sábhálaí scáileáin roimh spriocdháta an ghlais, áirítear sin mar ghníomhaíocht agus cealaítear an glas atá ar feitheamh. Ní ghlasálfar amach thú as sracfhéachaint a thabhairt ar do mheaisín.

Chun stop a chur le glasáil ar dhíomhaointeas go hiomlán, scoránaíonn `Super + Ctrl + I` (nó `omarchy toggle idle`) fan i do dhúiseacht air, agus feictear an táscaire cupáin caife sa bharra uachtarach. Sin an ceann le bualadh roimh chur i láthair fada nó roimh thógáil a bhfuil fonn ort féachaint air. Buail arís é chun dul ar ais go dtí an gnáthstaid. Priontálann `omarchy toggle idle status` an staid reatha mar JSON más gá duit é ó script.

Baineann sé seo le glasáil agus leis an sábhálaí scáileáin, ní le cumhacht. Tá a socrú féin ag fionraí agus ag geimhriú in [codladh an chórais](37-system-sleep.md).

### An sábhálaí scáileáin

Is ealaín ASCII é sábhálaí scáileáin Omarchy a ritheann trí iarmhairtí téacs randamacha, cás amháin in aghaidh an mhonatóra. Dúnann aon eochair, cliceáil, scrolláil nó gluaiseacht luiche é.

Is féidir leat é a thosú ar éileamh ó _System > Screensaver_ (osclaíonn `Super + Esc` roghchlár System), rud a chuireann iallach air teacht aníos fiú má chas tú an sábhálaí scáileáin díomhaoin as. Níl eochair aicearra dá chuid féin aige de réir réamhshocraithe.

Is é `omarchy toggle screensaver` a chasann an ceann díomhaoin as, más fearr leat dul díreach ón obair go glasáilte.

Is leatsa an lógó a tharraingíonn sé a athrú, faoi _Appearance > Branding > Screensaver_. Uaslódáil png nó svg agus tiontaíonn Omarchy go ASCII é. Féach [brandáil](42-branding.md).

### An scáileán glais

Glasálann `Super + Ctrl + L` an meaisín. Ritheann sin an scáileán glais ó bhlaosc Omarchy, bánann sé an taispeáint, athshocraíonn sé leagan amach do mhéarchláir go dtí an chéad cheann ionas nach mbeidh tú ag clóscríobh do phasfhocail san aibítir mhícheart, agus, má tá sé ar siúl agat, glais 1Password ar an mbealach amach.

Glacann an scáileán glais le pasfhocal, agus glacfaidh sé le méarlorg freisin a luaithe a bheidh ceann socraithe agat. Clúdaítear é sin, agus na bealaí eile chun fíordheimhniú a dhéanamh, in [fíordheimhniú crua-earraí](38-hardware-authentication.md).
