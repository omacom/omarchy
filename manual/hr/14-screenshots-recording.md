# Snimke zaslona i snimanje

Sve što možete dohvatiti sa zaslona visi o tipki `Print Screen`. Sama tipka snima sliku, a modifikatori snimaju video, boju ili tekst unutar područja. Ako vaša tipkovnica uopće nema tipku `Print Screen`, `Super + Ctrl + Alt + C` snima istu snimku zaslona, a `Super + Ctrl + C` otvara cijeli skup kao izbornik.

| Tipkovni prečac | Funkcija |
| ------ | -------- |
| `Print Screen` | Snimka zaslona |
| `Super + Ctrl + Alt + C` | Snimka zaslona |
| `Alt + Print Screen` | Snimanje zaslona (ili zaustavljanje onoga koje je u tijeku) |
| `Super + Shift + Ctrl + Alt + C` | Snimanje zaslona bez zvuka, uz preskakanje izbornika (pritisnite ponovno za zaustavljanje) |
| `Super + Print Screen` | Alat za odabir boje |
| `Super + Ctrl + Print Screen` | Izdvajanje teksta iz područja |
| `Super + Ctrl + C` | Izbornik za snimanje |
| `Super + Ctrl + .` | Transkodiranje slike ili videa |

## Snimke zaslona

Pritisnite `Print Screen` (ili `Super + Ctrl + Alt + C`) i Omasnap, Omarchyjev alat za snimke zaslona, snima fokusirani monitor prije nego što se pojavi njegov sloj, pa se ništa ne pomiče pod vama dok ciljate. Povucite slobodno područje, kliknite prozor da biste ga snimili ili kliknite prazan prostor da biste snimili cijeli monitor. Pritisnite `S` prije crtanja da biste snimili područje koje se pomiče. Predomislili ste se? Ponovno pritisnite istu tipku da biste zatvorili Omasnap.

Nakon što odaberete područje, Omasnap sprema snimku, kopira je u međuspremnik i prikazuje obavijest s njezinom minijaturom, kao što to čini spremljena snimka zaslona. Odaberite Otvori da biste pogledali spremljenu snimku u pregledniku slika ili Uredi da biste je označili.

Uređivač za označavanje može crtati strelice, linije, oblike, isticanja, numerirane oznake, tekst i sigurne redakcije. Može i obrezati ili izrezati dio slike, izdvojiti njezin tekst i dodati pozadinu. U uređivaču pritisnite `Return` da biste kopirali i spremili gotovi PNG, `Ctrl + C` da biste ga kopirali bez spremanja ili `Ctrl + S` da biste ga spremili bez kopiranja.

Spremljene snimke zaslona prema zadanim postavkama završavaju u `~/Pictures/Screenshots`, s nazivom poput `screenshot-2026-08-13_14-22-05-firefox.png`. Postavite varijablu okruženja `OMASNAP_SCREENSHOT_DIR` da biste koristili drugi direktorij. Pogledajte [česta pitanja](51-faq.md) da biste saznali gdje staviti varijable okruženja. Omasnap stvara direktorij kada sprema prvu snimku. Postavite `[output] autosave = false` u `~/.config/omasnap/omasnap.conf` da biste onemogućili automatsko spremanje; snimke se tada samo kopiraju i prikazuju u pregledu na 7 sekundi koji možete zadržati na zaslonu gumbom za prikvačivanje ili tipkama `Ctrl + P`.

Iz terminala, `omarchy screenshot` otvara isti sloj, a možete odabrati njegov početni način rada: `omarchy capture screenshot region`, `windows`, `fullscreen` ili `scroll`. Drugi argument `copy` ili `save` šalje snimku izravno na to odredište. Za uređivanje prije izlaza upotrijebite `omarchy screenshot --editor=overlay` za uređivač preko cijelog zaslona ili `omarchy screenshot --editor=window` za zaseban prozor.

### Upravljanje alatom za odabir s tipkovnice

Dok je odabir otvoren, uopće ne morate koristiti miš:

| Tipka | Funkcija |
| --- | -------- |
| `S` | Uključivanje/isključivanje načina područja koje se pomiče |
| `Super + Arrow keys` | Kretanje među prozorima u načinu Prozor |
| `Return` | Snimanje istaknutog prozora |
| `Ctrl + A` | Snimanje cijelog fokusiranog monitora |
| `R` | Vraćanje zadnjeg područja nacrtanog u ovoj sesiji |
| `Esc` | Zatvaranje Omasnapa |

Ove poveznice postoje samo dok je Omasnap otvoren, pa se ne mogu sudariti ni s čim u vašoj vlastitoj konfiguraciji.

## Snimanje zaslona

`Alt + Print Screen` otvara _Trigger > Snimanje > Snimanje zaslona_, koji vas pita što želite na zvučnoj podlozi: bez zvuka, zvuk radne površine, zvuk radne površine i mikrofon ili zvuk radne površine, mikrofon i web-kamera. Ta se zadnja opcija pojavljuje samo ako zapravo imate priključenu kameru. Odaberite jednu i Omarchyjev alat za odabir snimanja omogućit će vam da povučete područje ili kliknete prozor ili monitor. Da biste preskočili izbornik i odmah snimali bez zvuka, pritisnite `Super + Shift + Ctrl + Alt + C`.

Rezultat je MP4 u `~/Videos`, nazvan `screenrecording-2026-08-13_14-22-05.mp4`. Postavite `OMARCHY_SCREENRECORD_DIR` da biste to promijenili, ali imajte na umu da, za razliku od direktorija za snimke zaslona, ovaj već mora postojati ili će snimanje odbiti započeti.

