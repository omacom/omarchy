# Capturi de ecran și înregistrare

Tot ce poți captura de pe ecran depinde de tasta `Print Screen`. O singură tastă face o fotografie, iar modificatorii fac o înregistrare, aleg o culoare sau extrag textul dintr-o regiune. Dacă tastatura ta nu are deloc o tastă `Print Screen`, `Super + Ctrl + Alt + C` face aceeași captură de ecran, iar `Super + Ctrl + C` deschide tot setul sub formă de meniu.

| Tastă rapidă | Funcție |
| ------ | -------- |
| `Print Screen` | Captură de ecran |
| `Super + Ctrl + Alt + C` | Captură de ecran |
| `Alt + Print Screen` | Înregistrare ecran (sau oprește înregistrarea în curs) |
| `Super + Shift + Ctrl + Alt + C` | Înregistrare ecran fără sunet, fără meniu (apasă din nou pentru a opri) |
| `Super + Print Screen` | Selector de culoare |
| `Super + Ctrl + Print Screen` | Extrage textul dintr-o regiune |
| `Super + Ctrl + C` | Meniu de captură |
| `Super + Ctrl + .` | Transcodează o imagine sau un videoclip |

## Capturi de ecran

Apasă `Print Screen` (sau `Super + Ctrl + Alt + C`), iar Omasnap, instrumentul de capturi de ecran al Omarchy, capturează monitorul focalizat înainte să apară suprapunerea sa, astfel încât nimic nu se mișcă sub tine în timp ce țintești. Trage o regiune cu formă liberă, dă clic pe o fereastră pentru a o captura sau dă clic pe spațiul liber pentru a captura întregul monitor. Apasă `S` înainte de a desena pentru a captura o regiune cu derulare. Te-ai răzgândit? Apasă din nou aceeași tastă pentru a închide Omasnap.

După ce selectezi o zonă, Omasnap salvează captura, o copiază în clipboard și afișează o notificare cu miniatura sa, la fel ca o înregistrare de ecran salvată. Alege Open pentru a vedea captura salvată în vizualizatorul de imagini sau Edit pentru a o adnota.

Editorul de adnotări poate desena săgeți, linii, forme, evidențieri, marcaje numerotate, text și mascări sigure. De asemenea, poate decupa sau tăia o parte a imaginii, îi poate extrage textul și poate adăuga un fundal. În editor, apasă `Return` pentru a copia și salva PNG-ul finalizat, `Ctrl + C` pentru a-l copia fără a-l salva sau `Ctrl + S` pentru a-l salva fără a-l copia.

Capturile de ecran salvate ajung implicit în `~/Pictures/Screenshots`, cu un nume precum `screenshot-2026-08-13_14-22-05-firefox.png`. Setează variabila de mediu `OMASNAP_SCREENSHOT_DIR` pentru a folosi un alt director. Vezi [întrebările frecvente](51-faq.md) pentru informații despre unde se pun variabilele de mediu. Omasnap creează directorul atunci când salvează prima captură. Setează `[output] autosave = false` în `~/.config/omasnap/omasnap.conf` pentru a dezactiva salvarea automată; capturile sunt atunci doar copiate și afișate într-o previzualizare timp de 7 secunde, pe care o poți menține pe ecran cu butonul său de fixare sau cu `Ctrl + P`.

Din terminal, `omarchy screenshot` deschide aceeași suprapunere și îi poți alege modul de pornire: `omarchy capture screenshot region`, `windows`, `fullscreen` sau `scroll`. Un al doilea argument, `copy` sau `save`, trimite captura direct către destinația respectivă. Pentru a edita înainte de generare, folosește `omarchy screenshot --editor=overlay` pentru un editor pe tot ecranul sau `omarchy screenshot --editor=window` pentru o fereastră separată.

### Controlarea selectorului de la tastatură

Cât timp selecția este afișată, nu trebuie să folosești deloc mouse-ul:

| Tastă | Funcție |
| --- | -------- |
| `S` | Comută modul de regiune cu derulare |
| `Super + Arrow keys` | Deplasare între ferestre în modul Fereastră |
| `Return` | Capturează fereastra evidențiată |
| `Ctrl + A` | Capturează întregul monitor focalizat |
| `R` | Restaurează ultima regiune desenată în această sesiune |
| `Esc` | Închide Omasnap |

Aceste combinații există doar cât timp Omasnap este deschis, așa că nu pot intra în conflict cu nimic din configurația ta.

## Înregistrarea ecranului

`Alt + Print Screen` deschide _Trigger > Capture > Screenrecord_, care te întreabă ce vrei pe coloana sonoră: fără sunet, sunet de pe desktop, desktop plus microfon sau desktop plus microfon plus cameră web. Ultima opțiune apare doar dacă ai într-adevăr o cameră conectată. Alege una, iar selectorul de înregistrare al Omarchy te lasă să tragi o regiune sau să dai clic pe o fereastră ori pe un monitor. Pentru a sări peste meniu și a înregistra imediat fără sunet, apasă `Super + Shift + Ctrl + Alt + C`.

Rezultatul este un MP4 în `~/Videos`, numit `screenrecording-2026-08-13_14-22-05.mp4`. Setează `OMARCHY_SCREENRECORD_DIR` pentru a schimba acest lucru, dar reține că, spre deosebire de directorul pentru capturi de ecran, acesta trebuie să existe deja, altfel înregistrarea refuză să pornească.

