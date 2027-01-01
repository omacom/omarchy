# Capturi de ecran și înregistrare

Tot ce poți lua de pe ecran depinde de tasta `Print Screen`. O tastă singură face o fotografie, iar modificatorii fac o înregistrare, o culoare sau textul dintr-o regiune. Dacă tastatura ta nu are deloc o tastă `Print Screen`, combinația `Super + Ctrl + Alt + C` face aceeași captură de ecran, iar `Super + Ctrl + C` deschide întregul set ca meniu.

| Tastă rapidă | Funcție |
| ------ | -------- |
| `Print Screen` | Captură de ecran |
| `Super + Ctrl + Alt + C` | Captură de ecran |
| `Alt + Print Screen` | Înregistrare ecran (sau oprește înregistrarea care rulează) |
| `Super + Shift + Ctrl + Alt + C` | Înregistrare ecran fără sunet, sărind peste meniu (apasă din nou pentru a o opri) |
| `Super + Print Screen` | Selector de culoare |
| `Super + Ctrl + Print Screen` | Extrage text dintr-o regiune |
| `Super + Ctrl + C` | Meniu de captură |
| `Super + Ctrl + .` | Transcodează o imagine sau un videoclip |

## Capturi de ecran

Apasă `Print Screen` (sau `Super + Ctrl + Alt + C`), iar Omasnap, instrumentul de capturi de ecran al Omarchy, capturează monitorul focalizat înainte să apară suprapunerea lui, așa că nimic nu se mișcă sub tine cât timp țintești. Trage o regiune liberă, dă clic pe o fereastră ca să o capturezi sau dă clic pe un spațiu gol ca să capturezi întregul monitor. Apasă `S` înainte de a desena ca să capturezi o regiune care se derulează. Te-ai răzgândit? Apasă aceeași tastă din nou ca să închizi Omasnap.

După ce selectezi o zonă, Omasnap salvează captura, o copiază în clipboard și afișează o notificare cu miniatura ei, așa cum face o înregistrare de ecran salvată. Alege Open ca să vezi fotografia salvată în vizualizatorul de imagini sau Edit ca să o adnotezi.

Editorul de adnotări poate desena săgeți, linii, forme, evidențieri, marcaje numerotate, text și redactări sigure. Poate, de asemenea, să decupeze sau să elimine o parte din imagine, să îi extragă textul și să adauge un fundal. În editor, apasă `Return` ca să copiezi și să salvezi PNG-ul final, `Ctrl + C` ca să îl copiezi fără să îl salvezi sau `Ctrl + S` ca să îl salvezi fără să îl copiezi.

Capturile de ecran salvate ajung implicit în `~/Pictures/Screenshots`, cu un nume precum `screenshot-2026-08-13_14-22-05-firefox.png`. Setează variabila de mediu `OMASNAP_SCREENSHOT_DIR` ca să folosești alt director. Vezi [întrebările frecvente](51-faq.md) pentru informații despre unde se pun variabilele de mediu. Omasnap creează directorul atunci când salvează prima fotografie. Setează `[output] autosave = false` în `~/.config/omasnap/omasnap.conf` ca să dezactivezi salvarea automată; capturile sunt atunci doar copiate și afișate într-o previzualizare timp de 7 secunde, pe care o poți ține pe ecran cu butonul ei de fixare sau cu `Ctrl + P`.

Din terminal, `omarchy screenshot` deschide aceeași suprapunere și poți alege modul ei de pornire: `omarchy capture screenshot region`, `windows`, `fullscreen` sau `scroll`. Un al doilea argument, `copy` sau `save`, trimite fotografia direct la destinația respectivă. Ca să editezi înainte de ieșire, folosește `omarchy screenshot --editor=overlay` pentru un editor pe tot ecranul sau `omarchy screenshot --editor=window` pentru o fereastră separată.

### Controlarea selectorului de la tastatură

Cât timp selecția este activă, nu trebuie să folosești deloc mouse-ul:

| Tastă | Funcție |
| --- | -------- |
| `S` | Activează/dezactivează modul regiune cu derulare |
| `Super + Arrow keys` | Deplasează-te printre ferestre în modul fereastră |
| `Return` | Capturează fereastra evidențiată |
| `Ctrl + A` | Capturează întregul monitor focalizat |
| `R` | Restaurează ultima regiune desenată în această sesiune |
| `Esc` | Închide Omasnap |

Aceste combinații există doar cât timp Omasnap este deschis, așa că nu pot intra în conflict cu nimic din propria ta configurație.

## Înregistrarea ecranului

`Alt + Print Screen` deschide _Trigger > Capture > Screenrecord_, care te întreabă ce vrei pe coloana sonoră: fără sunet, sunet de pe desktop, desktop plus microfon sau desktop plus microfon plus cameră web. Cea din urmă opțiune apare doar dacă chiar ai o cameră conectată. Alege una, iar selectorul de înregistrare al Omarchy îți permite să tragi o regiune sau să dai clic pe o fereastră ori pe un monitor. Ca să sari peste meniu și să înregistrezi imediat fără sunet, apasă `Super + Shift + Ctrl + Alt + C`.

Rezultatul este un MP4 în `~/Videos`, numit `screenrecording-2026-08-13_14-22-05.mp4`. Setează `OMARCHY_SCREENRECORD_DIR` ca să schimbi asta, dar reține că, spre deosebire de directorul pentru capturi de ecran, acesta trebuie să existe deja, altfel înregistrarea refuză să pornească.

Înregistrarea rulează pe gpu-screen-recorder, care codifică pe GPU la 60fps și revine la CPU dacă trebuie. Orice este mai mare de 4K este înregistrat la 4K, așa că fișierul se redă peste tot. Pe GPU-urile pe care nu le acceptă, cum sunt cele Apple Silicon, Omarchy înregistrează în schimb cu wf-recorder.

