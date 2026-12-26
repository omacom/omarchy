# Fonai

Kiekviena tema pateikiama su savo fonų rinkiniu. Paspauskite `Super + Ctrl + W`, kad pasirinktumėte iš dabartinei temai skirtų fonų. Tema, kuri neturi savų fonų, gauna vieną, nupieštą pagal jos spalvas: Omarchy logotipą temos akcento spalva temos fono spalvoje.

## Kaip pridėti savo fonų

Papildomi fonai laikomi atskirai pagal temą, todėl pridėtasis bus rodomas tik su ta tema, prie kurios jį pridėjote. Norėdami pridėti foną:

1. Omarchy meniu (`Super + Space`) eikite į _Appearance > Background > Install_. Atsidarys aplankas, kuriame saugomi dabartinės temos fonai.
2. Paspauskite `Super + Shift + F`, kad paleistumėte kitą failų tvarkyklę, raskite savo foną ir nukopijuokite jį į tą aplanką.
3. Paspauskite `Super + Ctrl + W` ir jis atsidurs tarp pasirinkimų.

Pridėjus savo foną prie temos, kuri neturėjo nė vieno, nupieštasis logotipo fonas bus pakeistas.

Huge kruopščiai atrinktų šaunių fonų kolekciją rasite [dharmx/walls](https://github.com/dharmx/walls).

## Vaizdo fonai

Fonai gali būti ir vaizdo įrašai, ne tik nejudantys paveikslėliai. Įmeskite `mp4`, `m4v`, `mov`, `webm`, `mkv` arba `avi` failą į tą patį aplanką ir jis atsiras šalia paveikslėlių.

Vaizdo įrašus leidžia OWE ekrano fonų variklis. Jis dekoduoja vaizdo įrašą vieną kartą visiems monitoriams, groja jo garsą per numatytąją garso išvestį ir sustabdo atkūrimą, kai jo niekas nemato. Vaizdo fonas vis tiek eikvoja kur kas daugiau energijos nei nejudantis.

Užrakto ekranas rodo nejudantį vaizdo fono kadrą, lygiai kaip rodo nejudantį animuoto GIF kadrą.

## Įžangos ir ciklai

Tema nejudančiam fonui gali priskirti dviejų rūšių lydinčiuosius vaizdo įrašus. Nė vienas iš jų nerodomas fonų parinkiklyje.

| | Įžanga | Ciklas |
| --- | --- | --- |
| Kas tai | Trumpas vaizdo įrašas, paleidžiamas vieną kartą, o tada grįžtama prie nejudančio paveikslėlio | Rami to paties paveikslėlio versija, kuri nuolat juda ir yra rodoma vietoj nejudančio paveikslėlio |
| Failas, skirtas `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Kada leidžiama | Paleidžiant sistemą, perjungiant prie temos, kurioje pasirinktas tas fonas, ir pasirenkant tą foną. Ne atnaujinant temą. | Visą laiką, po įžangos, jei tokia yra. Veikiant nuo baterijos, vietoj jo rodomas nejudantis paveikslėlis, o ciklas sugrįžta įjungus maitinimą. |

Pasirinkus _Appearance > Animations Off_, išjungiamos ir įžangos, ir ciklai, o Omarchy tai pagal numatytuosius nustatymus daro virtualioje mašinoje. Norėdami išjungti tik įžangas, paleiskite `omarchy theme bg intro toggle`.
