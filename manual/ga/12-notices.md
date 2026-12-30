# Fógraí & Nótaí Faisnéise

Tagann fógraí ó aipeanna agus ó Omarchy féin i dtír sa chúinne uachtarach ar dheis den taispeáint atá i bhfócas, mura gcuireann do théama in áit eile iad. Is fógraí iad na nótaí faisnéise a iarrann tú féin le heochair aicearra: an dáta agus an t-am, stádas na ceallraí, agus an aimsir reatha.

## Fógraí

Cruachann fógraí ón aip nó ón suíomh céanna isteach i gcarn, mar sin ní bhrúnn cainéal Slack cainteach do theip tógála den scáileán. Cuir an luch thar charn chun é a spré amach; ní shleamhnaíonn aon rud nua isteach faoi do phointeoir fad atá tú ag léamh. Cliceáil cárta chun léim go dtí an áit ar tháinig sé as. Cliceáil ar dheis, cliceáil sa lár, nó buail an ✕ chun é a dhíbhe.

Tairgeann cártaí an méid a iompraíonn siad: _Copy code_ le haghaidh cóid fhíorúcháin (a choinnítear amach as [stair na gearrthaisce](11-unified-clipboard-history.md) agus a ghlantar tar éis nóiméid), móide aon chnaipí a chuireann an aip ar fáil. Osclaíonn naisc i dtéacs fógra nuair a chliceáiltear iad.

### Eochracha aicearra fógraí

| Eochair Aicearra | Feidhm |
| --- | --- |
| `Super + ,` | Díbhe an fógra is nuaí, nó oscail an rud a díríonn sé air nuair a thairgeann sé é sin |
| `Super + Alt + ,` | Díbhe an ceann deireanach amháin |
| `Super + Shift + ,` | Díbhe iad go léir |
| `Super + Shift + Alt + ,` | Oscail an stair |
| `Super + Ctrl + ,` | Rialaigh fógraí leis an méarchlár |
| `Super + Ctrl + Alt + ,` | Ciúnaigh fógraí, nó stop dá gciúnú |

Ligeann `Super + Ctrl + ,` duit fógraí a úsáid gan an luch. Roghnaítear an fógra is nuaí agus uimhritear a chnaipí: brúigh uimhir chun ceann a úsáid, `Return` chun an fógra a chliceáil, `↑` agus `↓` chun bogadh idir fógraí, `Delete` chun ceann a dhíbhe, agus `Esc` chun an méarchlár a thabhairt ar ais. Ligeann sé uaidh leis féin freisin tar éis cúpla soicind díomhaoin.

### Fógraí a chiúnú

Ciúnaíonn `Super + Ctrl + Alt + ,` fógraí (ná cuir isteach orthu). Ní phreabann aon rud aníos fad atá sé ar siúl, agus suíonn an táscaire cloig le líne tríd sa bharra uachtarach chun a mheabhrú duit cén fáth ar tháinig ciúnas ar an deasc. Tá sé faoi _Trigger > Toggle_ freisin sa roghchlár Omarchy, in éineacht leis na [scoráin](16-toggles-idle-screensaver.md) eile.

Tagann trí chineál teachtaireachta tríd fós: dearbhuithe Omarchy féin ar rud a rinne tú díreach anois ("Theme changed", "Screenshot saved"), foláirimh chriticiúla a sheoltar ón líne ordaithe, agus cóid fhíorúcháin. Ní cháilíonn aipeanna comhrá a mharcálann gach rud mar rud criticiúil chun a mbealach a bhrú os do chomhair.

Coinnítear fógraí siar ar an mbealach céanna fad atá fuinneog ar lánscáileán ar an taispeáint sin, mar sin ní chuirtear isteach ar chluiche ná ar fhíseán.

Ní chailltear aon rud, áfach. Cuir na cinn dheireanacha ar ais ar an scáileán, cibé ar coinníodh siar iad nó nár coinníodh, le `Super + Shift + Alt + ,`. Coinnítear an stair ar feadh lae.

## Nótaí faisnéise eochair aicearra

### Dáta & Am

`Super + Ctrl + Alt + T`

![Nóta faisnéise a thaispeánann an lá, an t-am, an dáta, agus uimhir na seachtaine](images/notice-datetime.webp)

### Aimsir

`Super + Ctrl + Alt + W`

![Nóta faisnéise aimsire leis an teocht reatha, an ghaoth, an taise, agus réamhaisnéis trí lá](images/notice-weather.webp)

Aimsítear an suíomh ó do sheoladh IP, rud a bhíonn gar go leor de ghnáth, ach ní bhíonn i gcónaí. Is féidir leat é a shocrú go beacht le `omarchy weather location --set Malibu`, nó a bheith cruinn faoi trí chomhordanáidí a chur leis: `omarchy weather location --set Malibu 34.0259,-118.7798`. Rith `omarchy weather location` leis féin chun a fheiceáil cá measann sé go bhfuil tú, agus `--clear` chun dul ar ais chuig uathbhrath.

Leanann aonaid (°C nó °F) tír na háite socraithe nuair a bhíonn ceann sábháilte, agus sábhálann roghnú molta cuardaigh a thír duit. Ón teirminéal, cuir cód tíre dhá litir ar aghaidh: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` coinníonn sé Melbourne in °C fiú nuair is Béarla SAM do theanga chórais. Gan tír shábháilte, leanann na haonaid an tír a thuairiscíonn an tseirbhís aimsire, ansin teanga agus formáidí do chórais.

### Ceallraí

`Super + Ctrl + Alt + B`

![Nóta faisnéise a thaispeánann céatadán na ceallraí, an t-am go lán, agus an tarraingt cumhachta](images/notice-battery.webp)
