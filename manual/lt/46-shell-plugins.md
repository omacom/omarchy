# Apvalkalo įskiepiai

Beveik viskas, ką matote Omarchy darbalaukyje, yra įskiepis: viršutinė juosta ir kiekvienas jos valdiklis, iš jos išsiskleidžiantys skydeliai, viso ekrano perdangos, tokios kaip jaustukų parinkiklis ir iškarpinės tvarkyklė, pats Omarchy meniu, užrakinimo ekranas ir foninės paslaugos, kurios stebi jūsų akumuliatorių ir naktį padaro jūsų ekrano spalvas šiltesnes. Jie visi veikia vienoje nuolat veikiančioje programoje, vadinamoje `omarchy-shell`, sukurtoje naudojant Quickshell.

Tai jums svarbu, nes tai reiškia, kad galite išjungti darbalaukio dalis, pakeisti jas kitomis, pridėti kitų žmonių sukurtų arba parašyti savų, neliesdami nė vienos Omarchy šaltinio kodo eilutės.

Yra dvi rūšys:

- **Integruoti įskiepiai** pateikiami kartu su Omarchy ir yra `$OMARCHY_PATH/shell/plugins/`. Jų id visi prasideda `omarchy.`, pavyzdžiui, `omarchy.clock`, `omarchy.network` ir `omarchy.notifications`. Šis priešdėlis yra rezervuotas, todėl niekieno kito įskiepis negali jo naudoti.
- **Trečiųjų šalių įskiepiai** yra viskas, ką pridedate patys: jūsų pačių eksperimentai arba kažkas, ką radote internete. Jie yra `~/.config/omarchy/plugins/` ir apvalkalą mato labiau ribotai nei integruoti įskiepiai.

## Kaip pamatyti, ką turite

```
omarchy plugin list
```

Tai parodo kiekvieną įskiepį su jo id, ar jis įjungtas, ar jis integruotas, ar trečiosios šalies, jo rūšimis ir rodomu pavadinimu. Pridėkite `--json`, jei išvestį perduodate kitai programai.

## Jų įjungimas ir išjungimas

Naudokite Omarchy meniu _Setup > Plugins_ (`Super + Space`), kuriame yra Enable, Disable, Add, Clone ir Remove, kiekvienas su parinkikliu, kuris siūlo tik tuos įskiepius, kurie tinka tam veiksmui. Arba iš terminalo:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Pati juosta yra įskiepis, neturintis išjungimo būsenos. Visada yra tiksliai viena juosta, todėl ją pakeičiate įjungdami kitą. Kur valdikliai yra juostoje, aptariama [skyriuje apie viršutinę juostą](09-the-top-bar.md).

## Kito žmogaus sukurto įskiepio pridėjimas

