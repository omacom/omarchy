# Arifa na Taarifa

Arifa kutoka kwa programu na kutoka kwa Omarchy yenyewe hutua kwenye kona ya juu kulia ya skrini iliyolengwa. Taarifa ni arifa unazoomba kwa kifunguo cha mkato: tarehe na saa, hali ya betri, na hali ya hewa ya sasa.

## Arifa

Arifa kutoka kwa programu au tovuti moja hurundikana kuwa rundo, ili chaneli ya Slack yenye maneno mengi isisukume hitilafu ya ujenzi wako kutoka kwenye skrini. Elea juu ya rundo ili kulitawanya; hakuna kipya kinachoteleza chini ya kielekezi chako unaposoma. Bofya kadi ili kuruka hadi ilipotoka. Bofya kulia, bofya katikati, au bonyeza ✕ ili kuiondoa.

Kadi hutoa kile zinachobeba: _Nakili msimbo_ kwa misimbo ya uthibitishaji (inayowekwa nje ya [historia ya ubao wa kunakili](11-unified-clipboard-history.md) na kufutwa baada ya dakika moja), pamoja na vitufe vyovyote ambavyo programu hutoa. Viungo katika maandishi ya arifa hufunguka vinapobofywa.

### Vifunguo vya mkato vya arifa

| Kifunguo cha mkato | Kazi |
| --- | --- |
| `Super + ,` | Ondoa arifa mpya zaidi, au fungua inachoelekeza inapotoa chaguo hilo |
| `Super + Alt + ,` | Ondoa ya mwisho tu |
| `Super + Shift + ,` | Ziondoe zote |
| `Super + Shift + Alt + ,` | Fungua historia |
| `Super + Ctrl + ,` | Dhibiti arifa kwa kibodi |
| `Super + Ctrl + Alt + ,` | Nyamazisha arifa, au acha kuzinyamazisha |

`Super + Ctrl + ,` hukuwezesha kutumia arifa bila kipanya. Arifa mpya zaidi huchaguliwa na vitufe vyake kupewa nambari: bonyeza nambari ili kutumia kimoja, `Return` ili kubofya arifa, `↑` na `↓` ili kusogea kati ya arifa, `Delete` ili kuondoa moja, na `Esc` ili kuirudisha kibodi. Pia huachia yenyewe baada ya sekunde chache za kutotumika.

### Kunyamazisha arifa

`Super + Ctrl + Alt + ,` hunyamazisha arifa (usinisumbue). Hakuna kinachojitokeza ikiwa imewashwa, na kiashiria cha kengele kilichokatwa hukaa kwenye upau wa juu ili kukukumbusha kwa nini eneo-kazi limekuwa kimya. Pia kiko chini ya _Trigger > Toggle_ katika menyu ya Omarchy, pamoja na [vigeuza](16-toggles-idle-screensaver.md) vingine.

Aina tatu za ujumbe bado hupita: uthibitishaji wa Omarchy yenyewe kwa jambo ulilofanya hivi punde ("Mandhari imebadilika", "Picha ya skrini imehifadhiwa"), arifa muhimu zinazotumwa kutoka kwenye mstari wa amri, na misimbo ya uthibitishaji. Programu za mazungumzo zinazoweka kila kitu kama muhimu ili kulazimisha njia ya kuja mbele yako hazistahili.

Arifa huzuiwa kwa njia hiyo hiyo wakati dirisha liko katika skrini nzima kwenye skrini hiyo, ili mchezo au video isikatishwe.

Hakuna kinachopotea, hata hivyo. Rudisha chache za mwisho kwenye skrini, zimezuiwa au la, kwa `Super + Shift + Alt + ,`. Historia huhifadhiwa kwa siku moja.

## Taarifa za vifunguo vya mkato

### Tarehe na Saa

`Super + Ctrl + Alt + T`

![Taarifa inayoonyesha siku, saa, tarehe, na nambari ya wiki](images/notice-datetime.webp)

### Hali ya hewa

`Super + Ctrl + Alt + W`

![Taarifa ya hali ya hewa yenye halijoto ya sasa, upepo, unyevu, na utabiri wa siku tatu](images/notice-weather.webp)

Mahali hugunduliwa kutoka kwa anwani yako ya IP, ambayo kwa kawaida huwa karibu vya kutosha, lakini si mara zote. Unaweza kuipachika kwa `omarchy weather location --set Malibu`, au kuwa sahihi kuhusu hilo kwa kuongeza viwianishi: `omarchy weather location --set Malibu 34.0259,-118.7798`. Endesha `omarchy weather location` peke yake ili kuona inakodhani uko, na `--clear` ili kurudi kwenye ugunduzi wa kiotomatiki.

Vipimo (°C au °F) hufuata nchi ya mahali palipopachikwa wakati moja imehifadhiwa, na kuchagua pendekezo la utafutaji huhifadhi nchi yake kwa ajili yako. Kutoka kwenye terminali, pitisha msimbo wa nchi wa herufi mbili: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` huweka Melbourne katika °C hata wakati lugha ya mfumo wako ni Kiingereza cha Marekani. Bila nchi iliyohifadhiwa, vipimo hufuata nchi ambayo huduma ya hali ya hewa huripoti, kisha lugha na miundo ya mfumo wako.

### Betri

`Super + Ctrl + Alt + B`

![Taarifa inayoonyesha asilimia ya betri, muda hadi kujaa, na matumizi ya nguvu](images/notice-battery.webp)
