# Scoránaigh, Díomhaointeas & an Spárálaí Scáileáin

Is iomaí rud a athraíonn tú ó lá go lá nach socrú i gceart é. Is mód é a chasann tú air ar feadh uair an chloig agus a chasann tú as arís: solas oíche agus tú ag obair go déanach, ná cuir isteach orm agus tú ag cur i láthair, fan i do dhúiseacht agus tú ag féachaint ar rud éigin. Scoránaigh a thugann Omarchy orthu sin, agus oibríonn siad go léir ar an mbealach céanna: eochair aicearra, iontráil roghchláir, agus ordú, iad go léir ag bualadh an lasc chéanna.

Clúdaíonn an chaibidil seo an méid a tharlaíonn nuair a shiúlann tú uaidh freisin: an spárálaí scáileáin, an glas díomhaoin, agus an scáileán glais.

### An roghchlár scoránach

Osclaíonn `Super + Ctrl + O` _Trigger > Toggle_ go díreach, nó is féidir leat dul ann ón roghchlár Omarchy (`Super + Space`). Tá na lasca don chuma atá ar an deasc in aice leis, faoi _Appearance_.

Ón teirminéal, is iad `omarchy toggle <thing>` na lasca céanna. Rith `omarchy toggle` leis féin chun an grúpa ar fad a fheiceáil.

