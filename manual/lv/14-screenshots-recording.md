# Ekrānuzņēmumi un ierakstīšana

Viss, ko varat paņemt no ekrāna, ir piesaistīts taustiņam `Print Screen`. Viens taustiņš pats par sevi uzņem attēlu, un modifikatori uzņem ierakstu, krāsu vai tekstu apgabala iekšienē. Ja jūsu tastatūrai vispār nav taustiņa `Print Screen`, `Super + Ctrl + Alt + C` uzņem to pašu ekrānuzņēmumu, un `Super + Ctrl + C` atver visu kopumu kā izvēlni.

| Taustiņu kombinācija | Funkcija |
| ------ | -------- |
| `Print Screen` | Ekrānuzņēmums |
| `Super + Ctrl + Alt + C` | Ekrānuzņēmums |
| `Alt + Print Screen` | Ekrāna ieraksts (vai apturēt to, kas pašlaik notiek) |
| `Super + Shift + Ctrl + Alt + C` | Ekrāna ieraksts bez audio, izlaižot izvēlni (nospiediet vēlreiz, lai apturētu) |
| `Super + Print Screen` | Krāsu atlasītājs |
| `Super + Ctrl + Print Screen` | Izvilkt tekstu no apgabala |
| `Super + Ctrl + C` | Tveršanas izvēlne |
| `Super + Ctrl + .` | Pārkodēt attēlu vai video |

## Ekrānuzņēmumi

Nospiediet `Print Screen` (vai `Super + Ctrl + Alt + C`), un Omasnap, Omarchy ekrānuzņēmumu rīks, nofiksē fokusēto monitoru, pirms parādās tā pārklājums, tāpēc, kamēr jūs mērķējat, nekas nepārbīdās. Velciet brīvas formas apgabalu, noklikšķiniet uz loga, lai to nofotografētu, vai noklikšķiniet uz tukšas vietas, lai nofotografētu visu monitoru. Pirms zīmēšanas nospiediet `S`, lai tvertu ritināmu apgabalu. Pārdomājāt? Nospiediet to pašu taustiņu vēlreiz, lai aizvērtu Omasnap.

Kad esat atlasījis apgabalu, Omasnap saglabā uzņēmumu, iekopē to starpliktuvē un parāda paziņojumu ar tā sīktēlu, tāpat kā saglabāts ekrāna ieraksts. Izvēlieties Open, lai apskatītu saglabāto uzņēmumu savā attēlu skatītājā, vai Edit, lai tam pievienotu anotācijas.

Anotāciju redaktors var zīmēt bultiņas, līnijas, figūras, izcēlumus, numurētus marķierus, tekstu un drošas redakcijas. Tas var arī apgriezt vai izgriezt daļu attēla, izvilkt no tā tekstu un pievienot fonu. Redaktorā nospiediet `Return`, lai iekopētu un saglabātu gatavo PNG, `Ctrl + C`, lai to iekopētu bez saglabāšanas, vai `Ctrl + S`, lai to saglabātu bez kopēšanas.

Saglabātie ekrānuzņēmumi pēc noklusējuma nonāk `~/Pictures/Screenshots` ar nosaukumu, piemēram, `screenshot-2026-08-13_14-22-05-firefox.png`. Iestatiet vides mainīgo `OMASNAP_SCREENSHOT_DIR`, lai izmantotu citu direktoriju. Skatiet [BUJ](51-faq.md), kur likt vides mainīgos. Omasnap izveido direktoriju, kad saglabā pirmo uzņēmumu. Iestatiet `[output] autosave = false` failā `~/.config/omasnap/omasnap.conf`, lai atspējotu automātisko saglabāšanu; uzņēmumi tad tiek tikai iekopēti un uz 7 sekundēm parādīti priekšskatījumā, ko varat paturēt uz ekrāna ar tā piespraušanas pogu vai `Ctrl + P`.

No termināļa `omarchy screenshot` atver to pašu pārklājumu, un jūs varat izvēlēties tā sākuma režīmu: `omarchy capture screenshot region`, `windows`, `fullscreen` vai `scroll`. Otrais arguments `copy` vai `save` nosūta uzņēmumu uzreiz uz attiecīgo mērķi. Lai pirms izvadīšanas rediģētu, izmantojiet `omarchy screenshot --editor=overlay` pilnekrāna redaktoram vai `omarchy screenshot --editor=window` atsevišķam logam.

### Atlasītāja vadīšana no tastatūras

