# Snimke zaslona i snimanje

Sve što možete uhvatiti sa zaslona visi o tipki `Print Screen`. Sama tipka snima sliku, a modifikatori snimaju video, boju ili tekst unutar područja. Ako vaša tipkovnica uopće nema tipku `Print Screen`, `Super + Ctrl + Alt + C` snima istu snimku zaslona, a `Super + Ctrl + C` otvara cijeli skup kao izbornik.

| Prečac | Funkcija |
| ------ | -------- |
| `Print Screen` | Snimka zaslona |
| `Super + Ctrl + Alt + C` | Snimka zaslona |
| `Alt + Print Screen` | Snimanje zaslona (ili zaustavljanje onoga koje je u tijeku) |
| `Super + Shift + Ctrl + Alt + C` | Snimanje zaslona bez zvuka, uz preskakanje izbornika (pritisnite ponovno za zaustavljanje) |
| `Super + Print Screen` | Birač boja |
| `Super + Ctrl + Print Screen` | Izdvajanje teksta iz područja |
| `Super + Ctrl + C` | Izbornik snimanja |
| `Super + Ctrl + .` | Transkodiranje slike ili videa |

## Snimke zaslona

Pritisnite `Print Screen` (ili `Super + Ctrl + Alt + C`) i Omasnap, Omarchyjev alat za snimke zaslona, snima monitor u fokusu prije nego što se pojavi njegov sloj, pa se ništa ne pomiče pod vama dok ciljate. Povucite slobodno područje, kliknite prozor da biste ga snimili ili kliknite prazan prostor da biste snimili cijeli monitor. Pritisnite `S` prije crtanja da biste snimili područje koje se pomiče. Predomislili ste se? Pritisnite istu tipku ponovno da biste odbacili Omasnap.

Nakon što odaberete područje, Omasnap sprema snimku, kopira je u međuspremnik i prikazuje obavijest s njezinom sličicom, kao što to čini spremljena snimka zaslona. Odaberite Open da biste spremljenu snimku pogledali u pregledniku slika ili Edit da biste je označili.

Uređivač za označavanje može crtati strelice, crte, oblike, isticanja, numerirane oznake, tekst i sigurne redakcije. Može i obrezati ili izrezati dio slike, izdvojiti njezin tekst i dodati pozadinu. U uređivaču pritisnite `Return` da biste kopirali i spremili gotov PNG, `Ctrl + C` da biste ga kopirali bez spremanja ili `Ctrl + S` da biste ga spremili bez kopiranja.

Spremljene snimke zaslona prema zadanim postavkama završavaju u `~/Pictures/Screenshots`, s nazivom kao što je `screenshot-2026-08-13_14-22-05-firefox.png`. Postavite varijablu okruženja `OMASNAP_SCREENSHOT_DIR` da biste koristili drugi direktorij. Pogledajte [Česta pitanja](51-faq.md) za mjesto gdje treba staviti varijable okruženja. Omasnap stvara direktorij kad sprema prvu snimku. Postavite `[output] autosave = false` u `~/.config/omasnap/omasnap.conf` da biste onemogućili automatsko spremanje; snimke se tada samo kopiraju i prikazuju u pregledu 7 sekundi, a možete ga zadržati na zaslonu njegovim gumbom za prikvačivanje ili s `Ctrl + P`.

Iz terminala `omarchy screenshot` otvara isti sloj, a možete odabrati njegov početni način rada: `omarchy capture screenshot region`, `windows`, `fullscreen` ili `scroll`. Drugi argument `copy` ili `save` šalje snimku izravno na to odredište. Za uređivanje prije ispisa upotrijebite `omarchy screenshot --editor=overlay` za uređivač preko cijelog zaslona ili `omarchy screenshot --editor=window` za zaseban prozor.

### Upravljanje biračem s tipkovnice

Dok je odabir otvoren, uopće ne morate koristiti miš:

