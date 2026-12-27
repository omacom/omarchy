# Apvalka spraudņi

Gandrīz viss, ko redzat Omarchy darbvirsmā, ir spraudnis: augšējā josla un katrs sīkrīks tajā, paneļi, kas no tās izkrīt, pilnekrāna pārklājumi, piemēram, emocijzīmju atlasītājs un starpliktuves pārvaldnieks, pati Omarchy izvēlne, bloķēšanas ekrāns un fona pakalpojumi, kas uzrauga jūsu akumulatoru un naktī sasilda jūsu ekrānu. Tie visi darbojas vienā ilgstoši darbojošā programmā ar nosaukumu `omarchy-shell`, kas veidota uz Quickshell.

Tas jums ir svarīgi, jo tas nozīmē, ka varat izslēgt darbvirsmas daļas, aizstāt tās, pievienot citu cilvēku veidotus spraudņus vai rakstīt savus, nepieskaroties nevienai Omarchy pirmkoda rindai.

Ir divu veidu spraudņi:

- **Iebūvētie spraudņi** tiek piegādāti kopā ar Omarchy un atrodas `$OMARCHY_PATH/shell/plugins/`. To id visi sākas ar `omarchy.`, piemēram, `omarchy.clock`, `omarchy.network` un `omarchy.notifications`. Šis prefikss ir rezervēts, tāpēc neviens cits spraudnis nevar uz to pretendēt.
- **Trešo pušu spraudņi** ir viss, ko pievienojat paši, jūsu pašu eksperimenti vai kaut kas, ko atradāt tiešsaistē. Tie atrodas `~/.config/omarchy/plugins/` un tiem ir ierobežotāks skats uz apvalku nekā iebūvētajiem.

## Kā apskatīt, kas jums ir

```
omarchy plugin list
```

Tas izdrukā katru spraudni ar tā id, vai tas ir ieslēgts, vai tas ir iebūvēts vai trešās puses, tā veidus un tā attēlojamo nosaukumu. Pievienojiet `--json`, ja padodat to kaut kam citam.

## Ieslēgšana un izslēgšana

Izmantojiet _Setup > Plugins_ Omarchy izvēlnē (`Super + Space`), kurā ir Enable, Disable, Add, Clone un Remove, katrai darbībai ar atlasītāju, kas piedāvā tikai tos spraudņus, kuriem šai darbībai ir jēga. Vai no termināļa:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Pati josla ir spraudnis bez izslēgta stāvokļa. Vienmēr ir tieši viena josla, tāpēc to aizstājat, ieslēdzot citu. Kur sīkrīki atrodas uz joslas, ir aprakstīts [augšējā joslā](09-the-top-bar.md).

Omarchy darbvirsmas autorizācijas uzvednēm (Polkit) ir nepieciešams bloķēšanas ekrāns, lai apstiprinātu, ka esat atbloķēts. Ja atspējosiet `omarchy.lock` bez strādājoša aizstājēja, darbvirsma noraidīs pieprasījumus, nerādot uzvedni, pat kamēr lietojat darbvirsmu. Palaidiet `omarchy plugin enable omarchy.lock` un mēģiniet darbību vēlreiz. Tas nemaina to, kā terminālī darbojas `sudo`.

## Cita cilvēka veidota spraudņa pievienošana

