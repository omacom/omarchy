# Ekrānuzņēmumi un ierakstīšana

Viss, ko vari noķert no ekrāna, ir piesaistīts `Print Screen` taustiņam. Viens taustiņš pats par sevi uzņem attēlu, bet modifikatori uzņem ierakstu, krāsu vai tekstu reģionā. Ja tavai tastatūrai `Print Screen` taustiņa nav vispār, `Super + Ctrl + Alt + C` uzņem to pašu ekrānuzņēmumu, bet `Super + Ctrl + C` atver visu kopu kā izvēlni.

| Hotkey | Function |
| ------ | -------- |
| `Print Screen` | Ekrānuzņēmums |
| `Super + Ctrl + Alt + C` | Ekrānuzņēmums |
| `Alt + Print Screen` | Ekrāna ierakstīšana (vai apturēt to, kas jau notiek) |
| `Super + Shift + Ctrl + Alt + C` | Ekrāna ierakstīšana bez skaņas, izlaižot izvēlni (nospied vēlreiz, lai apturētu) |
| `Super + Print Screen` | Krāsu pipete |
| `Super + Ctrl + Print Screen` | Izgūt tekstu no reģiona |
| `Super + Ctrl + C` | Uzņemšanas izvēlne |
| `Super + Ctrl + .` | Pārkodēt attēlu vai video |

## Ekrānuzņēmumi

Nospied `Print Screen` (vai `Super + Ctrl + Alt + C`), un Omasnap, Omarchy ekrānuzņēmumu rīks, nofiksē fokusēto monitoru, pirms parādās tā pārklājums, tāpēc nekas nepārbīdās zem tevis, kamēr tu mērķē. Velc brīvas formas reģionu, noklikšķini uz loga, lai to uzņemtu, vai noklikšķini tukšā vietā, lai uzņemtu visu monitoru. Nospied `S` pirms zīmēšanas, lai uzņemtu ritināmu reģionu. Pārdomāji? Nospied to pašu taustiņu vēlreiz, lai aizvērtu Omasnap.

Pēc apgabala atlasīšanas Omasnap saglabā uzņemto, kopē to starpliktuvē un parāda paziņojumu ar tā sīktēlu, tāpat kā saglabāts ekrāna ieraksts. Izvēlies Open, lai apskatītu saglabāto uzņēmumu savā attēlu skatītājā, vai Edit, lai to anotētu.

Anotāciju redaktors var zīmēt bultas, līnijas, formas, izcēlumus, numurētus marķierus, tekstu un drošas redakcijas. Tas var arī apgriezt vai izgriezt daļu attēla, izgūt tā tekstu un pievienot fonu. Redaktorā nospied `Return`, lai kopētu un saglabātu gatavo PNG, `Ctrl + C`, lai to kopētu nesaglabājot, vai `Ctrl + S`, lai to saglabātu nekopējot.

Saglabātie ekrānuzņēmumi pēc noklusējuma nonāk `~/Pictures/Screenshots` ar tādu nosaukumu kā `screenshot-2026-08-13_14-22-05-firefox.png`. Iestati vides mainīgo `OMASNAP_SCREENSHOT_DIR`, lai izmantotu citu direktoriju. Skatiet [bieži uzdotos jautājumus](51-faq.md), lai uzzinātu, kur likt vides mainīgos. Omasnap izveido direktoriju, kad saglabā pirmo uzņēmumu. Iestati `[output] autosave = false` failā `~/.config/omasnap/omasnap.conf`, lai atspējotu automātisko saglabāšanu; uzņēmumi tad tiek tikai kopēti un parādīti priekšskatījumā uz 7 sekundēm, ko vari paturēt ekrānā ar tā piespraušanas pogu vai `Ctrl + P`.

No termināļa `omarchy screenshot` atver to pašu pārklājumu, un tu vari izvēlēties tā sākuma režīmu: `omarchy capture screenshot region`, `windows`, `fullscreen` vai `scroll`. Otrais arguments `copy` vai `save` nosūta uzņēmumu uzreiz uz attiecīgo mērķi. Lai rediģētu pirms izvades, izmanto `omarchy screenshot --editor=overlay` pilnekrāna redaktoram vai `omarchy screenshot --editor=window` atsevišķam logam.

### Izvēles vadīšana no tastatūras

Kamēr atlase ir atvērta, tev peli nemaz nevajag izmantot:

