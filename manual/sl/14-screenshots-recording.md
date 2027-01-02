# Posnetki zaslona in snemanje

Vse, kar lahko zgrabiš z zaslona, visi na tipki `Print Screen`. Tipka sama po sebi naredi sliko, z modifikatorji pa posnameš snemanje, barvo ali besedilo v območju. Če tvoja tipkovnica tipke `Print Screen` sploh nima, `Super + Ctrl + Alt + C` naredi isti posnetek zaslona, `Super + Ctrl + C` pa odpre celoten nabor kot meni.

| Bližnjica | Funkcija |
| ------ | -------- |
| `Print Screen` | Posnetek zaslona |
| `Super + Ctrl + Alt + C` | Posnetek zaslona |
| `Alt + Print Screen` | Snemanje zaslona (ali ustavi tisto, ki teče) |
| `Super + Shift + Ctrl + Alt + C` | Snemanje zaslona brez zvoka, preskoči meni (pritisni znova, da ustaviš) |
| `Super + Print Screen` | Izbirnik barv |
| `Super + Ctrl + Print Screen` | Izvleci besedilo iz območja |
| `Super + Ctrl + C` | Meni za zajemanje |
| `Super + Ctrl + .` | Prekodiraj sliko ali video |

## Posnetki zaslona

Pritisni `Print Screen` (ali `Super + Ctrl + Alt + C`) in Omasnap, Omarchyjevo orodje za posnetke zaslona, zajame fokusirani monitor, preden se prikaže njegovo prekritje, tako da se med merjenjem nič ne premakne pod tabo. Povleci prosto območje, klikni okno, da ga zajameš, ali klikni odprt prostor, da zajameš celoten monitor. Pred risanjem pritisni `S`, da zajameš drseče območje. Si si premislil? Za zaprtje Omasnapa znova pritisni isto tipko.

Ko izbereš območje, Omasnap shrani posnetek, ga kopira v odložišče in pokaže obvestilo z njegovo sličico, tako kot shranjeno snemanje zaslona. Izberi Odpri, da si shranjeni posnetek ogledaš v pregledovalniku slik, ali Uredi, da ga opremiš z opombami.

Urejevalnik za opombe lahko riše puščice, črte, oblike, poudarke, oštevilčene oznake, besedilo in varne redakcije. Lahko tudi obreže ali izreže del slike, izvleče njeno besedilo in doda ozadje. V urejevalniku pritisni `Return`, da kopiraš in shraniš končani PNG, `Ctrl + C`, da ga kopiraš brez shranjevanja, ali `Ctrl + S`, da ga shraniš brez kopiranja.

Shranjeni posnetki zaslona privzeto pristanejo v `~/Pictures/Screenshots` z imenom, kot je `screenshot-2026-08-13_14-22-05-firefox.png`. Nastavi okoljsko spremenljivko `OMASNAP_SCREENSHOT_DIR`, če želiš uporabiti drug imenik. Glej [pogosta vprašanja](51-faq.md) za to, kam spada okoljske spremenljivke. Omasnap imenik ustvari, ko shrani prvi posnetek. Nastavi `[output] autosave = false` v `~/.config/omasnap/omasnap.conf`, da izklopiš samodejno shranjevanje; posnetki se nato samo kopirajo in pokažejo v predogledu za 7 sekund, ki ga lahko s pripenjalnim gumbom ali `Ctrl + P` obdržiš na zaslonu.

Iz terminala `omarchy screenshot` odpre isto prekritje, izbereš pa lahko tudi njegov začetni način: `omarchy capture screenshot region`, `windows`, `fullscreen` ali `scroll`. Drugi argument `copy` ali `save` pošlje posnetek naravnost na to destinacijo. Za urejanje pred izhodom uporabi `omarchy screenshot --editor=overlay` za celozaslonski urejevalnik ali `omarchy screenshot --editor=window` za ločeno okno.

### Upravljanje izbirnika s tipkovnico

Medtem ko je izbira odprta, ti sploh ni treba uporabljati miške:

