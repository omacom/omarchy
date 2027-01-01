# Capturi de ecran și înregistrare

Tot ce poți captura de pe ecran depinde de tasta `Print Screen`. Tasta singură face o fotografie, iar combinațiile cu modificatori fac o înregistrare, aleg o culoare sau extrag textul dintr-o regiune. Dacă tastatura ta nu are deloc o tastă `Print Screen`, `Super + Ctrl + Alt + C` face aceeași captură de ecran, iar `Super + Ctrl + C` deschide tot setul ca meniu.

| Tastă rapidă | Funcție |
| ------ | -------- |
| `Print Screen` | Captură de ecran |
| `Super + Ctrl + Alt + C` | Captură de ecran |
| `Alt + Print Screen` | Înregistrare ecran (sau oprește înregistrarea în curs) |
| `Super + Shift + Ctrl + Alt + C` | Înregistrare ecran fără audio, sărind peste meniu (apasă din nou ca să oprești) |
| `Super + Print Screen` | Selector de culoare |
| `Super + Ctrl + Print Screen` | Extrage textul dintr-o regiune |
| `Super + Ctrl + C` | Meniu de captură |
| `Super + Ctrl + .` | Transcodează o imagine sau un videoclip |

## Capturi de ecran

Apasă `Print Screen` (sau `Super + Ctrl + Alt + C`), iar Omasnap, instrumentul de capturi de ecran din Omarchy, capturează monitorul focalizat înainte să apară suprapunerea lui, așa că nimic nu se mișcă sub tine cât timp țintești. Trage o regiune cu formă liberă, dă clic pe o fereastră ca s-o capturezi sau dă clic pe spațiul liber ca să capturezi întregul monitor. Apasă `S` înainte să desenezi ca să capturezi o regiune cu derulare. Te-ai răzgândit? Apasă aceeași tastă din nou ca să închizi Omasnap.

După ce selectezi o zonă, Omasnap salvează captura, o copiază în clipboard și afișează o notificare cu miniatura ei, la fel cum face o înregistrare de ecran salvată. Alege Deschide ca să vezi captura salvată în vizualizatorul de imagini sau Editează ca s-o adnotezi.

Editorul de adnotări poate desena săgeți, linii, forme, evidențieri, marcaje numerotate, text și redactări sigure. Poate, de asemenea, să decupeze sau să taie o parte din imagine, să-i extragă textul și să adauge un fundal. În editor, apasă `Return` pentru a copia și salva PNG-ul finalizat, `Ctrl + C` pentru a-l copia fără salvare sau `Ctrl + S` pentru a-l salva fără copiere.

Capturile de ecran salvate ajung implicit în `~/Pictures/Screenshots`, cu un nume precum `screenshot-2026-08-13_14-22-05-firefox.png`. Setează variabila de mediu `OMASNAP_SCREENSHOT_DIR` ca să folosești alt director. Vezi [întrebările frecvente](51-faq.md) pentru unde se pun variabilele de mediu. Omasnap creează directorul când salvează prima captură. Setează `[output] autosave = false` în `~/.config/omasnap/omasnap.conf` ca să dezactivezi salvarea automată; capturile sunt atunci doar copiate și afișate într-o previzualizare timp de 7 secunde, pe care o poți păstra pe ecran cu butonul ei de fixare sau cu `Ctrl + P`.

Din terminal, `omarchy screenshot` deschide aceeași suprapunere și îi poți alege modul de pornire: `omarchy capture screenshot region`, `windows`, `fullscreen` sau `scroll`. Un al doilea argument, `copy` sau `save`, trimite captura direct la destinația respectivă. Ca să editezi înainte de ieșire, folosește `omarchy screenshot --editor=overlay` pentru un editor pe tot ecranul sau `omarchy screenshot --editor=window` pentru o fereastră separată.

### Conducerea selectorului de la tastatură

Cât timp selecția este afișată, nu trebuie să folosești deloc mouse-ul:

