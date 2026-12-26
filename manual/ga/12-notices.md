# Fógraí & Nótaí

Tagann fógraí ó aipeanna agus ó Omarchy féin i dtír sa chúinne uachtarach ar dheis den taispeáint dhírithe. Is fógraí iad nótaí a iarrann tú le heochair aicearra: an dáta agus an t-am, stádas na ceallra, agus an aimsir reatha.

## Fógraí

Cruachann fógraí ón aip nó ón suíomh céanna isteach i ndeic, ionas nach mbrúnn cainéal Slack cainteach do theip tógála den scáileán. Cuir an luch thar deic chun í a spré amach; ní shleamhnaíonn aon rud nua isteach faoi do phointeoir agus tú ag léamh. Cliceáil cárta chun léim go dtí an áit ar tháinig sé as. Cliceáil ar dheis, cliceáil sa lár, nó buail an ✕ chun é a dhíbhe.

Cuireann cártaí ar fáil a mbíonn leo: _Cóipeáil an cód_ do chóid fhíorúcháin (coimeádta amach as [stair na gearrthaisce](11-unified-clipboard-history.md) agus glanta tar éis nóiméid), chomh maith le haon chnaipí a chuireann an aip ar fáil. Osclaíonn naisc i dtéacs fógra nuair a chliceáiltear iad.

### Eochracha aicearra fógraí

| Eochair aicearra | Feidhm |
| --- | --- |
| `Super + ,` | Díbhe an fógra is nuaí, nó oscail a dtagraíonn sé dó nuair a thairgeann sé é sin |
| `Super + Alt + ,` | Díbhe an ceann deiridh amháin |
| `Super + Shift + ,` | Díbhe iad go léir |
| `Super + Shift + Alt + ,` | Oscail an stair |
| `Super + Ctrl + ,` | Rialaigh fógraí leis an méarchlár |
| `Super + Ctrl + Alt + ,` | Ciúnaigh fógraí, nó stop dá gciúnú |

Ligeann `Super + Ctrl + ,` duit fógraí a úsáid gan an luch. Roghnaítear an fógra is nuaí agus uimhrithe a chnaipí: brúigh uimhir chun ceann a úsáid, `Return` chun an fógra a chliceáil, `↑` agus `↓` chun bogadh idir fógraí, `Delete` chun ceann a dhíbhe, agus `Esc` chun an méarchlár a thabhairt ar ais. Scaoileann sé leis féin freisin tar éis cúpla soicind díomhaoin.

### Fógraí a chiúnú

Ciúnaíonn `Super + Ctrl + Alt + ,` fógraí (ná cuir isteach). Ní phreabann aon rud aníos agus é ar siúl, agus suíonn táscaire an chloig le líne tríd sa bharra uachtarach chun a mheabhrú duit cén fáth ar tháinig ciúnas ar an deasc. Tá sé freisin faoi _Trigger > Toggle_ i roghchlár Omarchy, in éineacht leis na [scoráin](16-toggles-idle-screensaver.md) eile.

Tagann trí chineál teachtaireachta tríd fós: dearbhuithe Omarchy féin ar rud a rinne tú díreach anois ("Téama athraithe", "Seatán scáileáin sábháilte"), foláirimh chriticiúla a seoltar ón líne ordaithe, agus cóid fhíorúcháin. Ní cháilíonn aipeanna comhrá a mharcálann gach rud mar chriticiúil chun a mbealach a bhrú isteach os do chomhair.

Coimeádtar fógraí siar ar an mbealach céanna agus fuinneog ar lánscáileán ar an taispeáint sin, ionas nach gcuirtear isteach ar chluiche ná ar fhíseán.

Ní chailltear aon rud, áfach. Cuir an cúpla ceann deiridh ar ais ar an scáileán, coimeádta siar nó ná coimeádta, le `Super + Shift + Alt + ,`. Coimeádtar an stair ar feadh lae.

## Nótaí eochrach aicearra

### Dáta & Am

`Super + Ctrl + Alt + T`

![Nóta a thaispeánann an lá, an t-am, an dáta, agus uimhir na seachtaine](images/notice-datetime.webp)

### Aimsir

`Super + Ctrl + Alt + W`

![Nóta aimsire leis an teocht reatha, an ghaoth, an taise, agus réamhaisnéis trí lá](images/notice-weather.webp)

Aimsítear an suíomh ó do sheoladh IP, a bhíonn gar go leor de ghnáth, ach ní i gcónaí. Is féidir leat é a phinnáil síos le `omarchy weather location --set Malibu`, nó a bheith cruinn faoi trí chomhordanáidí a chur leis: `omarchy weather location --set Malibu 34.0259,-118.7798`. Rith `omarchy weather location` as féin chun a fheiceáil cá shíleann sé a bhfuil tú, agus `--clear` chun dul ar ais chuig uathbhrath.

Leanann aonaid (°C nó °F) tír na háite pinnáilte nuair a bhíonn ceann sábháilte, agus sábhálann roghnú molta cuardaigh a tír duit. Ón teirminéal, tabhair cód tíre dhá litir: coinníonn `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` Melbourne in °C fiú nuair is Béarla na Stát Aontaithe teanga do chórais. Gan tír shábháilte, leanann na haonaid an tír a thuairiscíonn an tseirbhís aimsire, ansin teanga agus formáidí do chórais.

### Ceallra

`Super + Ctrl + Alt + B`

![Nóta a thaispeánann céatadán na ceallra, an t-am go lán, agus an tarraingt cumhachta](images/notice-battery.webp)
