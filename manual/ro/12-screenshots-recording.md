# Capturi de ecran și înregistrare

Tot ce poți lua de pe ecran atârnă de tasta Print Screen. O singură tastă face o poză, iar modificatorii fac o înregistrare, o culoare sau textul dintr-o regiune. Dacă tastatura ta nu are deloc tastă Print Screen, `Super + Ctrl + Alt + C` face aceeași captură de ecran, iar `Super + Ctrl + C` deschide tot setul ca meniu.

| Tastă rapidă | Funcție |
| ------ | -------- |
| `Print Screen` | Captură de ecran |
| `Super + Ctrl + Alt + C` | Captură de ecran |
| `Alt + Print Screen` | Înregistrare ecran (sau oprește-o pe cea care rulează) |
| `Super + Shift + Ctrl + Alt + C` | Înregistrare ecran fără sunet, sărind peste meniu (apasă din nou ca să oprești) |
| `Super + Print Screen` | Selector de culoare |
| `Super + Ctrl + Print Screen` | Extrage textul dintr-o regiune |
| `Super + Ctrl + C` | Meniul de captură |
| `Super + Ctrl + .` | Transcodează o imagine sau un videoclip |

## Capturi de ecran

Apasă `Print Screen` (sau `Super + Ctrl + Alt + C`) și Omasnap capturează monitorul focalizat înainte să-i apară suprapunerea, așa că nimic nu se mișcă sub tine cât timp țintești. Trage o regiune liberă, dă clic pe o fereastră ca s-o capturezi sau dă clic pe spațiu liber ca să capturezi tot monitorul. Apasă `S` înainte să desenezi ca să capturezi o regiune cu derulare. Te-ai răzgândit? Apasă din nou aceeași tastă ca să închizi Omasnap.

După ce selectezi o zonă, Omasnap salvează captura, o copiază în clipboard și afișează o notificare cu miniatura ei, la fel ca o înregistrare de ecran salvată. Alege Open ca să vezi poza salvată în vizualizatorul tău de imagini sau Edit ca s-o adnotezi.

Editorul de adnotări poate desena săgeți, linii, forme, evidențieri, marcaje numerotate, text și redactări sigure; poate decupa sau tăia o parte din imagine; îi poate face OCR textului; și poate adăuga un fundal. În editor, apasă `Enter` ca să copiezi și să salvezi PNG-ul final, `Ctrl + C` ca să-l copiezi fără să-l salvezi sau `Ctrl + S` ca să-l salvezi fără să-l copiezi.

Capturile de ecran salvate ajung implicit în `~/Pictures/Screenshots`, cu un nume de genul `screenshot-2026-08-13_14-22-05-firefox.png`. Setează `OMASNAP_SCREENSHOT_DIR` ca să folosești alt director — vezi [întrebările frecvente](46-faq.md) pentru unde se pun variabilele de mediu ale sesiunii. Omasnap creează directorul când salvează prima poză. Setează `[output] autosave = false` în `~/.config/omasnap/omasnap.conf` ca să dezactivezi salvarea automată; capturile sunt atunci doar copiate și afișate într-o previzualizare timp de 7 secunde, pe care o poți ține pe ecran cu butonul ei de fixare sau cu `Ctrl + P`.

Din terminal, `omarchy screenshot` deschide aceeași suprapunere și îi poți alege modul de pornire: `omarchy capture screenshot region`, `windows`, `fullscreen` sau `scroll`. Un al doilea argument, `copy` sau `save`, trimite poza direct la destinația aia. Ca să editezi înainte de ieșire, folosește `omarchy screenshot --editor=overlay` pentru un editor pe tot ecranul sau `omarchy screenshot --editor=window` pentru o fereastră separată.

### Cum conduci selectorul de la tastatură

Cât timp selecția e pe ecran, nu trebuie să folosești deloc mouse-ul:

| Tastă | Funcție |
| --- | -------- |
| `S` | Comută modul de regiune cu derulare |
| `Super + Arrow keys` | Te muți între ferestre în modul Window |
| `Return` | Capturează fereastra evidențiată |
| `Ctrl + A` | Capturează tot monitorul focalizat |
| `R` | Reface ultima regiune desenată în sesiunea asta |
| `Esc` | Închide Omasnap |

Aceste combinații există doar cât timp Omasnap e deschis, așa că nu se pot ciocni cu nimic din configurația ta.

## Înregistrarea ecranului

`Alt + Print Screen` deschide _Trigger > Capture > Screenrecord_, care te întreabă ce vrei pe coloana sonoră: fără sunet, sunet de desktop, desktop plus microfon sau desktop plus microfon plus webcam. Ultima opțiune apare doar dacă chiar ai o cameră conectată. Alege una și selectorul de înregistrare din Omarchy te lasă să tragi o regiune sau să dai clic pe o fereastră ori pe un monitor. Ca să sari peste meniu și să înregistrezi imediat fără sunet, apasă `Super + Shift + Ctrl + Alt + C`.

