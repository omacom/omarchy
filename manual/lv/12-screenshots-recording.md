# Ekrānuzņēmumi un ierakstīšana

Viss, ko vari noķert no ekrāna, ir piesaistīts Print Screen taustiņam. Viens pats taustiņš uzņem attēlu, bet ar modifikatoriem — ierakstu, krāsu vai tekstu reģionā. Ja tavai tastatūrai Print Screen taustiņa nav vispār, `Super + Ctrl + Alt + C` uzņem to pašu ekrānuzņēmumu, bet `Super + Ctrl + C` atver visu komplektu kā izvēlni.

| Hotkey | Function |
| ------ | -------- |
| `Print Screen` | Ekrānuzņēmums |
| `Super + Ctrl + Alt + C` | Ekrānuzņēmums |
| `Alt + Print Screen` | Ekrāna ieraksts (vai apturēt to, kas jau darbojas) |
| `Super + Shift + Ctrl + Alt + C` | Ekrāna ieraksts bez audio, izlaižot izvēlni (nospied vēlreiz, lai apturētu) |
| `Super + Print Screen` | Krāsu pipete |
| `Super + Ctrl + Print Screen` | Izvilkt tekstu no reģiona |
| `Super + Ctrl + C` | Uzņemšanas izvēlne |
| `Super + Ctrl + .` | Pārkodēt attēlu vai video |

## Ekrānuzņēmumi

Nospied `Print Screen` (vai `Super + Ctrl + Alt + C`), un Omasnap nofiksē fokusā esošo monitoru, pirms parādās tā pārklājums, tāpēc nekas nepārbīdās, kamēr tu tēmē. Velc brīvas formas reģionu, noklikšķini uz loga, lai to uzņemtu, vai noklikšķini tukšā vietā, lai uzņemtu visu monitoru. Pirms zīmēšanas nospied `S`, lai uzņemtu ritināmu reģionu. Pārdomāji? Nospied to pašu taustiņu vēlreiz, lai aizvērtu Omasnap.

Pēc apgabala atlasīšanas Omasnap saglabā uzņemto, kopē to starpliktuvē un parāda paziņojumu ar tā sīktēlu, tāpat kā saglabāts ekrāna ieraksts. Izvēlies Open, lai apskatītu saglabāto attēlu savā attēlu skatītājā, vai Edit, lai to anotētu.

Anotāciju redaktors var zīmēt bultas, līnijas, formas, izcēlumus, numurētus marķierus, tekstu un drošas redakcijas; apgriezt vai izgriezt attēla daļu; ar OCR atpazīt tā tekstu; un pievienot fonu. Redaktorā nospied `Enter`, lai kopētu un saglabātu gatavo PNG, `Ctrl + C`, lai kopētu bez saglabāšanas, vai `Ctrl + S`, lai saglabātu bez kopēšanas.

Saglabātie ekrānuzņēmumi pēc noklusējuma nonāk `~/Pictures/Screenshots` ar nosaukumu, piemēram, `screenshot-2026-08-13_14-22-05-firefox.png`. Iestati `OMASNAP_SCREENSHOT_DIR`, lai izmantotu citu direktoriju — kur likt sesijas vides mainīgos, skati [BUJ](46-faq.md). Omasnap izveido direktoriju, kad saglabā pirmo attēlu. Iestati `[output] autosave = false` failā `~/.config/omasnap/omasnap.conf`, lai atspējotu automātisko saglabāšanu; tad uzņemtais tiek tikai kopēts un 7 sekundes rādīts priekšskatījumā, ko vari paturēt uz ekrāna ar tā piespraušanas pogu vai `Ctrl + P`.

No termināļa `omarchy screenshot` atver to pašu pārklājumu, un tu vari izvēlēties tā sākuma režīmu: `omarchy capture screenshot region`, `windows`, `fullscreen` vai `scroll`. Otrais arguments `copy` vai `save` nosūta attēlu uzreiz uz attiecīgo galamērķi. Lai pirms izvades rediģētu, izmanto `omarchy screenshot --editor=overlay` pilnekrāna redaktoram vai `omarchy screenshot --editor=window` atsevišķam logam.

### Atlasītāja vadīšana no tastatūras

Kamēr atlase ir atvērta, pele tev vispār nav vajadzīga:

| Key | Function |
| --- | -------- |
| `S` | Pārslēgt ritināmā reģiona režīmu |
| `Super + Arrow keys` | Pārvietoties starp logiem logu režīmā |
| `Return` | Uzņemt izcelto logu |
| `Ctrl + A` | Uzņemt visu fokusā esošo monitoru |
| `R` | Atjaunot pēdējo šajā sesijā uzzīmēto reģionu |
| `Esc` | Aizvērt Omasnap |

Šīs piesaistes pastāv tikai kamēr Omasnap ir atvērts, tāpēc tās nevar konfliktēt ne ar ko tavā paša konfigurācijā.

## Ekrāna ierakstīšana

`Alt + Print Screen` atver _Trigger > Capture > Screenrecord_, kas pajautā, ko vēlies skaņu celiņā: bez audio, darbvirsmas audio, darbvirsma plus mikrofons vai darbvirsma plus mikrofons plus tīmekļa kamera. Pēdējā iespēja parādās tikai tad, ja tev tiešām ir pievienota kamera. Izvēlies vienu, un Omarchy ieraksta atlasītājs ļaus tev vilkt reģionu vai noklikšķināt uz loga vai monitora. Lai izlaistu izvēlni un uzreiz ierakstītu bez audio, nospied `Super + Shift + Ctrl + Alt + C`.

