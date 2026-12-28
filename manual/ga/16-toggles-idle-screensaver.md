# Scoráin, Díomhaointeas & an Spárálaí Scáileáin

Ní socrú i ndáiríre é cuid mhór dá n-athraíonn tú ó lá go lá. Is mód é a chasann tú air ar feadh uaire agus as arís: solas oíche agus tú ag obair go déanach, ná cuir isteach orm agus tú ag cur i láthair, fan i do dhúiseacht agus tú ag féachaint ar rud éigin. Scoráin a thugann Omarchy orthu sin, agus oibríonn siad go léir ar an mbealach céanna: eochair aicearra, iontráil roghchláir, agus ordú, iad go léir ag bualadh an lasc chéanna.

Clúdaíonn an chaibidil seo freisin cad a tharlaíonn nuair a shiúlann tú uaidh: an spárálaí scáileáin, an glas díomhaoin, agus an scáileán glais.

### Roghchlár na scorán

Osclaíonn `Super + Ctrl + O` _Truicear > Scorán_ go díreach, nó is féidir leat siúl ann ó roghchlár Omarchy (`Super + Space`). Suíonn lasca do chuma na deisce in aice leis, faoi _Cuma_.

Ón teirminéal, is iad na lasca céanna `omarchy toggle <thing>`. Rith `omarchy toggle` leis féin chun an grúpa ar fad a fheiceáil.

