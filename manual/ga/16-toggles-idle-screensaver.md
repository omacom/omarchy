# Scoráin, Díomhaointe agus an Sábhálaire Scáileáin

Ní suíomh i ndáiríre é mórán de na rudaí a athraíonn tú ó lá go lá. Is mód é a chasann tú air ar feadh uaire agus as arís: solas oíche agus tú ag obair go déanach, ná cuir isteach orm agus tú ag cur i láthair, fan i do dhúiseacht agus tú ag féachaint ar rud éigin. Scoráin a thugann Omarchy orthu sin, agus oibríonn siad go léir ar an mbealach céanna: aicearra, iontráil sa roghchlár, agus ordú, iad go léir ag bualadh an lasc chéanna.

Clúdaíonn an chaibidil seo freisin cad a tharlaíonn nuair a shiúlann tú uaidh: an sábhálaire scáileáin, an glas díomhaoin, agus an scáileán glais.

### Roghchlár na scorán

Osclaíonn `Super + Ctrl + O` _Truicear > Scorán_ go díreach, nó is féidir leat siúl ann ó roghchlár Omarchy (`Super + Space`). Suíonn lasca do chuma na deisce in aice leis, faoi _Dealramh_.

Ón teirminéal, is iad na lasca céanna `omarchy toggle <thing>`. Rith `omarchy toggle` leis féin chun an grúpa ar fad a fheiceáil.

