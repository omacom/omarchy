# Extragerea textului și dictarea

Două moduri de a obține text fără să-l tastezi: îl scoți din orice apare pe ecran sau îl rostești.

### Extragerea textului

Apasă `Super + Ctrl + Print Screen` pentru a selecta o regiune de pe ecran pentru extragerea textului. Tesseract, un motor OCR (recunoaștere a textului) open source, va converti apoi rapid acea selecție în text și o va pune în clipboard. Apoi apeși doar `Super + V` pentru a lipi. Se află și la _Trigger > Capture_ în meniul Omarchy, împreună cu restul [instrumentelor de captură](14-screenshots-recording.md).

Este foarte util pentru a prelua adrese din subsolurile imaginilor sau numere de telefon înglobate în titlurile site-urilor web.

![O notificare care confirmă că textul din selecție a fost copiat în clipboard](images/text-extraction.webp)

### Dictarea

Ține apăsat `Right Alt` și vorbește, iar textul dictat apare în zona de introducere activă. Sau apasă `Alt + Space` pentru a începe dictarea și din nou pentru a o opri.

Sunt acceptate trei backenduri de dictare (programele care fac transcrierea), iar aceleași taste rapide funcționează cu fiecare dintre ele. Alege unul din _Setup > Dictation > Engine_ în meniul Omarchy. Selectarea unui backend îl instalează dacă este nevoie și îl face implicit pentru dictare.

| Backend | Cum funcționează | Setări |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Implicit pe instalările noi în orice altă limbă, unde prima apăsare a `Alt + Space` îl instalează (o descărcare de 65MB). Folosește procesare în cloud, fără descărcări de modele offline | Propria fereastră de setări, unde alegi procesarea în cloud sau locală. Este menținut la zi de `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Implicit pe instalările noi în arabă, chineză, neerlandeză, engleză, franceză, germană, greacă, italiană, japoneză, coreeană, poloneză, portugheză, spaniolă și vietnameză și își dă seama singur în care dintre ele vorbești. Rulează în întregime pe mașina ta, fără cont sau serviciu în fundal. O descărcare de 430MB, plus aproximativ 440MB pe Intel Panther Lake, unde rulează pe NPU. Elimină și „um”-urile și începuturile false | Nimic de configurat. Tastează totul dintr-odată când te oprești sau pe măsură ce vorbești, cu _Setup > Dictation > Live_. Numele din fereastra în care dictezi ies corect, pentru că citește fereastra în timp ce vorbești, fără să stocheze sau să trimită nimic. Listează alte nume și termeni pe care îi greșește la _Setup > Dictation > Words_, câte unul pe linie. În timp ce ascultă, muzica și videoclipurile se pun pe pauză, o pictogramă de microfon apare în bara de sus, iar o strălucire îți urmărește vocea de-a lungul marginii de jos a ferestrei |
| [Hex](https://anoma.ly/hex/) | Rulează pe mașina ta. Își descarcă modelul de vorbire în timpul configurării și rulează ca serviciul de utilizator `hex.service` | Deschide-i fereastra din pictograma din zona de notificare din bara de sus sau rulând `hex` pentru a schimba modelul și alte setări |

Rulează `omarchy default dictation` pentru a vedea care este selectat.

Câteva lucruri de știut despre taste:

- `Right Alt` pornește dictarea și atunci când este folosit împreună cu un alt modificator, așa că folosește `Left Alt` pentru tastele rapide care au nevoie de Alt.
- Pe aranjamentele de tastatură unde `Right Alt` este AltGr, inclusiv când un astfel de aranjament este unul la care comuți, ține-l apăsat singur pentru un moment ca să dictezi. AltGr apăsat împreună cu o altă tastă tastează în continuare caracterul său.
- Selectarea Superwhisper dezactivează propria tastă rapidă de menținere și îi setează comutatorul propriu la `Ctrl + Alt + Space`, păstrându-l separat de tastele de înregistrare ale Omarchy. Superwhisper necesită cel puțin o tastă rapidă de înregistrare proprie, iar tasta sa rapidă de anulare rămâne disponibilă. Nu este nevoie de nicio configurare Superwhisper în `~/.config/hypr/`.
- Dacă ai configurat dictarea înainte ca `Alt + Space` să devină implicit, s-ar putea să ai încă `F9` pentru push-to-talk sau `Super + Ctrl + X` pentru a comuta dictarea. Panoul de agenți folosește și el `Super + Ctrl + X`. Pentru a elibera aceste taste pentru aplicații și pentru panou, elimină orice legături de dictare moștenite de la _Setup > Keyboard > Keybindings_.

Pentru propriile taste rapide și scripturi, folosește `omarchy dictation start`, `omarchy dictation stop` și `omarchy dictation toggle`. Backendul selectat se ocupă de înregistrare și transcriere.

### Adăugarea unui alt backend

Backenduri suplimentare se pot integra fără să schimbe Omarchy:

- Furnizează un executabil numit `omarchy-dictation-<backend>` în `PATH`, care acceptă `start`, `stop` și `toggle` și returnează prompt, cu un statut diferit de zero în caz de eșec. `stop` trebuie să reușească atunci când furnizorul este inactiv sau indisponibil.
- Furnizează `omarchy-install-dictation-<backend>` pentru configurare; `omarchy default dictation <backend>` îl lansează. Acesta configurează furnizorul și apelează `omarchy-dictation-use <backend>` după configurarea reușită, ceea ce oprește backendul anterior și salvează selecția.
- Numele backendurilor folosesc litere mici, cifre și cratime.
- Adaugă o intrare de meniu sub `setup.dictation.engine` printr-o extensie de meniu Omarchy pentru a apela acel selector.
- Integrarea opțională cu desktopul poate locui în `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
