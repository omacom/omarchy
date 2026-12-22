# Fonai

Kiekviena tema pateikiama su savo fonų rinkiniu. Paspauskite `Super + Ctrl + W`, kad pasirinktumėte iš dabartinės temos fonų. Tema, neturinti savo fonų, gauna vieną, nupieštą pagal jos spalvas: Omarchy logotipą temos akcento spalva jos fono spalvoje.

## Pridėti savo

Papildomi fonai laikomi pagal temas, todėl jūsų pridėtas rodomas tik su tema, prie kurios jį pridėjote. Norėdami pridėti:

1. Omarchy meniu (`Super + Space`) eikite į _Diegimas > Stilius > Fonas_. Tai atvers aplanką, kuriame saugomi dabartinės temos fonai.
2. Paspauskite `Super + Shift + F`, kad paleistumėte kitą failų tvarkyklę, suraskite savo foną ir nukopijuokite jį ten.
3. Paspauskite `Super + Ctrl + W` ir jis atsiras tarp pasirinkimų.

Pridėjus savąjį prie temos, kuri neturėjo nė vieno, jis pakeičia nupieštą logotipo foną.

Didžiulę smagių, atrinktų fonų kolekciją galite rasti [dharmx/walls](https://github.com/dharmx/walls).

## Vaizdo fonai

Fonai gali būti ne tik nejudantys paveikslėliai, bet ir vaizdo įrašai. Įdėkite `mp4`, `m4v`, `mov`, `webm`, `mkv` arba `avi` failą į tą patį aplanką ir jis atsiras šalia paveikslėlių.

Vaizdo įrašus leidžia OWE fono variklis. Jis vieną kartą išdekoduoja vaizdo įrašą visiems monitoriams, garsą leidžia per numatytąją garso išvestį ir sustabdo atkūrimą, kai jo niekas nemato. Vaizdo fonas vis tiek naudoja kur kas daugiau energijos nei nejudantis.

Užrakinimo ekrane rodomas nejudantis vaizdo fono kadras, lygiai taip pat, kaip rodomas nejudantis animuoto GIF kadras.

## Įžangos ir ciklai

Tema nejudančiam fonui gali suteikti dviejų rūšių lydinčius vaizdo įrašus. Nė vienas jų nerodomas fonų rinkiklyje.

| | Įžanga | Ciklas |
| --- | --- | --- |
| Kas tai | Trumpas vaizdo įrašas, kuris paleidžiamas vieną kartą, o tada grįžtama prie nejudančio paveikslėlio | Rami to paties paveikslėlio versija, kuri nuolat juda ir rodoma vietoj nejudančio paveikslėlio |
| Failas, skirtas `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Kada leidžiamas | Paleidžiant sistemą, perjungiant į temą, kurioje pasirinktas tas fonas, ir renkantis tą foną. Ne atnaujinant temą. | Visą laiką, po įžangos, jei tokia yra. Naudojant akumuliatorių, vietoj jo rodomas nejudantis paveikslėlis, o ciklas grįžta, kai įjungiate maitinimą. |

Pasirinkus _Išvaizda > Animacijos išjungtos_, išjungiamos ir įžangos, ir ciklai, o Omarchy tai pagal numatytuosius nustatymus daro virtualioje mašinoje. Norėdami išjungti tik įžangas, paleiskite `omarchy theme bg intro toggle`.
