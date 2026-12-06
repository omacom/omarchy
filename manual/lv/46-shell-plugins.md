# Apvalka spraudņi

Gandrīz viss, ko redzi uz Omarchy darbvirsmas, ir spraudnis: augšējā josla un katrs logrīks uz tās, paneļi, kas no tās nolaižas, pilnekrāna pārklājumi, piemēram, emocijzīmju atlasītājs un starpliktuves pārvaldnieks, pati Omarchy izvēlne, bloķēšanas ekrāns un fona pakalpojumi, kas seko līdzi tavam akumulatoram un vakarā padara ekrānu siltāku. Tie visi darbojas vienā ilgstoši darbojošā programmā ar nosaukumu `omarchy-shell`, kas veidota uz Quickshell bāzes.

Tev tas ir svarīgi tāpēc, ka vari izslēgt darbvirsmas daļas, aizstāt tās ar citām, pievienot citu cilvēku veidotus spraudņus vai uzrakstīt savējos, nepieskaroties nevienai Omarchy pirmkoda rindai.

Ir divu veidu spraudņi:

- **Iebūvētie spraudņi** tiek piegādāti kopā ar Omarchy un atrodas `$OMARCHY_PATH/shell/plugins/`. To identifikatori visi sākas ar `omarchy.`, piemēram, `omarchy.clock`, `omarchy.network` un `omarchy.notifications`. Šis priedēklis ir rezervēts, tāpēc neviens cits spraudnis to nevar aizņemt.
- **Trešo pušu spraudņi** ir viss, ko pievieno pats: tavi eksperimenti vai kaut kas, ko atradi internetā. Tie atrodas `~/.config/omarchy/plugins/` un iegūst ierobežotāku skatu uz apvalku nekā iebūvētie.

## Kā apskatīt, kas tev ir

```
omarchy plugin list
```

Šī komanda izdrukā katru spraudni ar tā identifikatoru, norādi, vai tas ir iespējots, vai tas ir iebūvēts vai trešās puses spraudnis, tā veidus un attēloto nosaukumu. Pievieno `--json`, ja padod to tālāk kaut kam citam.

## Ieslēgšana un izslēgšana

Izmanto _Setup > Plugins_ Omarchy izvēlnē (`Super + Space`), kur ir Enable, Disable, Add, Clone un Remove — katram ir atlasītājs, kas piedāvā tikai tos spraudņus, kuriem attiecīgā darbība ir jēgpilna. Vai arī no termināļa:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Pati josla ir spraudnis bez izslēgta stāvokļa. Vienmēr ir tieši viena josla, tāpēc to aizstāj, iespējojot citu. Kur logrīki atrodas uz joslas, ir aprakstīts [augšējās joslas aprakstā](09-the-top-bar.md).

## Cita veidota spraudņa pievienošana

