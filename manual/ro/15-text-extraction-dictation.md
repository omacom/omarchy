# Extragere de text și dictare

Două moduri de a obține text fără să-l tastezi: scoate-l din orice se află pe ecran sau spune-l cu voce tare.

### Extragere de text

Apasă `Super + Ctrl + Print Screen` pentru a selecta o regiune de pe ecran pentru extragerea textului. Tesseract, un motor OCR (recunoaștere de text) open source, va converti apoi rapid acea selecție în text și o va plasa în clipboard. Apoi apeși doar `Super + V` pentru a lipi. Se află și sub _Trigger > Capture_ în meniul Omarchy, împreună cu restul [instrumentelor de captură](14-screenshots-recording.md).

Acest lucru este foarte util pentru a extrage adrese din subsolurile imaginilor sau numere de telefon încorporate în titlurile site-urilor web.

![O notificare care confirmă că textul din selecție a fost copiat în clipboard](images/text-extraction.webp)

### Dictare

Ține apăsat `Right Alt` și vorbește, iar textul dictat apare în zona de introducere focalizată. Sau apasă `Alt + Space` pentru a începe să dictezi și din nou pentru a te opri.

Sunt acceptate patru backenduri de dictare (programele care fac transcrierea), iar aceleași comenzi rapide funcționează cu fiecare dintre ele. Alege unul prin _Setup > Defaults > Dictation_ în meniul Omarchy. Selectarea unui backend îl instalează dacă este necesar și îl face implicit pentru dictare.

| Backend | Cum funcționează | Setări |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Implicit pe instalările noi în orice altă limbă, folosind procesare în cloud fără descărcări de modele offline | Fereastra sa proprie de setări, unde alegi procesarea în cloud sau locală. Este menținut la zi de `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Implicit pe instalările noi în arabă, chineză, neerlandeză, engleză, franceză, germană, greacă, italiană, japoneză, coreeană, poloneză, portugheză, spaniolă și vietnameză, și aude singur în care dintre ele vorbești. Funcționează în întregime pe mașina ta, fără cont sau serviciu în fundal. O descărcare de 430MB, plus aproximativ 440MB pe Intel Panther Lake, unde rulează pe NPU. Elimină și „ăăă”-urile și începuturile false | Nimic de configurat. Tastează la fiecare pauză în timp ce vorbești. Cât timp ascultă, muzica și videoclipurile se întrerup, o pictogramă cu microfon apare în bara de sus și o strălucire îți urmărește vocea de-a lungul marginii de jos a ferestrei |
| [Voxtype](https://voxtype.io/) | Funcționează pe mașina ta. Încarcă un model de bază pentru engleză care ocupă 150MB | Schimbă modelul cu `voxtype setup model`, iar celelalte setări în `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Funcționează pe mașina ta. Își descarcă modelul vocal în timpul configurării și rulează ca serviciul de utilizator `hex.service` | Deschide-i fereastra din pictograma din tavă din bara de sus sau rulând `hex` pentru a schimba modelul și alte setări |

Rulează `omarchy default dictation` pentru a vedea care este selectat.

Câteva lucruri de știut despre taste:

- `Right Alt` pornește dictarea și atunci când este folosită împreună cu un alt modificator, așa că folosește `Left Alt` pentru comenzile rapide care au nevoie de Alt.
- Pe aranjamentele de tastatură unde `Right Alt` este AltGr, inclusiv atunci când un astfel de aranjament este unul la care comuți, ține-o apăsată singură pentru un moment ca să dictezi. AltGr apăsată împreună cu o altă tastă tastează în continuare caracterul ei.
- Selectarea Superwhisper îi dezactivează propria comandă rapidă de menținere apăsată și îi setează propria comutare la `Ctrl + Alt + Space`, ținând-o separată de tastele de înregistrare ale Omarchy. Superwhisper necesită cel puțin o comandă rapidă de înregistrare proprie, iar comanda sa rapidă de anulare rămâne disponibilă. Nu este necesară nicio configurare Superwhisper în `~/.config/hypr/`.
- Dacă ai configurat dictarea înainte ca `Alt + Space` să devină implicit, este posibil să ai încă `F9` pentru push-to-talk sau `Super + Ctrl + X` pentru a comuta dictarea. Panoul de agenți folosește și el `Super + Ctrl + X`. Pentru a elibera acele taste pentru aplicații și pentru panou, elimină orice legături de dictare vechi sub _Setup > Keyboard > Keybindings_.

Pentru propriile comenzi rapide și scripturi, folosește `omarchy dictation start`, `omarchy dictation stop` și `omarchy dictation toggle`. Backendul selectat se ocupă de înregistrare și transcriere.

### Adăugarea unui alt backend

Backenduri suplimentare se pot integra fără să modifice Omarchy:

- Furnizează un executabil numit `omarchy-dictation-<backend>` în `PATH` care acceptă `start`, `stop` și `toggle` și returnează prompt, cu un statut diferit de zero la eșec. `stop` trebuie să reușească atunci când furnizorul este inactiv sau indisponibil.
- Furnizează `omarchy-install-dictation-<backend>` pentru configurare; `omarchy default dictation <backend>` îl lansează. Acesta configurează furnizorul și apelează `omarchy-dictation-use <backend>` după o configurare reușită, ceea ce oprește backendul anterior și salvează selecția.
- Numele de backend folosesc litere mici, cifre și cratime.
- Adaugă o intrare în meniul Defaults printr-o extensie de meniu Omarchy pentru a apela acel selector.
- Integrarea opțională pentru desktop poate locui în `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
