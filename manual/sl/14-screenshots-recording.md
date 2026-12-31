# Posnetki zaslona in snemanje

Vse, kar lahko zajamete z zaslona, je vezano na tipko `Print Screen`. Tipka sama po sebi posname sliko, modifikatorji pa posnamejo snemanje, barvo ali besedilo znotraj območja. Če vaša tipkovnica sploh nima tipke `Print Screen`, `Super + Ctrl + Alt + C` posname isti posnetek zaslona, `Super + Ctrl + C` pa odpre celoten nabor kot meni.

| Bližnjica | Funkcija |
| ------ | -------- |
| `Print Screen` | Posnetek zaslona |
| `Super + Ctrl + Alt + C` | Posnetek zaslona |
| `Alt + Print Screen` | Snemanje zaslona (ali ustavitev tistega, ki teče) |
| `Super + Shift + Ctrl + Alt + C` | Snemanje zaslona brez zvoka, brez menija (znova pritisnite za ustavitev) |
| `Super + Print Screen` | Izbirnik barv |
| `Super + Ctrl + Print Screen` | Izlušči besedilo iz območja |
| `Super + Ctrl + C` | Meni za zajem |
| `Super + Ctrl + .` | Prekodiraj sliko ali video |

## Posnetki zaslona

Pritisnite `Print Screen` (ali `Super + Ctrl + Alt + C`) in Omasnap, orodje za posnetke zaslona v sistemu Omarchy, zajame fokusirani monitor, preden se pojavi njegova prekrivna plast, tako da se vam med merjenjem nič ne premakne. Povlecite poljubno območje, kliknite okno, da ga zajamete, ali kliknite prazen prostor, da zajamete celoten monitor. Pred risanjem pritisnite `S`, da zajamete drseče območje. Ste si premislili? Znova pritisnite isto tipko, da zaprete Omasnap.

Ko izberete območje, Omasnap shrani posnetek, ga kopira v odložišče in prikaže obvestilo z njegovo sličico, tako kot shranjeno snemanje zaslona. Izberite Odpri, da si shranjeni posnetek ogledate v pregledovalniku slik, ali Uredi, da ga opremite z opombami.

Urejevalnik za opombe lahko riše puščice, črte, oblike, poudarke, oštevilčene oznake, besedilo in varne redakcije. Lahko tudi obreže ali izreže del slike, izlušči njeno besedilo in doda ozadje. V urejevalniku pritisnite `Return`, da kopirate in shranite končano sliko PNG, `Ctrl + C`, da jo kopirate brez shranjevanja, ali `Ctrl + S`, da jo shranite brez kopiranja.

Shranjeni posnetki zaslona se privzeto shranijo v `~/Pictures/Screenshots` z imenom, kot je `screenshot-2026-08-13_14-22-05-firefox.png`. Nastavite okoljsko spremenljivko `OMASNAP_SCREENSHOT_DIR`, če želite uporabiti drug imenik. Glejte [pogosta vprašanja](51-faq.md), kje nastaviti okoljske spremenljivke. Omasnap ustvari imenik, ko shrani prvi posnetek. Nastavite `[output] autosave = false` v `~/.config/omasnap/omasnap.conf`, da onemogočite samodejno shranjevanje; posnetki se nato samo kopirajo in prikažejo v predogledu za 7 sekund, ki ga lahko obdržite na zaslonu z gumbom za pripenjanje ali s `Ctrl + P`.

Iz terminala `omarchy screenshot` odpre isto prekrivno plast, izberete pa lahko tudi njen začetni način: `omarchy capture screenshot region`, `windows`, `fullscreen` ali `scroll`. Drugi argument `copy` ali `save` pošlje posnetek naravnost na to ciljno mesto. Za urejanje pred izhodom uporabite `omarchy screenshot --editor=overlay` za urejevalnik čez cel zaslon ali `omarchy screenshot --editor=window` za ločeno okno.

### Upravljanje izbirnika s tipkovnico

Medtem ko je izbira odprta, miške sploh ne potrebujete:

| Tipka | Funkcija |
| --- | -------- |
| `S` | Preklopi način drsečega območja |
| `Super + Arrow keys` | Premikanje med okni v načinu oken |
| `Return` | Zajemi označeno okno |
| `Ctrl + A` | Zajemi celoten fokusirani monitor |
| `R` | Obnovi zadnje območje, narisano v tej seji |
| `Esc` | Zapri Omasnap |

Te vezave obstajajo le, medtem ko je Omasnap odprt, zato se ne morejo spopasti z ničemer v vaši lastni konfiguraciji.

## Snemanje zaslona

`Alt + Print Screen` odpre _Trigger > Capture > Screenrecord_, ki vas vpraša, kaj želite na zvočnem posnetku: brez zvoka, zvok namizja, namizje in mikrofon ali namizje, mikrofon in spletno kamero. Zadnja možnost se prikaže le, če imate dejansko priključeno kamero. Izberite eno in snemalni izbirnik v sistemu Omarchy vam omogoči, da povlečete območje ali kliknete okno ali monitor. Če želite preskočiti meni in takoj snemati brez zvoka, pritisnite `Super + Shift + Ctrl + Alt + C`.

Rezultat je MP4 v `~/Videos` z imenom `screenrecording-2026-08-13_14-22-05.mp4`. To spremenite z nastavitvijo `OMARCHY_SCREENRECORD_DIR`, vendar upoštevajte, da mora ta imenik za razliko od imenika za posnetke zaslona že obstajati, sicer se snemanje noče začeti.

Snemanje teče na gpu-screen-recorder, ki kodira na GPU pri 60fps in po potrebi preklopi na CPU. Vse, kar je večje od 4K, se posname pri 4K, tako da se datoteka predvaja povsod. Na grafičnih procesorjih, ki jih ne podpira, kot je Apple Silicon, Omarchy namesto tega snema z wf-recorder.