Înregistrarea rulează pe gpu-screen-recorder, care codifică pe GPU la 60fps și trece la CPU dacă trebuie. Tot ce este mai mare decât 4K este înregistrat la 4K, astfel încât fișierul să poată fi redat oriunde. Pe GPU-urile pe care nu le acceptă, cum ar fi cele Apple Silicon, Omarchy înregistrează în schimb cu wf-recorder.

În timp ce înregistrezi, în bara de sus apare un indicator mic. Dă clic pe el pentru a opri. Poți opri și apăsând din nou `Alt + Print Screen` sau folosind intrarea _Stop Screenrecording_ din _Trigger > Capture > Screenrecord_, care apare doar în timp ce ceva se înregistrează efectiv.

La oprire, se face puțină ordine înainte de a ți se livra fișierul: primul cadru este eliminat, iar dacă există sunet, intensitatea sa este uniformizată (la -14 LUFS), iar pocnetul chiar de la început este dezactivat. Apoi apare o notificare cu o miniatură din înregistrare. Alege _Open_ pentru a reda fișierul în Omaview sau _Cut_ pentru a-l tăia în Omacut.

### Suprapunerea camerei web

Când înregistrezi cu o cameră web, camera apare ca o fereastră portret fixată și decupată, în colțul din dreapta jos al scenei înregistrate. Dacă se află deasupra unui lucru de care ai nevoie, redimensioneaz-o din mers:

| Tastă rapidă | Funcție |
| ------ | -------- |
| `Super + Alt + [` | Micșorează suprapunerea camerei web |
| `Super + Alt + ]` | Mărește suprapunerea camerei web |

Există trei dimensiuni (mică, medie și mare), iar tastele rapide trec de la una la alta. Cea medie este implicită. Dimensiunile sunt proporționale cu înregistrarea, astfel încât camera ocupă aceeași porțiune din cadru indiferent dacă înregistrezi un monitor 1080p sau unul 6K. Iar dacă ai înregistrat o regiune, și nu un întreg ecran, suprapunerea se ancorează în colțul regiunii respective, nu în cel al monitorului, astfel încât rămâne în interiorul cadrului.

O poți apela și direct cu `omarchy capture webcam resize small` sau `reset` pentru a reveni la dimensiunea medie.

## Partajarea ecranului într-un apel

Când apeși butonul de partajare dintr-un apel video, fie că este vorba despre Google Meet, Zoom, Teams sau Slack în browser ori ca aplicație web, Omarchy deschide propriul selector și te întreabă ce ar trebui să vadă cealaltă parte. Acesta urmează tema ta și arată o previzualizare a fiecărei opțiuni.

1. Începe partajarea din apel, la fel cum ai face pe orice alt sistem.
2. Alege ce să partajezi: unul dintre ecranele tale (aceasta este fila în care se deschide selectorul), o singură fereastră sau o regiune pe care o tragi.
3. Dă clic pe previzualizare. Un singur clic este suficient.

Oprește partajarea din apelul în sine.

Același selector apare și pentru orice altă aplicație care solicită să îți captureze ecranul.

## Text, coduri QR și culori

`Super + Ctrl + Print Screen` selectează o regiune și pune textul din ea în clipboard. Acest lucru este prezentat în [extragerea de text](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ face același truc pentru codurile QR. Selectează regiunea în care se află codul, iar valoarea decodată ajunge în clipboard. Caută doar coduri QR, nu și alte coduri de bare.

Valoarea decodată ajunge în clipboard și nicăieri altundeva. Nu este tipărită, nu apare în notificare și nu rămâne în [istoricul clipboardului](11-unified-clipboard-history.md#clipboard-history). Codurile QR conțin, în mod obișnuit, secrete, cum ar fi codul de configurare pentru autentificarea cu doi factori, iar nu vrei așa ceva într-un jurnal. Lipirea continuă să funcționeze foarte bine.

`Super + Print Screen` (sau _Trigger > Capture > Color_) transformă cursorul într-o pipetă. Dă clic pe orice de pe ecran, iar culoarea ajunge în clipboard. Apasă din nou tasta rapidă pentru a renunța fără a alege.

## Transcodarea înainte de partajare

O înregistrare de ecran 4K sau un HEIC brut de pe telefonul tău este adesea prea mare pentru a fi trimisă pur și simplu. `Super + Ctrl + .` (sau _Trigger > Transcode_) rezolvă acest lucru. Îți oferă un selector de fișiere cu căutare aproximativă în `~/Pictures` și `~/Videos`, apoi te întreabă ce format și ce dimensiune dorești.

Imaginile devin jpg sau png la calitate ridicată, medie sau scăzută, ceea ce limitează lățimea la 3160, 2160 și 1080 pixeli. Videoclipurile devin mp4 sau un gif animat la 4k, 1080p sau 720p. Fișierul convertit este scris lângă original, cu rezoluția în nume (`demo-1080p.mp4`), iar calea este copiată în clipboard ca URI de fișier, astfel încât să o poți lipi direct într-o aplicație care acceptă fișiere depuse prin tragere.

Funcționează și din terminal, dacă știi deja ce vrei: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Există și `omarchy transcode ascii`, care transformă o imagine în artă ASCII. Acesta este, în mare, pentru [branding](42-branding.md).

## Trimiterea către altă destinație

După ce ai fișierul, `Super + Ctrl + S` deschide meniul Share și îl trimite către un alt dispozitiv din rețeaua ta prin LocalSend. Vezi [LocalSend](20-guis.md#localsend) pentru acest lucru.
