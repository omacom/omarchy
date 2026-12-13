# Posnetki zaslona in snemanje

Vse, kar lahko zajamete z zaslona, visi na tipki `Print Screen`. Ta tipka sama posname sliko, z modifikatorji pa posnamete video, zajamete barvo ali besedilo znotraj območja. Če vaša tipkovnica tipke `Print Screen` sploh nima, `Super + Ctrl + Alt + C` posname isti posnetek zaslona, `Super + Ctrl + C` pa odpre celoten nabor kot meni.

| Bližnjica | Funkcija |
| ------ | -------- |
| `Print Screen` | Posnetek zaslona |
| `Super + Ctrl + Alt + C` | Posnetek zaslona |
| `Alt + Print Screen` | Snemanje zaslona (ali zaustavitev tistega, ki teče) |
| `Super + Shift + Ctrl + Alt + C` | Snemanje zaslona brez zvoka, brez menija (pritisnite znova za zaustavitev) |
| `Super + Print Screen` | Izbirnik barv |
| `Super + Ctrl + Print Screen` | Izvlečenje besedila iz območja |
| `Super + Ctrl + C` | Meni za zajem |
| `Super + Ctrl + .` | Prekodiranje slike ali videa |

## Posnetki zaslona

Pritisnite `Print Screen` (ali `Super + Ctrl + Alt + C`) in Omasnap, orodje za posnetke zaslona v Omarchy, zajame monitor v fokusu, še preden se prikaže njegovo prekrivanje, tako da se vam med merjenjem nič ne premakne. Povlecite prosto oblikovano območje, kliknite okno, da ga zajamete, ali kliknite prazen prostor, da zajamete celoten monitor. Pred risanjem pritisnite `S`, da zajamete pomikajoče se območje. Ste si premislili? Znova pritisnite isto tipko, da zaprete Omasnap.

Ko izberete območje, Omasnap shrani zajem, ga kopira v odložišče in prikaže obvestilo z njegovo sličico, tako kot shranjen posnetek zaslona. Izberite Open, da si shranjeni posnetek ogledate v pregledovalniku slik, ali Edit, da ga opremite z opombami.

Urejevalnik za opombe lahko riše puščice, črte, oblike, poudarke, oštevilčene oznake, besedilo in varne redakcije. Lahko tudi obreže ali izreže del slike, izvleče njeno besedilo in doda ozadje. V urejevalniku pritisnite `Return`, da kopirate in shranite končano sliko PNG, `Ctrl + C`, da jo kopirate brez shranjevanja, ali `Ctrl + S`, da jo shranite brez kopiranja.

Shranjeni posnetki zaslona privzeto pristanejo v `~/Pictures/Screenshots` z imenom, kot je `screenshot-2026-08-13_14-22-05-firefox.png`. Nastavite okoljsko spremenljivko `OMASNAP_SCREENSHOT_DIR`, če želite uporabiti drug imenik. Glejte [pogosta vprašanja](51-faq.md), kje nastaviti okoljske spremenljivke. Omasnap imenik ustvari, ko shrani prvi posnetek. Nastavite `[output] autosave = false` v `~/.config/omasnap/omasnap.conf`, da onemogočite samodejno shranjevanje; zajemi se nato samo kopirajo in prikažejo v predogledu za 7 sekund, ki ga lahko s pripenjalnim gumbom ali `Ctrl + P` obdržite na zaslonu.

Iz terminala `omarchy screenshot` odpre isto prekrivanje, izberete pa lahko tudi njegov začetni način: `omarchy capture screenshot region`, `windows`, `fullscreen` ali `scroll`. Drugi argument `copy` ali `save` pošlje posnetek naravnost na to destinacijo. Za urejanje pred izhodom uporabite `omarchy screenshot --editor=overlay` za urejevalnik na celotnem zaslonu ali `omarchy screenshot --editor=window` za ločeno okno.

### Upravljanje izbirnika s tipkovnico

Medtem ko je izbira odprta, miške sploh ne potrebujete:

| Tipka | Funkcija |
| --- | -------- |
| `S` | Preklopi način pomikajočega se območja |
| `Super + Arrow keys` | Premikanje med okni v načinu Window |
| `Return` | Zajemi označeno okno |
| `Ctrl + A` | Zajemi celoten monitor v fokusu |
| `R` | Obnovi zadnje območje, narisano v tej seji |
| `Esc` | Zapri Omasnap |

Te vezi obstajajo le, ko je Omasnap odprt, zato se ne morejo spopasti z ničemer v vaši lastni konfiguraciji.

## Snemanje zaslona

`Alt + Print Screen` odpre _Trigger > Capture > Screenrecord_, ki vpraša, kaj želite na zvočnem posnetku: brez zvoka, zvok namizja, namizje plus mikrofon ali namizje plus mikrofon plus spletna kamera. Zadnja možnost se prikaže le, če imate dejansko priključeno kamero. Izberite eno in Omarchyjev izbirnik za snemanje vam omogoči, da povlečete območje ali kliknete okno ali monitor. Če želite preskočiti meni in takoj snemati brez zvoka, pritisnite `Super + Shift + Ctrl + Alt + C`.

Rezultat je MP4 v `~/Videos` z imenom `screenrecording-2026-08-13_14-22-05.mp4`. Nastavite `OMARCHY_SCREENRECORD_DIR`, da to spremenite, vendar upoštevajte, da mora ta imenik, za razliko od imenika za posnetke zaslona, že obstajati, sicer se snemanje noče začeti.

