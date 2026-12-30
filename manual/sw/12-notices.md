# Arifa na Taarifa

Arifa kutoka kwenye programu na kutoka Omarchy yenyewe hutua kwenye kona ya juu kulia ya skrini iliyolengwa, isipokuwa mandhari yako huziweka mahali pengine. Taarifa ni arifa unazoomba kwa hotkey: tarehe na saa, hali ya betri, na hali ya hewa ya sasa.

## Arifa

Arifa kutoka programu au tovuti moja hurundikana kuwa mkusanyiko wa kadi, hivyo chaneli ya Slack yenye soga nyingi haimsukumi hitilafu yako ya ujenzi kutoka kwenye skrini. Elea juu ya mkusanyiko ili kuutandaza; hakuna kipya kinachoteleza chini ya kielekezi chako unaposoma. Bofya kadi ili kuruka hadi ilipotoka. Bofya kulia, bofya kati, au bonyeza ✕ ili kuiondoa.

Kadi hutoa kile zinachobeba: _Nakili msimbo_ kwa misimbo ya uthibitishaji (haiwekwi kwenye [historia ya ubao wa kunakili](11-unified-clipboard-history.md) na hufutwa baada ya dakika moja), pamoja na vitufe vyovyote programu hutoa. Viungo kwenye maandishi ya arifa hufunguka vinapobofywa.

### Hotkey za arifa

| Hotkey | Kazi |
| --- | --- |
| `Super + ,` | Ondoa arifa mpya zaidi, au fungua inachoelekeza kwacho inapotoa chaguo hilo |
| `Super + Alt + ,` | Ondoa ya mwisho tu |
| `Super + Shift + ,` | Zondoe zote |
| `Super + Shift + Alt + ,` | Fungua historia |
| `Super + Ctrl + ,` | Dhibiti arifa kwa kibodi |
| `Super + Ctrl + Alt + ,` | Nyamazisha arifa, au acha kuzinyamazisha |

`Super + Ctrl + ,` hukuruhusu kutumia arifa bila kipanya. Arifa mpya zaidi huchaguliwa na vitufe vyake hupewa nambari: bonyeza nambari ili kutumia kimoja, `Return` ili kubofya arifa, `↑` na `↓` ili kuhama kati ya arifa, `Delete` ili kuondoa moja, na `Esc` ili kuirudisha kibodi. Pia huachia yenyewe baada ya sekunde chache bila shughuli.

### Kunyamazisha arifa

`Super + Ctrl + Alt + ,` hunyamazisha arifa (usinisumbue). Hakuna kinachojitokeza ikiwa imewashwa, na kiashiria cha kengele iliyokatwa hukaa kwenye upau wa juu ili kukukumbusha kwa nini eneo-kazi limekuwa kimya. Pia iko chini ya _Trigger > Toggle_ kwenye menyu ya Omarchy, pamoja na [vivigeuzi](16-toggles-idle-screensaver.md) vingine.

Aina tatu za ujumbe bado hupita: uthibitishaji wa Omarchy wenyewe kwa jambo ulilofanya hivi punde ("Mandhari imebadilika", "Picha ya skrini imehifadhiwa"), arifa muhimu sana zinazotumwa kutoka kwenye mstari wa amri, na misimbo ya uthibitishaji. Programu za soga zinazoweka kila kitu kuwa muhimu sana ili kulazimisha kuja mbele yako hazistahili.

Arifa huzuiwa vivyo hivyo wakati dirisha liko katika skrini nzima kwenye skrini hiyo, hivyo mchezo au video haiingiliwi.

Hakuna kinachopotea, hata hivyo. Rudisha chache za mwisho kwenye skrini, ziwe zimezuiwa au la, kwa `Super + Shift + Alt + ,`. Historia huhifadhiwa kwa siku moja.

## Taarifa za hotkey

### Tarehe na Saa

`Super + Ctrl + Alt + T`

![Taarifa inayoonyesha siku, saa, tarehe, na nambari ya wiki](images/notice-datetime.webp)

### Hali ya Hewa

`Super + Ctrl + Alt + W`

![Taarifa ya hali ya hewa yenye joto la sasa, upepo, unyevunyevu, na utabiri wa siku tatu](images/notice-weather.webp)

Mahali hugunduliwa kutoka kwenye anwani yako ya IP, ambayo kwa kawaida inakaribia vya kutosha, lakini si kila wakati. Unaweza kuweka bayana kwa `omarchy weather location --set Malibu`, au kuwa sahihi kuhusu hilo kwa kuongeza viwianishi: `omarchy weather location --set Malibu 34.0259,-118.7798`. Endesha `omarchy weather location` peke yake ili kuona inapofikiri uko, na `--clear` ili kurudi kwenye ugunduzi wa kiotomatiki.

Vipimo (°C au °F) hufuata nchi ya mahali palipobandikwa wakati moja imehifadhiwa, na kuchagua pendekezo la utafutaji huhifadhi nchi yake kwa ajili yako. Kutoka kwenye terminali, pitisha msimbo wa nchi wa herufi mbili: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` huweka Melbourne katika °C hata wakati lugha ya mfumo wako ni Kiingereza cha Marekani. Bila nchi iliyohifadhiwa, vipimo hufuata nchi huduma ya hali ya hewa inayoripoti, kisha lugha na miundo ya mfumo wako.

### Betri

`Super + Ctrl + Alt + B`

![Taarifa inayoonyesha asilimia ya betri, muda hadi kujaa, na matumizi ya nishati](images/notice-battery.webp)
