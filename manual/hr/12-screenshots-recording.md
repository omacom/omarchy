# Snimke zaslona i snimanje

Sve što možete zgrabiti sa zaslona visi o tipki Print Screen. Jedna tipka sama snima sliku, a modifikatori snimaju video, boju ili tekst unutar područja. Ako vaša tipkovnica uopće nema tipku Print Screen, `Super + Ctrl + Alt + C` snima istu snimku zaslona, a `Super + Ctrl + C` otvara cijeli skup kao izbornik.

| Hotkey | Function |
| ------ | -------- |
| `Print Screen` | Snimka zaslona |
| `Super + Ctrl + Alt + C` | Snimka zaslona |
| `Alt + Print Screen` | Snimanje zaslona (ili zaustavljanje onoga koje je u tijeku) |
| `Super + Shift + Ctrl + Alt + C` | Snimanje zaslona bez zvuka, uz preskakanje izbornika (ponovno pritisnite za zaustavljanje) |
| `Super + Print Screen` | Alat za odabir boje |
| `Super + Ctrl + Print Screen` | Izdvajanje teksta iz područja |
| `Super + Ctrl + C` | Izbornik za snimanje |
| `Super + Ctrl + .` | Transkodiranje slike ili videozapisa |

## Snimke zaslona

Pritisnite `Print Screen` (ili `Super + Ctrl + Alt + C`) i Omasnap će uhvatiti fokusirani monitor prije nego što se pojavi njegov prekrivni sloj, pa se ništa ne pomiče ispod vas dok ciljate. Povucite slobodno područje, kliknite prozor da biste ga snimili ili kliknite prazan prostor da biste snimili cijeli monitor. Pritisnite `S` prije crtanja da biste snimili područje koje se pomiče. Predomislili ste se? Ponovno pritisnite istu tipku da biste zatvorili Omasnap.

Nakon što odaberete područje, Omasnap sprema snimku, kopira je u međuspremnik i prikazuje obavijest s njezinom sličicom, kao što to čini spremljena snimka zaslona. Odaberite Open da biste pogledali spremljenu snimku u pregledniku slika ili Edit da biste je označili.

Uređivač za bilješke može crtati strelice, crte, oblike, isticanja, numerirane oznake, tekst i sigurne redakcije; obrezati ili izrezati dio slike; OCR-om izdvojiti njezin tekst; i dodati pozadinu. U uređivaču pritisnite `Enter` da biste kopirali i spremili gotovi PNG, `Ctrl + C` da biste ga kopirali bez spremanja ili `Ctrl + S` da biste ga spremili bez kopiranja.

Spremljene snimke zaslona prema zadanim postavkama završavaju u `~/Pictures/Screenshots`, s nazivom kao što je `screenshot-2026-08-13_14-22-05-firefox.png`. Postavite `OMASNAP_SCREENSHOT_DIR` da biste koristili drugi direktorij — pogledajte [česta pitanja](46-faq.md) za informacije o tome gdje staviti varijable okruženja sesije. Omasnap stvara direktorij kada sprema prvu snimku. Postavite `[output] autosave = false` u `~/.config/omasnap/omasnap.conf` da biste onemogućili automatsko spremanje; snimke se tada samo kopiraju i prikazuju u pregledu 7 sekundi, a možete ga zadržati na zaslonu njegovim gumbom za prikvačivanje ili tipkama `Ctrl + P`.

Iz terminala, `omarchy screenshot` otvara isti prekrivni sloj, a možete odabrati i njegov početni način rada: `omarchy capture screenshot region`, `windows`, `fullscreen` ili `scroll`. Drugi argument `copy` ili `save` šalje snimku izravno na to odredište. Za uređivanje prije izlaza upotrijebite `omarchy screenshot --editor=overlay` za uređivač preko cijelog zaslona ili `omarchy screenshot --editor=window` za zaseban prozor.

### Upravljanje alatom za odabir tipkovnicom

Dok je odabir aktivan, uopće ne morate koristiti miš:

| Key | Function |
| --- | -------- |
| `S` | Uključivanje/isključivanje načina područja koje se pomiče |
| `Super + Arrow keys` | Kretanje među prozorima u načinu rada s prozorima |
| `Return` | Snimanje istaknutog prozora |
| `Ctrl + A` | Snimanje cijelog fokusiranog monitora |
| `R` | Vraćanje zadnjeg područja nacrtanog u ovoj sesiji |
| `Esc` | Zatvaranje Omasnapa |

Te tipkovničke veze postoje samo dok je Omasnap otvoren, pa se ne mogu sudariti ni s čim u vašoj vlastitoj konfiguraciji.

## Snimanje zaslona

`Alt + Print Screen` otvara _Trigger > Capture > Screenrecord_, koji vas pita što želite na zvučnoj podlozi: bez zvuka, zvuk radne površine, radnu površinu plus mikrofon ili radnu površinu plus mikrofon plus web-kameru. Ta se zadnja opcija prikazuje samo ako vam je kamera doista priključena. Odaberite jednu i Omarchyjev alat za odabir snimanja omogućit će vam da povučete područje ili kliknete prozor ili monitor. Da biste preskočili izbornik i odmah snimali bez zvuka, pritisnite `Super + Shift + Ctrl + Alt + C`.

