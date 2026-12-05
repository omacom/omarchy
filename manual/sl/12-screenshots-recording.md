# Posnetki zaslona in snemanje

Vse, kar lahko zgrabiš z zaslona, visi na tipki Print Screen. Tipka sama po sebi posname sliko, modifikatorji pa posnamejo snemanje, barvo ali besedilo znotraj območja. Če tvoja tipkovnica tipke Print Screen sploh nima, `Super + Ctrl + Alt + C` posname isti posnetek zaslona, `Super + Ctrl + C` pa odpre celoten nabor kot meni.

| Bližnjica | Funkcija |
| ------ | -------- |
| `Print Screen` | Posnetek zaslona |
| `Super + Ctrl + Alt + C` | Posnetek zaslona |
| `Alt + Print Screen` | Snemanje zaslona (ali ustavi tisto, ki že teče) |
| `Super + Shift + Ctrl + Alt + C` | Snemanje zaslona brez zvoka, brez menija (znova pritisni za ustavitev) |
| `Super + Print Screen` | Izbirnik barve |
| `Super + Ctrl + Print Screen` | Izvleci besedilo iz območja |
| `Super + Ctrl + C` | Meni zajemanja |
| `Super + Ctrl + .` | Prekodiraj sliko ali video |

## Posnetki zaslona

Pritisni `Print Screen` (ali `Super + Ctrl + Alt + C`) in Omasnap zajame monitor v fokusu, še preden se pojavi njegova prekrivna plast, tako da se med merjenjem pod tabo nič ne premakne. Povleci območje poljubne oblike, klikni okno, da ga zajameš, ali klikni prazen prostor, da zajameš celoten monitor. Pred risanjem pritisni `S`, da zajameš drseče območje. Si premisliš? Znova pritisni isto tipko, da zapreš Omasnap.

Po izbiri območja Omasnap zajem shrani, ga kopira v odložišče in pokaže obvestilo z njegovo sličico, tako kot shranjeno snemanje zaslona. Izberi Open, da si shranjeni posnetek ogledaš v pregledovalniku slik, ali Edit, da mu dodaš opombe.

Urejevalnik opomb zna risati puščice, črte, oblike, poudarke, oštevilčene oznake, besedilo in varna zakritja; obrezati ali izrezati del slike; z OCR-jem prebrati njeno besedilo; in dodati ozadje. V urejevalniku pritisni `Enter`, da končani PNG kopiraš in shraniš, `Ctrl + C`, da ga kopiraš brez shranjevanja, ali `Ctrl + S`, da ga shraniš brez kopiranja.

Posnetki zaslona privzeto pristanejo v `~/Pictures/Screenshots` z imenom, kot je `screenshot-2026-08-13_14-22-05-firefox.png`. Nastavi `OMASNAP_SCREENSHOT_DIR`, če želiš uporabiti drug imenik — kam sodijo okoljske spremenljivke seje, preveri v [pogostih vprašanjih](46-faq.md). Omasnap imenik ustvari, ko shrani prvi posnetek. Nastavi `[output] autosave = false` v `~/.config/omasnap/omasnap.conf`, da onemogočiš samodejno shranjevanje; zajemi se nato samo kopirajo in za 7 sekund pokažejo v predogledu, ki ga lahko z gumbom za pripenjanje ali `Ctrl + P` obdržiš na zaslonu.

Iz terminala `omarchy screenshot` odpre isto prekrivno plast, izbereš pa lahko njen začetni način: `omarchy capture screenshot region`, `windows`, `fullscreen` ali `scroll`. Drugi argument `copy` ali `save` posnetek pošlje naravnost na ta cilj. Za urejanje pred izhodom uporabi `omarchy screenshot --editor=overlay` za celozaslonski urejevalnik ali `omarchy screenshot --editor=window` za ločeno okno.

### Upravljanje izbirnika s tipkovnico

Dokler je izbira odprta, miške sploh ne potrebuješ:

| Tipka | Funkcija |
| --- | -------- |
| `S` | Preklopi način drsečega območja |
| `Super + Arrow keys` | Premikanje med okni v okenskem načinu |
| `Return` | Zajemi označeno okno |
| `Ctrl + A` | Zajemi celoten monitor v fokusu |
| `R` | Obnovi zadnje območje, narisano v tej seji |
| `Esc` | Zapri Omasnap |

Te vezave obstajajo samo, dokler je Omasnap odprt, zato ne morejo trčiti z ničimer v tvoji lastni konfiguraciji.

## Snemanje zaslona

`Alt + Print Screen` odpre _Trigger > Capture > Screenrecord_, ki vpraša, kaj želiš na zvočni stezi: brez zvoka, zvok namizja, namizje plus mikrofon ali namizje plus mikrofon plus spletna kamera. Zadnja možnost se pokaže samo, če imaš kamero dejansko priključeno. Izberi eno in Omarchyjev izbirnik snemanja ti omogoči, da povlečeš območje ali klikneš okno ali monitor. Da meni preskočiš in takoj snemaš brez zvoka, pritisni `Super + Shift + Ctrl + Alt + C`.