Sāciet ar [plugins.omarchy.org](https://plugins.omarchy.org), Omarchy apvalka spraudņu tirgus vietu. Trešās puses spraudnis ir vienkārši git repozitorijs ar `manifest.json` tā saknē, tāpēc to pievienojat ar tā URL no _Setup > Plugins > Add_ vai termināļa:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Pirms tas kaut ko dara, tas parāda jums URL un lūdz apstiprināt. Uztveriet to nopietni: spraudnis ir kods bez smilškastes, kas darbojas jūsu darbvirsmā un kam ir pieejams viss, kam var piekļūt jūsu lietotāja konts. Omarchy tur savus autentifikācijas pakalpojumus trešās puses spraudnim nepieejamus, bet tas ir vienīgais mūris. Pievienojiet tikai repozitorijus, kurus esat gatavi palaist, un izlasiet tos, pirms tos ieslēdzat.

Spraudņa pievienošana tikai kopē failus. Tas lejupielādē repozitoriju, pārbauda, ka tas ir derīgs spraudnis, atsaka, ja cits spraudnis jau pretendē uz to pašu id, un pārvieto to uz `~/.config/omarchy/plugins/<id>/`. Tas nekad nepalaiž neko no spraudņa, nekad neizpilda instalēšanas āķi un nekad neprasa sudo. Bez `--enable` tas jautā, vai vēlaties to ieslēgt tagad, un jūs varat pateikt nē un vispirms doties izlasīt kodu.

Lai norādītu, kur joslas sīkrīkam jāatrodas, norādiet tam novietojumu: `--section tray`, `--index 2` vai `--before`/`--after` citam sīkrīkam. Tas to ieslēdz tieši tur, neko nejautājot.

### Atjaunināšana

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bez id tas atjaunina katru spraudni, ko pievienojāt no git. Tas parāda jums atšķirības pirms to lietošanas, atsakās atjaunināt, ja jums ir lokālas izmaiņas, kurām tas nevar tikt garām ar fast-forward, un atgriež iepriekšējo versiju, ja jaunā versija neiztur validāciju.

### Noņemšana

```
omarchy plugin remove acme.weather
```

Noņemšana vispirms atspējo spraudni, pēc tam to izdzēš, ja tas nāca no git (repozitorijs joprojām ir tiešsaistē), vai atsaista to, ja tā ir simboliskā saite. Ar rokām veidota spraudņa mape bez git repozitorija tiek pārvietota uz dublējumu ar laika zīmogu spraudņu direktorijā, nevis tiek uzreiz izdzēsta.

## Iebūvēta spraudņa klonēšana, lai to pārveidotu

Šī ir mana mīļākā daļa. Ja vēlaties mainīt, kā iebūvēts sīkrīks uzvedas, nerediģējiet failus zem `$OMARCHY_PATH`. Tie pieder pakotnei, un nākamais atjauninājums tos pārrakstīs. Tā vietā klonējiet to:

```
omarchy plugin clone omarchy.clock
```

Tas kopē visu spraudni uz `~/.config/omarchy/plugins/dhh.clock` (jūsu lietotājvārds, nevis mans), pārdēvē to par "Mans pulkstenis", ieslēdz to un pārslēdz apvalku no iebūvētā uz jūsu kopiju, saglabājot esošā joslas sīkrīka pozīciju un iestatījumus. Pievienojiet `--edit`, lai uzreiz atvērtu jauno direktoriju savā `$EDITOR`, ko izvēlnes _Setup > Plugins > Clone_ dara jūsu vietā.

Lietotājvārda prefikss saglabā jūsu klona id kā jūsu, tāpēc dalīšanās ar to nesaduras ar neviena cita spraudni. Viss, kas atsaucās uz `omarchy.clock`, tiek novirzīts uz jūsu klonu, tāpēc nekas cits nav jāatjaunina. Un, ja jūs visu sajaucat, `omarchy plugin remove dhh.clock` atgriež iebūvēto atpakaļ.

Saglabājot failu jebkur zem `~/.config/omarchy/plugins/`, spraudnis tiek automātiski pārlādēts, tāpēc varat atstāt redaktoru atvērtu un vērot, kā jūsu izmaiņas parādās.

## Sava spraudņa rakstīšana

Spraudnis ir direktorijs ar `manifest.json` un nedaudz QML, valodu, kurā tiek rakstītas Quickshell saskarnes. Manifests deklarē `schemaVersion: 1`, `id`, `name`, `version`, vienu vai vairākus `kinds` un `entryPoints` objektu, kas norāda uz QML failu katram veidam:

| Veids | Kas tas ir |
|------|------------|
| `bar-widget` | Komponents, ko aktīvā josla var ievietot sadaļā |
| `panel` | Pastāvīgs vai izsaukts peldošs logs |
| `overlay` | Pilnekrāna pārklājums |
| `menu` | Izsaukta izvēlnes virsma |
| `service` | Vieninstance bez saskarnes un bez UI |
| `bar` | Pilna josla, kas aizstāj iebūvēto |

Spraudnis var deklarēt vairākus veidus vienlaikus: multivides spraudnis ir gan `service`, gan `bar-widget`. Joslas sīkrīki iegūst papildu `barWidget` bloku ar attēlojamo nosaukumu, kategoriju, neobligātu `defaultSection` un `allowMultiple`, kas norāda, vai ir jēga uz joslas turēt vairāk nekā vienu šādu sīkrīku. Lielākā daļa sīkrīku to iestata uz `false`; atstarotāji un indikatori to iestata uz `true`.

Pirms kaut ko publicējat, pārbaudiet to:

```
omarchy plugin validate ./my-plugin
```

Tas palaiž tās pašas pārbaudes, ko apvalks veic ielādes laikā: shēmas versiju, obligātos laukus, id, kas nav rezervēts, ieejas punktus, kas ir droši relatīvi ceļi un faktiski pastāv, ieejas punktu katram veidam, ko norādījāt, un to, ka mapes iekšpusē nekur nav simbolisko saišu.

Spraudņu izstrādei skatiet [apvalka uzziņu](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) un [pirmās puses spraudņu katalogu](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Ko trešo pušu spraudņi var un nevar darīt

- Trešās puses spraudnis iegūst saskarni, kas ierobežota līdz tā paša pakalpojumam un dzīves ciklam, bez tiešas piekļuves autentifikācijas pakalpojumiem. Vizuālie spraudņi joprojām koplieto apvalka QML ainu, un viss spraudņu kods darbojas ar visu, kam var piekļūt jūsu lietotāja konts.
- Iebūvēta spraudņa klons saglabā tikai tos konfigurācijas un UI izsaukumus, kas bija nepieciešami tā oriģinālam.
- Aizstājoša josla var rādīt instalētos sīkrīkus, bet trešās puses sīkrīkam, kas ir atkarīgs no sava fona pakalpojuma, tur var būt samazināta funkcionalitāte, jo joslai nav atļauts pieprasīt cita spraudņa dzīvo pakalpojumu. Pārslēdzieties atpakaļ uz iebūvēto `omarchy.bar`, ja šādam sīkrīkam ir nepieciešams tā pavadošais pakalpojums.

### Kā tiek glabāts ieslēgšanas stāvoklis

Ieslēgšanas stāvoklis atrodas `~/.config/omarchy/shell.json`. Trešās puses spraudnis ir ieslēgts tieši tad, kad tā id parādās kaut kur šajā failā: kā joslas izkārtojuma ieraksts, kā ieraksts `plugins[]` vai kā `bar.id`. Iebūvētajiem spraudņiem, kas nav joslas sīkrīki, ir otrādi: tie pēc noklusējuma ir ieslēgti un izslēdzas tikai tad, kad tie ir uzskaitīti `disabledPlugins[]`.

## Dalīšanās ar savu spraudni ar pasauli

Kad esat izveidojis kaut ko, kas jums patīk, ievietojiet to publiskā git repozitorijā. Tas ir viss izplatīšanas mehānisms: pēc tam ikviens var palaist `omarchy plugin add` ar jūsu URL un iegūt to strādājošu dažu sekunžu laikā.

Lai palīdzētu cilvēkiem to patiešām atrast, iekļaujiet to sarakstā [plugins.omarchy.org](https://plugins.omarchy.org). Tā ir arī pirmā vieta, kur skatīties, kad domājat, vai kāds jau ir izveidojis sīkrīku, ko grasāties rakstīt. Pārlūkojiet to, pirms sākat!
