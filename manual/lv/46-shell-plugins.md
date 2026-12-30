# Apvalka spraudņi

Gandrīz viss, ko redzi Omarchy darbvirsmā, ir spraudnis: augšējā josla un katrs logrīks uz tās, paneļi, kas no tās izkrīt, pilnekrāna pārklājumi, piemēram, emocijzīmju atlasītājs un starpliktuves pārvaldnieks, pati Omarchy izvēlne, bloķēšanas ekrāns un fona pakalpojumi, kas uzmana tavu akumulatoru un naktī sasilda tavu ekrānu. Tie visi darbojas vienā ilgi dzīvojošā programmā ar nosaukumu `omarchy-shell`, kas veidota uz Quickshell.

Tas tev ir svarīgi, jo tas nozīmē, ka vari izslēgt darbvirsmas daļas, aizstāt tās, pievienot citu cilvēku veidotus spraudņus vai uzrakstīt savus, nepieskaroties nevienai Omarchy pirmkoda rindiņai.

Ir divi veidi:

- **Iebūvētie spraudņi** tiek piegādāti kopā ar Omarchy un atrodas `$OMARCHY_PATH/shell/plugins/`. To id visi sākas ar `omarchy.`, piemēram, `omarchy.clock`, `omarchy.network` un `omarchy.notifications`. Šis prefikss ir rezervēts, tāpēc neviens cits spraudnis to nevar aizņemties.
- **Trešo pušu spraudņi** ir viss, ko pievieno pats — savi eksperimenti vai kaut kas, ko atradi tiešsaistē. Tie atrodas `~/.config/omarchy/plugins/` un iegūst ierobežotāku skatījumu uz apvalku nekā iebūvētie.

## Kā apskatīt, kas tev ir

```
omarchy plugin list
```

Tas izdrukā katru spraudni ar tā id, vai tas ir iespējots, vai tas ir iebūvēts vai trešās puses, tā veidus un tā attēlojamo nosaukumu. Pievieno `--json`, ja padod to kā ievadi kaut kam citam.

## To ieslēgšana un izslēgšana

Izmanto _Setup > Plugins_ Omarchy izvēlnē (`Super + Space`), kur ir Enable, Disable, Add, Clone un Remove, katram ar atlasītāju, kas piedāvā tikai tos spraudņus, kuriem šai darbībai ir jēga. Vai arī no termināļa:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Pati josla ir spraudnis bez izslēgta stāvokļa. Vienmēr ir tieši viena josla, tāpēc to aizstāj, iespējot citu. Kur logrīki atrodas uz joslas, ir aprakstīts [augšējā joslā](09-the-top-bar.md).

Omarchy darbvirsmas autorizācijas uzaicinājumiem (Polkit) ir vajadzīgs bloķēšanas ekrāns, lai apstiprinātu, ka esi atbloķējis. Ja atspējo `omarchy.lock` bez darbojoša aizstājēja, darbvirsma noraida pieprasījumus, neparādot uzaicinājumu, pat kamēr tu lieto darbvirsmu. Palaid `omarchy plugin enable omarchy.lock` un mēģini darbību vēlreiz. Tas nemaina, kā `sudo` darbojas terminālī.

## Kā pievienot cita cilvēka veidotu spraudni