| Tipka | Funkcija |
| --- | -------- |
| `S` | Preklopi način drsečega območja |
| `Super + Arrow keys` | Premik med okni v okenskem načinu |
| `Return` | Zajemi označeno okno |
| `Ctrl + A` | Zajemi celoten fokusirani monitor |
| `R` | Obnovi zadnje območje, narisano v tej seji |
| `Esc` | Zapri Omasnap |

Te vezave obstajajo le, medtem ko je Omasnap odprt, zato se ne morejo zaleteti z ničemer v tvoji lastni konfiguraciji.

## Snemanje zaslona

`Alt + Print Screen` odpre _Trigger > Zajem > Snemanje zaslona_, ki vpraša, kaj želiš na zvočnem posnetku: brez zvoka, zvok namizja, namizje in mikrofon ali namizje, mikrofon in spletno kamero. Zadnja možnost se prikaže le, če imaš dejansko priključeno kamero. Izberi eno in Omarchyjev izbirnik za snemanje ti omogoči, da povlečeš območje ali klikneš okno ali monitor. Če želiš preskočiti meni in takoj snemati brez zvoka, pritisni `Super + Shift + Ctrl + Alt + C`.

Rezultat je MP4 v `~/Videos` z imenom `screenrecording-2026-08-13_14-22-05.mp4`. Nastavi `OMARCHY_SCREENRECORD_DIR`, da to spremeniš, vendar upoštevaj, da mora ta imenik, za razliko od imenika za posnetke zaslona, že obstajati, sicer se snemanje noče zagnati.

Snemanje teče na gpu-screen-recorder, ki kodira na GPU pri 60fps in po potrebi pade nazaj na CPU. Vse, kar je večje od 4K, se posname pri 4K, tako da se datoteka predvaja povsod. Na GPU, ki jih ne podpira, kot je Apple Silicon, Omarchy namesto tega snema z wf-recorder.

Med snemanjem se v zgornji vrstici prikaže majhen kazalnik. Klikni ga, da ustaviš. Ustaviš lahko tudi znova z `Alt + Print Screen` ali z vnosom _Ustavi snemanje zaslona_ pod _Trigger > Zajem > Snemanje zaslona_, ki se prikaže le, medtem ko nekaj dejansko snema.

Ustavitev pred predajo datoteke nekoliko pospravi: prvi okvir se odreže, če pa je zvok, se njegova glasnost izenači (na -14 LUFS) in pok na samem začetku se utiša. Nato se prikaže obvestilo s sličico iz snemanja. Izberi _Odpri_, da datoteko predvajaš v Omaview, ali _Izreži_, da jo obrežeš v Omacut.

### Vidne bližnjice

Izdeluješ posnetek zaslona v gibanju? Vklopi _Trigger > Preklop > Vklop vidnih bližnjic_ (ali zaženi `omarchy toggle visible-hotkeys`) in vsaka bližnjica, ki jo pritisneš, se na zaslonu prikaže kot vrsta tipk. Prikazane so le kombinacije s `Super`, `Ctrl` ali `Alt`, nikoli pa to, kar tipkaš, tako da geslo ne bo končalo v snemanju. _Izklop vidnih bližnjic_ na istem mestu to znova izklopi.

### Prekritje spletne kamere

Ko snemaš s spletno kamero, se kamera prikaže kot pripeto, obrezano portretno okno v spodnjem desnem kotu tega, kar snemaš. Če ti zakriva nekaj, kar potrebuješ, ji sproti spremeni velikost:

| Bližnjica | Funkcija |
| ------ | -------- |
| `Super + Alt + [` | Pomanjšaj prekritje spletne kamere |
| `Super + Alt + ]` | Povečaj prekritje spletne kamere |

Na voljo so tri velikosti (majhna, srednja in velika) in bližnjice korakajo med njimi. Srednja je privzeta. Sorazmerne so s snemanjem, tako da kamera zavzame enak delež okvira, ne glede na to, ali snemaš monitor 1080p ali 6K. In če si posnel območje in ne celoten zaslon, se prekritje zasidra v kot tega območja in ne v kot monitorja, tako da ostane znotraj posnetka.

