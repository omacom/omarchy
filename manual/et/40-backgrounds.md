# Taustad

Igale teemale on kaasa pandud oma taustade komplekt. Vajuta `Super + Ctrl + W`, et valida oma praeguse teema taustade vahel. Teema, millel pole ühtegi oma tausta, saab ühe, mis joonistatakse selle värvidest: Omarchy logo teema aktsendivärvis selle taustavärvil.

## Enda taustade lisamine

Lisataustu hoitakse teemade kaupa, nii et sinu lisatud taust ilmub ainult koos teemaga, millele sa selle lisasid. Lisamiseks:

1. Mine Omarchy menüüs (`Super + Space`) kohta _Paigalda > Stiil > Taust_. See avab kausta, kus hoitakse sinu praeguse teema taustu.
2. Vajuta `Super + Shift + F`, et käivitada teine failihaldur, leia oma taust üles ja kopeeri see sinna.
3. Vajuta `Super + Ctrl + W` ja see ongi valikute hulgas.

Enda tausta lisamine teemale, millel ühtegi polnud, asendab joonistatud logoga tausta.

Suure kogumiku lahedaid, hoolikalt valitud taustu leiad siit: [dharmx/walls](https://github.com/dharmx/walls).

## Videotaustad

Taustad võivad olla nii videod kui ka liikumatud pildid. Viska samasse kausta `mp4`, `m4v`, `mov`, `webm`, `mkv` või `avi` fail ja see ilmub piltide kõrvale.

Videoid mängib OWE taustapildimootor. See dekodeerib video üks kord kõigi monitoride jaoks, mängib selle heli läbi vaikimisi heliväljundi ja peatab taasesituse alati, kui miski seda näha ei saa. Videotaust kulutab ikkagi palju rohkem energiat kui liikumatu taust.

Lukustuskuva näitab videotaustast liikumatut kaadrit, samamoodi nagu see näitab animeeritud GIF-ist liikumatut kaadrit.

## Introd ja silmused

Teema saab liikumatule taustale anda kahte liiki kaaslasevideo. Kumbki neist ei ilmu taustavalijasse.

| | Intro | Silmus |
| --- | --- | --- |
| Mis see on | Lühike video, mis mängib ühe korra läbi ja naaseb siis liikumatu pildi juurde | Sama pildi rahulik versioon, mis liigub pidevalt edasi ja mida näidatakse liikumatu pildi asemel |
| Fail tausta `backgrounds/road.webp` jaoks | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Millal see mängib | Käivitamisel, sellisele teemale lülitumisel, kus see taust on valitud, ja selle tausta valimisel. Mitte teema värskendamisel. | Kogu aeg, intro järel, kui see olemas on. Akutoitel näidatakse selle asemel liikumatut pilti ja silmus tuleb tagasi, kui vooluvõrku ühendad. |

_Välimus > Animatsioonid välja_ valimine lülitab välja nii introd kui ka silmused ja Omarchy teeb seda virtuaalmasinas vaikimisi. Ainult introde väljalülitamiseks käivita `omarchy theme bg intro toggle`.
