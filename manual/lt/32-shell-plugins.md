# Apvalkalo papildiniai

Omarchy darbalaukis veikia kaip vienas ilgai veikiantis Quickshell procesas, vadinamas `omarchy-shell`, ir beveik viskas, ką matote ekrane, yra jame esantis papildinys. Juosta yra papildinys. Taip pat ir iš jos iškrentantys skydeliai, viso ekrano perdangos, tokios kaip jaustukų parinkiklis ir mainų srities tvarkytuvė, pats Omarchy meniu, užrakinimo ekranas, polkit dialogas ir foninės paslaugos, kurios stebi jūsų akumuliatorių ir naktį sušildo jūsų ekraną.

Tai ne tik įgyvendinimo detalė. Tai reiškia, kad galite išjungti darbalaukio dalis, jas pakeisti arba parašyti savas neliesdami nė vienos Omarchy šaltinio kodo eilutės.

Su Omarchy pridedami pirmosios šalies papildiniai yra `$OMARCHY_PATH/shell/plugins/`. Viskas, ką pridedate patys — jūsų eksperimentai ar kažkas, ką radote GitHub — yra `~/.config/omarchy/plugins/`. Abu aptinkami tuo pačiu būdu paleidimo metu, tačiau integruoti papildiniai gauna patikimas apvalkalo sąsajas, o trečiųjų šalių papildiniai gauna ribotą sąsają, apribotą jų pačių paslauga ir gyvavimo ciklu. Integruotų papildinių klonai išlaiko tik konkrečiam šaltiniui būtiną konfigūraciją ir UI iškvietimus, reikalingus pradiniam elgesiui.

## Kaip pamatyti, ką turite

```
omarchy plugin list
```

Tai išspausdina kiekvieną aptiktą papildinį su jo id, ar jis įjungtas, ar jis yra pirmosios šalies, ar trečiosios šalies, jo rūšimis ir rodomu pavadinimu. Pridėkite `--json`, jei perduodate tai kažkam kitam.