| Tipka | Funkcija |
| --- | -------- |
| `S` | Uključivanje/isključivanje načina područja koje se pomiče |
| `Super + Arrow keys` | Kretanje među prozorima u načinu Window |
| `Return` | Snimanje istaknutog prozora |
| `Ctrl + A` | Snimanje cijelog monitora u fokusu |
| `R` | Vraćanje zadnjeg područja nacrtanog u ovoj sesiji |
| `Esc` | Odbacivanje Omasnapa |

Te veze postoje samo dok je Omasnap otvoren, pa se ne mogu sudariti ni s čim u vašoj vlastitoj konfiguraciji.

## Snimanje zaslona

`Alt + Print Screen` otvara _Trigger > Capture > Screenrecord_, koji pita što želite na zvučnoj podlozi: bez zvuka, zvuk radne površine, radnu površinu plus mikrofon ili radnu površinu plus mikrofon plus web-kameru. Ta zadnja opcija pojavljuje se samo ako vam je kamera stvarno priključena. Odaberite jednu i Omarchyjev birač za snimanje omogućuje vam da povučete područje ili kliknete prozor ili monitor. Da biste preskočili izbornik i odmah snimali bez zvuka, pritisnite `Super + Shift + Ctrl + Alt + C`.

Rezultat je MP4 u `~/Videos`, nazvan `screenrecording-2026-08-13_14-22-05.mp4`. Postavite `OMARCHY_SCREENRECORD_DIR` da biste to promijenili, ali imajte na umu da, za razliku od direktorija za snimke zaslona, ovaj već mora postojati, inače snimanje odbija započeti.

Snimanje radi na gpu-screen-recorder, koji kodira na GPU-u pri 60fps i po potrebi se vraća na CPU. Sve veće od 4K snima se u 4K, pa se datoteka reproducira posvuda. Na GPU-ovima koje ne podržava, kao što je Apple Silicon, Omarchy umjesto toga snima s wf-recorder.

Dok snimate, u gornjoj traci pojavljuje se mali pokazatelj. Kliknite ga da biste zaustavili. Možete zaustaviti i ponovno s `Alt + Print Screen` ili unosom _Stop Screenrecording_ pod _Trigger > Capture > Screenrecord_, koji se pojavljuje samo dok se nešto stvarno snima.

Zaustavljanje malo pospremi prije nego što vam preda datoteku: prva sličica se odreže, a ako ima zvuka, njegova glasnoća se izjednači (na -14 LUFS) i pucketanje na samom početku se utiša. Zatim se pojavljuje obavijest sa sličicom iz snimke. Odaberite _Open_ da biste datoteku reproducirali u Omaview ili _Cut_ da biste je odrezali u Omacut.

### Vidljivi prečaci

Snimate screencast? Uključite _Trigger > Toggle > Visible Hotkeys On_ (ili pokrenite `omarchy toggle visible-hotkeys`) i svaki prečac koji pritisnete pojavit će se na zaslonu kao red tipki. Prikazuju se samo kombinacije sa `Super`, `Ctrl` ili `Alt`, nikad ono što tipkate, pa lozinka neće završiti u snimci. _Visible Hotkeys Off_ na istom mjestu ponovno to isključuje.

### Sloj web-kamere

Kad snimate s web-kamerom, kamera se pojavljuje kao prikvačen, obrezan portretni prozor u donjem desnom kutu onoga što snimate. Ako stoji na nečemu što vam treba, promijenite joj veličinu u hodu:

| Prečac | Funkcija |
| ------ | -------- |
| `Super + Alt + [` | Smanjivanje sloja web-kamere |
| `Super + Alt + ]` | Povećavanje sloja web-kamere |

Postoje tri veličine (mala, srednja i velika) i prečaci se kreću među njima. Srednja je zadana. Proporcionalne su snimci, pa kamera zauzima isti udio kadra bez obzira snimate li monitor od 1080p ili od 6K. A ako ste snimili područje, a ne cijeli zaslon, sloj se sidri na kut tog područja, a ne monitora, pa ostaje unutar snimke.