Snimanje radi na gpu-screen-recorderu, koji kodira na GPU-u pri 60fps i prebacuje se na CPU ako mora. Sve veće od 4K snima se u 4K, pa se datoteka reproducira posvuda. Na GPU-ovima koje ne podržava, poput onih u Apple Siliconu, Omarchy umjesto toga snima pomoću wf-recordera.

Dok snimate, u gornjoj se traci pojavljuje mali indikator. Kliknite ga da biste zaustavili snimanje. Možete ga zaustaviti i ponovnim pritiskom na `Alt + Print Screen` ili stavkom _Zaustavi snimanje zaslona_ pod _Trigger > Snimanje > Snimanje zaslona_, koja se pojavljuje samo dok se nešto zapravo snima.

Zaustavljanje malo pospremi prije nego što vam preda datoteku: prvi se kadar izrezuje, a ako ima zvuka, njegova se glasnoća ujednačava (na -14 LUFS) i puckanje na samom početku se utišava. Zatim se pojavljuje obavijest s minijaturom iz snimke. Odaberite _Otvori_ da biste reproducirali datoteku u Omaviewu ili _Izreži_ da biste je skratili u Omacutu.

### Sloj web-kamere

Kada snimate s web-kamerom, kamera se pojavljuje kao prikvačen, obrezan portretni prozor u donjem desnom kutu onoga što snimate. Ako stoji preko nečega što vam treba, promijenite joj veličinu u letu:

| Tipkovni prečac | Funkcija |
| ------ | -------- |
| `Super + Alt + [` | Smanjivanje sloja web-kamere |
| `Super + Alt + ]` | Povećavanje sloja web-kamere |

Postoje tri veličine (mala, srednja i velika) i tipkovni prečaci korak po korak prelaze između njih. Srednja je zadana. Proporcionalne su snimci, pa kamera zauzima isti udio kadra bez obzira snimate li monitor od 1080p ili 6K. A ako ste snimili područje, a ne cijeli zaslon, sloj se sidri za kut tog područja, a ne monitora, pa ostaje unutar snimke.

Možete ga pozvati i izravno s `omarchy capture webcam resize small` ili `reset` da biste se vratili na srednju veličinu.

## Dijeljenje zaslona u pozivu

Kada pritisnete gumb za dijeljenje u videopozivu, bilo da je to Google Meet, Zoom, Teams ili Slack u pregledniku ili kao web-aplikacija, Omarchy otvara vlastiti alat za odabir i pita što bi druga strana trebala vidjeti. Slijedi vašu temu i prikazuje pregled svakog odabira.

1. Započnite dijeljenje iz poziva, na isti način kao na bilo kojem drugom sustavu.
2. Odaberite što ćete dijeliti: jedan od svojih zaslona (to je kartica na kojoj se alat za odabir otvara), jedan prozor ili područje koje ćete povući.
3. Kliknite pregled. Dovoljan je jedan klik.

Zaustavite dijeljenje iz samog poziva.

Isti se alat za odabir pojavljuje za bilo koju drugu aplikaciju koja zatraži snimanje vašeg zaslona.

## Tekst, QR kodovi i boje

`Super + Ctrl + Print Screen` odabire područje i stavlja tekst iz njega u međuspremnik. To je obrađeno u [izdvajanju teksta](15-text-extraction-dictation.md#text-extraction).

_Trigger > Snimanje > QR Code_ radi isti trik za QR kodove. Odaberite područje s kodom i dekodirana vrijednost odlazi u međuspremnik. Traži samo QR kodove, a ne druge crtične kodove.

Dekodirana vrijednost odlazi u međuspremnik i nigdje drugdje. Ne ispisuje se, nije u obavijesti i ne zadržava se u [povijesti međuspremnika](11-unified-clipboard-history.md#clipboard-history). QR kodovi redovito nose tajne, poput koda za postavljanje dvofaktorske autentifikacije, a to ne želite u zapisniku. Lijepljenje i dalje radi bez problema.

`Super + Print Screen` (ili _Trigger > Snimanje > Boja_) pretvara pokazivač u kapaljku. Kliknite bilo što na zaslonu i boja će završiti u međuspremniku. Ponovno pritisnite tipkovni prečac da biste odustali bez odabira.

## Transkodiranje prije dijeljenja

Snimka zaslona u 4K ili sirovi HEIC s vašeg telefona često su preveliki da biste ih samo poslali. `Super + Ctrl + .` (ili _Trigger > Transkodiranje_) to rješava. Nudi vam neizraziti alat za odabir datoteka nad `~/Pictures` i `~/Videos`, a zatim traži format i veličinu.

Slike idu u jpg ili png u visokoj, srednjoj ili niskoj kvaliteti, što ograničava širinu na 3160, 2160 i 1080 piksela. Videozapisi idu u mp4 ili animirani gif u 4k, 1080p ili 720p. Pretvorena datoteka zapisuje se pokraj izvornika s razlučivošću u nazivu (`demo-1080p.mp4`), a putanja se kopira u međuspremnik kao URI datoteke, pa je možete zalijepiti izravno u aplikaciju koja prihvaća ispuštanje datoteka.

Radi i iz terminala, ako već znate što želite: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Postoji i `omarchy transcode ascii`, koji sliku pretvara u ASCII umjetnost. Taj je uglavnom za [brendiranje](42-branding.md).

## Slanje nekamo

Kada imate datoteku, `Super + Ctrl + S` otvara izbornik za dijeljenje i šalje je na drugi uređaj na vašoj mreži putem LocalSend. Za to pogledajte [LocalSend](20-guis.md#localsend).