Papildinių id yra suskirstyti į vardų erdves. Visi integruoti prasideda `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — ir ta vardų erdvė yra rezervuota, todėl trečiosios šalies papildinys jos niekada negali užimti.

## Jų įjungimas ir išjungimas

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Arba naudokite meniu: _Nustatymai > Papildiniai_ turi Įjungti, Išjungti, Pridėti, Klonuoti ir Pašalinti, kiekvieną su parinkikliu, kuriame siūlomi tik tam veiksmui tinkami papildiniai.

Įjungimo būsena saugoma `~/.config/omarchy/shell.json`, ir taisyklė šiek tiek skiriasi dviem papildinių rūšims. Trečiosios šalies papildinys yra įjungtas lygiai tada, kai jo id kažkur atsiranda tame faile — kaip juostos išdėstymo įrašas, kaip įrašas `plugins[]` arba kaip `bar.id`. Pirmosios šalies papildiniams, kurie nėra juostos valdikliai, yra atvirkščiai: jie įjungti pagal numatytuosius nustatymus ir išsijungia tik tada, kai yra išvardyti `disabledPlugins[]`.

Visos juostos papildinys išjungtos būsenos apskritai neturi. Visada yra lygiai viena juosta, todėl ją pakeičiate įjungdami kitą. Juostos valdiklių išdėstymas aprašytas [viršutinėje juostoje](05-the-top-bar.md).

## Papildinio pridėjimas iš git

Trečiosios šalies papildinys yra tiesiog git saugykla su `manifest.json` jos šaknyje.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Prieš ką nors darydamas, jis jums tiesiai pasako, kad papildiniai veikia kaip savavališkas, neizoliuotas kodas jūsų ilgai veikiančiame apvalkalo procese, parodo jums URL ir paprašo patvirtinti. Vertinkite tai rimtai. Trečiųjų šalių papildinių sąsaja tiesiogiai neatskleidžia autentifikavimo paslaugų, o pakaitinė juosta gauna tik ribotas galimybes sukonfigūruotai neautentifikavimo UI. Vaizdiniai papildiniai vis tiek dalijasi apvalkalo QML scena ir gali pereiti įprastus tėvinius objektus, o visas papildinių kodas veikia su viskuo, ką gali pasiekti jūsų naudotojo paskyra. Autentifikavimo būsena apsaugota atskirai, laikant tas paslaugas už pasiekiamo pagrindinio objekto grafo ribų. Pridėkite tik tas saugyklas, kurias esate pasirengę paleisti, ir perskaitykite jas prieš įjungdami.

Pakaitinė juosta gali atvaizduoti įdiegtus valdiklius, tačiau su paslaugomis susietų trečiųjų šalių valdiklių funkcionalumas ten gali būti sumažintas, nes juostai neleidžiama prašyti kito papildinio gyvo paslaugos objekto. Grįžkite prie integruotos `omarchy.bar`, jei tokiam valdikliui reikia jo papildomos paslaugos.

Tada jis klonuoja saugyklą į parengimo katalogą, patikrina manifestą, atsisako diegti, jei kitas papildinys jau naudoja tą id, ir perkelia ją į `~/.config/omarchy/plugins/<id>/`. Be `--enable` jis paklausia, ar norite jį įjungti dabar, ir galite pasakyti ne ir pirmiausia perskaityti kodą. Norėdami nurodyti, kur eis juostos valdiklis, nurodykite jo vietą — `--section tray`, `--index 2` arba `--before`/`--after` kitą valdiklį — tai įjungs jį būtent ten, be jokių klausimų. Jis niekada nepaleidžia nieko iš papildinio, niekada nevykdo diegimo kabliuko ir niekada neprašo sudo — jis klonuoja failus, patikrina manifestą ir per IPC apverčia bitą.

Atnaujinimas yra tos pačios darbo kopijos greitasis pritraukimas į priekį:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Be id jis atnaujina kiekvieną jūsų turimą git valdomą papildinį. Jis parodo jums skirtumus prieš juos pritaikydamas, atsisako atnaujinti, jei turite vietinių pakeitimų, pro kuriuos negali greitai judėti į priekį, ir atsuka atgal, jei nauja revizija nepraeina patikros.

```
omarchy plugin remove acme.weather
```

Pašalinimas pirmiausia išjungia papildinį, tada jį ištrina, jei tai git darbo kopija (saugykla vis tiek yra pirminėje vietoje), arba atsieja jį, jei tai simbolinė nuoroda. Rankomis sukurtas papildinio aplankas be git saugyklos perkeliamas į laiko žyma pažymėtą atsarginę kopiją papildinių kataloge, užuot buvęs ištrintas visiškai.

## Integruoto papildinio klonavimas norint jį modifikuoti

Tai mano mėgstamiausia dalis. Jei norite pakeisti, kaip elgiasi integruotas valdiklis, neredaguokite failų po `$OMARCHY_PATH` — jie priklauso paketui ir kitas atnaujinimas juos perrašys. Vietoj to klonuokite jį:

```
omarchy plugin clone omarchy.clock
```

Tai nukopijuoja visą papildinį į `~/.config/omarchy/plugins/dhh.clock` (jūsų naudotojo vardą, ne mano), pervadina jį į "Mano laikrodis", įjungia jį ir perjungia apvalkalą nuo integruoto prie jūsų kopijos — išlaikydamas esamo juostos valdiklio padėtį ir nustatymus. Pridėkite `--edit`, kad naują katalogą iš karto atidarytumėte savo `$EDITOR`, ką meniu _Nustatymai > Papildiniai > Klonuoti papildinį_ padaro už jus.

Naudotojo vardo priešdėlis išlaiko jūsų klono id kaip jūsų, todėl dalijantis juo jis nesusidurs su niekieno kito. Iškvietimai, atlikti pradiniam integruotam id, nukreipiami į jūsų kloną, todėl nieko, kas nurodė `omarchy.clock`, nereikia atnaujinti. O jei viską sugadinsite, `omarchy plugin remove dhh.clock` grąžins integruotąjį.

Išsaugojus failą bet kur po `~/.config/omarchy/plugins/`, papildinio kodas automatiškai įkeliamas iš naujo, todėl galite palikti redaktorių atidarytą ir stebėti, kaip jūsų pakeitimai įsigalioja.

## Savo kūrimas

Papildinys yra katalogas su `manifest.json` ir šiek tiek QML. Manifestas deklaruoja `schemaVersion: 1`, `id`, `name`, `version`, vieną ar kelias `kinds` ir `entryPoints` objektą, rodantį į QML failą kiekvienai rūšiai:

| Kind | What it is |
|------|------------|
| `bar-widget` | Komponentas, kurį aktyvi juosta gali įdėti į sekciją |
| `panel` | Nuolatinis arba iškviečiamas plaukiojantis langas |
| `overlay` | Viso ekrano perdanga |
| `menu` | Iškviečiamas meniu paviršius |
| `service` | Be sąsajos veikianti paslauga, veikianti kaip vienintelis egzempliorius |
| `bar` | Visa juosta, pakeičianti integruotąją |

Papildinys gali deklaruoti kelias rūšis vienu metu — medijos papildinys yra ir `service`, ir `bar-widget`. Juostos valdikliai gauna papildomą `barWidget` bloką su rodomu pavadinimu, kategorija, neprivalomu `defaultSection` ir `allowMultiple`, kuris nurodo, ar prasminga juostoje turėti daugiau nei vieną. Dauguma valdiklių nustato jį į `false`; skyrikliai ir indikatoriai nustato jį į `true`.

Prieš ką nors publikuodami, patikrinkite tai:

```
omarchy plugin validate ./my-plugin
```

Tai paleidžia tuos pačius patikrinimus, kuriuos apvalkalas atlieka įkėlimo metu: schemos versiją, privalomus laukus, id, kuris nėra rezervuotas, įėjimo taškus, kurie yra saugūs santykiniai keliai ir iš tikrųjų egzistuoja, įėjimo tašką kiekvienai rūšiai, kurią deklaravote, ir jokių simbolinių nuorodų niekur aplanko viduje.

Papildinių kūrimui žr. [apvalkalo žinyną](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) ir [pirmosios šalies papildinių katalogą](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Dalijimasis savuoju su pasauliu

Kai sukursite kažką, kas jums patinka, įdėkite tai į viešą git saugyklą. Tai visas platinimo mechanizmas — bet kas tada gali paleisti `omarchy plugin add` prieš jūsų URL ir turėti jį veikiantį per kelias sekundes.

Kad padėtumėte žmonėms jį iš tikrųjų rasti, įtraukite jį į [plugins.omarchy.org](https://plugins.omarchy.org). Tai Omarchy apvalkalo papildinių prekyvietė, ir tai pirmoji vieta, į kurią reikia žiūrėti, kai svarstote, ar kas nors jau sukūrė valdiklį, kurį ruošiatės rašyti. Peržiūrėkite ją prieš pradėdami!