Možete ga pozvati i izravno s `omarchy capture webcam resize small` ili `reset` da biste se vratili na srednju veličinu.

## Dijeljenje zaslona u pozivu

Kad pritisnete gumb za dijeljenje u videopozivu, bilo da je to u Google Meet, Zoom, Teams ili Slack u pregledniku ili kao web-aplikacija, Omarchy otvara vlastiti birač i pita što bi druga strana trebala vidjeti. Slijedi vašu temu i prikazuje pregled svakog izbora.

1. Počnite dijeliti iz poziva, na isti način kao na bilo kojem drugom sustavu.
2. Odaberite što ćete dijeliti: jedan od vaših zaslona (to je kartica na kojoj se birač otvara), jedan prozor ili područje koje povučete.
3. Kliknite pregled. Dovoljan je jedan klik.

Prestanite dijeliti iz samog poziva.

Isti birač pojavljuje se za svaku drugu aplikaciju koja zatraži snimanje vašeg zaslona.

## Tekst, QR kodovi i boje

`Super + Ctrl + Print Screen` odabire područje i stavlja tekst u njemu u međuspremnik. To je obrađeno u [izdvajanju teksta](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ radi isti trik za QR kodove. Odaberite područje s kodom u njemu i dekodirana vrijednost odlazi u međuspremnik. Traži samo QR kodove, ne druge crtične kodove.

Dekodirana vrijednost odlazi u međuspremnik i nikamo drugdje. Ne ispisuje se, nije u obavijesti i ne ostaje u [povijesti međuspremnika](11-unified-clipboard-history.md#clipboard-history). QR kodovi rutinski nose tajne, kao što je kod za postavljanje dvofaktorske provjere autentičnosti, a to ne želite u zapisniku. Lijepljenje i dalje radi bez problema.

`Super + Print Screen` (ili _Trigger > Capture > Color_) pretvara pokazivač u kapaljku. Kliknite bilo što na zaslonu i boja završava u međuspremniku. Pritisnite prečac ponovno da biste izašli bez odabira.

## Transkodiranje prije dijeljenja

Snimka zaslona u 4K ili sirovi HEIC s telefona često su preveliki da biste ih samo poslali. `Super + Ctrl + .` (ili _Trigger > Transcode_) to rješava. Nudi vam birač datoteka s neizrazitim pretraživanjem preko `~/Pictures` i `~/Videos`, a zatim pita za format i veličinu.

Slike idu u jpg ili png pri visokoj, srednjoj ili niskoj, što ograničava širinu na 3160, 2160 i 1080 piksela. Videozapisi idu u mp4 ili animirani gif pri 4k, 1080p ili 720p. Pretvorena datoteka zapisuje se pokraj izvornika s razlučivošću u nazivu (`demo-1080p.mp4`), a putanja se kopira u međuspremnik kao URI datoteke, pa je možete zalijepiti izravno u aplikaciju koja prima ispuštanje datoteka.

Radi i iz terminala, ako već znate što želite: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Postoji i `omarchy transcode ascii`, koji sliku pretvara u ASCII umjetnost. Taj je uglavnom za [brendiranje](42-branding.md).

### Povećavanje razlučivosti i transkripcija

Dvije dodatne naredbe koriste [lokalne modele](32-ai.md#local-models), pa ništa ne napušta vaš stroj:

- `omarchy media upscale photo.png --5k` povećava sliku i sprema je pokraj izvornika. Prvo postavite model s `omarchy models use best upscale`.
- `omarchy media transcribe meeting.m4a` ispisuje što je rečeno u snimci ili videozapisu, a `omarchy media transcribe talk.mp4 -o talk.srt` izrađuje titlove. Prvo postavite model s `omarchy models use best voice`.

## Slanje nekamo

Kad imate datoteku, `Super + Ctrl + S` otvara izbornik Share i šalje je na drugi uređaj na vašoj mreži putem LocalSend. Za to pogledajte [LocalSend](20-guis.md#localsend).