| Scorán | Eochair aicearra | Ordú |
| ------ | ------ | ------- |
| Solas oíche | — | `omarchy toggle nightlight` |
| Fógraí a chiúnasú | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Fan i do dhúiseacht (gan glas díomhaoin) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Gabháil tuairteanna | — | `omarchy toggle crash-capture` |
| Spárálaí scáileáin | — | `omarchy toggle screensaver` |
| Sioncrónú téama [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Barra uachtarach | `Super + Shift + Space` | `omarchy toggle bar` |
| Deasc lánscáileáin (gan barra, gan bearnaí) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Beochan, smearadh agus scáthanna | — | `omarchy toggle animations` |
| Ceap tadhaill | Eochair `Touchpad Toggle` | `omarchy device touchpad` |
| Scáileán tadhaill | — | `omarchy device touchscreen` |
| Cuir ar fionraí | — | `omarchy toggle suspend` |
| GPU hibrideach | — | `omarchy device gpu hybrid` |

Tá na lasca don cheap tadhaill, don scáileán tadhaill, agus don GPU hibrideach faoi _Trigger > Hardware_ (`Super + Ctrl + H`) seachas faoi Toggle, mar nach dtaispeántar iad ach amháin nuair a bhíonn an crua-earra sin agat i ndáiríre. Fanann ceap tadhaill nó scáileán tadhaill a chasann tú as, as tar éis atosaithe.

Coinníonn _Appearance_ an barra uachtarach (faoi _Menu Bar_) agus an bheochan, móide cúpla rud nach orduithe `omarchy toggle` iad ach a iompraíonn ar an mbealach céanna: céatadán na ceallraí sa bharra uachtarach, leagan amach réamhshocraithe an spáis oibre, agus, faoi _Windows_, bearnaí fuinneoige (`Super + Shift + Backspace`) agus an cóimheas cearnógach d’aon fhuinneog amháin (`Super + Ctrl + Backspace`).

Nuair nach bhfuil GPU ag an deasc le tarraingt leis agus go gcaithfidh sí tarraingt ar an CPU ina áit, mar a tharlaíonn ar Mhic nach dtacaítear lena GPU go fóill, i bhformhór na meaisíní fíorúla, nó nuair a theipeann ar thiománaí grafaicí lódáil, casann Omarchy an bheochan, an smearadh agus na scáthanna as don seisiún sin agus insíonn sí duit é uair amháin le fógra. Tugann _Appearance > Animations On_ ar ais iad, agus cuimhníonn Omarchy air sin do sheisiúin níos déanaí freisin.

Chun scorán a sheiceáil ó script, bain úsáid as `omarchy toggle enabled`, a fhreagraíonn lena chód fágála:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Comhad brataí faoi `~/.local/state/omarchy/toggles/` is ea formhór na scorán. Ainmnítear na bratacha don staid as (`screensaver-off`, `suspend-off`, `bar-off`), mar sin ciallaíonn a láithreacht go bhfuil an ghné díchumasaithe.

### Táscairí sa bharra uachtarach

Nuair a bhíonn mód air, faigheann tú gliof beag i lár an bharra uachtair in aice leis an gclog. Cliceáil air chun an mód a chasadh as arís. Féach [táscairí](09-the-top-bar.md#indicators) le fáil amach cad a chiallaíonn gach ceann acu agus conas iad a choinneáil infheicthe i gcónaí.

### Solas oíche

Teasaíonn solas oíche an scáileán go 4000K, agus cuireann sé ar ais go 6500K é nuair a athraíonn tú arís é. Cas air ón roghchlár scoránach (`Super + Ctrl + O`) é nó le `omarchy toggle nightlight`. Tiomáineann clár darbh ainm hyprsunset é, a thosaíonn an scorán duit mura bhfuil sé ag rith cheana féin.

De réir réamhshocraithe, fanann an scáileán gan athrú go dtí go n-iarrann tú teas. Más fearr leat é a bheith ag athrú de réir an chloig, oscail _Setup > Config > Hyprsunset_ agus cuir próifíl ama in áit na próifíle:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Ansin tosaigh hyprsunset ag logáil isteach trí `o.launch_on_start("hyprsunset")` a chur le `~/.config/hypr/autostart.lua`. Tá an péire 4000K/6500K a úsáideann an scorán socraithe, mar sin is chuig _Setup > Config > Hyprsunset_ a théann tú freisin más mian leat teocht dhifriúil.

### Ná cuir isteach orm

Ciúnasaíonn `Super + Ctrl + Alt + ,` fógraí, agus suíonn an táscaire cloigín a bhfuil líne tríd sa bharra uachtarach fad atá sé air. Ní chailltear aon rud: coinnítear fógraí ciúnaithe siar, agus cuireann `Super + Shift + Alt + ,` an cúpla ceann deireanach ar ais ar an scáileán. Féach [fógraí a chiúnasú](12-notices.md#silencing-notifications) le fáil amach cad a thagann tríd fós.

### Díomhaointeas

Nuair a stopann tú ag úsáid an mheaisín, tosaíonn an spárálaí scáileáin tar éis dhá nóiméad go leith agus glais an scáileán tar éis cúig nóiméad. Is bloc `idle` ar an leibhéal uachtarach in `~/.config/omarchy/shell.json` iad na huainithe:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Soicindí a chomhairtear ón nóiméad a d’éirigh tú díomhaoin is ea an dá uimhir, ní óna chéile. Mar sin, leis na réamhshocruithe, glacann an scáileán glais seilbh ag cúig nóiméad, cibé acu a rith an spárálaí scáileáin nó nár rith. Sábháil an comhad agus glacann an bhlaosc leis na huainithe nua láithreach.

Má dhíbríonn tú an spárálaí scáileáin roimh an spriocdháta glais, áirítear sin mar ghníomhaíocht agus cealaítear an glas atá ar feitheamh. Ní ghlasálfar amach thú as sracfhéachaint a thabhairt ar do mheaisín.

Chun stop a chur le glasáil ar dhíomhaointeas ar fad, casann `Super + Ctrl + I` (nó `omarchy toggle idle`) fanacht i do dhúiseacht air, agus feictear an táscaire cupáin caife sa bharra uachtarach. Sin an ceann le bualadh roimh chur i láthair fada nó roimh thógáil ar mian leat féachaint uirthi. Buail arís é chun dul ar ais go dtí an gnáthstaid. Priontálann `omarchy toggle idle status` an staid reatha mar JSON má theastaíonn sé uait ó script.

Baineann sé seo le glasáil agus leis an spárálaí scáileáin, ní le cumhacht. Tá a socrú féin ag fionraí agus ag geimhriú in [codladh an chórais](37-system-sleep.md).

### An spárálaí scáileáin

Ealaín ASCII a ritheann trí éifeachtaí téacs randamacha is ea spárálaí scáileáin Omarchy, aon ásc amháin in aghaidh an mhonatóra. Dúnann aon eochair, cliceáil, scrolláil nó gluaiseacht luiche é.

Is féidir leat é a thosú ar éileamh ó _System > Screensaver_ (osclaíonn `Super + Esc` an roghchlár System), a chuireann suas é fiú má chas tú an spárálaí scáileáin díomhaoin as. Níl eochair aicearra dá chuid féin aige de réir réamhshocraithe.

Is é `omarchy toggle screensaver` a chasann an ceann díomhaoin as, más fearr leat dul díreach ón obair go dtí an staid ghlasta.

Is leatsa an lógó a tharraingíonn sé a athrú, faoi _Appearance > Branding > Screensaver_. Uaslódáil png nó svg agus tiontaíonn Omarchy go ASCII é. Féach [brandáil](42-branding.md).

Terminal Effects a thugtar ar an gceann sin, agus is é an réamhshocrú é, ach ní hé an t-aon cheann é. Roghnaigh _Medusa_ faoi _Appearance > Screensaver_ le haghaidh smugairle róin tréshoilseach ag snámh i dtreo an tsolais, i ndathanna do théama. Taispeánann roghnú ceann láithreach é.

Cuireann _Install_ faoin liosta ceann leis ó stór git (`omarchy screensaver install <url>`), agus taispeántar _Update_ agus _Remove_ a luaithe a bhíonn cuid de do chuid féin agat. Nó iarr ar do ghníomhaire ceann a dhéanamh ón tús: iarr tóstaeir eitilte, réimse réaltaí, nó cibé rud is cuimhin leat go ceanúil, agus tógann an scil omarchy-make-screensaver as sin é. Cód a ritheann ar do mheaisín is ea spárálaí scáileáin a rinne duine eile, cosúil le [breiseán](46-shell-plugins.md), mar sin suiteáil ó dhaoine a bhfuil muinín agat astu. Ar mheaisín nach bhfuil GPU aige le tarraingt leis, cosúil le formhór na meaisíní fíorúla, taispeánann Omarchy Terminal Effects cibé rud a roghnaigh tú.

### An scáileán glais

Glais `Super + Ctrl + L` an meaisín. Ritheann sé sin an scáileán glais ó bhlaosc Omarchy, folmhaíonn sé an taispeántas, athshocraíonn sé leagan amach do mhéarchláir go dtí an chéad cheann ionas nach mbeidh tú ag clóscríobh d’fhocail faire san aibítir mícheart, agus, má tá sé ag rith agat, glais sé 1Password ar an mbealach amach.

Glacann an scáileán glais le focal faire, agus glacfaidh sé le méarlorg freisin a luaithe a bheidh ceann socraithe agat. Clúdaítear é sin, agus na bealaí eile chun fíordheimhniú, in [fíordheimhniú crua-earraí](38-hardware-authentication.md).