Kamēr atlase ir atvērta, pele jums nav vajadzīga nemaz:

| Taustiņš | Funkcija |
| --- | -------- |
| `S` | Ieslēgt/izslēgt ritināmā apgabala režīmu |
| `Super + Arrow keys` | Pārvietoties starp logiem logu režīmā |
| `Return` | Tvert izcelto logu |
| `Ctrl + A` | Tvert visu fokusēto monitoru |
| `R` | Atjaunot pēdējo šajā sesijā uzzīmēto apgabalu |
| `Esc` | Aizvērt Omasnap |

Šīs piesaistes pastāv tikai tad, kamēr Omasnap ir atvērts, tāpēc tās nevar konfliktēt ne ar ko jūsu pašu konfigurācijā.

## Ekrāna ierakstīšana

`Alt + Print Screen` atver _Trigger > Capture > Screenrecord_, kas jautā, ko vēlaties skaņu celiņā: bez audio, darbvirsmas audio, darbvirsmas plus mikrofons vai darbvirsmas plus mikrofons plus tīmekļa kamera. Tas pēdējais variants parādās tikai tad, ja jums tiešām ir pieslēgta kamera. Izvēlieties vienu, un Omarchy ieraksta atlasītājs ļaus jums vilkt apgabalu vai noklikšķināt uz loga vai monitora. Lai izlaistu izvēlni un uzreiz ierakstītu bez audio, nospiediet `Super + Shift + Ctrl + Alt + C`.

Rezultāts ir MP4 failā `~/Videos` ar nosaukumu `screenrecording-2026-08-13_14-22-05.mp4`. Iestatiet `OMARCHY_SCREENRECORD_DIR`, lai to mainītu, bet ņemiet vērā, ka atšķirībā no ekrānuzņēmumu direktorija šim ir jau iepriekš jāpastāv, citādi ieraksts atsakās sākties.

Ierakstīšana darbojas ar gpu-screen-recorder, kas kodē ar GPU pie 60fps un, ja nepieciešams, pāriet uz CPU. Viss, kas ir lielāks par 4K, tiek ierakstīts 4K izšķirtspējā, tāpēc fails atskaņojas visur. Ar GPU, ko tas neatbalsta, piemēram, Apple Silicon, Omarchy tā vietā ieraksta ar wf-recorder.

Kamēr ierakstāt, augšējā joslā parādās mazs indikators. Noklikšķiniet uz tā, lai apturētu. Varat apturēt arī vēlreiz ar `Alt + Print Screen` vai ar ierakstu _Stop Screenrecording_ sadaļā _Trigger > Capture > Screenrecord_, kas parādās tikai tad, kamēr kaut kas tiešām tiek ierakstīts.

Apturēšana pirms faila nodošanas jums nedaudz sakārto: pirmais kadrs tiek apgriezts, un, ja ir audio, tā skaļums tiek izlīdzināts (līdz -14 LUFS) un pašā sākumā esošais sprakšķis tiek apklusināts. Tad parādās paziņojums ar sīktēlu no ieraksta. Izvēlieties _Open_, lai atskaņotu failu Omaview, vai _Cut_, lai to apgrieztu Omacut.

### Redzamās taustiņu kombinācijas

Veidojat ekrāna ierakstu demonstrācijai? Ieslēdziet _Trigger > Toggle > Visible Hotkeys On_ (vai palaidiet `omarchy toggle visible-hotkeys`), un katra jūsu nospiestā taustiņu kombinācija parādīsies uz ekrāna kā taustiņu rinda. Tiek rādītas tikai kombinācijas ar `Super`, `Ctrl` vai `Alt`, nekad tas, ko jūs rakstāt, tāpēc parole nenonāks ierakstā. _Visible Hotkeys Off_ tajā pašā vietā to atkal izslēdz.

### Tīmekļa kameras pārklājums

Kad ierakstāt ar tīmekļa kameru, kamera parādās kā piesprausts, apgriezts portreta logs tā apakšējā labajā stūrī, ko jūs ierakstāt. Ja tā atrodas virsū kaut kam, kas jums vajadzīgs, mainiet tās izmēru uz vietas:

| Taustiņu kombinācija | Funkcija |
| ------ | -------- |
| `Super + Alt + [` | Padarīt tīmekļa kameras pārklājumu mazāku |
| `Super + Alt + ]` | Padarīt tīmekļa kameras pārklājumu lielāku |

