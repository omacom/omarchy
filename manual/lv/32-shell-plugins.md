# Apvalka spraudņi

Omarchy darbvirsma darbojas kā viens ilgstoši darbojošs Quickshell process ar nosaukumu `omarchy-shell`, un gandrīz viss, ko redzat uz ekrāna, ir spraudnis tajā. Josla ir spraudnis. Tādi ir arī paneļi, kas no tās nolaižas, pilnekrāna pārklājumi, piemēram, emocijzīmju atlasītājs un starpliktuves pārvaldnieks, pati Omarchy izvēlne, bloķēšanas ekrāns, polkit dialogs un bezsaskarnes pakalpojumi, kas uzrauga jūsu akumulatoru un naktī padara jūsu ekrānu siltāku.

Tā nav tikai īstenošanas detaļa. Tas nozīmē, ka varat izslēgt darbvirsmas daļas, aizstāt tās vai uzrakstīt savas, nepieskaroties nevienai Omarchy pirmkoda rindai.

Pirmās puses spraudņi tiek piegādāti kopā ar Omarchy un atrodas `$OMARCHY_PATH/shell/plugins/`. Viss, ko pievienojat pats — jūsu paša eksperimenti vai kaut kas, ko atradāt GitHub — atrodas `~/.config/omarchy/plugins/`. Abi tiek atklāti vienādi startēšanas laikā, bet iebūvētie saņem uzticamas apvalka saskarnes, savukārt trešo pušu spraudņi saņem ierobežotu saskarni, kas attiecas tikai uz to pašu pakalpojumu un dzīves ciklu. Iebūvēto spraudņu kloni saglabā tikai avotam specifiskās konfigurācijas un UI izsaukumus, kas nepieciešami sākotnējai darbībai.

## Kā redzēt, kas jums ir

```
omarchy plugin list
```

Tas izdrukā katru atklāto spraudni ar tā id, vai tas ir iespējots, vai tas ir pirmās puses vai trešās puses, tā veidiem un tā attēlojamo nosaukumu. Pievienojiet `--json`, ja padodat to kaut kam citam.