Snimanje se izvodi pomoću gpu-screen-recordera, koji kodira na GPU-u pri 60fps i prema potrebi se vraća na CPU. Sve veće od 4K snima se u 4K, pa se datoteka reproducira posvuda. Na GPU-ima koje ne podržava, kao što je Apple Silicon, Omarchy umjesto toga snima pomoću wf-recordera. Rezultat je MP4 u `~/Videos`, nazvan `screenrecording-2026-08-13_14-22-05.mp4`. Postavite `OMARCHY_SCREENRECORD_DIR` da biste to promijenili — ali imajte na umu da, za razliku od direktorija za snimke zaslona, ovaj već mora postojati, inače se snimanje odbija pokrenuti.

Dok snimate, u traci se pojavljuje mali pokazatelj. Kliknite ga da biste zaustavili snimanje. Možete ga zaustaviti i ponovnim pritiskom na `Alt + Print Screen` ili unosom _Stop Screenrecording_ pod _Trigger > Capture > Screenrecord_, koji se prikazuje samo dok se nešto doista snima.

Zaustavljanje prije predaje datoteke obavlja malo pospremanja: prvi kadar se odreže, a ako postoji zvuk, normalizira se na -14 LUFS, pri čemu se pucketanje PipeWire snimanja na samom početku utiša. Zatim se pojavljuje obavijest sa sličicom iz snimke. Odaberite _Open_ da biste reproducirali datoteku u Omaviewu ili _Cut_ da biste je skratili u Omacutu.

### Preklapanje web-kamere

Kada snimate web-kamerom, kamera se pojavljuje kao prikvačen, obrezan portretni prozor u donjem desnom kutu onoga što snimate. Ako stoji preko nečega što vam treba, promijenite joj veličinu u letu:

| Hotkey | Function |
| ------ | -------- |
| `Super + Alt + [` | Smanjivanje preklapanja web-kamere |
| `Super + Alt + ]` | Povećavanje preklapanja web-kamere |

Postoje tri veličine — mala, srednja i velika — a tipkovnički prečaci korak po korak prelaze između njih. Srednja je zadana. Proporcionalne su snimci, pa kamera zauzima isti udio kadra bez obzira snimate li 1080p monitor ili 6K monitor. A ako ste snimili područje, a ne cijeli zaslon, preklapanje se sidri za kut tog područja, a ne monitora, pa ostaje unutar snimke.

Možete ga pozvati i izravno naredbom `omarchy-capture-webcam-resize small` ili `reset` da biste se vratili na srednju veličinu.

## Tekst, QR kodovi i boje

`Super + Ctrl + Print Screen` odabire područje i OCR-om ga prenosi u međuspremnik. To je kako treba obrađeno u [Izdvajanje teksta i diktiranje](11-text-extraction-dictation.md).

_Trigger > Capture > QR Code_ radi isti trik za QR kodove. Odaberite područje s kodom u njemu i dekodirana vrijednost odlazi u međuspremnik. Traži samo QR kodove — gusti sadržaj zaslona inače ima običaj lažno se prikazati kao crtični kod. Vrijedi znati: dekodirana vrijednost odlazi u međuspremnik i nigdje drugdje. Ne ispisuje se, nije u obavijesti i označena je kao osjetljiva, pa ne ostaje u [povijesti međuspremnika](08-unified-clipboard-history.md). QR kodovi redovito nose tajne — `otpauth://` URI iza koda za postavljanje 2FA, primjerice — a to ne želite u zapisniku. Lijepljenje i dalje radi bez problema.

`Super + Print Screen` (ili _Trigger > Capture > Color_) pretvara pokazivač u kapaljku. Kliknite bilo što na zaslonu i boja će završiti u međuspremniku. Ponovno pritisnite tipkovnički prečac da biste odustali bez odabira.

## Transkodiranje prije dijeljenja

Snimka zaslona u 4K ili sirovi HEIC s vašeg telefona često su preveliki da biste ih samo poslali. `Super + Ctrl + .` (ili _Trigger > Transcode_) rješava to. Nudi vam neizraziti alat za odabir datoteka nad `~/Pictures` i `~/Videos`, a zatim vas pita za format i veličinu.

Slike idu u jpg ili png u visokoj, srednjoj ili niskoj kvaliteti, što ograničava širinu na 3160, 2160 i 1080 piksela. Videozapisi idu u mp4 ili animirani gif u 4k, 1080p ili 720p. Pretvorena datoteka zapisuje se pokraj izvornika, s razlučivošću u nazivu — `demo-1080p.mp4` — a putanja se kopira u međuspremnik kao URI datoteke, pa je možete zalijepiti izravno u aplikaciju koja prihvaća ispuštanje datoteka.

Radi i iz terminala, ako već znate što želite: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Postoji i `omarchy transcode ascii`, koji sliku pretvara u ASCII umjetnost — taj je uglavnom za [brendiranje](41-branding.md).

## Slanje nekamo

Kada imate datoteku, `Super + Ctrl + S` otvara izbornik Share i šalje je na drugi uređaj u vašoj mreži putem LocalSenda. Za to pogledajte [GUIs](22-guis.md).
