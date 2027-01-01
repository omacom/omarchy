# Apvalkalo įskiepiai

Beveik viskas, ką matote Omarchy darbalaukyje, yra įskiepis: viršutinė juosta ir kiekvienas joje esantis valdiklis, iš jos iškrentantys skydeliai, viso ekrano perdangos, pavyzdžiui, jaustukų parinkiklis ir iškarpinės tvarkyklė, pats Omarchy meniu, užrakinimo ekranas ir foninės paslaugos, kurios stebi jūsų akumuliatorių ir naktį padaro jūsų ekraną šiltesnį. Jie visi veikia vienoje ilgai veikiančioje programoje, vadinamoje `omarchy-shell`, sukurtoje naudojant Quickshell.

Tai jums svarbu, nes tai reiškia, kad galite išjungti darbalaukio dalis, pakeisti jas kitomis, pridėti kitų žmonių sukurtų arba parašyti savų, neliesdami nė vienos Omarchy šaltinio eilutės.

Yra dvi rūšys:

- **Integruoti įskiepiai** pateikiami kartu su Omarchy ir yra `$OMARCHY_PATH/shell/plugins/`. Jų id visi prasideda `omarchy.`, pavyzdžiui, `omarchy.clock`, `omarchy.network` ir `omarchy.notifications`. Šis priešdėlis yra rezervuotas, todėl niekieno kito įskiepis negali jo užimti.
- **Trečiųjų šalių įskiepiai** yra viskas, ką pridedate patys – jūsų pačių eksperimentai arba kažkas, ką radote internete. Jie yra `~/.config/omarchy/plugins/` ir gauna ribotesnį apvalkalo vaizdą nei integruotieji.

## Ką turite

```
omarchy plugin list
```

Tai išspausdina kiekvieną įskiepį su jo id, ar jis įjungtas, ar jis integruotas, ar trečiosios šalies, jo rūšimis ir rodomu pavadinimu. Pridėkite `--json`, jei perduodate tai kam nors kitam.

## Įjungimas ir išjungimas

Naudokite Omarchy meniu (`Super + Space`) esantį _Setup > Plugins_, kuriame yra Enable, Disable, Add, Clone ir Remove, kiekvienas su parinkikliu, kuris siūlo tik tuos įskiepius, kurie tinka tam veiksmui. Arba iš terminalo:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Pati juosta yra įskiepis be išjungtos būsenos. Visada yra lygiai viena juosta, todėl ją pakeičiate įjungdami kitą. Kur valdikliai yra juostoje, aprašyta [viršutinėje juostoje](09-the-top-bar.md).

Omarchy darbalaukio autorizavimo raginimams (Polkit) reikia užrakinimo ekrano, kad būtų patvirtinta, jog esate atrakinti. Jei išjungsite `omarchy.lock` be veikiančio pakaitalo, darbalaukis atmes užklausas nerodydamas raginimo, net kai naudojatės darbalaukiu. Paleiskite `omarchy plugin enable omarchy.lock` ir pakartokite veiksmą. Tai nekeičia, kaip terminale veikia `sudo`.

## Kieno nors kito sukurto įskiepio pridėjimas