| Scorán | Aicearra | Ordú |
| ------ | ------ | ------- |
| Solas oíche | — | `omarchy toggle nightlight` |
| Fógraí a chur ina dtost | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Fan i do dhúiseacht (gan glas díomhaoin) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Gabháil tuairteála | — | `omarchy toggle crash-capture` |
| Sábhálaire scáileáin | — | `omarchy toggle screensaver` |
| Sioncrónú téama [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Barra uachtarach | `Super + Shift + Space` | `omarchy toggle bar` |
| Deasc lánscáileáin (gan barra, gan bearnaí) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Beochan, doiléire agus scáthanna | — | `omarchy toggle animations` |
| Ceap tadhaill | eochair `Touchpad Toggle` | `omarchy device touchpad` |
| Scáileán tadhaill | — | `omarchy device touchscreen` |
| Fionraí | — | `omarchy toggle suspend` |
| GPU hibrideach | — | `omarchy device gpu hybrid` |

Cónaíonn lasca an cheap tadhaill, an scáileáin tadhaill, agus an GPU hibrideach faoi _Truicear > Crua-earraí_ (`Super + Ctrl + H`) seachas faoi Scorán, mar nach dtaispeántar iad ach amháin nuair a bhíonn na crua-earraí sin agat i ndáiríre. Fanann ceap tadhaill nó scáileán tadhaill a chasann tú as, as tar éis atosaithe.

Tá an barra uachtarach (faoi _Barra Roghchláir_) agus beochan i _Dealramh_, chomh maith le cúpla rud nach orduithe `omarchy toggle` iad ach a iompraíonn ar an mbealach céanna: céatadán na ceallra sa bharra uachtarach, leagan amach réamhshocraithe an spáis oibre, agus faoi _Fuinneoga_, bearnaí fuinneog (`Super + Shift + Backspace`) agus an chuma chearnógach 1-fhuinneoge (`Super + Ctrl + Backspace`).

Nuair nach mbíonn GPU ag an deasc chun tarraingt leis agus go gcaithfidh sí tarraingt ar an CPU ina áit, mar atá ar Macanna nach dtacaítear lena GPU go fóill, i bhformhór na meaisíní fíorúla, nó nuair a theipeann ar thiománaí grafaic lódáil, casann Omarchy beochan, doiléire agus scáthanna as don seisiún sin agus insíonn sé duit é uair amháin le fógra. Tugann _Dealramh > Beochan Air_ ar ais iad, agus cuimhníonn Omarchy air sin do sheisiúin níos déanaí freisin.

Chun scorán a sheiceáil ó script, bain úsáid as `omarchy toggle enabled`, a fhreagraíonn lena chód scoir:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Is comhad bratach faoi `~/.local/state/omarchy/toggles/` an chuid is mó de na scoráin. Ainmnítear na bratacha don staid as (`screensaver-off`, `suspend-off`, `bar-off`), mar sin ciallaíonn a láithreacht go bhfuil an ghné díchumasaithe.

### Táscairí sa bharra uachtarach

Nuair a bhíonn mód air, faigheann tú goraif bheag i lár an bharra uachtair in aice leis an gclog. Cliceáil í chun an mód a chasadh as arís. Féach [táscairí](09-the-top-bar.md#indicators) chun a fháil amach cad a chiallaíonn gach ceann acu agus conas iad a choinneáil infheicthe i gcónaí.

### Solas oíche

Teasaíonn solas oíche an scáileán go 4000K, agus cuireann a scoránú arís ar ais go 6500K é. Cas é ón roghchlár scorán (`Super + Ctrl + O`) nó le `omarchy toggle nightlight`. Tiomáineann clár darb ainm hyprsunset é, a thosaíonn an scorán duit mura bhfuil sé ag rith cheana.

De réir réamhshocraithe, fanann an scáileán gan tadhall go dtí go n-iarrann tú teas. Más fearr leat é a athrú de réir an chloig, oscail _Socrú > Config > Hyprsunset_ agus cuir próifíl ama in ionad na próifíle:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Ansin tosaigh hyprsunset ag logáil isteach trí `o.launch_on_start("hyprsunset")` a chur le `~/.config/hypr/autostart.lua`. Tá an péire 4000K/6500K a úsáideann an scorán socraithe, mar sin is é _Socrú > Config > Hyprsunset_ an áit a dtéann tú freisin más mian leat teocht dhifriúil.

### Ná cuir isteach orm

Cuireann `Super + Ctrl + Alt + ,` fógraí ina dtost, agus suíonn táscaire an chloig le cros air sa bharra uachtarach fad atá sé air. Ní chailltear tada: coimeádtar fógraí a cuireadh ina dtost siar, agus cuireann `Super + Shift + Alt + ,` na cinn dheireanacha ar ais ar an scáileán. Féach [fógraí a chur ina dtost](12-notices.md#silencing-notifications) chun a fháil amach cad a thagann tríd fós.

### Díomhaointe

Nuair a stopann tú ag úsáid an mheaisín, tosaíonn an sábhálaire scáileáin tar éis dhá nóiméad go leith agus glasaíonn an scáileán tar éis cúig nóiméad. Is bloc barrleibhéil `idle` in `~/.config/omarchy/shell.json` na hamanna:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Is soicindí an dá uimhir, á gcomhaireamh ón nóiméad a d'éirigh tú díomhaoin, ní óna chéile. Mar sin leis na réamhshocruithe, glacann an scáileán glais seilbh ar a cúig nóiméad, cibé a rith an sábhálaire scáileáin nó nár rith. Sábháil an comhad agus glacann an bhlaosc na hamanna nua suas ar an toirt.

Má dhíbheann tú an sábhálaire scáileáin roimh spriocdháta an ghlais, áireofar é sin mar ghníomhaíocht agus cealaítear an glas atá ar feitheamh. Ní ghlasfar amach thú as sracfhéachaint a thabhairt ar do mheaisín.

Chun stop a chur le glasáil ar dhíomhaointe ar fad, casann `Super + Ctrl + I` (nó `omarchy toggle idle`) fan i do dhúiseacht air, agus feictear táscaire an chupáin caife sa bharra uachtarach. Is é sin an ceann le bualadh roimh chur i láthair fada nó tógáil ar mian leat féachaint uirthi. Buail arís é chun dul ar ais go dtí an gnáthstaid. Priontálann `omarchy toggle idle status` an staid reatha mar JSON más gá duit í ó script.

Baineann sé seo le glasáil agus leis an sábhálaire scáileáin, ní le cumhacht. Tá a socrú féin ag fionraí agus ag geimhriú in [codladh an chórais](37-system-sleep.md).

### An sábhálaire scáileáin

Is ealaín ASCII é sábhálaire scáileáin Omarchy ag rith trí éifeachtaí téacs randamacha, cás amháin in aghaidh an mhonatóra. Dúnann aon eochair, cliceáil, scrolláil nó gluaiseacht luiche é.

Is féidir leat é a thosú ar éileamh ó _Córas > Sábhálaire Scáileáin_ (`Super + Esc` a osclaíonn roghchlár an Chórais), a chuireann iallach air teacht aníos fiú má chas tú sábhálaire scáileáin na díomhaointe as. Níl aicearra dá chuid féin aige de réir réamhshocraithe.

Is é `omarchy toggle screensaver` a chasann an ceann díomhaoin as, más fearr leat dul díreach ón obair go glasáilte.

Is leatsa an lógó a tharraingíonn sé a athrú, faoi _Dealramh > Brandáil > Sábhálaire Scáileáin_. Uaslódáil png nó svg agus tiontaíonn Omarchy go ASCII é. Féach [brandáil](42-branding.md).

Terminal Effects a thugtar ar an gceann sin, agus is é an réamhshocrú é, ach ní hé an t-aon cheann é. Roghnaigh _Medusa_ faoi _Dealramh > Sábhálaire Scáileáin_ le haghaidh smugairlí róin tréshoilseacha ag snámh i dtreo an tsolais, i ndathanna do théama. Taispeántar ceann láithreach nuair a roghnaíonn tú é.

Cuireann _Suiteáil_ faoin liosta ceann leis ó stór git (`omarchy screensaver install <url>`), agus taispeántar _Nuashonraigh_ agus _Bain_ nuair a bhíonn cuid de do chuid féin agat. Nó iarr ar d'agent ceann a dhéanamh ón tús: iarr tóstaeirí ag eitilt, réimse réaltaí, nó cibé rud is cuimhin leat go ceanúil, agus tugann an scil omarchy-make-screensaver ar aghaidh é as sin. Is cód ag rith ar do mheaisín é sábhálaire scáileáin a rinne duine eile, cosúil le [breiseán](46-shell-plugins.md), mar sin suiteáil ó dhaoine a bhfuil muinín agat astu. Ar mheaisín gan GPU chun tarraingt leis, cosúil le formhór na meaisíní fíorúla, taispeánann Omarchy Terminal Effects cibé rud a roghnaigh tú.

### An scáileán glais

Glasaíonn `Super + Ctrl + L` an meaisín. Ritheann sé sin scáileán glais bhlaosc Omarchy, bánann sé an taispeántas, athshocraíonn sé leagan amach do mhéarchláir go dtí an chéad cheann ionas nach mbeidh tú ag clóscríobh d'fhocail faire san aibítir chearr, agus, má tá sé ag rith agat, glasaíonn sé 1Password ar an mbealach amach.

Glacann an scáileán glais le focal faire, agus glacfaidh sé le méarlorg freisin nuair a bheidh ceann socraithe agat. Clúdaítear é sin, agus na bealaí eile chun fíordheimhniú a dhéanamh, in [fíordheimhniú crua-earraí](38-hardware-authentication.md).

Roghnaíonn `omarchy lock screen layout` conas a bhreathnaíonn sé: `field` don réimse focail faire amháin, `clock` do chlog mór os a chionn, `corner` do chlog beag sa chúinne, nó `splash` don scáileán céanna a dhíghlasaíonn do thiomántán. Fágann `omarchy lock screen blur off` an páipéar balla géar, agus taispeánann `omarchy-shell lock preview` an toradh gan glasáil. Tugann roinnt téamaí scáileán glais dá gcuid féin leo, agus bíonn do cheannsa ar ais nuair a aistríonn tú go dtí an chéad téama eile. Má roghnaíonn tú cuma eile air, téann `omarchy lock screen layout theme` ar ais go cuma an téama.
