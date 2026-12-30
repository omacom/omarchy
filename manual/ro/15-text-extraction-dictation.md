# Extragerea textului și dictare

Două moduri de a obține text fără să-l tastezi: scoate-l din orice se află pe ecran sau spune-l cu voce tare.

### Extragerea textului

Apasă `Super + Ctrl + Print Screen` pentru a selecta o regiune de pe ecran pentru extragerea textului. Tesseract, un motor OCR (recunoaștere a textului) open source, va converti apoi rapid selecția respectivă în text și o va pune în clipboard. Apoi apeși pur și simplu `Super + V` ca să lipești. Se află și sub _Trigger > Capture_ în meniul Omarchy, împreună cu restul [instrumentelor de captură](14-screenshots-recording.md).

Asta ajută foarte mult la preluarea adreselor din subsolurile imaginilor sau a numerelor de telefon încorporate în titlurile site-urilor web.

![O notificare care confirmă că textul din selecție a fost copiat în clipboard](images/text-extraction.webp)

### Dictare

Ține apăsat `Right Alt` și vorbește, iar textul dictat apare în zona de introducere activă. Sau apasă `Alt + Space` ca să începi dictarea și din nou ca să te oprești.

Sunt acceptate patru backend-uri de dictare (programele care fac transcrierea), iar aceleași taste rapide funcționează cu fiecare dintre ele. Alege unul din _Setup > Dictation > Engine_ în meniul Omarchy. Selectarea unui backend îl instalează dacă e nevoie și îl face implicit pentru dictare.

| Backend | Cum funcționează | Setări |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Opțiunea implicită pe instalările noi în orice altă limbă, folosind procesarea în cloud, fără descărcări de modele pentru utilizare offline | Propria fereastră de setări, unde alegi procesarea în cloud sau locală. Este ținut la zi de `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Opțiunea implicită pe instalările noi în arabă, chineză, neerlandeză, engleză, franceză, germană, greacă, italiană, japoneză, coreeană, poloneză, portugheză, spaniolă și vietnameză și își dă seama singur în care dintre ele vorbești. Rulează în întregime pe mașina ta, fără cont și fără serviciu în fundal. O descărcare de 430MB, plus aproximativ 440MB pe Intel Panther Lake, unde rulează pe NPU. Elimină și „um”-urile și începuturile false | Nimic de configurat. Tastează totul dintr-odată când te oprești sau pe măsură ce vorbești, cu _Setup > Dictation > Live_. Numele din fereastra în care dictezi ies corect, pentru că citește fereastra în timp ce vorbești, fără să stocheze sau să trimită ceva. Enumeră alte nume și termeni pe care îi greșește sub _Setup > Dictation > Words_, câte unul pe linie. Cât timp ascultă, muzica și videoclipurile se pun pe pauză, în bara de sus apare o pictogramă cu microfon, iar o strălucire îți urmărește vocea de-a lungul marginii de jos a ferestrei |
| [Voxtype](https://voxtype.io/) | Rulează pe mașina ta. Încarcă un model de bază pentru engleză care ocupă 150MB | Schimbă modelul cu `voxtype setup model` și alte setări în `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Rulează pe mașina ta. Își descarcă modelul de vorbire în timpul configurării și rulează ca serviciul de utilizator `hex.service` | Deschide-i fereastra din pictograma din zona de sistem din bara de sus sau rulând `hex` ca să schimbi modelul și alte setări |

Rulează `omarchy default dictation` ca să vezi care este selectat.

Câteva lucruri de știut despre taste:

- `Right Alt` pornește dictarea și atunci când este folosit împreună cu un alt modificator, așa că folosește `Left Alt` pentru tastele rapide care au nevoie de Alt.
- Pe schemele de tastatură unde `Right Alt` este AltGr, inclusiv atunci când o astfel de schemă este una la care comuți, ține-l apăsat singur o clipă ca să dictezi. AltGr apăsat împreună cu altă tastă tastează în continuare caracterul său.
- Selectarea Superwhisper îi dezactivează propria tastă rapidă de menținere și îi setează propria tastă de comutare la `Ctrl + Alt + Space`, ținând-o separat de tastele de înregistrare ale Omarchy. Superwhisper are nevoie de cel puțin o tastă rapidă de înregistrare proprie, iar tasta sa rapidă de anulare rămâne disponibilă. Nu e nevoie de nicio configurare Superwhisper în `~/.config/hypr/`.
- Dacă ai configurat dictarea înainte ca `Alt + Space` să devină opțiunea implicită, s-ar putea să ai încă `F9` pentru „apasă și vorbește” sau `Super + Ctrl + X` pentru comutarea dictării. Panoul de agenți folosește și el `Super + Ctrl + X`. Ca să eliberezi tastele respective pentru aplicații și pentru panou, elimină orice asocieri vechi de dictare de sub _Setup > Keyboard > Keybindings_.

Pentru propriile taste rapide și scripturi, folosește `omarchy dictation start`, `omarchy dictation stop` și `omarchy dictation toggle`. Backend-ul selectat se ocupă de înregistrare și transcriere.

### Adăugarea altui backend

Backend-uri suplimentare se pot integra fără să schimbe Omarchy:

- Furnizează un executabil numit `omarchy-dictation-<backend>` în `PATH` care acceptă `start`, `stop` și `toggle` și revine imediat, cu o stare diferită de zero în caz de eșec. `stop` trebuie să reușească atunci când furnizorul este inactiv sau indisponibil.
- Furnizează `omarchy-install-dictation-<backend>` pentru configurare; `omarchy default dictation <backend>` îl lansează. Acesta configurează furnizorul și apelează `omarchy-dictation-use <backend>` după o configurare reușită, ceea ce oprește backend-ul anterior și salvează selecția.
- Numele backend-urilor folosesc litere mici, cifre și cratime.
- Adaugă o intrare de meniu sub `setup.dictation.engine` printr-o extensie de meniu Omarchy pentru a apela selectorul respectiv.
- Integrarea opțională cu desktopul poate locui în `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
