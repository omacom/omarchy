# Apvalkalo papildiniai

Beveik viskas, ką matote Omarchy darbalaukyje, yra papildinys: viršutinė juosta ir kiekvienas joje esantis valdiklis, iš jos išskleidžiami skydeliai, viso ekrano perdangos, pavyzdžiui, jaustukų parinkiklis ir iškarpinės tvarkytuvė, pats Omarchy meniu, užrakinimo ekranas ir foninės tarnybos, kurios stebi jūsų akumuliatorių ir šildo ekraną naktį. Visa tai veikia vienoje ilgai veikiančioje programoje, pavadintoje `omarchy-shell`, sukurtoje naudojant Quickshell.

Tai jums svarbu, nes tai reiškia, kad galite išjungti darbalaukio dalis, jas pakeisti kitomis, pridėti kitų žmonių sukurtų papildinių arba parašyti savų, neliesdami nė vienos Omarchy pradinio kodo eilutės.

Yra dvi rūšys:

- **Integruoti papildiniai** pateikiami kartu su Omarchy ir yra `$OMARCHY_PATH/shell/plugins/`. Jų id visi prasideda `omarchy.`, pavyzdžiui, `omarchy.clock`, `omarchy.network` ir `omarchy.notifications`. Tas priešdėlis yra rezervuotas, todėl niekieno kito papildinys negali jo užimti.
- **Trečiųjų šalių papildiniai** yra viskas, ką pridedate patys, savo eksperimentai arba kažkas, ką radote internete. Jie yra `~/.config/omarchy/plugins/` ir apvalkalą mato labiau ribotai nei integruotieji.

## Kaip pamatyti, ką turite

```
omarchy plugin list
```

Tai išspausdina kiekvieną papildinį kartu su jo id, ar jis įjungtas, ar jis integruotas, ar trečiosios šalies, jo rūšimis ir rodomu pavadinimu. Pridėkite `--json`, jei perduodate tai kam nors kitam.

## Jų įjungimas ir išjungimas

Naudokite _Nustatymai > Papildiniai_ Omarchy meniu (`Super + Space`), kuriame yra Įjungti, Išjungti, Pridėti, Klonuoti ir Pašalinti, kiekvienas su parinkikliu, kuris siūlo tik tuos papildinius, kurie tinka tam veiksmui. Arba iš terminalo:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Pati juosta yra papildinys be išjungtos būsenos. Visada yra lygiai viena juosta, todėl ją pakeičiate įjungdami kitą. Kur valdikliai yra juostoje, aprašyta [viršutinės juostos](09-the-top-bar.md) skyriuje.

## Kito sukurto papildinio pridėjimas