Snemanje poganja gpu-screen-recorder, ki kodira na GPU pri 60fps in po potrebi preklopi na CPU. Vse, kar je večje od 4K, se posname pri 4K, tako da datoteka predvaja povsod. Na GPU-jih, ki jih ne podpira, kot je Apple Silicon, Omarchy namesto tega snema z wf-recorder. Rezultat je MP4 v `~/Videos` z imenom `screenrecording-2026-08-13_14-22-05.mp4`. Nastavi `OMARCHY_SCREENRECORD_DIR`, da to spremeniš — a upoštevaj, da mora ta imenik za razliko od imenika posnetkov zaslona že obstajati, sicer se snemanje noče začeti.

Med snemanjem se v vrstici pokaže majhen kazalnik. Klikni ga za ustavitev. Ustaviš lahko tudi znova z `Alt + Print Screen` ali z vnosom _Stop Screenrecording_ pod _Trigger > Capture > Screenrecord_, ki se pokaže samo, dokler nekaj dejansko snema.

Ustavitev pred predajo datoteke opravi nekaj čiščenja: prvi kader se odreže, če je prisoten zvok, pa se normalizira na -14 LUFS, pri čemer se pok na začetku zajema PipeWire utiša. Nato se pojavi obvestilo s sličico iz snemanja. Izberi _Open_, da datoteko predvajaš v Omaview, ali _Cut_, da jo obrežeš v Omacut.

### Prekrivna plast spletne kamere

Ko snemaš s spletno kamero, se kamera pojavi kot pripeto, obrezano pokončno okno v spodnjem desnem kotu tega, kar snemaš. Če leži na nečem, kar potrebuješ, ji sproti spremeni velikost:

| Bližnjica | Funkcija |
| ------ | -------- |
| `Super + Alt + [` | Pomanjšaj prekrivno plast spletne kamere |
| `Super + Alt + ]` | Povečaj prekrivno plast spletne kamere |

Obstajajo tri velikosti — majhna, srednja in velika — bližnjice pa korakajo med njimi. Srednja je privzeta. Sorazmerne so s snemanjem, zato kamera zavzame enak delež kadra, ne glede na to, ali snemaš monitor 1080p ali 6K. In če si namesto celotnega zaslona posnel območje, se prekrivna plast zasidra na kot tega območja in ne monitorja, tako da ostane znotraj posnetka.

Pokličeš jo lahko tudi neposredno z `omarchy-capture-webcam-resize small` ali `reset`, da se vrneš na srednjo.

## Besedilo, kode QR in barve

`Super + Ctrl + Print Screen` izbere območje in njegovo besedilo z OCR-jem kopira v odložišče. To je pošteno obdelano v [Izvlekanju besedila in narekovanju](11-text-extraction-dictation.md).

_Trigger > Capture > QR Code_ naredi isti trik za kode QR. Izberi območje s kodo v njem in dekodirana vrednost gre v odložišče. Išče samo kode QR — gosta vsebina zaslona ima sicer navado lažno pozitivno izpasti kot črtna koda. Vredno je vedeti: dekodirana vrednost gre v odložišče in nikamor drugam. Ni natisnjena, ni je v obvestilu in označena je kot občutljiva, tako da ne ostane v [zgodovini odložišča](08-unified-clipboard-history.md). Kode QR redno nosijo skrivnosti — na primer URI `otpauth://` za nastavitveno kodo 2FA — in tega nočeš v dnevniku. Lepljenje še vedno deluje brez težav.

`Super + Print Screen` (ali _Trigger > Capture > Color_) kazalec spremeni v kapalko. Klikni karkoli na zaslonu in barva pristane v odložišču. Znova pritisni bližnjico, da se umakneš brez izbire.

## Prekodiranje pred deljenjem

Posnetek zaslona 4K ali surov HEIC s telefona je pogosto prevelik, da bi ga kar poslal. `Super + Ctrl + .` (ali _Trigger > Transcode_) to popravi. Ponudi ti izbirnik datotek z meglenim iskanjem nad `~/Pictures` in `~/Videos`, nato pa vpraša po obliki in velikosti.

Slike gredo v jpg ali png pri visoki, srednji ali nizki, ki širino omejijo na 3160, 2160 in 1080 slikovnih pik. Videi gredo v mp4 ali animirani gif pri 4k, 1080p ali 720p. Pretvorjena datoteka se zapiše poleg izvirnika z ločljivostjo v imenu — `demo-1080p.mp4` — pot pa se kopira v odložišče kot URI datoteke, tako da jo lahko prilepiš naravnost v aplikacijo, ki sprejema spuščene datoteke.

Deluje tudi iz terminala, če že veš, kaj želiš: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Obstaja tudi `omarchy transcode ascii`, ki sliko spremeni v umetnost ASCII — ta je večinoma za [blagovno znamko](41-branding.md).

## Pošiljanje drugam

Ko imaš datoteko, `Super + Ctrl + S` odpre meni Share in jo prek LocalSend pošlje drugi napravi v tvojem omrežju. Za to glej [GUIs](22-guis.md).