Ir trīs izmēri (mazs, vidējs un liels), un taustiņu kombinācijas pārslēdzas starp tiem. Vidējais ir noklusējums. Tie ir proporcionāli ierakstam, tāpēc kamera aizņem to pašu kadra daļu neatkarīgi no tā, vai ierakstāt 1080p monitoru vai 6K monitoru. Un, ja ierakstījāt apgabalu, nevis visu displeju, pārklājums noenkurojas pie tā apgabala stūra, nevis pie monitora stūra, tāpēc tas paliek kadra iekšpusē.

Varat to izsaukt arī tieši ar `omarchy capture webcam resize small` vai `reset`, lai atgrieztos pie vidējā izmēra.

## Ekrāna kopīgošana zvanā

Kad videozvanā nospiežat kopīgošanas pogu neatkarīgi no tā, vai tas ir Google Meet, Zoom, Teams vai Slack pārlūkprogrammā vai kā tīmekļa lietotne, Omarchy atver savu atlasītāju un jautā, ko otrai pusei vajadzētu redzēt. Tas seko jūsu motīvam un parāda katras izvēles priekšskatījumu.

1. Sāciet kopīgošanu no zvana tāpat, kā jūs to darītu jebkurā citā sistēmā.
2. Izvēlieties, ko kopīgot: vienu no saviem ekrāniem (tā ir cilne, kurā atlasītājs atveras), vienu logu vai apgabalu, ko jūs izvelkat.
3. Noklikšķiniet uz priekšskatījuma. Pietiek ar vienu klikšķi.

Apturiet kopīgošanu no paša zvana.

Tas pats atlasītājs parādās jebkurai citai lietotnei, kas lūdz tvert jūsu ekrānu.

## Teksts, QR kodi un krāsas

`Super + Ctrl + Print Screen` atlasa apgabalu un ievieto tajā esošo tekstu starpliktuvē. Tas ir aprakstīts sadaļā [teksta izvilkšana](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ dara to pašu triku ar QR kodiem. Atlasiet apgabalu ar kodu tajā, un atšifrētā vērtība nonāk starpliktuvē. Tas meklē tikai QR kodus, nevis citus svītrkodus.

Atšifrētā vērtība nonāk starpliktuvē un nekur citur. Tā netiek drukāta, tās nav paziņojumā, un tā nepaliek [starpliktuves vēsturē](11-unified-clipboard-history.md#clipboard-history). QR kodi parasti satur noslēpumus, piemēram, divfaktoru autentifikācijas iestatīšanas kodu, un jūs nevēlaties, lai tas būtu žurnālā. Ielīmēšana joprojām darbojas labi.

`Super + Print Screen` (vai _Trigger > Capture > Color_) pārvērš kursoru par pipeti. Noklikšķiniet uz jebkā uz ekrāna, un krāsa nonāk starpliktuvē. Nospiediet taustiņu kombināciju vēlreiz, lai izietu, neko neizvēloties.

## Pārkodēšana pirms kopīgošanas

4K ekrāna ieraksts vai neapstrādāts HEIC no jūsu tālruņa bieži ir pārāk liels, lai to vienkārši nosūtītu. `Super + Ctrl + .` (vai _Trigger > Transcode_) to novērš. Tas piedāvā jums failu atlasītāju ar neskaidro meklēšanu pār `~/Pictures` un `~/Videos`, pēc tam jautā formātu un izmēru.

Attēli tiek pārveidoti par jpg vai png augstā, vidējā vai zemā kvalitātē, kas ierobežo platumu līdz 3160, 2160 un 1080 pikseļiem. Video tiek pārveidoti par mp4 vai animētu gif 4k, 1080p vai 720p izšķirtspējā. Pārveidotais fails tiek ierakstīts blakus oriģinālam ar izšķirtspēju nosaukumā (`demo-1080p.mp4`), un ceļš tiek iekopēts starpliktuvē kā faila URI, tāpēc varat to ielīmēt tieši lietotnē, kas pieņem failu nomešanu.

Tas darbojas arī no termināļa, ja jau zināt, ko vēlaties: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Ir arī `omarchy transcode ascii`, kas pārvērš attēlu ASCII mākslā. Tas galvenokārt ir paredzēts [zīmola veidošanai](42-branding.md).

## Nosūtīšana kaut kur

Kad fails ir rokā, `Super + Ctrl + S` atver izvēlni Share un nosūta to uz citu ierīci jūsu tīklā, izmantojot LocalSend. Skatiet [LocalSend](20-guis.md#localsend) par to.