Înregistrarea rulează pe gpu-screen-recorder, care codează pe GPU la 60fps și trece pe CPU dacă trebuie. Orice e mai mare de 4K se înregistrează la 4K, ca fișierul să meargă peste tot. Pe GPU-urile pe care nu le suportă, cum sunt cele Apple Silicon, Omarchy înregistrează în schimb cu wf-recorder. Rezultatul e un MP4 în `~/Videos`, numit `screenrecording-2026-08-13_14-22-05.mp4`. Setează `OMARCHY_SCREENRECORD_DIR` ca să schimbi asta — dar ține cont că, spre deosebire de directorul pentru capturi de ecran, acesta trebuie să existe deja, altfel înregistrarea refuză să pornească.

Cât timp înregistrezi, în bară apare un mic indicator. Dă clic pe el ca să oprești. Poți opri și cu `Alt + Print Screen` din nou sau cu intrarea _Stop Screenrecording_ din _Trigger > Capture > Screenrecord_, care apare doar cât timp chiar se înregistrează ceva.

Oprirea face puțină ordine înainte să-ți dea fișierul: primul cadru e tăiat, iar dacă există sunet, e normalizat la -14 LUFS, cu pocnitura capturii PipeWire de la chiar început redusă la tăcere. Apoi apare o notificare cu o miniatură din înregistrare. Alege _Open_ ca să redai fișierul în Omaview sau _Cut_ ca să-l scurtezi în Omacut.

### Suprapunerea webcam

Când înregistrezi cu un webcam, camera apare ca o fereastră portret fixată și decupată în colțul din dreapta jos al a ceea ce înregistrezi. Dacă stă peste ceva de care ai nevoie, redimensioneaz-o din mers:

| Tastă rapidă | Funcție |
| ------ | -------- |
| `Super + Alt + [` | Micșorează suprapunerea webcam |
| `Super + Alt + ]` | Mărește suprapunerea webcam |

Sunt trei dimensiuni — mică, medie și mare — iar tastele rapide trec de la una la alta. Medie e implicită. Sunt proporționale cu înregistrarea, așa că camera ocupă aceeași parte din cadru fie că înregistrezi un monitor 1080p, fie unul 6K. Iar dacă ai înregistrat o regiune, nu un ecran întreg, suprapunerea se ancorează de colțul regiunii, nu de cel al monitorului, așa că rămâne în cadru.

O poți apela și direct cu `omarchy-capture-webcam-resize small` sau `reset` ca să revii la medie.

## Text, coduri QR și culori

`Super + Ctrl + Print Screen` selectează o regiune și îi face OCR în clipboard. Asta e tratat cum trebuie în [Extragerea textului și dictare](11-text-extraction-dictation.md).

_Trigger > Capture > QR Code_ face același truc pentru codurile QR. Selectează regiunea cu codul în ea, iar valoarea decodificată ajunge în clipboard. Caută doar coduri QR — altfel, conținutul dens de pe ecran are obiceiul să fie detectat greșit ca un cod de bare. Merită știut: valoarea decodificată ajunge în clipboard și nicăieri altundeva. Nu e tipărită, nu e în notificare și e marcată ca sensibilă, ca să nu rămână în [istoricul clipboardului](08-unified-clipboard-history.md). Codurile QR cară în mod obișnuit secrete — URI-ul `otpauth://` din spatele unui cod de configurare 2FA, de exemplu — și nu vrei asta într-un jurnal. Lipirea merge în continuare fără probleme.

`Super + Print Screen` (sau _Trigger > Capture > Color_) transformă cursorul într-o pipetă. Dă clic pe orice de pe ecran și culoarea ajunge în clipboard. Apasă din nou tasta rapidă ca să ieși fără să alegi nimic.

## Transcodare înainte să partajezi

O înregistrare de ecran 4K sau un HEIC brut de pe telefon e adesea prea mare ca să-l trimiți pur și simplu. `Super + Ctrl + .` (sau _Trigger > Transcode_) rezolvă asta. Îți oferă un selector de fișiere cu căutare aproximativă peste `~/Pictures` și `~/Videos`, apoi te întreabă formatul și dimensiunea.

Imaginile merg în jpg sau png la high, medium sau low, care limitează lățimea la 3160, 2160 și 1080 pixeli. Videoclipurile merg în mp4 sau într-un gif animat la 4k, 1080p sau 720p. Fișierul convertit e scris lângă original, cu rezoluția în nume — `demo-1080p.mp4` — iar calea e copiată în clipboard ca URI de fișier, așa că îl poți lipi direct într-o aplicație care acceptă fișiere trase în ea.

Merge și din terminal, dacă știi deja ce vrei: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Mai există și `omarchy transcode ascii`, care transformă o imagine în artă ASCII — aia e mai mult pentru [branding](41-branding.md).

## Cum îl trimiți undeva

După ce ai fișierul, `Super + Ctrl + S` deschide meniul Share și îl trimite altui dispozitiv din rețeaua ta prin LocalSend. Vezi [GUI-uri](22-guis.md) pentru asta.
