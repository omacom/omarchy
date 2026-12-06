# Ekrānuzņēmumi un ierakstīšana

Viss, ko vari noķert no ekrāna, ir piesaistīts taustiņam `Print Screen`. Viens pats taustiņš uzņem attēlu, bet ar modifikatoriem vari ierakstīt ekrānu, paņemt krāsu vai tekstu kādā apgabalā. Ja tavai tastatūrai taustiņa `Print Screen` nav vispār, `Super + Ctrl + Alt + C` uzņem to pašu ekrānuzņēmumu, bet `Super + Ctrl + C` atver visu kopumu kā izvēlni.

| Karstais taustiņš | Funkcija |
| ------ | -------- |
| `Print Screen` | Ekrānuzņēmums |
| `Super + Ctrl + Alt + C` | Ekrānuzņēmums |
| `Alt + Print Screen` | Ekrāna ierakstīšana (vai apturēt to, kas jau notiek) |
| `Super + Shift + Ctrl + Alt + C` | Ekrāna ierakstīšana bez audio, izlaižot izvēlni (nospied vēlreiz, lai apturētu) |
| `Super + Print Screen` | Krāsu pipete |
| `Super + Ctrl + Print Screen` | Izvilkt tekstu no apgabala |
| `Super + Ctrl + C` | Uzņemšanas izvēlne |
| `Super + Ctrl + .` | Pārkodēt attēlu vai video |

## Ekrānuzņēmumi

Nospied `Print Screen` (vai `Super + Ctrl + Alt + C`), un Omasnap, Omarchy ekrānuzņēmumu rīks, nofiksē fokusēto monitoru, pirms parādās tā pārklājums, tāpēc, kamēr tu mērķē, nekas zem tevis nepārbīdās. Velc brīvas formas apgabalu, noklikšķini uz loga, lai to uzņemtu, vai noklikšķini tukšā vietā, lai uzņemtu visu monitoru. Pirms zīmēšanas nospied `S`, lai uzņemtu ritināmu apgabalu. Pārdomāji? Nospied to pašu taustiņu vēlreiz, lai aizvērtu Omasnap.

Pēc apgabala izvēles Omasnap saglabā uzņemto, kopē to starpliktuvē un parāda paziņojumu ar tā sīktēlu, tāpat kā saglabāta ekrāna ieraksta gadījumā. Izvēlies Open, lai apskatītu saglabāto attēlu savā attēlu skatītājā, vai Edit, lai to anotētu.

Anotāciju redaktors var zīmēt bultas, līnijas, figūras, izcēlumus, numurētus marķierus, tekstu un drošas redakcijas. Tas var arī apgriezt vai izgriezt attēla daļu, izvilkt tā tekstu un pievienot fonu. Redaktorā nospied `Return`, lai kopētu un saglabātu gatavo PNG, `Ctrl + C`, lai to kopētu nesaglabājot, vai `Ctrl + S`, lai to saglabātu nekopējot.

Saglabātie ekrānuzņēmumi pēc noklusējuma nonāk `~/Pictures/Screenshots` ar nosaukumu, piemēram, `screenshot-2026-08-13_14-22-05-firefox.png`. Iestati vides mainīgo `OMASNAP_SCREENSHOT_DIR`, lai izmantotu citu direktoriju. Skati [BUJ](51-faq.md), kur likt vides mainīgos. Omasnap izveido direktoriju, kad saglabā pirmo attēlu. Iestati `[output] autosave = false` failā `~/.config/omasnap/omasnap.conf`, lai atspējotu automātisko saglabāšanu; tad uzņemtais tiek tikai kopēts un 7 sekundes rādīts priekšskatījumā, ko vari paturēt uz ekrāna ar tā piespraušanas pogu vai `Ctrl + P`.

No termināļa `omarchy screenshot` atver to pašu pārklājumu, un vari izvēlēties tā sākuma režīmu: `omarchy capture screenshot region`, `windows`, `fullscreen` vai `scroll`. Otrais arguments `copy` vai `save` nosūta attēlu tieši uz to galamērķi. Lai pirms izvadīšanas rediģētu, izmanto `omarchy screenshot --editor=overlay` pilnekrāna redaktoram vai `omarchy screenshot --editor=window` atsevišķam logam.