Sāc ar [plugins.omarchy.org](https://plugins.omarchy.org) — Omarchy apvalka spraudņu tirdzniecības vietu. Trešās puses spraudnis ir vienkārši git repozitorijs ar `manifest.json` tā saknē, tāpēc to pievieno ar tā URL, izmantojot _Setup > Plugins > Add Plugin_ vai termināli:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Pirms tas kaut ko dara, tas parāda tev URL un lūdz apstiprinājumu. Uztver to nopietni: spraudnis ir neslēgts kods, kas darbojas tavā darbvirsmā un var piekļūt visam, kam var piekļūt tavs lietotāja konts. Omarchy savus autentifikācijas pakalpojumus tur trešās puses spraudnim nepieejamus, taču tā ir vienīgā siena. Pievieno tikai repozitorijus, kurus esi gatavs darbināt, un izlasi tos, pirms iespējot.

Spraudņa pievienošana tikai nokopē failus. Tas lejupielādē repozitoriju, pārbauda, vai tas ir derīgs spraudnis, atsaka, ja cits spraudnis jau izmanto to pašu identifikatoru, un pārvieto to uz `~/.config/omarchy/plugins/<id>/`. Tas nekad neko no spraudņa nedarbina, nekad neizpilda instalēšanas āķi un nekad neprasa sudo. Bez `--enable` tas jautā, vai vēlies to ieslēgt jau tagad, un tu vari pateikt nē un vispirms izlasīt kodu.

Lai norādītu, kur joslas logrīkam jāatrodas, dod tam novietojumu: `--section tray`, `--index 2` vai `--before`/`--after` citu logrīku. Tas to uzreiz tur ieslēdz, bez jautāšanas.

### Atjaunināšana

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bez identifikatora tas atjaunina katru spraudni, ko pievienoji no git. Tas parāda tev izmaiņas pirms to piemērošanas, atsaka atjaunināt, ja tev ir lokālas izmaiņas, kuras tas nevar ātri virzīt uz priekšu, un atgriež iepriekšējo versiju, ja jaunā versija neiztur validāciju.

### Noņemšana

```
omarchy plugin remove acme.weather
```

Noņemšana vispirms spraudni atspējo, pēc tam to izdzēš, ja tas nāca no git (repozitorijs joprojām ir tiešsaistē), vai atvieno, ja tā ir simboliskā saite. Ar roku veidota spraudņa mape bez git repozitorija tā vietā, lai to uzreiz izdzēstu, tiek pārvietota uz laika zīmogu saturošu rezerves kopiju spraudņu direktorijā.

## Iebūvētā spraudņa klonēšana pārveidošanai

Šī ir mana mīļākā daļa. Ja vēlies mainīt, kā iebūvēts logrīks darbojas, nerediģē failus zem `$OMARCHY_PATH`. Tie pieder pakotnei, un nākamais atjauninājums tos pārrakstīs. Tā vietā klonē to:

```
omarchy plugin clone omarchy.clock
```

Tas nokopē visu spraudni uz `~/.config/omarchy/plugins/dhh.clock` (tavs lietotājvārds, ne mans), pārdēvē to par "My Clock", iespējo to un pārslēdz apvalku no iebūvētā uz tavu kopiju, saglabājot esoša joslas logrīka pozīciju un iestatījumus. Pievieno `--edit`, lai jauno direktoriju uzreiz atvērtu tavā `$EDITOR`, ko izvēlnes _Setup > Plugins > Clone Plugin_ izdara tavā vietā.

Lietotājvārda priedēklis saglabā tava klona identifikatoru kā tavējo, tāpēc, daloties ar to, tas nesadursies ne ar vienu citu. Viss, kas atsaucās uz `omarchy.clock`, tiek novirzīts uz tavu klonu, tāpēc nekas cits nav jāatjaunina. Un, ja tu visu sabojā, `omarchy plugin remove dhh.clock` atgriež iebūvēto.

Jebkura faila saglabāšana jebkur zem `~/.config/omarchy/plugins/` spraudni automātiski pārlādē, tāpēc vari atstāt redaktoru atvērtu un vērot, kā tavas izmaiņas ieviestas.

## Sava spraudņa rakstīšana

Spraudnis ir direktorijs ar `manifest.json` un zināmu QML apjomu — valodu, kurā tiek rakstītas Quickshell saskarnes. Manifests deklarē `schemaVersion: 1`, `id`, `name`, `version`, vienu vai vairākus `kinds` un `entryPoints` objektu, kas norāda uz QML failu katram veidam:

| Veids | Kas tas ir |
|------|------------|
| `bar-widget` | Komponents, ko aktīvā josla var iemest sadaļā |
| `panel` | Pastāvīgs vai izsaukts peldošs logs |
| `overlay` | Pilnekrāna pārklājums |
| `menu` | Izsaukta izvēlnes virsma |
| `service` | Bezgalvas vientuļnieks bez lietotāja saskarnes |
| `bar` | Pilna josla, kas aizstāj iebūvēto |

Spraudnis var vienlaikus deklarēt vairākus veidus: multivides spraudnis ir gan `service`, gan `bar-widget`. Joslas logrīki iegūst papildu `barWidget` bloku ar attēloto nosaukumu, kategoriju, neobligātu `defaultSection` un `allowMultiple`, kas norāda, vai ir jēga uz joslas turēt vairāk nekā vienu šādu logrīku. Lielākā daļa logrīku to iestata uz `false`; atstarpes un indikatori to iestata uz `true`.

Pirms kaut ko publicē, pārbaudi to:

```
omarchy plugin validate ./my-plugin
```

Tas palaiž tās pašas pārbaudes, ko apvalks veic ielādes laikā: shēmas versiju, obligātos laukus, identifikatoru, kas nav rezervēts, ieejas punktus, kas ir droši relatīvi ceļi un patiešām eksistē, ieejas punktu katram veidam, ko esi deklarējis, un to, ka mapē nekur nav simbolisko saišu.

Spraudņu izstrādei skat. [apvalka atsauci](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) un [pirmās puses spraudņu katalogu](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Ko trešo pušu spraudņi var un nevar darīt

- Trešās puses spraudnis iegūst saskarni, kas ierobežota ar tā paša pakalpojumu un dzīves ciklu, bez tiešas piekļuves autentifikācijas pakalpojumiem. Vizuālie spraudņi joprojām koplieto apvalka QML ainu, un viss spraudņa kods darbojas ar piekļuvi visam, kam var piekļūt tavs lietotāja konts.
- Iebūvētā spraudņa klons saglabā tikai tos konfigurācijas un lietotāja saskarnes izsaukumus, kas bija nepieciešami tā oriģinālam.
- Aizstājošā josla var rādīt instalētus logrīkus, taču trešās puses logrīkam, kas atkarīgs no sava fona pakalpojuma, tur var būt samazināta funkcionalitāte, jo joslai nav atļauts pieprasīt cita spraudņa dzīvo pakalpojumu. Pārslēdzies atpakaļ uz iebūvēto `omarchy.bar`, ja šādam logrīkam nepieciešams tā pavadošais pakalpojums.

### Kā tiek glabāts iespējotais stāvoklis

Iespējotais stāvoklis dzīvo `~/.config/omarchy/shell.json`. Trešās puses spraudnis ir iespējots tieši tad, kad tā identifikators kaut kur šajā failā parādās: kā joslas izkārtojuma ieraksts, kā ieraksts `plugins[]` vai kā `bar.id`. Iebūvētie spraudņi, kas nav joslas logrīki, darbojas pretēji: tie pēc noklusējuma ir ieslēgti un izslēdzas tikai tad, kad ir uzskaitīti `disabledPlugins[]`.

## Dalīšanās ar savējo ar pasauli

Kad esi uztaisījis kaut ko, kas tev patīk, ieliec to publiskā git repozitorijā. Tas ir viss izplatīšanas mehānisms: ikviens pēc tam var palaist `omarchy plugin add` pret tavu URL un panākt, ka tas darbojas dažu sekunžu laikā.

Lai palīdzētu cilvēkiem to patiešām atrast, iekļauj to [plugins.omarchy.org](https://plugins.omarchy.org) sarakstā. Tā ir arī pirmā vieta, kur paskatīties, kad domā, vai kāds jau ir uzbūvējis logrīku, ko grasies rakstīt. Pirms sāc, apskati to!