Med snemanjem se v zgornji vrstici prikaže majhen kazalnik. Kliknite ga, da ustavite snemanje. Ustavite lahko tudi z vnovičnim pritiskom na `Alt + Print Screen` ali z vnosom _Stop Screenrecording_ pod _Trigger > Capture > Screenrecord_, ki se prikaže le, medtem ko se nekaj dejansko snema.

Ustavitev pred predajo datoteke opravi nekaj pospravljanja: prvi okvir se obreže, če je prisoten zvok, pa se njegova glasnost izenači (na -14 LUFS) in pok na samem začetku se utiša. Nato se prikaže obvestilo s sličico iz posnetka. Izberite _Open_, da datoteko predvajate v Omaview, ali _Cut_, da jo obrežete v Omacut.

### Vidne bližnjice

Izdelujete posnetek zaslona za predvajanje? Vklopite _Trigger > Toggle > Visible Hotkeys On_ (ali zaženite `omarchy toggle visible-hotkeys`) in vsaka bližnjica, ki jo pritisnete, se prikaže na zaslonu kot vrsta tipk. Prikazane so le kombinacije s `Super`, `Ctrl` ali `Alt`, nikoli pa to, kar tipkate, tako da geslo ne bo končalo v posnetku. _Visible Hotkeys Off_ na istem mestu to znova izklopi.

### Prekrivna plast spletne kamere

Ko snemate s spletno kamero, se kamera prikaže kot pripeto, obrezano portretno okno v spodnjem desnem kotu tega, kar snemate. Če prekriva nekaj, kar potrebujete, ji sproti spremenite velikost:

| Bližnjica | Funkcija |
| ------ | -------- |
| `Super + Alt + [` | Pomanjšaj prekrivno plast spletne kamere |
| `Super + Alt + ]` | Povečaj prekrivno plast spletne kamere |

Na voljo so tri velikosti (majhna, srednja in velika) in bližnjice stopnjujejo med njimi. Srednja je privzeta. Sorazmerne so s posnetkom, tako da kamera zavzame enak delež okvira, ne glede na to, ali snemate monitor 1080p ali 6K. In če ste posneli območje namesto celotnega zaslona, se prekrivna plast zasidra v kot tega območja namesto v kot monitorja, tako da ostane znotraj posnetka.

Pokličete jo lahko tudi neposredno z `omarchy capture webcam resize small` ali z `reset`, da se vrnete na srednjo velikost.

## Deljenje zaslona v klicu

Ko pritisnete gumb za deljenje v videoklicu, ne glede na to, ali je to v Google Meet, Zoom, Teams ali Slack v brskalniku ali kot spletna aplikacija, Omarchy odpre svoj izbirnik in vpraša, kaj naj vidi druga stran. Sledi vaši temi in prikaže predogled vsake izbire.

1. Začnite deliti iz klica, tako kot bi to storili v katerem koli drugem sistemu.
2. Izberite, kaj želite deliti: enega od vaših zaslonov (to je zavihek, na katerem se izbirnik odpre), eno okno ali območje, ki ga povlečete.
3. Kliknite predogled. En klik je dovolj.

Deljenje ustavite iz samega klica.

Isti izbirnik se prikaže za vsako drugo aplikacijo, ki želi zajeti vaš zaslon.

## Besedilo, kode QR in barve

`Super + Ctrl + Print Screen` izbere območje in besedilo v njem odloži v odložišče. To je zajeto v [luščenju besedila](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ naredi isti trik za kode QR. Izberite območje s kodo v njem in dekodirana vrednost gre v odložišče. Išče samo kode QR, ne drugih črtnih kod.

Dekodirana vrednost gre v odložišče in nikamor drugam. Ne natisne se, ni je v obvestilu in ne ostane v [zgodovini odložišča](11-unified-clipboard-history.md#clipboard-history). Kode QR redno nosijo skrivnosti, kot je namestitvena koda za dvofaktorsko overjanje, in tega ne želite v dnevniku. Lepljenje še vedno deluje brez težav.

`Super + Print Screen` (ali _Trigger > Capture > Color_) spremeni kazalec v kapalico. Kliknite karkoli na zaslonu in barva pristane v odložišču. Znova pritisnite bližnjico, da se vrnete brez izbire.

## Prekodiranje pred deljenjem

Posnetek zaslona 4K ali surova slika HEIC iz telefona je pogosto prevelika, da bi jo kar poslali. `Super + Ctrl + .` (ali _Trigger > Transcode_) to odpravi. Ponudi vam mehak izbirnik datotek nad `~/Pictures` in `~/Videos`, nato pa vpraša po obliki in velikosti.

Slike gredo v jpg ali png pri visoki, srednji ali nizki kakovosti, ki omejijo širino na 3160, 2160 in 1080 slikovnih pik. Videi gredo v mp4 ali animirani gif pri 4k, 1080p ali 720p. Pretvorjena datoteka se zapiše poleg izvirnika z ločljivostjo v imenu (`demo-1080p.mp4`), pot pa se kopira v odložišče kot URI datoteke, tako da jo lahko prilepite neposredno v aplikacijo, ki sprejema spuščanje datotek.

Deluje tudi iz terminala, če že veste, kaj želite: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Na voljo je tudi `omarchy transcode ascii`, ki sliko spremeni v umetnost ASCII. Ta je večinoma za [blagovno znamko](42-branding.md).

## Pošiljanje drugam

Ko imate datoteko, `Super + Ctrl + S` odpre meni Share in jo prek LocalSend pošlje drugi napravi v vašem omrežju. Za to glejte [LocalSend](20-guis.md#localsend).