| Tastă | Funcție |
| --- | -------- |
| `S` | Comută modul regiune cu derulare |
| `Super + Arrow keys` | Deplasează-te printre ferestre în modul Fereastră |
| `Return` | Capturează fereastra evidențiată |
| `Ctrl + A` | Capturează întregul monitor focalizat |
| `R` | Restaurează ultima regiune desenată în această sesiune |
| `Esc` | Închide Omasnap |

Aceste combinații există doar cât timp Omasnap este deschis, așa că nu pot intra în conflict cu nimic din configurația ta.

## Înregistrarea ecranului

`Alt + Print Screen` deschide _Trigger > Captură > Înregistrare ecran_, care te întreabă ce vrei pe coloana sonoră: fără audio, audio de pe desktop, desktop plus microfon sau desktop plus microfon plus webcam. Ultima opțiune apare doar dacă ai, într-adevăr, o cameră conectată. Alege una, iar selectorul de înregistrare din Omarchy te lasă să tragi o regiune sau să dai clic pe o fereastră sau pe un monitor. Ca să sari peste meniu și să înregistrezi imediat fără audio, apasă `Super + Shift + Ctrl + Alt + C`.

Rezultatul este un MP4 în `~/Videos`, numit `screenrecording-2026-08-13_14-22-05.mp4`. Setează `OMARCHY_SCREENRECORD_DIR` ca să schimbi asta, dar reține că, spre deosebire de directorul pentru capturi de ecran, acesta trebuie să existe deja, altfel înregistrarea refuză să pornească.

Înregistrarea rulează pe gpu-screen-recorder, care codifică pe GPU la 60fps și trece pe CPU dacă trebuie. Orice este mai mare de 4K este înregistrat la 4K, așa că fișierul se redă peste tot. Pe GPU-urile pe care nu le acceptă, cum sunt cele Apple Silicon, Omarchy înregistrează în schimb cu wf-recorder.

Cât timp înregistrezi, în bara de sus apare un mic indicator. Dă clic pe el ca să oprești. Poți opri și cu `Alt + Print Screen` din nou sau cu intrarea _Oprește înregistrarea ecranului_ din _Trigger > Captură > Înregistrare ecran_, care apare doar cât timp ceva se înregistrează efectiv.

Oprirea face puțină curățenie înainte să-ți dea fișierul: primul cadru este tăiat, iar dacă există audio, volumul lui este uniformizat (la -14 LUFS) și pocnetul de la chiar început este eliminat. Apoi apare o notificare cu o miniatură din înregistrare. Alege _Deschide_ ca să redai fișierul în Omaview sau _Taie_ ca să-l scurtezi în Omacut.

### Taste rapide vizibile

Faci un screencast? Activează _Trigger > Comutare > Taste rapide vizibile activate_ (sau rulează `omarchy toggle visible-hotkeys`), iar fiecare tastă rapidă pe care o apeși apare pe ecran ca un rând de taste. Sunt afișate doar combinațiile cu `Super`, `Ctrl` sau `Alt`, niciodată ce tastezi, așa că o parolă nu va ajunge în înregistrare. _Taste rapide vizibile dezactivate_ din același loc o oprește din nou.

### Suprapunerea webcam

Când înregistrezi cu un webcam, camera apare ca o fereastră portret fixată și decupată, în colțul din dreapta jos al a ceea ce înregistrezi. Dacă stă peste ceva de care ai nevoie, redimensioneaz-o din mers:

| Tastă rapidă | Funcție |
| ------ | -------- |
| `Super + Alt + [` | Micșorează suprapunerea webcam |
| `Super + Alt + ]` | Mărește suprapunerea webcam |

Există trei dimensiuni (mică, medie și mare), iar tastele rapide trec de la una la alta. Medie este implicită. Sunt proporționale cu înregistrarea, așa că camera ocupă aceeași parte din cadru fie că înregistrezi un monitor 1080p, fie unul 6K. Iar dacă ai înregistrat o regiune, nu un întreg afișaj, suprapunerea se ancorează în colțul regiunii respective, nu al monitorului, așa că rămâne în interiorul capturii.