Pradėkite nuo [plugins.omarchy.org](https://plugins.omarchy.org) – Omarchy apvalkalo papildinių prekyvietės. Trečiosios šalies papildinys yra tiesiog git saugykla su `manifest.json` jos šaknyje, todėl tokį pridedate pagal jo URL, iš _Nustatymai > Papildiniai > Pridėti papildinį_ arba terminale:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Prieš ką nors darydamas, jis parodo jums URL ir paprašo patvirtinti. Vertinkite tai rimtai: papildinys yra neizoliuotas kodas, veikiantis jūsų darbalaukyje ir galintis pasiekti viską, ką gali pasiekti jūsų naudotojo paskyra. Omarchy saugo savo tapatybės nustatymo tarnybas trečiosios šalies papildiniui nepasiekiamas, bet tai vienintelė siena. Pridėkite tik tas saugyklas, kurias esate pasirengę paleisti, ir perskaitykite jas prieš įjungdami.

Papildinio pridėjimas tik nukopijuoja failus. Jis atsisiunčia saugyklą, patikrina, ar tai galiojantis papildinys, atsisako, jei kitas papildinys jau naudoja tą patį id, ir perkelia jį į `~/.config/omarchy/plugins/<id>/`. Jis niekada nepaleidžia nieko iš papildinio, niekada nevykdo diegimo kablio ir niekada neprašo sudo. Be `--enable` jis paklausia, ar norite jį įjungti dabar, ir galite pasakyti „ne“ ir pirmiausia eiti perskaityti kodo.

Norėdami nurodyti, kur juostoje turi būti valdiklis, pateikite jam išdėstymą: `--section tray`, `--index 2` arba `--before`/`--after` kito valdiklio. Tai įjungia jį būtent ten, neklausdamas.

### Atnaujinimas

```
omarchy plugin update acme.weather
omarchy plugin update
```

Be id jis atnaujina kiekvieną papildinį, kurį pridėjote iš git. Jis parodo jums skirtumus prieš juos pritaikydamas, atsisako atnaujinti, jei turite vietinių pakeitimų, kurių jis negali praleisti greitai persukdamas, ir atšaukia pakeitimus, jei nauja versija nepraeina patikros.

### Pašalinimas

```
omarchy plugin remove acme.weather
```

Pašalinimas pirmiausia išjungia papildinį, tada jį ištrina, jei jis atkeliavo iš git (saugykla vis dar yra internete), arba atsieja jį, jei tai simbolinė nuoroda. Rankomis sukurtas papildinio aplankas be git saugyklos perkeliamas į atsarginę kopiją su laiko žyma papildinių kataloge, užuot jį tiesiai ištrynus.

## Integruoto papildinio klonavimas norint jį keisti

Tai mano mėgstamiausia dalis. Jei norite pakeisti, kaip elgiasi integruotas valdiklis, neredaguokite failų po `$OMARCHY_PATH`. Jie priklauso paketui, ir kitas atnaujinimas juos perrašys. Vietoj to jį klonuokite:

```
omarchy plugin clone omarchy.clock
```

Tai nukopijuoja visą papildinį į `~/.config/omarchy/plugins/dhh.clock` (jūsų naudotojo vardas, ne mano), pervadina jį į „My Clock“, įjungia jį ir perjungia apvalkalą iš integruoto į jūsų kopiją, išsaugodamas esamo juostos valdiklio padėtį ir nustatymus. Pridėkite `--edit`, kad naują katalogą iš karto atidarytumėte savo `$EDITOR`, būtent tai už jus padaro meniu _Nustatymai > Papildiniai > Klonuoti papildinį_.

Naudotojo vardo priešdėlis išlaiko jūsų klono id jums priklausantį, todėl dalijantis juo nebus susidūrimo su niekieno kito. Viskas, kas nurodė į `omarchy.clock`, nukreipiama į jūsų kloną, todėl nieko kito atnaujinti nereikia. O jei viską sugadinsite, `omarchy plugin remove dhh.clock` grąžins integruotąjį.

Failo išsaugojimas bet kur po `~/.config/omarchy/plugins/` automatiškai iš naujo įkelia papildinį, todėl galite palikti redaktorių atidarytą ir stebėti, kaip jūsų pakeitimai įsigalioja.

## Savojo rašymas

Papildinys yra katalogas su `manifest.json` ir šiek tiek QML – kalba, kuria parašytos Quickshell sąsajos. Manifestas deklaruoja `schemaVersion: 1`, `id`, `name`, `version`, vieną ar daugiau `kinds` ir `entryPoints` objektą, nurodantį į QML failą kiekvienai rūšiai:

| Rūšis | Kas tai yra |
|------|------------|
| `bar-widget` | Komponentas, kurį aktyvi juosta gali įdėti į skyrių |
| `panel` | Nuolatinis arba iškviečiamas plūduriuojantis langas |
| `overlay` | Viso ekrano perdanga |
| `menu` | Iškviečiamas meniu paviršius |
| `service` | Viena foninė instancija be vartotojo sąsajos |
| `bar` | Visa juosta, pakeičianti integruotąją |

Papildinys gali deklaruoti kelias rūšis vienu metu: medijos papildinys yra ir `service`, ir `bar-widget`. Juostos valdikliai gauna papildomą `barWidget` bloką su rodomu pavadinimu, kategorija, neprivalomu `defaultSection` ir `allowMultiple`, kuris nurodo, ar prasminga juostoje turėti daugiau nei vieną tokį. Dauguma valdiklių jį nustato į `false`; tarpikliai ir indikatoriai jį nustato į `true`.

Prieš ką nors publikuodami, patikrinkite jį:

```
omarchy plugin validate ./my-plugin
```

Tai paleidžia tuos pačius patikrinimus, kuriuos apvalkalas atlieka įkėlimo metu: schemos versiją, privalomus laukus, ar id nėra rezervuotas, ar įėjimo taškai yra saugūs santykiniai keliai ir iš tikrųjų egzistuoja, ar kiekvienai nurodytai rūšiai yra įėjimo taškas, ir ar aplanko viduje niekur nėra simbolinių nuorodų.

Papildinių kūrimui žr. [apvalkalo žinyną](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) ir [pirmosios šalies papildinių katalogą](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Ką trečiųjų šalių papildiniai gali ir ko negali

- Trečiosios šalies papildinys gauna sąsają, apribotą jo paties tarnyba ir gyvavimo ciklu, be tiesioginės prieigos prie tapatybės nustatymo tarnybų. Vaizdiniai papildiniai vis tiek dalijasi apvalkalo QML scena, o visas papildinių kodas veikia galėdamas pasiekti viską, ką gali pasiekti jūsų naudotojo paskyra.
- Integruoto papildinio klonas išlaiko tik tas konfigūracijos ir vartotojo sąsajos iškvietas, kurių reikėjo jo originalui.
- Pakeičianti juosta gali rodyti įdiegtus valdiklius, bet trečiosios šalies valdiklis, priklausantis nuo savo foninės tarnybos, joje gali turėti sumažintą funkcionalumą, nes juostai neleidžiama prašyti kito papildinio veikiančios tarnybos. Grįžkite prie integruotos `omarchy.bar`, jei tokiam valdikliui reikia jo papildomos tarnybos.

### Kaip saugoma įjungimo būsena

Įjungimo būsena yra `~/.config/omarchy/shell.json`. Trečiosios šalies papildinys yra įjungtas būtent tada, kai jo id pasirodo kur nors tame faile: kaip juostos išdėstymo įrašas, kaip įrašas `plugins[]` arba kaip `bar.id`. Su integruotais papildiniais, kurie nėra juostos valdikliai, yra atvirkščiai: jie įjungti pagal numatytuosius nustatymus ir išsijungia tik tada, kai yra išvardyti `disabledPlugins[]`.

## Dalijimasis savuoju su pasauliu

Kai sukursite ką nors, kas jums patinka, įdėkite tai į viešą git saugyklą. Tai visas platinimo mechanizmas: tada bet kas gali paleisti `omarchy plugin add` su jūsų URL ir per kelias sekundes turėti jį veikiantį.

Kad žmonės iš tikrųjų galėtų jį rasti, įtraukite jį į [plugins.omarchy.org](https://plugins.omarchy.org). Tai taip pat pirmoji vieta, kur verta pasižiūrėti, kai svarstote, ar kas nors jau sukūrė valdiklį, kurį ruošiatės rašyti. Peržiūrėkite jį prieš pradėdami!