În timp ce înregistrezi, în bara de sus apare un mic indicator. Dă clic pe el ca să oprești înregistrarea. Poți opri și cu `Alt + Print Screen` din nou sau cu intrarea _Stop Screenrecording_ de sub _Trigger > Capture > Screenrecord_, care apare doar cât timp chiar se înregistrează ceva.

Oprirea face puțină curățenie înainte să îți dea fișierul: primul cadru este tăiat, iar dacă există sunet, volumul lui este uniformizat (la -14 LUFS) și pocnetul de la chiar începutul înregistrării este eliminat. Apoi apare o notificare cu o miniatură din înregistrare. Alege _Open_ ca să redai fișierul în Omaview sau _Cut_ ca să îl tai în Omacut.

### Taste rapide vizibile

Faci un screencast? Activează _Trigger > Toggle > Visible Hotkeys On_ (sau rulează `omarchy toggle visible-hotkeys`), iar fiecare tastă rapidă pe care o apeși apare pe ecran ca un rând de taste. Sunt afișate doar combinațiile cu `Super`, `Ctrl` sau `Alt`, niciodată ce tastezi, așa că o parolă nu va ajunge în înregistrare. _Visible Hotkeys Off_, din același loc, o dezactivează din nou.

### Suprapunerea camerei web

Când înregistrezi cu o cameră web, camera apare ca o fereastră portret fixată și decupată în colțul din dreapta jos al zonei pe care o înregistrezi. Dacă stă peste ceva de care ai nevoie, redimensioneaz-o din mers:

| Tastă rapidă | Funcție |
| ------ | -------- |
| `Super + Alt + [` | Fă suprapunerea camerei web mai mică |
| `Super + Alt + ]` | Fă suprapunerea camerei web mai mare |

Există trei dimensiuni (mică, medie și mare), iar tastele rapide trec de la una la alta. Medie este valoarea implicită. Sunt proporționale cu înregistrarea, așa că camera ocupă aceeași parte din cadru indiferent dacă înregistrezi un monitor 1080p sau unul 6K. Iar dacă ai înregistrat o regiune și nu un întreg ecran, suprapunerea se ancorează în colțul regiunii respective, nu în cel al monitorului, așa că rămâne în interiorul cadrului.

O poți apela direct și cu `omarchy capture webcam resize small` sau cu `reset` ca să revii la dimensiunea medie.

## Partajarea ecranului într-un apel

Când apeși butonul de partajare într-un apel video, fie că e în Google Meet, Zoom, Teams sau Slack în browser ori ca aplicație web, Omarchy deschide propriul selector și te întreabă ce ar trebui să vadă cealaltă parte. Urmează tema ta și afișează o previzualizare pentru fiecare alegere.

1. Începe partajarea din apel, la fel cum ai face pe orice alt sistem.
2. Alege ce să partajezi: unul dintre ecranele tale (aceasta este fila în care se deschide selectorul), o singură fereastră sau o regiune pe care o tragi.
3. Dă clic pe previzualizare. Un singur clic este suficient.

Oprește partajarea din apelul în sine.

Același selector apare pentru orice altă aplicație care cere să îți captureze ecranul.

## Text, coduri QR și culori

`Super + Ctrl + Print Screen` selectează o regiune și pune textul din ea în clipboard. Asta este tratat în [extragerea de text](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ face același lucru pentru codurile QR. Selectează regiunea în care se află codul, iar valoarea decodificată ajunge în clipboard. Caută doar coduri QR, nu alte coduri de bare.

Valoarea decodificată ajunge în clipboard și nicăieri altundeva. Nu este tipărită, nu este în notificare și nu rămâne în [istoricul clipboardului](11-unified-clipboard-history.md#clipboard-history). Codurile QR conțin în mod obișnuit secrete, cum este codul de configurare pentru autentificarea cu doi factori, și nu vrei așa ceva într-un jurnal. Lipirea funcționează în continuare fără probleme.

`Super + Print Screen` (sau _Trigger > Capture > Color_) transformă cursorul într-o pipetă. Dă clic pe orice de pe ecran, iar culoarea ajunge în clipboard. Apasă din nou tasta rapidă ca să renunți fără să alegi nimic.

## Transcodarea înainte de partajare

O înregistrare de ecran 4K sau un HEIC brut de pe telefon este adesea prea mare ca să îl trimiți pur și simplu. `Super + Ctrl + .` (sau _Trigger > Transcode_) rezolvă asta. Îți oferă un selector de fișiere cu căutare fuzzy peste `~/Pictures` și `~/Videos`, apoi te întreabă formatul și dimensiunea.

Imaginile ajung în jpg sau png la calitate mare, medie sau mică, care limitează lățimea la 3160, 2160 și 1080 pixeli. Videoclipurile ajung în mp4 sau gif animat la 4k, 1080p sau 720p. Fișierul convertit este scris lângă original, cu rezoluția în nume (`demo-1080p.mp4`), iar calea este copiată în clipboard ca URI de fișier, așa că îl poți lipi direct într-o aplicație care acceptă fișiere trase peste ea.

Funcționează și din terminal, dacă știi deja ce vrei: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Există și `omarchy transcode ascii`, care transformă o imagine în artă ASCII. Acesta este mai ales pentru [branding](42-branding.md).

## Trimiterea în altă parte

După ce ai fișierul, `Super + Ctrl + S` deschide meniul Share și îl trimite către un alt dispozitiv din rețeaua ta prin LocalSend. Vezi [LocalSend](20-guis.md#localsend) pentru asta.
