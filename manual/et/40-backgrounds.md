# Taustapildid

Iga teemaga on kaasas oma taustapiltide komplekt. Vajuta `Super + Ctrl + W`, et valida praeguse teema taustapiltide vahel. Teema, millel pole oma taustapilte, saab ühe, mis joonistatakse selle värvidest: Omarchy logo teema aktsentvärviga selle taustavärvil.

## Oma taustapildi lisamine

Lisataustapilte hoitakse teema kaupa, nii et lisatu ilmub ainult koos teemaga, millele sa selle lisasid. Lisamiseks:

1. Mine Omarchy menüüs (`Super + Space`) kohta _Välimus > Taustapilt > Installi_. See avab kausta, kus hoitakse sinu praeguse teema taustapilte.
2. Vajuta `Super + Shift + F`, et käivitada teine failihaldur, leia oma taustapilt ja kopeeri see sinna.
3. Vajuta `Super + Ctrl + W` ja see on valikute hulgas.

Oma taustapildi lisamine teemale, millel varem ühtegi polnud, asendab joonistatud logoga taustapildi.

Hiiglasliku valiku lahedaid kureeritud taustapilte leiad kogust [dharmx/walls](https://github.com/dharmx/walls).

## Videotaustapildid

Taustapildid võivad olla nii videod kui ka liikumatud pildid. Pane samasse kausta `mp4`, `m4v`, `mov`, `webm`, `mkv` või `avi` fail ja see ilmub piltide kõrvale.

Videoid mängib OWE taustapildimootor. See dekodeerib video üks kord kõigi monitoride jaoks, mängib selle heli vaikeheliväljundi kaudu ja peatab taasesituse iga kord, kui seda pole kuskil näha. Videotaustapilt kulutab ikkagi palju rohkem energiat kui liikumatu taustapilt.

Lukustusekraan näitab videotaustapildist liikumatut kaadrit, samamoodi nagu see näitab animeeritud GIF-ist liikumatut kaadrit.

## Sissejuhatused ja kordused

Teema võib anda liikumatu taustapildi juurde kahte liiki kaaslasevideot. Kumbki ei ilmu taustapildivalijasse.

| | Sissejuhatus | Kordus |
| --- | --- | --- |
| Mis see on | Lühike video, mis mängib ühe korra ja naaseb seejärel liikumatu pildi juurde | Sama pildi rahulik liikuv versioon, mida näidatakse liikumatu pildi asemel |
| Fail asukohaga `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Millal see mängib | Käivitamisel, kui vahetad teema vastu, kus see taustapilt on valitud, ja kui valid selle taustapildi. Mitte teema värskendamisel. | Kogu aeg, pärast sissejuhatust, kui see on olemas. Aku peal näidatakse selle asemel liikumatut pilti ja kordus tuleb tagasi, kui toite ühendad. |

_Välimus > Animatsioonid välja_ valimine lülitab välja nii sissejuhatused kui ka kordused ja Omarchy teeb seda virtuaalmasinas vaikimisi. Ainult sissejuhatuste väljalülitamiseks käivita `omarchy theme bg intro toggle`.