| Scorán | Eochair aicearra | Ordú |
| ------ | ------ | ------- |
| Solas oíche | — | `omarchy toggle nightlight` |
| Ciúnaigh fógraí | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Fan i do dhúiseacht (gan glas díomhaoin) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Gabháil tuairteála | — | `omarchy toggle crash-capture` |
| Spárálaí scáileáin | — | `omarchy toggle screensaver` |
| Sioncronú téama [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Barra uachtair | `Super + Shift + Space` | `omarchy toggle bar` |
| Deasc lánscáileáin (gan barra, gan bearnaí) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Beochaintí, doiléire agus scáthanna | — | `omarchy toggle animations` |
| Ceap tadhaill | eochair `Touchpad Toggle` | `omarchy device touchpad` |
| Scáileán tadhaill | — | `omarchy device touchscreen` |
| Cuir ar fionraí | — | `omarchy toggle suspend` |
| GPU hibrideach | — | `omarchy device gpu hybrid` |

Maireann lasca an cheap tadhaill, an scáileáin tadhaill, agus an GPU hibrideach faoi _Truicear > Crua-earraí_ (`Super + Ctrl + H`) seachas faoi Scorán, mar nach dtaispeántar iad ach amháin nuair atá na crua-earraí sin agat i ndáiríre. Fanann ceap tadhaill nó scáileán tadhaill a chasann tú as, as tar éis atosaithe.

Tá an barra uachtair (faoi _Barra Roghchláir_) agus beochaintí ag _Cuma_, móide cúpla rud nach orduithe `omarchy toggle` iad ach a iompraíonn ar an mbealach céanna: céatadán na ceallra sa bharra uachtair, leagan amach réamhshocraithe an spáis oibre, agus faoi _Fuinneoga_, bearnaí fuinneog (`Super + Shift + Backspace`) agus an chuma chearnógach 1 fhuinneog (`Super + Ctrl + Backspace`).

Nuair nach bhfuil GPU ag an deasc chun tarraingt leis agus go gcaithfidh sí tarraingt ar an CPU ina ionad, mar atá ar Mhacanna nach dtacaítear lena GPU go fóill, sa chuid is mó de na meaisíní fíorúla, nó nuair a theipeann ar thiománaí grafaicí luchtú, casann Omarchy beochaintí, doiléire agus scáthanna as don seisiún sin agus insíonn sé duit é uair amháin le fógra. Tugann _Cuma > Beochaintí Ar_ ar ais iad, agus cuimhníonn Omarchy air sin do sheisiúin níos déanaí freisin.

Chun scorán a sheiceáil ó script, úsáid `omarchy toggle enabled`, a fhreagraíonn lena chód fágála:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Is comhad brataí faoi `~/.local/state/omarchy/toggles/` an chuid is mó de na scoráin. Ainmnítear na bratacha don staid as (`screensaver-off`, `suspend-off`, `bar-off`), mar sin ciallaíonn a láithreacht go bhfuil an ghné díchumasaithe.

### Táscairí sa bharra uachtair

Nuair atá mód ar siúl, faigheann tú gliof beag i lár an bharra uachtair in aice leis an gclog. Cliceáil é chun an mód a chasadh as arís. Féach [táscairí](09-the-top-bar.md#indicators) chun a fháil amach cad a chiallaíonn gach ceann acu agus conas iad a choinneáil infheicthe i gcónaí.

### Solas oíche

Teann solas oíche an scáileán go 4000K, agus cuireann scoránú arís ar ais go 6500K é. Scoránaigh é ó roghchlár na scorán (`Super + Ctrl + O`) nó le `omarchy toggle nightlight`. Is clár darb ainm hyprsunset a thiomáineann é, a thosaíonn an scorán duit mura bhfuil sé ag rith cheana.

De réir réamhshocraithe, fanann an scáileán gan teagmháil go dtí go n-iarrann tú teas. Más fearr leat é a athrú de réir an chloig, oscail _Socrú > Cumraíocht > Hyprsunset_ agus cuir próifíl ama in ionad na próifíle:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Ansin tosaigh hyprsunset ag logáil isteach trí `o.launch_on_start("hyprsunset")` a chur le `~/.config/hypr/autostart.lua`. Tá an péire 4000K/6500K a úsáideann an scorán socraithe, mar sin is é _Socrú > Cumraíocht > Hyprsunset_ an áit a dtéann tú freisin más mian leat teocht dhifriúil.

### Ná cuir isteach orm

Ciúnaíonn `Super + Ctrl + Alt + ,` fógraí, agus suíonn táscaire an chloigín crosáilte amach sa bharra uachtair fad atá sé ar siúl. Ní chailltear aon rud: coinnítear fógraí ciúnaithe siar, agus cuireann `Super + Shift + Alt + ,` an cúpla ceann deiridh ar ais ar an scáileán. Féach [ciúnú fógraí](12-notices.md#silencing-notifications) chun a fháil amach cad a théann tríd fós.

### Díomhaointeas

Nuair a stopann tú ag úsáid an mheaisín, tosaíonn an spárálaí scáileáin tar éis dhá nóiméad go leith agus glasann an scáileán tar éis cúig nóiméad. Is bloc `idle` ar an leibhéal is airde in `~/.config/omarchy/shell.json` na huainithe:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Is soicindí an dá uimhir a chomhairtear ón nóiméad a d'éirigh tú díomhaoin, ní óna chéile. Mar sin leis na réamhshocruithe, glacann an scáileán glais seilbh ag cúig nóiméad, cibé a rith an spárálaí scáileáin nó nár rith. Sábháil an comhad agus glacann an bhlaosc leis na huainithe nua láithreach.

Má dhíbheann tú an spárálaí scáileáin roimh spriocdháta an ghlais, áirítear sin mar ghníomhaíocht agus cealaítear an glas atá ar feitheamh. Ní ghlasáiltear amach thú as sracfhéachaint a thabhairt ar do mheaisín.

Chun stop a chur le glasáil ar dhíomhaointeas ar fad, casann `Super + Ctrl + I` (nó `omarchy toggle idle`) fan i do dhúiseacht air, agus feictear táscaire an chupáin caife sa bharra uachtair. Sin é an ceann le bualadh roimh chur i láthair fada nó tógáil ar mian leat féachaint uirthi. Buail arís é chun dul ar ais go dtí an gnáthstaid. Priontálann `omarchy toggle idle status` an staid reatha mar JSON más gá duit í ó script.

Baineann sé seo le glasáil agus leis an spárálaí scáileáin, ní le cumhacht. Tá a socrú féin ag fionraí agus ag geimhriú in [codladh an chórais](37-system-sleep.md).

### An spárálaí scáileáin

Is ealaín ASCII é spárálaí scáileáin Omarchy a ritheann trí éifeachtaí téacs randamacha, cás amháin in aghaidh an mhonatóra. Dúnann aon eochair, cliceáil, scrollú nó gluaiseacht luiche é.

Is féidir leat é a thosú ar éileamh ó _Córas > Spárálaí Scáileáin_ (`Super + Esc` a osclaíonn roghchlár an Chórais), a chuireann iallach air teacht suas fiú má tá spárálaí scáileáin an díomhaointis casta as agat. Níl eochair aicearra dá chuid féin aige de réir réamhshocraithe.

Is é `omarchy toggle screensaver` a chasann an ceann díomhaoin as, más fearr leat dul díreach ó bheith ag obair go bheith faoi ghlas.

Is leatsa an lógó a tharraingíonn sé a athrú, faoi _Cuma > Brandáil > Spárálaí Scáileáin_. Uaslódáil png nó svg agus tiontaíonn Omarchy go ASCII é. Féach [brandáil](42-branding.md).

Terminal Effects a thugtar ar an gceann sin, agus is é an réamhshocrú é, ach ní hé an t-aon cheann é. Roghnaigh _Medusa_ faoi _Cuma > Spárálaí Scáileáin_ do smugairlí róin tréshoilseacha ag snámh i dtreo an tsolais, i ndathanna do théama. Nuair a roghnaíonn tú ceann taispeántar láithreach é.

Cuireann _Suiteáil_ faoin liosta ceann ó stór git leis (`omarchy screensaver install <url>`), agus feictear _Nuashonraigh_ agus _Bain_ nuair a bhíonn roinnt díobh féin agat. Nó iarr ar d'agent ceann a dhéanamh ó náid: iarr tóstaeirí ag eitilt, réimse réaltaí, nó cibé rud a gcuimhníonn tú air go ceanúil, agus tugann an scil omarchy-make-screensaver ar aghaidh é as sin. Is cód a ritheann ar do mheaisín spárálaí scáileáin a rinne duine eile, cosúil le [breiseán](46-shell-plugins.md), mar sin suiteáil ó dhaoine a bhfuil muinín agat astu. Ar mheaisín gan GPU chun tarraingt leis, cosúil leis an gcuid is mó de na meaisíní fíorúla, taispeánann Omarchy Terminal Effects cibé rud a roghnaigh tú.

### An scáileán glais

Glasann `Super + Ctrl + L` an meaisín. Ritheann sé sin scáileán glais ó bhlaosc Omarchy, bánann sé an taispeáint, athshocraíonn sé leagan amach do mhéarchláir go dtí an chéad cheann ionas nach bhfuil tú ag clóscríobh do phasfhocail san aibítir chearr, agus, má tá sé ag rith agat, glasann sé 1Password ar an mbealach amach.

Glacann an scáileán glais le pasfhocal, agus glacfaidh sé le méarlorg freisin nuair a bheidh ceann socraithe agat. Clúdaítear é sin, agus na bealaí eile chun fíordheimhniú a dhéanamh, in [fíordheimhniú crua-earraí](38-hardware-authentication.md).

Roghnaíonn `omarchy lock screen layout` conas a fhéachann sé: `field` don réimse pasfhocail amháin, `clock` do chlog mór os a chionn, `corner` do chlog beag sa chúinne, nó `splash` don scáileán céanna a dhíghlasann do thiomántán. Fágann `omarchy lock screen blur off` an páipéar balla géar, agus taispeánann `omarchy-shell lock preview` an toradh gan glasáil. Tugann roinnt téamaí scáileán glais dá gcuid féin leo, agus bíonn do cheannsa ar ais nuair a athraíonn tú go dtí an chéad téama eile.
