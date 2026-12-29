# Scoráin, Díomhaointeas & an Sábhálaí Scáileáin

Ní suíomh i ndáiríre é cuid mhór den mhéid a athraíonn tú ó lá go lá. Is mód é a chasann tú air ar feadh uaire agus as arís: solas oíche agus tú ag obair go déanach, ná cuir isteach orm agus tú ag cur i láthair, fan i do dhúiseacht agus tú ag breathnú ar rud éigin. Scoráin a thugann Omarchy orthu sin, agus oibríonn siad go léir ar an mbealach céanna — aicearra, iontráil roghchláir, agus ordú, iad go léir ag bualadh an lasc chéanna.

### Roghchlár na scorán

`Super + Ctrl + O` a osclaíonn _Trigger > Toggle_ go díreach, nó is féidir leat siúl ann ó roghchlár Omarchy (`Super + Space`). Is lasc é gach rud ar an liosta sin is féidir leat a chasadh gan smaoineamh ar cá bhfuil an staid á stóráil. Suíonn lasca do chuma na deisce in aice leis, faoi _Appearance_.

Ón teirminéal, is iad na lasca céanna `omarchy toggle <thing>`. Rith `omarchy toggle` leis féin chun an grúpa ar fad a fheiceáil.

| Scorán | Aicearra | Ordú |
| ------ | ------ | ------- |
| Solas oíche | — | `omarchy toggle nightlight` |
| Ciúnaigh fógraí | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Fan i do dhúiseacht (gan glas díomhaoin) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Gabháil tuairteála | — | `omarchy toggle crash-capture` |
| Sábhálaí scáileáin | — | `omarchy toggle screensaver` |
| Sioncronú téama [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Barra roghchláir | `Super + Shift + Space` | `omarchy toggle bar` |
| Deasc lánscáileáin (gan barra, gan bearnaí) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Beochan, doiléire agus scáthanna | — | `omarchy toggle animations` |
| Ceap tadhaill | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Scáileán tadhaill | — | `omarchy device touchscreen` |
| Fionraí | — | `omarchy toggle suspend` |
| GPU hibrideach | — | `omarchy device gpu hybrid` |

Cónaíonn lasca an cheap tadhaill, an scáileáin tadhaill, agus an GPU hibrideach faoi _Trigger > Hardware_ (`Super + Ctrl + H`) seachas faoi Toggle, mar ní thaispeántar iad ach amháin nuair a bhíonn na crua-earraí sin agat i ndáiríre. Maireann cinn an cheap tadhaill agus an scáileáin tadhaill tar éis athlódáil Hyprland — sábháiltear ainm an ghléis dhíchumasaithe i gcomhad staide beag a léann Hyprland ag am tosaithe chun é a dhíchumasú arís.

_Appearance_ a choinníonn an barra roghchláir agus an bheochan, móide cúpla rud nach orduithe `omarchy toggle` iad ach a iompraíonn ar an mbealach céanna: céatadán na ceallra sa bharra, leagan amach réamhshocraithe an spáis oibre, agus faoi _Windows_, bearnaí fuinneoige (`Super + Shift + Backspace`) agus gné chearnógach 1 fhuinneog (`Super + Ctrl + Backspace`).

Nuair nach mbíonn GPU ar bith ag Hyprland le líníocht a dhéanamh leis agus nuair a rindreálann sé ar an CPU ina ionad (llvmpipe), mar atá ar Macanna nach dtacaítear lena GPU go fóill, sa chuid is mó de na meaisíní fíorúla, nó nuair a theipeann ar thiománaí grafaicí lódáil, casann Omarchy beochan, doiléire agus scáthanna as don seisiún sin agus insíonn sé duit é uair amháin le fógra. _Appearance > Animations On_ a thugann ar ais iad, agus cuimhníonn Omarchy air sin do sheisiúin níos déanaí freisin.

Níl sa chuid is mó díobh seo ach comhad brataí faoi `~/.local/state/omarchy/toggles/`. Más mian leat brainse a dhéanamh ar cheann acu i script, tugann `omarchy-toggle-enabled` cód scoir duit in ionad tú a chur á lorg:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

Ainmnítear na bratacha don staid as — `screensaver-off`, `suspend-off`, `bar-off` — mar sin ciallaíonn a láithreacht go bhfuil an ghné díchumasaithe.

### Táscairí sa bharra

Nuair a bhíonn mód ar siúl, faigheann tú ghlif bheag i lár an bharra uachtair in aice leis an gclog. Sin í an ghiuirléid táscairí, agus iompraíonn sí taifeadadh scáileáin, meabhrúcháin ar feitheamh, solas oíche, ná cuir isteach orm, agus fan i do dhúiseacht, móide rabhaidh fad atá sudo gan pasfhocal nó logáil isteach gan pasfhocal ar siúl, nó fad atá duine éigin ceangailte le seisiún cianda.

Bíonn táscairí neamhghníomhacha i bhfolach. Luigh díreach in aice leis na cinn ghníomhacha, san áit a suífeadh na cinn i bhfolach, agus céimníonn siad isteach maolaithe, ionas gur féidir leat ceann a chliceáil chun é a chasadh air gan a aicearra a bheith ar eolas agat. Casann cliceáil ar cheann gníomhach as arís é. Más fearr leat iad go léir a fheiceáil an t-am ar fad, socraigh `alwaysShow` go `true` ar an iontráil `omarchy.indicators` in `~/.config/omarchy/shell.json` — féach [an barra barr](05-the-top-bar.md) chun a fháil amach conas a chumraítear giuirléidí an bharra.

### Solas oíche

Téann solas oíche an scáileán go 4000K, agus cuireann a scoráil arís ar ais go 6500K é. Cas é ó roghchlár na scorán (`Super + Ctrl + O`) nó le `omarchy toggle nightlight`. Is é hyprsunset a thiomáineann é, agus tosaíonn an scorán ar do shon é mura bhfuil sé ag rith cheana.

De réir réamhshocraithe ní dhéanann hyprsunset rud ar bith le do scáileán ar chor ar bith. Tagann `~/.config/hypr/hyprsunset.conf` le próifíl aitheantais go beacht ionas go bhfanann an taispeántas gan teagmháil go dtí go n-iarrann tú teas. Más fearr leat é a bheith ag athrú de réir an chloig, cuir próifíl ama ina ionad sin:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Ansin tosaigh hyprsunset ag am logála isteach trí `o.launch_on_start("hyprsunset")` a chur le `~/.config/hypr/autostart.lua`. Tá an péire 4000K/6500K a úsáideann an scorán socraithe, mar sin is é an comhad cumraíochta an áit a dtéann tú más mian leat teocht dhifriúil.

### Ná cuir isteach orm

`Super + Ctrl + Alt + ,` a chiúnaíonn fógraí. Ní phreabann tóstaí ar bith aníos fad atá sé ar siúl, agus suíonn an táscaire cloigín scriosta sa bharra chun a chur i gcuimhne duit cén fáth ar tháinig ciúnas ar an deasc.

Ní chailltear rud ar bith, áfach. Coinnítear fógraí ciúnaithe siar: cuir an cúpla deireanach ar ais ar an scáileán le `Super + Shift + Alt + ,`. Féach [fógraí](10-notices.md) don chuid eile.

Tagann trí chineál teachtaireachta tríd fós: tóstaí deimhnithe Omarchy féin do rud a rinne tú díreach ("Athraíodh an téama", "Sábháladh an seat scáileáin"), foláirimh chriticiúla a seoltar ón líne ordaithe, agus cóid fhíorúcháin. Ní cháilíonn aipeanna comhrá a mharcálann gach rud mar chriticiúil chun a mbealach a bhrú os do chomhair.

### Díomhaointeas

Is leis an mblaosc Omarchy an t-iompar díomhaoin, agus is bloc barrleibhéil `idle` in `~/.config/omarchy/shell.json` iad na hamanna:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Is soicindí iad an dá uimhir a chomhairtear ón nóiméad a d'éirigh tú díomhaoin — ní óna chéile. Mar sin leis na réamhshocruithe, tagann an sábhálaí scáileáin aníos tar éis dhá nóiméad go leith agus glacann an scáileán glais seilbh ag cúig nóiméad, bíodh an sábhálaí scáileáin tar éis rith nó ná bíodh. Sábháil an comhad agus glacann an blaosc na hamanna nua láithreach.

Má dhíbheann tú an sábhálaí scáileáin roimh spriocdháta an glais, áirítear é sin mar ghníomhaíocht agus cealaítear an glas ar feitheamh. Ní ghlasáiltear amach thú as sracfhéachaint a thabhairt ar do mheaisín.

Chun stop a chur le glasáil ar dhíomhaointeas ar fad, casann `Super + Ctrl + I` — nó `omarchy toggle idle` — fan i do dhúiseacht air, agus feictear an táscaire cupáin caife sa bharra. Sin é an ceann le bualadh roimh chur i láthair fada nó roimh thógáil ar mian leat breathnú uirthi. Buail arís é chun dul ar ais go dtí an gnáthrud. Priontálann `omarchy toggle idle status` an staid reatha mar JSON más gá duit é ó script.

Baineann sé seo le glasáil agus leis an sábhálaí scáileáin, ní le cumhacht. Tá a socrú féin ag fionraí agus ag geimhriú in [codladh an chórais](36-system-sleep.md).

### An sábhálaí scáileáin

Is ealaín ASCII é sábhálaí scáileáin Omarchy a ritheann trí éifeachtaí téacs randamacha, cás amháin in aghaidh an mhonatóra. Fágann eochair ar bith nó gluaiseacht lucha é.

Is féidir leat é a thosú ar éileamh ó _System > Screensaver_ (`Super + Esc`), rud a bhrúnn aníos é fiú má tá an sábhálaí scáileáin díomhaoin casta as agat. Níl aicearra ar bith ceangailte leis de réir réamhshocraithe.

Is é `omarchy toggle screensaver` a chasann an ceann díomhaoin as, más fearr leat dul díreach ó bheith ag obair go bheith faoi ghlas. Dúnann eochair, cliceáil, scrollú nó gluaiseacht lucha ar bith é.

Is leatsa an lógó a tharraingíonn sé a athrú, faoi _Appearance > Branding > Screensaver_. Uaslódáil png nó svg agus tiontaíonn Omarchy go ASCII é. Féach [brandáil](41-branding.md).

### An scáileán glais

`Super + Ctrl + L` a ghlasálann an meaisín. Ritheann sé sin an scáileán glais ón mblaosc Omarchy, bánaíonn sé an taispeántas, athshocraíonn sé leagan amach do mhéarchláir go dtí an chéad cheann ionas nach bhfuil tú ag clóscríobh do phasfhocail san aibítir mhícheart, agus — má tá sé ag rith agat — glasálann sé 1Password ar an mbealach amach.

Glacann an scáileán glais le pasfhocal, agus glacfaidh sé le méarlorg freisin a luaithe a bheidh ceann socraithe agat. Clúdaítear é sin, agus na bealaí eile chun fíordheimhniú a dhéanamh, in [fíordheimhniú crua-earraí](37-hardware-authentication.md).
