# Arifa

Arifa huonekana kwenye kona ya juu kulia ya onyesho lililolengwa. Unaweza pia kufikia haraka tarehe na saa, hali ya betri, na hali ya hewa ya sasa kwa kutumia arifa za mikato ya kibodi.

## Arifa

Arifa kutoka programu au tovuti moja hujipanga kuwa rundo, ili chaneli ya Slack yenye mazungumzo mengi isisukume arifa ya kushindwa kwa ujenzi wako kutoka kwenye skrini. Elekeza kipanya juu ya rundo ili kulitanua; hakuna kipya kinachoingia kwa kuteleza chini ya kielekezi chako unaposoma. Bofya kadi ili kuruka hadi ilipotoka, bofya kulia, bofya kati, au bonyeza ✕ ili kuiondoa.

Kadi hutoa kile zinachobeba: _Nakili msimbo_ kwa misimbo ya uthibitishaji (inayotunzwa nje ya [historia ya ubao wa kunakili](08-unified-clipboard-history.md) na kufutwa baada ya dakika moja), pamoja na vitufe vyovyote ambavyo programu hutoa. Viungo katika maandishi ya arifa hufunguka vinapobofywa.

`Super + ,` huondoa arifa mpya zaidi, au hufungua inachoelekeza ikiwa inatoa chaguo hilo, `Super + Alt + ,` huondoa ya mwisho tu, `Super + Shift + ,` huondoa zote, na `Super + Shift + Alt + ,` hufungua historia. Ili kuzitumia bila kipanya, bonyeza `Super + Ctrl + ,`. Arifa mpya zaidi huchaguliwa na vitufe vyake hupewa nambari: bonyeza nambari ili kutumia kimoja, `Enter` ili kubofya arifa, `↑` na `↓` ili kuhama kati ya arifa, `Delete` ili kuondoa moja, na `Esc` ili kuachilia kibodi. Pia huachilia yenyewe baada ya sekunde chache bila shughuli.

Kunyamazisha arifa huzizuia, isipokuwa uthibitishaji wa Omarchy yenyewe, tahadhari za dharura, na misimbo ya uthibitishaji, uliyoiomba muda mfupi uliopita. Weka chache za mwisho tena kwenye skrini, zimezuiwa au la, kwa `Super + Shift + Alt + ,`. Historia huhifadhiwa kwa siku moja.

## Arifa za mikato ya kibodi

### Tarehe na Saa

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Hali ya Hewa

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Mahali hugunduliwa kutoka anwani yako ya IP, ambayo kwa kawaida inatosha, lakini si kila wakati. Unaweza kulibandika kwa `omarchy weather location --set Malibu`, au kuwa sahihi zaidi kwa kuongeza viwianishi: `omarchy weather location --set Malibu 34.0259,-118.7798`. Endesha `omarchy weather location` peke yake ili kuona inapofikiri uko, na `--clear` ili kurudi kwenye ugunduzi wa kiotomatiki.

Vitengo hufuata nchi ya mahali palipobandikwa wakati moja imehifadhiwa, na kuchagua pendekezo la utafutaji huhifadhi nchi yake kwa ajili yako. Kutoka CLI, pitisha msimbo wa herufi mbili: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` huweka Melbourne katika °C kwenye kikao cha `en_US` hata wakati wttr.in haipatikani. Bila nchi iliyohifadhiwa, vitengo hufuata nchi iliyoripotiwa na wttr.in, kisha lugha na mipangilio ya kikao.

### Betri

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