Pradėkite nuo [plugins.omarchy.org](https://plugins.omarchy.org) – Omarchy apvalkalo įskiepių prekyvietės. Trečiosios šalies įskiepis tėra git saugykla su `manifest.json` jos šaknyje, todėl tokį pridedate nurodydami jo URL, naudodami _Setup > Plugins > Add_ arba terminalą:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Prieš ką nors darydamas, jis parodo jums URL ir paprašo patvirtinti. Vertinkite tai rimtai: įskiepis yra neizoliuotas kodas, veikiantis jūsų darbalaukyje, su viskuo, ką gali pasiekti jūsų naudotojo paskyra. Omarchy savo autentifikavimo paslaugas laiko trečiųjų šalių įskiepiams nepasiekiamas, bet tai vienintelė siena. Pridėkite tik tas saugyklas, kurias esate pasirengę paleisti, ir perskaitykite jas prieš įjungdami.

Įskiepio pridėjimas tik nukopijuoja failus. Jis atsisiunčia saugyklą, patikrina, ar tai galiojantis įskiepis, atsisako, jei kitas įskiepis jau naudoja tą patį id, ir perkelia jį į `~/.config/omarchy/plugins/<id>/`. Jis niekada nieko iš įskiepio nepaleidžia, niekada nevykdo diegimo kablio ir niekada neprašo sudo. Be `--enable` jis paklausia, ar norite jį įjungti dabar, ir galite pasakyti ne ir pirmiausia eiti perskaityti kodo.

Norėdami nurodyti, kur turi būti juostos valdiklis, pateikite jam vietą: `--section tray`, `--index 2` arba `--before`/`--after` kitą valdiklį. Tai įjungia jį būtent ten, neklausdamas.

### Atnaujinimas

```
omarchy plugin update acme.weather
omarchy plugin update
```

Nenurodžius id, atnaujinami visi įskiepiai, kuriuos pridėjote iš git. Jis parodo jums skirtumus prieš juos pritaikydamas ir atsisako atnaujinimų, kurie perrašytų vietinius pakeitimus ar ignoruojamus failus. Jis patikrina atnaujinimą kartu su visais išsaugotais vietiniais pakeitimais prieš keisdamas įdiegtą kopiją. Jei patikrinimas nepavyksta, įdiegta versija ir vietiniai pakeitimai lieka tokie, kokie buvo.

### Pašalinimas

```
omarchy plugin remove acme.weather
```

Pašalinimas pirmiausia išjungia įskiepį, tada jį ištrina, jei jis atkeliavo iš git (saugykla vis dar yra internete), arba atsieja jį, jei tai simbolinė nuoroda. Rankomis sukurtas įskiepio aplankas be git saugyklos perkeliamas į atsarginę kopiją su laiko žyma įskiepių kataloge, užuot buvęs ištrintas visiškai.

## Integruoto įskiepio klonavimas norint jį modifikuoti

Tai mano mėgstamiausia dalis. Jei norite pakeisti, kaip elgiasi integruotas valdiklis, neredaguokite failų, esančių `$OMARCHY_PATH`. Tie priklauso paketui ir kitas atnaujinimas juos perrašys. Vietoj to jį klonuokite:

```
omarchy plugin clone omarchy.clock
```

Tai nukopijuoja visą įskiepį į `~/.config/omarchy/plugins/dhh.clock` (jūsų naudotojo vardas, ne mano), pervadina jį į „My Clock“, įjungia jį ir perjungia apvalkalą nuo integruotojo prie jūsų kopijos, išsaugodamas esamo juostos valdiklio padėtį ir nustatymus. Pridėkite `--edit`, kad naujas katalogas iškart būtų atidarytas jūsų `$EDITOR`, ką meniu _Setup > Plugins > Clone_ daro už jus.

Naudotojo vardo priešdėlis išlaiko jūsų klono id kaip jūsų, todėl juo dalijantis jis nesusiduria su niekieno kito. Viskas, kas nurodė `omarchy.clock`, nukreipiama į jūsų kloną, todėl nieko kito atnaujinti nereikia. O jei jį sugadinsite, `omarchy plugin remove dhh.clock` grąžina integruotąjį.

Failo įrašymas bet kur `~/.config/omarchy/plugins/` automatiškai iš naujo įkelia įskiepį, todėl galite palikti redaktorių atvirą ir stebėti, kaip jūsų pakeitimai įsigalioja.

## Savojo rašymas

Įskiepis yra katalogas su `manifest.json` ir šiek tiek QML – kalba, kuria parašytos Quickshell sąsajos. Manifestas deklaruoja `schemaVersion: 1`, `id`, `name`, `version`, vieną ar daugiau `kinds` ir `entryPoints` objektą, nurodantį QML failą kiekvienai rūšiai:

| Rūšis | Kas tai yra |
|------|------------|
| `bar-widget` | Komponentas, kurį aktyvi juosta gali įdėti į skyrių |
| `panel` | Nuolatinis arba iškviečiamas plaukiojantis langas |
| `overlay` | Viso ekrano perdanga |
| `menu` | Iškviečiamas meniu paviršius |
| `service` | Pasyvi vienintelė paslauga be UI |
| `bar` | Visa juosta, pakeičianti integruotąją |

Įskiepis gali vienu metu deklaruoti kelias rūšis: medijos įskiepis yra ir `service`, ir `bar-widget`. Juostos valdikliai gauna papildomą `barWidget` bloką su rodomu pavadinimu, kategorija, neprivalomu `defaultSection` ir `allowMultiple`, kuris nurodo, ar prasminga juostoje turėti daugiau nei vieną. Dauguma valdiklių nustato jį į `false`; skirtukai ir indikatoriai nustato jį į `true`.

Prieš ką nors publikuodami, patikrinkite tai:

```
omarchy plugin validate ./my-plugin
```

Tai paleidžia tuos pačius patikrinimus, kuriuos apvalkalas atlieka įkėlimo metu: schemos versiją, privalomus laukus, id, kuris nėra rezervuotas, įėjimo taškus, kurie yra saugūs santykiniai keliai ir iš tikrųjų egzistuoja, įėjimo tašką kiekvienai rūšiai, kurią nurodėte, ir jokių simbolinių nuorodų niekur aplanke.

Įskiepių kūrimui žr. [apvalkalo žinyną](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) ir [pirmosios šalies įskiepių katalogą](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Ką trečiųjų šalių įskiepiai gali ir ko negali daryti

- Trečiosios šalies įskiepis gauna sąsają, apribotą jo paties paslauga ir gyvavimo ciklu, be tiesioginės prieigos prie autentifikavimo paslaugų. Vaizdiniai įskiepiai vis tiek dalijasi apvalkalo QML scena, o visas įskiepių kodas veikia su viskuo, ką gali pasiekti jūsų naudotojo paskyra.
- Integruoto įskiepio klonas išsaugo tik konfigūraciją ir UI iškvietimus, kurių reikėjo jo originalui.
- Pakaitinė juosta gali rodyti įdiegtus valdiklius, bet trečiosios šalies valdiklis, priklausantis nuo savo paties foninės paslaugos, ten gali turėti sumažintą funkcionalumą, nes juostai neleidžiama prašyti kito įskiepio gyvos paslaugos. Grįžkite prie integruotos `omarchy.bar`, jei tokiam valdikliui reikia jo papildomos paslaugos.

### Kaip saugoma įjungimo būsena

Įjungimo būsena yra `~/.config/omarchy/shell.json`. Trečiosios šalies įskiepis įjungtas tiksliai tada, kai jo id kur nors atsiranda tame faile: kaip juostos išdėstymo įrašas, kaip įrašas `plugins[]` arba kaip `bar.id`. Su integruotais įskiepiais, kurie nėra juostos valdikliai, yra atvirkščiai: jie įjungti pagal numatytuosius nustatymus ir išsijungia tik būdami išvardyti `disabledPlugins[]`.

## Dalijimasis savuoju su pasauliu

Kai sukursite ką nors, kas jums patinka, įdėkite tai į viešą git saugyklą. Tai visas platinimo mechanizmas: tada bet kas gali paleisti `omarchy plugin add` su jūsų URL ir per kelias sekundes tai turėti veikiant.

Kad žmonės iš tikrųjų galėtų jį rasti, įtraukite jį į [plugins.omarchy.org](https://plugins.omarchy.org) sąrašą. Tai taip pat pirmoji vieta, kur reikia pažiūrėti, kai svarstote, ar kas nors jau sukūrė valdiklį, kurį ruošiatės rašyti. Peržiūrėkite jį prieš pradėdami!