O poți apela și direct cu `omarchy capture webcam resize small` sau cu `reset` ca să revii la medie.

## Partajarea ecranului într-un apel

Când apeși butonul de partajare într-un apel video, fie că e în Google Meet, Zoom, Teams sau Slack în browser sau ca aplicație web, Omarchy își deschide propriul selector și te întreabă ce ar trebui să vadă cealaltă parte. Îți urmează tema și afișează o previzualizare a fiecărei alegeri.

1. Începe partajarea din apel, la fel cum ai face pe orice alt sistem.
2. Alege ce să partajezi: unul dintre ecranele tale (aceasta este fila pe care se deschide selectorul), o singură fereastră sau o regiune pe care o tragi.
3. Dă clic pe previzualizare. Un singur clic este suficient.

Oprește partajarea din apelul în sine.

Același selector apare pentru orice altă aplicație care cere să-ți captureze ecranul.

## Text, coduri QR și culori

`Super + Ctrl + Print Screen` selectează o regiune și pune textul din ea în clipboard. Asta este acoperit în [extragerea textului](15-text-extraction-dictation.md#text-extraction).

_Trigger > Captură > Cod QR_ face același truc pentru codurile QR. Selectează regiunea cu codul în ea, iar valoarea decodificată ajunge în clipboard. Caută doar coduri QR, nu alte coduri de bare.

Valoarea decodificată ajunge în clipboard și nicăieri altundeva. Nu este tipărită, nu este în notificare și nu rămâne în [istoricul clipboardului](11-unified-clipboard-history.md#clipboard-history). Codurile QR poartă în mod obișnuit secrete, cum este codul de configurare pentru autentificarea cu doi factori, și nu vrei asta într-un jurnal. Lipirea funcționează în continuare fără probleme.

`Super + Print Screen` (sau _Trigger > Captură > Culoare_) transformă cursorul într-o pipetă. Dă clic pe orice de pe ecran, iar culoarea ajunge în clipboard. Apasă tasta rapidă din nou ca să ieși fără să alegi.

## Transcodarea înainte de partajare

O înregistrare de ecran 4K sau un HEIC brut de pe telefon este adesea prea mare ca să-l trimiți pur și simplu. `Super + Ctrl + .` (sau _Trigger > Transcodare_) rezolvă asta. Îți oferă un selector de fișiere cu potrivire aproximativă peste `~/Pictures` și `~/Videos`, apoi îți cere un format și o dimensiune.

Imaginile ajung la jpg sau png la mare, mediu sau mic, care limitează lățimea la 3160, 2160 și 1080 pixeli. Videoclipurile ajung la mp4 sau la un gif animat la 4k, 1080p sau 720p. Fișierul convertit este scris lângă original, cu rezoluția în nume (`demo-1080p.mp4`), iar calea este copiată în clipboard ca URI de fișier, așa că îl poți lipi direct într-o aplicație care acceptă fișiere trase peste ea.

Funcționează și din terminal, dacă știi deja ce vrei: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Există și `omarchy transcode ascii`, care transformă o imagine în ASCII art. Acesta este mai ales pentru [branding](42-branding.md).

### Mărirea și transcrierea

Alte două comenzi folosesc [modele locale](32-ai.md#local-models), așa că nimic nu părăsește mașina ta:

- `omarchy media upscale photo.png --5k` mărește o imagine și o salvează lângă original. Configurează mai întâi modelul cu `omarchy models use best upscale`.
- `omarchy media transcribe meeting.m4a` tipărește ce se spune într-o înregistrare sau într-un videoclip, iar `omarchy media transcribe talk.mp4 -o talk.srt` creează subtitrări. Configurează mai întâi modelul cu `omarchy models use best voice`.

## Trimiterea undeva

Odată ce ai fișierul, `Super + Ctrl + S` deschide meniul Partajare și îl trimite către alt dispozitiv din rețeaua ta prin LocalSend. Vezi [LocalSend](20-guis.md#localsend) pentru asta.