Pradėkite nuo [plugins.omarchy.org](https://plugins.omarchy.org) – Omarchy apvalkalo įskiepių prekyvietės. Trečiosios šalies įskiepis yra tiesiog git saugykla su `manifest.json` jos šaknyje, todėl tokį pridedate nurodydami jo URL per _Setup > Plugins > Add_ arba iš terminalo:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Prieš ką nors darydamas, jis parodo jums URL ir paprašo patvirtinti. Vertinkite tai rimtai: įskiepis yra neizoliuotas kodas, veikiantis jūsų darbalaukyje, su viskuo, ką gali pasiekti jūsų naudotojo paskyra. Omarchy saugo savo autentifikavimo paslaugas trečiųjų šalių įskiepiams nepasiekiamas, bet tai vienintelė siena. Pridėkite tik tas saugyklas, kurias esate pasirengę paleisti, ir perskaitykite jas prieš įjungdami.

Įskiepio pridėjimas tik nukopijuoja failus. Jis atsisiunčia saugyklą, patikrina, ar tai galiojantis įskiepis, atsisako, jei kitas įskiepis jau naudoja tą patį id, ir perkelia jį į `~/.config/omarchy/plugins/<id>/`. Jis niekada nepaleidžia nieko iš įskiepio, niekada nevykdo diegimo kabliuko ir niekada neprašo sudo. Be `--enable` jis paklausia, ar norite jį įjungti dabar, ir galite pasakyti „ne“ ir pirmiausia eiti perskaityti kodo.

Kad nurodytumėte, kur turi būti juostos valdiklis, nurodykite jo vietą: `--section tray`, `--index 2` arba `--before`/`--after` kitam valdikliui. Tai įjungia jį būtent ten, nieko neklausiant.

### Atnaujinimas

```
omarchy plugin update acme.weather
omarchy plugin update
```

Be id jis atnaujina kiekvieną įskiepį, kurį pridėjote iš git. Jis parodo jums skirtumus prieš juos pritaikydamas, atsisako atnaujinti, jei turite vietinių pakeitimų, pro kuriuos negali atlikti fast-forward, ir atšaukia pakeitimus, jei nauja versija nepraeina patikros.

### Pašalinimas

```
omarchy plugin remove acme.weather
```

Pašalinimas pirmiausia išjungia įskiepį, tada jį ištrina, jei jis atkeliavo iš git (saugykla vis dar yra internete), arba atsieja jį, jei tai simbolinė nuoroda. Rankomis sukurtas įskiepio aplankas be git saugyklos, užuot buvęs visiškai ištrintas, perkeliamas į atsarginę kopiją su laiko žyma įskiepių kataloge.

## Integruoto įskiepio klonavimas norint jį pakeisti

Tai mano mėgstamiausia dalis. Jei norite pakeisti, kaip elgiasi integruotas valdiklis, neredaguokite failų po `$OMARCHY_PATH`. Jie priklauso paketui, ir kitas atnaujinimas juos perrašys. Vietoj to jį klonuokite:

```
omarchy plugin clone omarchy.clock
```

Tai nukopijuoja visą įskiepį į `~/.config/omarchy/plugins/dhh.clock` (jūsų naudotojo vardas, ne mano), pervadina jį į „My Clock“, įjungia jį ir perjungia apvalkalą nuo integruoto įskiepio prie jūsų kopijos, išsaugodamas esamo juostos valdiklio padėtį ir nustatymus. Pridėkite `--edit`, kad naujas katalogas iš karto būtų atidarytas jūsų `$EDITOR`, ką meniu _Setup > Plugins > Clone_ padaro už jus.

Naudotojo vardo priešdėlis užtikrina, kad jūsų klono id liktų jūsų, todėl dalijantis juo nebus susidūrimo su niekieno kito. Viskas, kas nurodė į `omarchy.clock`, nukreipiama į jūsų kloną, todėl nieko kito atnaujinti nereikia. O jei viską sugadinsite, `omarchy plugin remove dhh.clock` sugrąžins integruotą įskiepį.

Išsaugojus failą bet kur po `~/.config/omarchy/plugins/`, įskiepis automatiškai įkeliamas iš naujo, todėl galite palikti redaktorių atidarytą ir stebėti, kaip atsiranda jūsų pakeitimai.

## Savo įskiepio rašymas

Įskiepis yra katalogas su `manifest.json` ir šiek tiek QML – kalba, kuria parašytos Quickshell sąsajos. Manifestas deklaruoja `schemaVersion: 1`, `id`, `name`, `version`, vieną ar kelias `kinds` ir `entryPoints` objektą, nurodantį į kiekvienos rūšies QML failą:

| Rūšis | Kas tai yra |
|------|------------|
| `bar-widget` | Komponentas, kurį aktyvi juosta gali įdėti į sekciją |
| `panel` | Nuolatinis arba iškviečiamas plūduriuojantis langas |
| `overlay` | Viso ekrano perdanga |
| `menu` | Iškviečiamas meniu paviršius |
| `service` | Fone veikiantis singletonas be vartotojo sąsajos |
| `bar` | Visa juosta, pakeičianti integruotąją |

Įskiepis gali deklaruoti kelias rūšis vienu metu: medijos įskiepis yra ir `service`, ir `bar-widget`. Juostos valdikliai gauna papildomą `barWidget` bloką su rodomu pavadinimu, kategorija, neprivalomu `defaultSection` ir `allowMultiple`, kuris nurodo, ar prasminga juostoje turėti daugiau nei vieną tokį valdiklį. Dauguma valdiklių jį nustato į `false`; tarpikliai ir indikatoriai jį nustato į `true`.

Prieš ką nors publikuodami, patikrinkite tai:

```
omarchy plugin validate ./my-plugin
```

Tai atlieka tas pačias patikras, kurias apvalkalas atlieka įkėlimo metu: schemos versiją, privalomus laukus, id, kuris nėra rezervuotas, įėjimo taškus, kurie yra saugūs santykiniai keliai ir iš tikrųjų egzistuoja, įėjimo tašką kiekvienai jūsų nurodytai rūšiai ir tai, kad aplanke niekur nėra simbolinių nuorodų.

Įskiepių kūrimui žr. [apvalkalo žinyną](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) ir [pirmosios šalies įskiepių katalogą](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Ką trečiųjų šalių įskiepiai gali ir ko negali

- Trečiosios šalies įskiepis gauna sąsają, kurios apimtis ribojama iki jo paties paslaugos ir gyvavimo ciklo, be tiesioginės prieigos prie autentifikavimo paslaugų. Vizualiniai įskiepiai vis tiek bendrina apvalkalo QML sceną, o visas įskiepių kodas veikia su viskuo, ką gali pasiekti jūsų naudotojo paskyra.
- Integruoto įskiepio klonas išsaugo tik tas konfigūracijos ir UI iškvietas, kurių reikėjo jo originalui.
- Pakeičianti juosta gali rodyti įdiegtus valdiklius, bet trečiosios šalies valdiklis, priklausantis nuo savo foninės paslaugos, ten gali turėti ribotą funkcionalumą, nes juostai neleidžiama prašyti kito įskiepio veikiančios paslaugos. Jei tokiam valdikliui reikia jo lydinčiosios paslaugos, grįžkite prie integruotos `omarchy.bar`.

### Kaip saugoma įjungimo būsena

Įjungimo būsena saugoma `~/.config/omarchy/shell.json`. Trečiosios šalies įskiepis yra įjungtas tiksliai tada, kai jo id kur nors atsiranda tame faile: kaip juostos išdėstymo įrašas, kaip įrašas `plugins[]` arba kaip `bar.id`. Su integruotais įskiepiais, kurie nėra juostos valdikliai, yra atvirkščiai: jie pagal numatytuosius nustatymus yra įjungti ir išjungiami tik tada, kai yra išvardyti `disabledPlugins[]`.

## Dalijimasis savuoju su pasauliu

Kai sukursite ką nors, kas jums patinka, įdėkite tai į viešą git saugyklą. Tai visas platinimo mechanizmas: tada bet kas gali paleisti `omarchy plugin add` su jūsų URL ir per kelias sekundes turėti jį veikiantį.

Kad žmonės iš tikrųjų galėtų jį rasti, įtraukite jį į sąrašą [plugins.omarchy.org](https://plugins.omarchy.org). Tai taip pat pirmoji vieta, kur verta pažiūrėti, kai svarstote, ar kas nors jau sukūrė valdiklį, kurį ketinate rašyti. Peržvelkite ją prieš pradėdami!