Sāc vietnē [plugins.omarchy.org](https://plugins.omarchy.org), Omarchy apvalka spraudņu tirdzniecības vietā. Trešās puses spraudnis ir vienkārši git repozitorijs ar `manifest.json` tā saknē, tāpēc to pievieno ar tā URL no _Setup > Plugins > Add_ vai terminālī:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Pirms tas kaut ko dara, tas parāda tev URL un lūdz apstiprinājumu. Ņem to nopietni: spraudnis ir kods bez smilškastes, kas darbojas tavā darbvirsmā ar visu, kam var piekļūt tavs lietotāja konts. Omarchy tur savus autentifikācijas pakalpojumus trešo pušu spraudņiem nepieejamus, bet tas ir vienīgais mūris. Pievieno tikai repozitorijus, kurus esi gatavs palaist, un izlasi tos, pirms tos iespējo.

Spraudņa pievienošana tikai kopē failus. Tā lejupielādē repozitoriju, pārbauda, ka tas ir derīgs spraudnis, atsaka, ja cits spraudnis jau aizņemas to pašu id, un pārvieto to uz `~/.config/omarchy/plugins/<id>/`. Tā nekad nepalaiž neko no spraudņa, nekad neizpilda instalēšanas āķi un nekad neprasa sudo. Bez `--enable` tā jautā, vai vēlies to ieslēgt jau tagad, un tu vari pateikt nē un vispirms izlasīt kodu.

Lai norādītu, kur joslas logrīkam jāatrodas, dod tam novietojumu: `--section tray`, `--index 2` vai `--before`/`--after` citam logrīkam. Tas to ieslēdz tieši tur, neko nejautājot.

### Atjaunināšana

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bez id tas atjaunina katru spraudni, ko pievienoji no git. Tas parāda diff pirms tā lietošanas un atsaka atjauninājumus, kas pārrakstītu lokālos labojumus vai ignorētos failus. Tas validē atjauninājumu kopā ar visiem saglabātajiem lokālajiem labojumiem, pirms maina instalēto kopiju. Ja validācija neizdodas, instalētā versija un lokālie labojumi paliek, kā bija.

### Noņemšana

```
omarchy plugin remove acme.weather
```

Noņemšana vispirms atspējo spraudni, pēc tam to dzēš, ja tas nāca no git (repozitorijs joprojām ir tiešsaistē), vai atsaisa to, ja tā ir simboliskā saite. Ar roku veidota spraudņu mape bez git repozitorija tiek pārvietota uz dublējumu ar laika zīmogu spraudņu direktorijā, nevis uzreiz dzēsta.

## Iebūvētā spraudņa klonēšana, lai to pārveidotu

Šī ir mana mīļākā daļa. Ja vēlies mainīt, kā iebūvēts logrīks uzvedas, nerediģē failus mapē `$OMARCHY_PATH`. Tie pieder pakotnei, un nākamais atjauninājums tos pārrakstīs. Tā vietā klonē to:

```
omarchy plugin clone omarchy.clock
```

Tas nokopē visu spraudni uz `~/.config/omarchy/plugins/dhh.clock` (tavs lietotājvārds, nevis mans), pārdēvē to par „My Clock”, iespējo to un pārslēdz apvalku no iebūvētā uz tavu kopiju, saglabājot esošā joslas logrīka novietojumu un iestatījumus. Pievieno `--edit`, lai uzreiz atvērtu jauno direktoriju savā `$EDITOR`, ko izvēlnes _Setup > Plugins > Clone_ izdara tavā vietā.

Lietotājvārda prefikss saglabā tava klona id kā tavu, tāpēc tā kopīgošana nesaduras ne ar vienu citu. Viss, kas atsaucās uz `omarchy.clock`, tiek novirzīts uz tavu klonu, tāpēc nekas cits nav jāatjaunina. Un, ja tu tur visu sačakarē, `omarchy plugin remove dhh.clock` atgriež iebūvēto atpakaļ.

Faila saglabāšana jebkur mapē `~/.config/omarchy/plugins/` automātiski pārlādē spraudni, tāpēc vari atstāt redaktoru atvērtu un vērot, kā tavas izmaiņas parādās.

## Sava spraudņa rakstīšana

Spraudnis ir direktorijs ar `manifest.json` un kādu QML, valodu, kurā tiek rakstītas Quickshell saskarnes. Manifests deklarē `schemaVersion: 1`, `id`, `name`, `version`, vienu vai vairākus `kinds` un `entryPoints` objektu, kas norāda uz QML failu katram veidam:

| Veids | Kas tas ir |
|------|------------|
| `bar-widget` | Komponents, ko aktīvā josla var ievietot sadaļā |
| `panel` | Pastāvīgs vai izsaukts peldošs logs |
| `overlay` | Pilnekrāna pārklājums |
| `menu` | Izsaukta izvēlnes virsma |
| `service` | Vienīgais fona eksemplārs bez lietotāja saskarnes |
| `bar` | Pilna josla, kas aizstāj iebūvēto |

Spraudnis var vienlaikus deklarēt vairākus veidus: multivides spraudnis ir gan `service`, gan `bar-widget`. Joslas logrīki iegūst papildu `barWidget` bloku ar attēlojamo nosaukumu, kategoriju, neobligātu `defaultSection` un `allowMultiple`, kas norāda, vai ir jēga turēt uz joslas vairāk nekā vienu. Lielākā daļa logrīku to iestata uz `false`; atdalītāji un indikatori to iestata uz `true`.

Pirms kaut ko publicē, pārbaudi to:

```
omarchy plugin validate ./my-plugin
```

Tas palaiž tās pašas pārbaudes, ko apvalks veic ielādes laikā: shēmas versiju, obligātos laukus, id, kas nav rezervēts, ieejas punktus, kas ir droši relatīvi ceļi un patiešām eksistē, ieejas punktu katram norādītajam veidam un nevienu simbolisko saiti nekur mapes iekšpusē.

Spraudņu izstrādei skati [apvalka atsauci](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) un [pirmās puses spraudņu katalogu](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Ko trešo pušu spraudņi var un nevar darīt

- Trešās puses spraudnis iegūst saskarni, kas ierobežota ar tā paša pakalpojumu un dzīves ciklu, bez tiešas piekļuves autentifikācijas pakalpojumiem. Vizuālie spraudņi joprojām koplieto apvalka QML ainu, un viss spraudņu kods darbojas ar visu, kam var piekļūt tavs lietotāja konts.
- Iebūvētā spraudņa klons saglabā tikai tos konfigurācijas un lietotāja saskarnes izsaukumus, kas bija vajadzīgi oriģinālam.
- Aizstājoša josla var rādīt instalētos logrīkus, bet trešās puses logrīkam, kas atkarīgs no sava fona pakalpojuma, tur var būt samazināta funkcionalitāte, jo joslai nav atļauts pieprasīt cita spraudņa dzīvo pakalpojumu. Pārslēdzies atpakaļ uz iebūvēto `omarchy.bar`, ja šādam logrīkam vajag tā pavadošo pakalpojumu.

### Kā tiek glabāts iespējotais stāvoklis

Iespējotais stāvoklis atrodas `~/.config/omarchy/shell.json`. Trešās puses spraudnis ir iespējots tieši tad, kad tā id parādās kaut kur šajā failā: kā joslas izkārtojuma ieraksts, kā ieraksts `plugins[]` vai kā `bar.id`. Ar iebūvētajiem spraudņiem, kas nav joslas logrīki, ir otrādi: tie pēc noklusējuma ir ieslēgti un izslēdzas tikai tad, kad tie ir uzskaitīti `disabledPlugins[]`.

## Sava spraudņa kopīgošana ar pasauli

Kad esi izveidojis kaut ko, kas tev patīk, ieliec to publiskā git repozitorijā. Tas ir viss izplatīšanas mehānisms: ikviens var pēc tam palaist `omarchy plugin add` pret tavu URL un panākt, ka tas darbojas dažu sekunžu laikā.

Lai palīdzētu cilvēkiem to patiešām atrast, iekļauj to vietnē [plugins.omarchy.org](https://plugins.omarchy.org). Tā ir arī pirmā vieta, kur skatīties, kad prāto, vai kāds jau ir izveidojis logrīku, ko grasies rakstīt. Pārlūko to, pirms sāc!