Ierakstīšana darbojas ar gpu-screen-recorder, kas kodē ar GPU 60fps ātrumā un, ja vajag, pārslēdzas uz CPU. Viss, kas lielāks par 4K, tiek ierakstīts 4K, lai fails atskaņotos visur. GPU, ko tas neatbalsta, piemēram, Apple Silicon, gadījumā Omarchy tā vietā ieraksta ar wf-recorder. Rezultāts ir MP4 failā `~/Videos` ar nosaukumu `screenrecording-2026-08-13_14-22-05.mp4`. Iestati `OMARCHY_SCREENRECORD_DIR`, lai to mainītu — bet ņem vērā: atšķirībā no ekrānuzņēmumu direktorija šim ir jau jāpastāv, citādi ierakstīšana atsakās sākties.

Kamēr ieraksti, joslā parādās mazs indikators. Noklikšķini uz tā, lai apturētu. Vari apturēt arī vēlreiz ar `Alt + Print Screen` vai ar ierakstu _Stop Screenrecording_ sadaļā _Trigger > Capture > Screenrecord_, kas parādās tikai tad, kamēr kaut kas tiešām tiek ierakstīts.

Apturēšana pirms faila nodošanas tev nedaudz sakārto: pirmais kadrs tiek apgriezts, un, ja ir audio, tas tiek normalizēts līdz -14 LUFS, pašā sākumā apklusinot PipeWire uzņemšanas klikšķi. Tad parādās paziņojums ar ieraksta sīktēlu. Izvēlies _Open_, lai atskaņotu failu Omaview, vai _Cut_, lai to apgrieztu Omacut.

### Tīmekļa kameras pārklājums

Kad ieraksti ar tīmekļa kameru, kamera parādās kā piesprausts, apgriezts portreta logs tā apakšējā labajā stūrī, ko ieraksti. Ja tā atrodas virsū kaut kam vajadzīgam, maini tās izmēru lidojumā:

| Hotkey | Function |
| ------ | -------- |
| `Super + Alt + [` | Padarīt tīmekļa kameras pārklājumu mazāku |
| `Super + Alt + ]` | Padarīt tīmekļa kameras pārklājumu lielāku |

Ir trīs izmēri — mazs, vidējs un liels — un ātrie taustiņi pārslēdzas starp tiem. Vidējais ir noklusējums. Tie ir proporcionāli ierakstam, tāpēc kamera aizņem to pašu kadra daļu neatkarīgi no tā, vai ieraksti 1080p monitoru vai 6K monitoru. Un, ja ierakstīji reģionu, nevis visu displeju, pārklājums noenkurojas pie attiecīgā reģiona stūra, nevis monitora stūra, tāpēc tas paliek kadrā.

Vari to izsaukt arī tieši ar `omarchy-capture-webcam-resize small` vai `reset`, lai atgrieztos pie vidējā.

## Teksts, QR kodi un krāsas

`Super + Ctrl + Print Screen` atlasa reģionu un ar OCR pārnes tā tekstu starpliktuvē. Tas kārtīgi aprakstīts sadaļā [Teksta izvilkšana un diktēšana](11-text-extraction-dictation.md).

_Trigger > Capture > QR Code_ dara to pašu triku ar QR kodiem. Atlasi reģionu ar kodu tajā, un atšifrētā vērtība nonāk starpliktuvē. Tas meklē tikai QR kodus — blīvs ekrāna saturs citādi mēdz kļūdaini tikt uztverts kā svītrkods. Vērts zināt: atšifrētā vērtība nonāk starpliktuvē un nekur citur. Tā netiek drukāta, tās nav paziņojumā, un tā ir atzīmēta kā sensitīva, lai nepaliktu [starpliktuves vēsturē](08-unified-clipboard-history.md). QR kodi regulāri nes noslēpumus — piemēram, `otpauth://` URI aiz 2FA iestatīšanas koda — un tu nevēlies to žurnālā. Ielīmēšana joprojām darbojas labi.

`Super + Print Screen` (vai _Trigger > Capture > Color_) pārvērš kursoru par pipeti. Noklikšķini uz jebkā uz ekrāna, un krāsa nonāk starpliktuvē. Nospied ātro taustiņu vēlreiz, lai izietu, neko neizvēloties.

## Pārkodēšana pirms kopīgošanas

4K ekrāna ieraksts vai neapstrādāts HEIC no tava tālruņa bieži ir pārāk liels, lai to vienkārši nosūtītu. `Super + Ctrl + .` (vai _Trigger > Transcode_) to atrisina. Tas piedāvā tev failu atlasītāju ar izplūdušo meklēšanu pāri `~/Pictures` un `~/Videos`, pēc tam pajautā formātu un izmēru.

Attēli tiek pārveidoti par jpg vai png augstā, vidējā vai zemā kvalitātē, kas ierobežo platumu līdz 3160, 2160 un 1080 pikseļiem. Video tiek pārveidoti par mp4 vai animētu gif 4k, 1080p vai 720p izšķirtspējā. Pārveidotais fails tiek ierakstīts blakus oriģinālam ar izšķirtspēju nosaukumā — `demo-1080p.mp4` — un ceļš tiek kopēts starpliktuvē kā faila URI, lai tu varētu to ielīmēt tieši lietotnē, kas pieņem failu nomešanu.

Tas darbojas arī no termināļa, ja jau zini, ko vēlies: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Ir arī `omarchy transcode ascii`, kas pārvērš attēlu ASCII mākslā — tas galvenokārt paredzēts [zīmola veidošanai](41-branding.md).

## Nosūtīšana kaut kur

Kad fails ir gatavs, `Super + Ctrl + S` atver Share izvēlni un nosūta to uz citu ierīci tavā tīklā, izmantojot LocalSend. Par to skati [grafiskās saskarnes](22-guis.md).