Snemanje teče na gpu-screen-recorder, ki kodira na GPU pri 60fps in po potrebi pade nazaj na CPU. Vse, kar je večje od 4K, se posname pri 4K, tako da se datoteka predvaja povsod. Na GPU, ki jih ne podpira, kot je Apple Silicon, Omarchy namesto tega snema z wf-recorder.

Med snemanjem se v zgornji vrstici prikaže majhen kazalnik. Kliknite ga, da ustavite. Ustavite lahko tudi z znovnim pritiskom na `Alt + Print Screen` ali z vnosom _Stop Screenrecording_ pod _Trigger > Capture > Screenrecord_, ki se prikaže le, ko se nekaj dejansko snema.

Zaustavitev pred predajo datoteke opravi nekaj pospravljanja: prvi okvir se odreže, če je zvok, se njegova glasnost izenači (na -14 LUFS) in pok na samem začetku se utiša. Nato se prikaže obvestilo s sličico iz posnetka. Izberite _Open_, da datoteko predvajate v Omaview, ali _Cut_, da jo obrežete v Omacut.

### Prekrivanje spletne kamere

Ko snemate s spletno kamero, se kamera prikaže kot pripeto, obrezano pokončno okno v spodnjem desnem kotu tega, kar snemate. Če leži na nečem, kar potrebujete, jo sproti spremenite:

| Bližnjica | Funkcija |
| ------ | -------- |
| `Super + Alt + [` | Zmanjšaj prekrivanje spletne kamere |
| `Super + Alt + ]` | Povečaj prekrivanje spletne kamere |

Obstajajo tri velikosti (majhna, srednja in velika) in bližnjice stopnjujejo med njimi. Srednja je privzeta. Sorazmerne so posnetku, tako da kamera zavzame enak delež okvira, ne glede na to, ali snemate monitor 1080p ali 6K. In če ste posneli območje namesto celotnega zaslona, se prekrivanje zasidra v kot tega območja namesto v kot monitorja, tako da ostane znotraj posnetka.

Lahko ga tudi pokličete neposredno z `omarchy capture webcam resize small` ali z `reset`, da se vrnete na srednjo velikost.

## Deljenje zaslona v klicu

Ko pritisnete gumb za deljenje v video klicu, bodisi v Google Meet, Zoom, Teams ali Slack v brskalniku ali kot spletna aplikacija, Omarchy odpre svoj izbirnik in vpraša, kaj naj vidi druga stran. Sledi vaši temi in prikaže predogled vsake izbire.

1. Začnite deliti iz klica, enako kot na katerem koli drugem sistemu.
2. Izberite, kaj želite deliti: enega od zaslonov (to je zavihek, na katerem se izbirnik odpre), eno okno ali območje, ki ga povlečete.
3. Kliknite predogled. En klik je dovolj.

Deljenje ustavite iz klica samega.

Isti izbirnik se prikaže za vsako drugo aplikacijo, ki želi zajeti vaš zaslon.

## Besedilo, QR kode in barve

`Super + Ctrl + Print Screen` izbere območje in besedilo v njem odloži v odložišče. To je opisano v [izvlečenju besedila](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ naredi isti trik za QR kode. Izberite območje s kodo v njem in dekodirana vrednost gre v odložišče. Išče le QR kode, ne drugih črtnih kod.

Dekodirana vrednost gre v odložišče in nikamor drugam. Ni natisnjena, ni v obvestilu in ne ostane v [zgodovini odložišča](11-unified-clipboard-history.md#clipboard-history). QR kode rutinsko nosijo skrivnosti, kot je namestitvena koda za dvofaktorsko overjanje, in tega ne želite v dnevniku. Lepljenje še vedno deluje brez težav.

`Super + Print Screen` (ali _Trigger > Capture > Color_) kazalec spremeni v kapalko. Kliknite kar koli na zaslonu in barva pristane v odložišču. Znova pritisnite bližnjico, da se vrnete brez izbire.

## Prekodiranje pred deljenjem

Posnetek zaslona 4K ali surova slika HEIC iz telefona je pogosto prevelika, da bi jo kar poslali. `Super + Ctrl + .` (ali _Trigger > Transcode_) to popravi. Ponudi vam mehki izbirnik datotek nad `~/Pictures` in `~/Videos`, nato pa vpraša po formatu in velikosti.

Slike gredo v jpg ali png pri visoki, srednji ali nizki kakovosti, ki omejijo širino na 3160, 2160 in 1080 slikovnih pik. Videi gredo v mp4 ali animirani gif pri 4k, 1080p ali 720p. Pretvorjena datoteka se zapiše poleg izvirnika z ločljivostjo v imenu (`demo-1080p.mp4`), pot pa se kopira v odložišče kot URI datoteke, tako da jo lahko prilepite neposredno v aplikacijo, ki sprejema spuščanje datotek.

Deluje tudi iz terminala, če že veste, kaj želite: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Obstaja tudi `omarchy transcode ascii`, ki sliko spremeni v umetnost ASCII. Ta je večinoma za [blagovno znamko](42-branding.md).

## Pošiljanje nekam

Ko imate datoteko, `Super + Ctrl + S` odpre meni Share in jo pošlje drugi napravi v vašem omrežju prek LocalSend. Za to glejte [LocalSend](20-guis.md#localsend).