| Key | Function |
| --- | -------- |
| `S` | Pārslēgt ritināmā reģiona režīmu |
| `Super + Arrow keys` | Pārvietoties starp logiem logu režīmā |
| `Return` | Uzņemt izcelto logu |
| `Ctrl + A` | Uzņemt visu fokusēto monitoru |
| `R` | Atjaunot pēdējo šajā sesijā uzzīmēto reģionu |
| `Esc` | Aizvērt Omasnap |

Šīs saistes pastāv tikai tad, kad Omasnap ir atvērts, tāpēc tās nevar konfliktēt ne ar ko tavā paša konfigurācijā.

## Ekrāna ierakstīšana

`Alt + Print Screen` atver _Trigger > Capture > Screenrecord_, kas jautā, ko tu vēlies skaņu celiņā: bez skaņas, darbvirsmas skaņu, darbvirsmas skaņu plus mikrofonu vai darbvirsmas skaņu plus mikrofonu plus tīmekļa kameru. Pēdējais variants parādās tikai tad, ja tev tiešām ir pievienota kamera. Izvēlies vienu, un Omarchy ierakstīšanas izvēlne ļauj tev vilkt reģionu vai noklikšķināt uz loga vai monitora. Lai izlaistu izvēlni un uzreiz ierakstītu bez skaņas, nospied `Super + Shift + Ctrl + Alt + C`.

Rezultāts ir MP4 failā `~/Videos` ar nosaukumu `screenrecording-2026-08-13_14-22-05.mp4`. Iestati `OMARCHY_SCREENRECORD_DIR`, lai to mainītu, bet ņem vērā, ka atšķirībā no ekrānuzņēmumu direktorijas šai jau ir jāpastāv, citādi ierakstīšana atsakās sākties.

Ierakstīšana darbojas uz gpu-screen-recorder, kas kodē uz GPU ar 60fps un atkāpjas uz CPU, ja nākas. Viss, kas ir lielāks par 4K, tiek ierakstīts 4K, tāpēc fails atskaņojas visur. Uz GPU, kurus tas neatbalsta, piemēram, Apple Silicon, Omarchy tā vietā ieraksta ar wf-recorder.

Kamēr tu ieraksti, augšējā joslā parādās neliels indikators. Noklikšķini uz tā, lai apturētu. Vari apturēt arī ar `Alt + Print Screen` vēlreiz vai ar ierakstu _Stop Screenrecording_ sadaļā _Trigger > Capture > Screenrecord_, kas parādās tikai tad, kad kaut kas tiešām tiek ierakstīts.

Apturēšana pirms faila nodošanas tev veic nelielu sakārtošanu: pirmais kadrs tiek nogriezts, un, ja ir skaņa, tās skaļums tiek izlīdzināts (līdz -14 LUFS) un pašā sākumā esošais klikšķis tiek apklusināts. Tad parādās paziņojums ar sīktēlu no ieraksta. Izvēlies _Open_, lai atskaņotu failu Omaview, vai _Cut_, lai to apgrieztu Omacut.

### Redzamās taustiņkombinācijas

Taisi ekrāna ierakstu ar paskaidrojumiem? Ieslēdz _Trigger > Toggle > Visible Hotkeys On_ (vai palaid `omarchy toggle visible-hotkeys`), un katra taustiņkombinācija, ko tu nospied, parādās ekrānā kā taustiņu rinda. Tiek rādītas tikai kombinācijas ar `Super`, `Ctrl` vai `Alt`, nekad tas, ko tu raksti, tāpēc parole ierakstā nenonāks. _Visible Hotkeys Off_ tajā pašā vietā to atkal izslēdz.

### Tīmekļa kameras pārklājums

Kad tu ieraksti ar tīmekļa kameru, kamera parādās kā piesprausts, apgriezts portreta logs tā apakšējā labējā stūrī, ko tu ieraksti. Ja tas atrodas virs kaut kā, kas tev vajadzīgs, maini tā izmēru lidojumā:

| Hotkey | Function |
| ------ | -------- |
| `Super + Alt + [` | Samazināt tīmekļa kameras pārklājumu |
| `Super + Alt + ]` | Palielināt tīmekļa kameras pārklājumu |

Ir trīs izmēri (mazs, vidējs un liels), un taustiņkombinācijas pārslēdzas starp tiem. Vidējais ir noklusējums. Tie ir proporcionāli ierakstam, tāpēc kamera aizņem to pašu kadra daļu neatkarīgi no tā, vai tu ieraksti 1080p monitoru vai 6K monitoru. Un, ja tu ierakstīji reģionu, nevis visu displeju, pārklājums noenkurojas pie tā reģiona stūra, nevis monitora stūra, tāpēc tas paliek kadra iekšpusē.