Pokličeš ga lahko tudi neposredno z `omarchy capture webcam resize small` ali z `reset`, da se vrneš na srednjo velikost.

## Deljenje zaslona v klicu

Ko v videoklicu pritisneš gumb za deljenje, bodisi v Google Meet, Zoom, Teams ali Slack v brskalniku ali kot spletna aplikacija, Omarchy odpre lasten izbirnik in vpraša, kaj naj vidi druga stran. Sledi tvoji temi in pokaže predogled vsake izbire.

1. Začni deliti iz klica, enako kot na katerem koli drugem sistemu.
2. Izberi, kaj boš delil: enega od svojih zaslonov (to je zavihek, na katerem se izbirnik odpre), eno samo okno ali območje, ki ga povlečeš.
3. Klikni predogled. En klik je dovolj.

Deljenje ustavi iz samega klica.

Isti izbirnik se prikaže za vsako drugo aplikacijo, ki želi zajeti tvoj zaslon.

## Besedilo, kode QR in barve

`Super + Ctrl + Print Screen` izbere območje in besedilo v njem postavi v odložišče. To je zajeto v [izvlečenju besedila](15-text-extraction-dictation.md#text-extraction).

_Trigger > Zajem > Koda QR_ naredi isti trik za kode QR. Izberi območje s kodo v njem in dekodirana vrednost gre v odložišče. Išče le kode QR, ne drugih črtnih kod.

Dekodirana vrednost gre v odložišče in nikamor drugam. Ni natisnjena, ni v obvestilu in ne ostane v [zgodovini odložišča](11-unified-clipboard-history.md#clipboard-history). Kode QR redno nosijo skrivnosti, kot je nastavitvena koda za dvofaktorsko overjanje, in tega nočeš imeti v dnevniku. Lepljenje še vedno deluje brez težav.

`Super + Print Screen` (ali _Trigger > Zajem > Barva_) spremeni kazalec v kapalko. Klikni karkoli na zaslonu in barva pristane v odložišču. Bližnjico pritisni znova, da prekineš brez izbire.

## Prekodiranje, preden deliš

Snemanje zaslona v 4K ali surov HEIC s telefona je pogosto prevelik, da bi ga kar poslal. `Super + Ctrl + .` (ali _Trigger > Prekodiranje_) to popravi. Ponudi ti mehki izbirnik datotek nad `~/Pictures` in `~/Videos`, nato pa vpraša po obliki in velikosti.

Slike gredo v jpg ali png pri visoki, srednji ali nizki, ki širino omejijo na 3160, 2160 in 1080 pikslov. Videi gredo v mp4 ali animirani gif pri 4k, 1080p ali 720p. Pretvorjena datoteka se zapiše poleg izvirnika z ločljivostjo v imenu (`demo-1080p.mp4`), pot pa se kopira v odložišče kot URI datoteke, tako da jo lahko prilepiš neposredno v aplikacijo, ki sprejema spuščanje datotek.

Deluje tudi iz terminala, če že veš, kaj želiš: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Na voljo je tudi `omarchy transcode ascii`, ki sliko spremeni v umetnost ASCII. Ta je večinoma za [blagovno znamko](42-branding.md).

### Povečevanje in prepisovanje

Še dva ukaza uporabljata [lokalne modele](32-ai.md#local-models), tako da nič ne zapusti tvoje naprave:

- `omarchy media upscale photo.png --5k` sliko poveča in jo shrani poleg izvirnika. Model najprej nastavi z `omarchy models use best upscale`.
- `omarchy media transcribe meeting.m4a` natisne, kaj je povedano v snemanju ali videu, `omarchy media transcribe talk.mp4 -o talk.srt` pa naredi podnapise. Model najprej nastavi z `omarchy models use best voice`.

## Pošiljanje nekam drugam

Ko imaš datoteko, `Super + Ctrl + S` odpre meni Deli in jo prek LocalSend pošlje drugi napravi v tvojem omrežju. Za to glej [LocalSend](20-guis.md#localsend).