### Izvēles vadīšana no tastatūras

Kamēr izvēle ir atvērta, peli nemaz nevajag izmantot:

| Taustiņš | Funkcija |
| --- | -------- |
| `S` | Pārslēgt ritināma apgabala režīmu |
| `Super + Arrow keys` | Pārvietoties starp logiem logu režīmā |
| `Return` | Uzņemt iezīmēto logu |
| `Ctrl + A` | Uzņemt visu fokusēto monitoru |
| `R` | Atjaunot pēdējo šajā sesijā uzzīmēto apgabalu |
| `Esc` | Aizvērt Omasnap |

Šīs piesaistes pastāv tikai, kamēr Omasnap ir atvērts, tāpēc tās nevar konfliktēt ne ar ko tavā paša konfigurācijā.

## Ekrāna ierakstīšana

`Alt + Print Screen` atver _Trigger > Capture > Screenrecord_, kas pajautā, ko vēlies skaņu celiņā: bez audio, darbvirsmas audio, darbvirsmas audio plus mikrofons vai darbvirsmas audio plus mikrofons plus tīmekļa kamera. Pēdējā iespēja parādās tikai tad, ja kamera tev patiešām ir pievienota. Izvēlies vienu, un Omarchy ierakstīšanas izvēle ļaus tev vilkt apgabalu vai noklikšķināt uz loga vai monitora. Lai izlaistu izvēlni un uzreiz ierakstītu bez audio, nospied `Super + Shift + Ctrl + Alt + C`.

Rezultāts ir MP4 failā `~/Videos` ar nosaukumu `screenrecording-2026-08-13_14-22-05.mp4`. Iestati `OMARCHY_SCREENRECORD_DIR`, lai to mainītu, bet ņem vērā, ka atšķirībā no ekrānuzņēmumu direktorijas šai jau jāpastāv, citādi ierakstīšana atsakās sākties.

Ierakstīšana darbojas ar gpu-screen-recorder, kas kodē ar GPU pie 60fps un pāriet uz CPU, ja nākas. Viss, kas lielāks par 4K, tiek ierakstīts 4K, lai fails atskaņotos visur. GPU, ko tas neatbalsta, piemēram, Apple Silicon gadījumā, Omarchy tā vietā ieraksta ar wf-recorder.

Kamēr tu ieraksti, augšējā joslā parādās neliels indikators. Noklikšķini uz tā, lai apturētu. Vari apturēt arī vēlreiz ar `Alt + Print Screen` vai ar ierakstu _Stop Screenrecording_ sadaļā _Trigger > Capture > Screenrecord_, kas parādās tikai, kamēr kaut kas patiešām tiek ierakstīts.

Apturēšana pirms faila nodošanas tev veic nelielu sakārtošanu: pirmais kadrs tiek apgriezts, un, ja ir audio, tā skaļums tiek izlīdzināts (līdz -14 LUFS) un klikšķis pašā sākumā tiek apklusināts. Pēc tam parādās paziņojums ar ieraksta sīktēlu. Izvēlies _Open_, lai atskaņotu failu Omaview, vai _Cut_, lai to apgrieztu Omacut.

### Tīmekļa kameras pārklājums

Kad ieraksti ar tīmekļa kameru, kamera parādās kā piesprausts, apgriezts portreta logs tā apakšējā labajā stūrī, ko ieraksti. Ja tā atrodas virsū kaut kam, kas tev vajadzīgs, maini tās izmēru lidojumā:

| Karstais taustiņš | Funkcija |
| ------ | -------- |
| `Super + Alt + [` | Padarīt tīmekļa kameras pārklājumu mazāku |
| `Super + Alt + ]` | Padarīt tīmekļa kameras pārklājumu lielāku |