Spraudņu id ir nosaukumtelpās. Visi iebūvētie sākas ar `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — un šī nosaukumtelpa ir rezervēta, tāpēc trešās puses spraudnis to nekad nevar pieprasīt.

## To ieslēgšana un izslēgšana

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Vai izmantojiet izvēlni: sadaļā _Iestatīšana > Spraudņi_ ir Iespējot, Atspējot, Pievienot, Klonēt un Noņemt, katram ar atlasītāju, kas piedāvā tikai tos spraudņus, kuriem ir jēga šai darbībai.

Iespējotais stāvoklis tiek glabāts `~/.config/omarchy/shell.json`, un noteikums abiem spraudņu veidiem nedaudz atšķiras. Trešās puses spraudnis ir iespējots tieši tad, kad tā id kaut kur parādās šajā failā — kā joslas izkārtojuma ieraksts, kā ieraksts `plugins[]` vai kā `bar.id`. Pirmās puses spraudņi, kas nav joslas logrīki, ir otrādi: tie pēc noklusējuma ir ieslēgti un izslēdzas tikai tad, kad tie ir uzskaitīti `disabledPlugins[]`.

Pilnam joslas spraudnim vispār nav izslēgta stāvokļa. Vienmēr ir tieši viena josla, tāpēc jūs to aizstājat, iespējojot citu. Joslas logrīku izvietojums ir aprakstīts [augšējā joslā](05-the-top-bar.md).

## Spraudņa pievienošana no git

Trešās puses spraudnis ir vienkārši git repozitorijs ar `manifest.json` tā saknē.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Pirms tas kaut ko dara, tas jums skaidri pasaka, ka spraudņi darbojas kā patvaļīgs, nesmiltkastes kods jūsu ilgstoši darbojošā apvalka procesa iekšienē, parāda jums URL un lūdz apstiprināt. Ņemiet to nopietni. Trešo pušu spraudņu saskarne tieši neatklāj autentifikācijas pakalpojumus, un aizstājošā josla saņem tikai ierobežotas iespējas konfigurētai neautentifikācijas UI. Vizuālie spraudņi joprojām koplieto apvalka QML ainu un var izstaigāt parastus vecākobjektus, savukārt viss spraudņu kods darbojas ar visu, kam var piekļūt jūsu lietotāja konts. Autentifikācijas stāvoklis tiek aizsargāts atsevišķi, turot šos pakalpojumus ārpus sasniedzamā resursdatora objektu grafa. Pievienojiet tikai repozitorijus, kurus esat gatavs palaist, un izlasiet tos pirms iespējošanas.

Aizstājošā josla var renderēt instalētos logrīkus, bet ar pakalpojumiem nodrošinātiem trešo pušu logrīkiem tur var būt samazināta funkcionalitāte, jo joslai nav atļauts pieprasīt cita spraudņa dzīvo pakalpojuma objektu. Pārslēdzieties atpakaļ uz iebūvēto `omarchy.bar`, ja šādam logrīkam ir nepieciešams tā pavadošais pakalpojums.

Pēc tam tas klonē repozitoriju pagaidu direktorijā, pārbauda manifestu, atsaka instalēšanu, ja cits spraudnis jau pieprasa šo id, un pārvieto to uz `~/.config/omarchy/plugins/<id>/`. Bez `--enable` tas jautā, vai vēlaties to ieslēgt tagad, un jūs varat pateikt nē un vispirms izlasīt kodu. Lai norādītu, kur joslas logrīks atrodas, norādiet tam izvietojumu — `--section tray`, `--index 2` vai `--before`/`--after` citam logrīkam —, kas to ieslēdz tieši tur, bez jautājumiem. Tas nekad nepalaiž neko no spraudņa, nekad neizpilda instalēšanas āķi un nekad neprasa sudo — tas klonē failus, pārbauda manifestu un pārslēdz bitu caur IPC.

Atjaunināšana ir šī paša klona fast-forward pull:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bez id tas atjaunina katru jūsu git pārvaldīto spraudni. Tas parāda jums diff pirms tā lietošanas, atsakās atjaunināt, ja jums ir lokālas izmaiņas, kurām tas nevar tikt garām ar fast-forward, un atritina atpakaļ, ja jaunā revīzija neiztur pārbaudi.

```
omarchy plugin remove acme.weather
```

Noņemšana vispirms atspējo spraudni, pēc tam to dzēš, ja tas ir git checkout (repozitorijs joprojām ir augšupējais), vai atsaisa to, ja tas ir symlink. Ar roku izveidota spraudņa mape bez git repozitorija tiek pārvietota uz dublējumu ar laika zīmogu spraudņu direktorija iekšienē, nevis tiek pilnībā izdzēsta.

## Iebūvētā klonēšana, lai to modificētu

Šī ir mana mīļākā daļa. Ja vēlaties mainīt, kā iebūvēts logrīks darbojas, nerediģējiet failus zem `$OMARCHY_PATH` — tie pieder pakotnei, un nākamais atjauninājums tos pārrakstīs. Tā vietā klonējiet to:

```
omarchy plugin clone omarchy.clock
```

Tas nokopē visu spraudni uz `~/.config/omarchy/plugins/dhh.clock` (jūsu lietotājvārds, nevis mans), pārdēvē to par "My Clock", iespējo to un pārslēdz apvalku no iebūvētā uz jūsu kopiju — saglabājot esošā joslas logrīka pozīciju un iestatījumus. Pievienojiet `--edit`, lai uzreiz atvērtu jauno direktoriju savā `$EDITOR`, ko izvēlnes _Iestatīšana > Spraudņi > Klonēt spraudni_ dara jūsu vietā.

Lietotājvārda prefikss saglabā jūsu klona id kā jūsu, tāpēc tā kopīgošana nesaduras ar neviena cita. Izsaukumi, kas veikti uz sākotnējo iebūvēto id, tiek novirzīti uz jūsu klonu, tāpēc nekas, kas atsaucās uz `omarchy.clock`, nav jāatjaunina. Un, ja jūs to sabojājat, `omarchy plugin remove dhh.clock` atgriež iebūvēto atpakaļ.

Faila saglabāšana jebkur zem `~/.config/omarchy/plugins/` automātiski pārlādē spraudņa kodu, tāpēc varat atstāt redaktoru atvērtu un vērot, kā jūsu izmaiņas parādās.

## Sava spraudņa rakstīšana

Spraudnis ir direktorijs ar `manifest.json` un kādu QML. Manifests deklarē `schemaVersion: 1`, `id`, `name`, `version`, vienu vai vairākus `kinds` un `entryPoints` objektu, kas norāda uz QML failu katram veidam:

| Veids | Kas tas ir |
|------|------------|
| `bar-widget` | Komponents, ko aktīvā josla var ievietot sadaļā |
| `panel` | Pastāvīgs vai izsaukts peldošs logs |
| `overlay` | Pilnekrāna pārklājums |
| `menu` | Izsaukta izvēlnes virsma |
| `service` | Bezsaskarnes singletona objekts bez UI |
| `bar` | Pilna josla, kas aizstāj iebūvēto |

Spraudnis var vienlaikus deklarēt vairākus veidus — multivides spraudnis ir gan `service`, gan `bar-widget`. Joslas logrīki saņem papildu `barWidget` bloku ar attēlojamo nosaukumu, kategoriju, neobligātu `defaultSection` un `allowMultiple`, kas norāda, vai ir jēga joslā turēt vairāk nekā vienu. Lielākā daļa logrīku to iestata uz `false`; atstarpes un indikatori to iestata uz `true`.

Pirms kaut ko publicējat, pārbaudiet to:

```
omarchy plugin validate ./my-plugin
```

Tas palaiž tās pašas pārbaudes, ko apvalks veic ielādes laikā: shēmas versiju, obligātos laukus, id, kas nav rezervēts, ieejas punktus, kas ir droši relatīvi ceļi un faktiski pastāv, ieejas punktu katram veidam, ko esat pieprasījis, un nevienu symlink nekur mapes iekšienē.

Spraudņu izstrādei skatiet [apvalka uzziņu](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) un [pirmās puses spraudņu katalogu](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Sava spraudņa kopīgošana ar pasauli

Kad esat izveidojis kaut ko, kas jums patīk, ievietojiet to publiskā git repozitorijā. Tas ir viss izplatīšanas mehānisms — ikviens pēc tam var palaist `omarchy plugin add` pret jūsu URL un panākt, ka tas darbojas dažu sekunžu laikā.

Lai palīdzētu cilvēkiem to faktiski atrast, uzskaitiet to vietnē [plugins.omarchy.org](https://plugins.omarchy.org). Tas ir Omarchy apvalka spraudņu tirgus, un tā ir pirmā vieta, kur meklēt, kad domājat, vai kāds jau ir izveidojis logrīku, ko grasāties rakstīt. Pārlūkojiet to pirms sākat!
