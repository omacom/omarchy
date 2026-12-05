# Fógraí

Bíonn fógraí le feiceáil i gcúinne uachtarach ar dheis an taispeánaigh ar a bhfuil an fócas. Is féidir leat an dáta agus an t-am, staid an cheallra, agus an aimsir reatha a rochtain go tapa freisin leis na fógraí eochair-aicearra.

## Fógraí

Cruachtar fógraí ón aip nó ón suíomh céanna ina ndeic, ionas nach mbrúnn cainéal cainteach Slack do theip tógála den scáileán. Cuir an luch os cionn deice chun í a leathadh amach; ní shleamhnaíonn aon rud nua faoi do phointeoir fad is atá tú ag léamh. Cliceáil cárta chun léim go dtí an áit ónar tháinig sé, cliceáil ar dheis, cliceáil sa lár, nó buail an ✕ chun é a dhíbhe.

Cuireann cártaí ar fáil a bhfuil á iompar acu: _Cóipeáil an cód_ do chóid fíorúcháin (a choinnítear amach as [stair na gearrthaisce](08-unified-clipboard-history.md) agus a ghlantar tar éis nóiméid), chomh maith le haon chnaipí a chuireann an aip ar fáil. Osclaítear naisc i dtéacs fógra nuair a chliceáiltear iad.

Díbheann `Super + ,` an fógra is nuaí, nó osclaíonn sé an rud a díríonn sé air nuair a chuireann sé an rogha sin ar fáil, díbheann `Super + Alt + ,` an ceann deireanach amháin, díbheann `Super + Shift + ,` iad go léir, agus osclaíonn `Super + Shift + Alt + ,` an stair. Chun iad a úsáid gan an luch, brúigh `Super + Ctrl + ,`. Roghnaítear an fógra is nuaí agus uimhrítear a chnaipí: brúigh uimhir chun ceann a úsáid, `Enter` chun an fógra a chliceáil, `↑` agus `↓` chun bogadh idir fógraí, `Delete` chun ceann a dhíbhe, agus `Esc` chun an méarchlár a thabhairt ar ais. Ligeann sé uaidh leis féin freisin tar éis cúpla soicind díomhaoin.

Má chuirtear fógraí ina dtost, coinnítear siar iad, seachas dearbhuithe Omarchy féin, foláirimh éigeandála, agus cóid fíorúcháin, a d'iarr tú nóiméad ó shin. Coinnítear fógraí siar ar an mbealach céanna fad is atá fuinneog ar lánscáileán ar an taispeántas sin, ionas nach gcuirtear isteach ar chluiche ná ar fhíseán. Cuir na cinn dheireanacha ar ais ar an scáileán, cibé ar coinníodh siar iad nó nár coinníodh, le `Super + Shift + Alt + ,`. Coinnítear an stair ar feadh lae.

## Fógraí eochair-aicearra

### Dáta & Am

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Aimsir

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Aimsítear an suíomh ó do sheoladh IP, atá gar go leor de ghnáth, ach nach mbíonn i gcónaí. Is féidir leat é a shocrú go daingean le `omarchy weather location --set Malibu`, nó a bheith beacht faoi trí chomhordanáidí a chur leis: `omarchy weather location --set Malibu 34.0259,-118.7798`. Rith `omarchy weather location` leis féin chun a fheiceáil cá háit a cheapann sé a bhfuil tú, agus `--clear` chun filleadh ar an uathbhrath.

Leanann na haonaid tír na háite socraithe nuair a bhíonn ceann sábháilte, agus sábhálann roghnú molta cuardaigh a thír duit. Ón CLI, cuir cód dhá litir ar aghaidh: coinníonn `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` Melbourne i °C ar sheisiún `en_US` fiú nuair nach bhfuil wttr.in ar fáil. Gan tír shábháilte, leanann na haonaid an tír a thuairiscíonn wttr.in, agus ansin logchaighdeán an tseisiúin.

### Ceallra

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