Ir trīs izmēri (mazs, vidējs un liels), un karstie taustiņi pāriet starp tiem. Vidējais ir noklusējums. Tie ir proporcionāli ierakstam, tāpēc kamera aizņem vienādu kadra daļu, neatkarīgi no tā, vai ieraksti 1080p monitoru vai 6K monitoru. Un, ja ierakstīji apgabalu, nevis visu displeju, pārklājums noenkurojas pie tā apgabala stūra, nevis monitora stūra, tāpēc tas paliek kadrā.

Vari to izsaukt arī tieši ar `omarchy capture webcam resize small` vai `reset`, lai atgrieztos pie vidējā.

## Ekrāna kopīgošana zvanā

Kad videozvanā nospied kopīgošanas pogu, neatkarīgi no tā, vai tas ir Google Meet, Zoom, Teams vai Slack pārlūkā vai kā tīmekļa lietotne, Omarchy atver savu izvēli un pajautā, ko otrai pusei vajadzētu redzēt. Tā seko tavai tēmai un rāda katras izvēles priekšskatījumu.

1. Sāc kopīgošanu no zvana, tāpat kā jebkurā citā sistēmā.
2. Izvēlies, ko kopīgot: vienu no saviem ekrāniem (tā ir cilne, kurā izvēle atveras), vienu logu vai apgabalu, ko izvelc.
3. Noklikšķini uz priekšskatījuma. Pietiek ar vienu klikšķi.

Pārtrauc kopīgošanu no paša zvana.

Tā pati izvēle parādās jebkurai citai lietotnei, kas lūdz uzņemt tavu ekrānu.

## Teksts, QR kodi un krāsas

`Super + Ctrl + Print Screen` izvēlas apgabalu un ieliek tajā esošo tekstu starpliktuvē. Tas ir aprakstīts sadaļā [teksta izvilkšana](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ dara to pašu triku ar QR kodiem. Izvēlies apgabalu ar kodu, un atšifrētā vērtība nonāk starpliktuvē. Tas meklē tikai QR kodus, nevis citus svītrkodus.

Atšifrētā vērtība nonāk starpliktuvē un nekur citur. Tā netiek drukāta, tā nav paziņojumā un tā nepaliek [starpliktuves vēsturē](11-unified-clipboard-history.md#clipboard-history). QR kodi parasti satur noslēpumus, piemēram, divfaktoru autentifikācijas iestatīšanas kodu, un tu nevēlies, lai tas būtu žurnālā. Ielīmēšana joprojām darbojas labi.

`Super + Print Screen` (vai _Trigger > Capture > Color_) pārvērš kursoru par pipeti. Noklikšķini uz jebkā uz ekrāna, un krāsa nonāk starpliktuvē. Nospied karsto taustiņu vēlreiz, lai izietu, neko neizvēloties.

## Pārkodēšana pirms kopīgošanas

4K ekrāna ieraksts vai neapstrādāts HEIC no tava tālruņa bieži ir pārāk liels, lai to vienkārši nosūtītu. `Super + Ctrl + .` (vai _Trigger > Transcode_) to atrisina. Tas piedāvā tev failu izvēli ar neskaidro meklēšanu pār `~/Pictures` un `~/Videos`, pēc tam pajautā formātu un izmēru.

Attēli tiek pārveidoti par jpg vai png augstā, vidējā vai zemā kvalitātē, kas ierobežo platumu līdz 3160, 2160 un 1080 pikseļiem. Video tiek pārveidoti par mp4 vai animētu gif 4k, 1080p vai 720p. Pārveidotais fails tiek ierakstīts blakus oriģinālam ar izšķirtspēju nosaukumā (`demo-1080p.mp4`), un ceļš tiek kopēts starpliktuvē kā faila URI, tāpēc vari to ielīmēt tieši lietotnē, kas pieņem failu nomešanu.

Tas darbojas arī no termināļa, ja jau zini, ko vēlies: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Ir arī `omarchy transcode ascii`, kas pārvērš attēlu ASCII mākslā. Tas galvenokārt ir paredzēts [zīmola veidošanai](42-branding.md).

## Nosūtīšana kaut kur

Kad fails ir gatavs, `Super + Ctrl + S` atver Share izvēlni un nosūta to uz citu ierīci tavā tīklā, izmantojot LocalSend. Par to skati [LocalSend](20-guis.md#localsend).