Vari to izsaukt arī tieši ar `omarchy capture webcam resize small` vai `reset`, lai atgrieztos pie vidējā.

## Ekrāna kopīgošana zvanā

Kad tu videozvanā nospied kopīgošanas pogu, neatkarīgi no tā, vai tas ir Google Meet, Zoom, Teams vai Slack pārlūkā vai kā tīmekļa lietotne, Omarchy atver savu izvēlni un jautā, ko otrai pusei vajadzētu redzēt. Tā seko tavai tēmai un parāda katras izvēles priekšskatījumu.

1. Sāc kopīgošanu no zvana tāpat, kā tu to darītu jebkurā citā sistēmā.
2. Izvēlies, ko kopīgot: vienu no saviem ekrāniem (tā ir cilne, kurā izvēlne atveras), vienu logu vai reģionu, ko tu izvelc.
3. Noklikšķini uz priekšskatījuma. Pietiek ar vienu klikšķi.

Apturi kopīgošanu no paša zvana.

Tā pati izvēlne parādās jebkurai citai lietotnei, kas lūdz uzņemt tavu ekrānu.

## Teksts, QR kodi un krāsas

`Super + Ctrl + Print Screen` atlasa reģionu un ieliek tajā esošo tekstu starpliktuvē. Tas ir aprakstīts sadaļā [teksta izgūšana](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ dara to pašu triku ar QR kodiem. Atlasi reģionu ar kodu tajā, un atšifrētā vērtība nonāk starpliktuvē. Tas meklē tikai QR kodus, nevis citus svītrkodus.

Atšifrētā vērtība nonāk starpliktuvē un nekur citur. Tā netiek drukāta, tās nav paziņojumā, un tā nepaliek [starpliktuves vēsturē](11-unified-clipboard-history.md#clipboard-history). QR kodi parasti nes noslēpumus, piemēram, divu faktoru autentifikācijas iestatīšanas kodu, un tu nevēlies, lai tas būtu žurnālā. Ielīmēšana joprojām darbojas labi.

`Super + Print Screen` (vai _Trigger > Capture > Color_) pārvērš kursoru par pipeti. Noklikšķini uz jebkā ekrānā, un krāsa nonāk starpliktuvē. Nospied taustiņkombināciju vēlreiz, lai izietu, neko neizvēloties.

## Pārkodēšana pirms kopīgošanas

4K ekrāna ieraksts vai neapstrādāts HEIC no tava tālruņa bieži ir pārāk liels, lai to vienkārši nosūtītu. `Super + Ctrl + .` (vai _Trigger > Transcode_) to novērš. Tas piedāvā tev neskaidru failu izvēlni pār `~/Pictures` un `~/Videos`, pēc tam jautā formātu un izmēru.

Attēli tiek pārvērsti par jpg vai png augstā, vidējā vai zemā kvalitātē, kas ierobežo platumu līdz 3160, 2160 un 1080 pikseļiem. Video tiek pārvērsti par mp4 vai animētu gif 4k, 1080p vai 720p izšķirtspējā. Pārveidotais fails tiek ierakstīts blakus oriģinālam ar izšķirtspēju nosaukumā (`demo-1080p.mp4`), un ceļš tiek kopēts starpliktuvē kā faila URI, tāpēc tu vari to ielīmēt tieši lietotnē, kas pieņem failu nomešanu.

Tas darbojas arī no termināļa, ja tu jau zini, ko vēlies: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Ir arī `omarchy transcode ascii`, kas pārvērš attēlu ASCII mākslā. Tas galvenokārt ir paredzēts [zīmola veidošanai](42-branding.md).

### Mērogošana uz augšu un transkribēšana

Vēl divas komandas izmanto [lokālos modeļus](32-ai.md#local-models), tāpēc nekas neatstāj tavu datoru:

- `omarchy media upscale photo.png --5k` padara attēlu lielāku un saglabā to blakus oriģinālam. Vispirms iestati modeli ar `omarchy models use best upscale`.
- `omarchy media transcribe meeting.m4a` izdrukā, kas teikts ierakstā vai video, bet `omarchy media transcribe talk.mp4 -o talk.srt` izveido subtitrus. Vispirms iestati modeli ar `omarchy models use best voice`.

## Nosūtīšana kaut kur

Kad fails tev ir, `Super + Ctrl + S` atver Share izvēlni un nosūta to uz citu ierīci tavā tīklā, izmantojot LocalSend. Par to skatiet [LocalSend](20-guis.md#localsend).
