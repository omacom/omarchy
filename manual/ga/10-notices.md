# Fógraí

Tagann fógraí i dtír sa chúinne uachtarach ar dheis den taispeáint atá i bhfócas. Is féidir leat an dáta agus an t-am, stádas na ceallraí, agus an aimsir reatha a rochtain go tapa freisin leis na fógraí hotkey.

## Fógraí

Cruachtar fógraí ón aip nó ón suíomh céanna ina ndeic, ionas nach mbrúnn cainéal cainteach Slack do theip tógála den scáileán. Cuir an pointeoir os cionn deic chun í a scaipeadh amach; ní shleamhnóidh aon rud nua isteach faoi do phointeoir agus tú ag léamh. Cliceáil cárta chun léim go dtí an áit ar tháinig sé as, deaschliceáil, lárchliceáil, nó buail an ✕ chun é a dhíbhe.

Cuireann cártaí ar fáil a bhfuil á iompar acu: _Cóipeáil an cód_ do chóid fhíorúcháin (a choinnítear amach as [stair na gearrthaisce](08-unified-clipboard-history.md) agus a ghlantar tar éis nóiméid), móide aon chnaipí a chuireann an aip ar fáil. Osclaíonn naisc i dtéacs fógra nuair a chliceáiltear iad.

Díbheann `Super + ,` an fógra is nuaí, nó osclaíonn sé a bhfuil sé ag díriú air nuair a chuireann sé sin ar fáil, díbheann `Super + Alt + ,` an ceann deireanach amháin, díbheann `Super + Shift + ,` iad go léir, agus osclaíonn `Super + Shift + Alt + ,` an stair. Chun iad a úsáid gan an luch, brúigh `Super + Ctrl + ,`. Roghnaítear an fógra is nuaí agus uimhrítear a chnaipí: brúigh uimhir chun ceann a úsáid, `Enter` chun an fógra a chliceáil, `↑` agus `↓` chun bogadh idir fógraí, `Delete` chun ceann a dhíbhe, agus `Esc` chun an méarchlár a thabhairt ar ais. Scaoileann sé leis féin freisin tar éis cúpla soicind díomhaoin.

Coinníonn tostú fógraí siar iad, seachas deimhnithe Omarchy féin, foláirimh éigeandála, agus cóid fhíorúcháin, a d'iarr tú nóiméad ó shin. Cuir an cúpla ceann deireanach ar ais ar an scáileán, cibé a coinníodh siar iad nó nár coinníodh, le `Super + Shift + Alt + ,`. Coinnítear an stair ar feadh lae.

## Fógraí hotkey

### Dáta & Am

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Aimsir

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Braitear an suíomh ó do sheoladh IP, rud atá gar go leor de ghnáth, ach nach mbíonn i gcónaí. Is féidir leat é a shocrú le `omarchy weather location --set Malibu`, nó a bheith beacht faoi trí chomhordanáidí a chur leis: `omarchy weather location --set Malibu 34.0259,-118.7798`. Rith `omarchy weather location` leis féin chun a fheiceáil cá háit a cheapann sé a bhfuil tú, agus `--clear` chun filleadh ar an mbrath uathoibríoch.

Leanann na haonaid tír na háite socraithe nuair a bhíonn ceann sábháilte, agus sábhálann roghnú molta cuardaigh a thír duit. Ón CLI, cuir cód dhá litir ar aghaidh: coinníonn `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` Melbourne in °C ar sheisiún `en_US` fiú nuair nach bhfuil wttr.in ar fáil. Gan tír shábháilte, leanann na haonaid an tír a thuairiscíonn wttr.in, agus ansin logchaighdeán an tseisiúin.

### Ceallraí

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
