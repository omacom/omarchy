# Extragerea textului și dictarea

Două moduri de a obține text fără să îl tastezi: îl scoți din orice este pe ecran sau îl vorbești.

### Extragerea textului

Apasă `Super + Ctrl + Print Screen` pentru a selecta o regiune de pe ecran pentru extragerea textului. Tesseract, un motor OCR (recunoaștere a textului) open source, va converti apoi rapid acea selecție în text și o va pune în clipboard. Apoi apeși pur și simplu `Super + V` pentru a lipi. Este și sub _Declanșator > Captură_ în meniul Omarchy, împreună cu restul [instrumentelor de captură](14-screenshots-recording.md).

Este foarte util pentru a lua adrese din subsolurile imaginilor sau numere de telefon înglobate în titlurile site-urilor web.

![O notificare care confirmă că textul din selecție a fost copiat în clipboard](images/text-extraction.webp)

### Dictarea

Ține apăsat `Right Alt` și vorbește, iar textul dictat apare în zona de introducere activă atunci când dai drumul. Sau apasă `Alt + Space` pentru a începe dictarea și din nou pentru a o opri.

Sunt acceptate patru backenduri de dictare (programele care fac transcrierea), iar aceleași taste rapide funcționează cu fiecare dintre ele. Alege unul prin _Configurare > Valori implicite > Dictare_ în meniul Omarchy. Selectarea unui backend îl instalează dacă este nevoie și îl face implicit pentru dictare.

| Backend | Cum funcționează | Setări |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Implicit pe instalările noi în orice altă limbă, folosind procesare în cloud fără descărcări de modele offline | Fereastra lui proprie de setări, unde alegi procesarea în cloud sau locală. Este ținut la zi de `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Implicit pe instalările noi în arabă, chineză, olandeză, engleză, franceză, germană, greacă, italiană, japoneză, coreeană, poloneză, portugheză, spaniolă și vietnameză, și își dă seama singur în care dintre ele vorbești. Rulează în întregime pe mașina ta, fără cont sau serviciu în fundal. O descărcare de 430MB, plus aproximativ 440MB pe Intel Panther Lake, unde rulează pe NPU. Elimină și „um”-urile și începuturile false | Nimic de configurat. În timp ce ascultă, muzica și videoclipurile se pun pe pauză, o pictogramă cu microfon apare în bara de sus și o strălucire îți urmărește vocea de-a lungul părții de jos a ferestrei |
| [Voxtype](https://voxtype.io/) | Rulează pe mașina ta. Încarcă un model de engleză de bază care ocupă 150MB | Schimbă modelul cu `voxtype setup model`, și alte setări în `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Rulează pe mașina ta. Își descarcă modelul de vorbire în timpul configurării și rulează ca serviciul de utilizator `hex.service` | Deschide-i fereastra din pictograma din tavă din bara de sus sau rulând `hex` pentru a schimba modelul și alte setări |

Rulează `omarchy default dictation` pentru a vedea care este selectat.

Câteva lucruri de știut despre taste:

- `Right Alt` pornește dictarea și atunci când este folosit împreună cu alt modificator, așa că folosește `Left Alt` pentru tastele rapide care au nevoie de Alt.
- Pe configurațiile de tastatură unde `Right Alt` este AltGr, inclusiv atunci când o astfel de configurație este una la care comuți, ține-l apăsat singur pentru un moment pentru a dicta. AltGr apăsat împreună cu altă tastă tastează în continuare caracterul lui.
- Selectarea Superwhisper îi dezactivează propria tastă rapidă de ținere apăsată și îi setează propria comutare la `Ctrl + Alt + Space`, ținând-o separată de tastele de înregistrare ale Omarchy. Superwhisper necesită cel puțin o tastă rapidă de înregistrare proprie, iar tasta lui rapidă de anulare rămâne disponibilă. Nu este nevoie de nicio configurare Superwhisper în `~/.config/hypr/`.
- Dacă ai configurat dictarea înainte ca `Alt + Space` să devină valoarea implicită, este posibil să ai încă `F9` pentru vorbit la apăsare sau `Super + Ctrl + X` pentru a comuta dictarea. Panoul de agenți folosește și el `Super + Ctrl + X`. Pentru a elibera acele taste pentru aplicații și pentru panou, elimină orice legături de dictare vechi sub _Configurare > Tastatură > Legături de taste_.

Pentru propriile taste rapide și scripturi, folosește `omarchy dictation start`, `omarchy dictation stop` și `omarchy dictation toggle`. Backendul selectat se ocupă de înregistrare și transcriere.

### Adăugarea altui backend

Backenduri suplimentare se pot integra fără a schimba Omarchy:

- Furnizează un executabil numit `omarchy-dictation-<backend>` pe `PATH` care acceptă `start`, `stop` și `toggle` și revine prompt, cu un status diferit de zero la eșec. `stop` trebuie să reușească atunci când furnizorul este inactiv sau indisponibil.
- Furnizează `omarchy-install-dictation-<backend>` pentru configurare; `omarchy default dictation <backend>` îl lansează. Acesta configurează furnizorul și apelează `omarchy-dictation-use <backend>` după o configurare reușită, ceea ce oprește backendul anterior și salvează selecția.
- Numele backendurilor folosesc litere mici, cifre și cratime.
- Adaugă o intrare în meniul Valori implicite printr-o extensie de meniu Omarchy pentru a apela acel selector.
- Integrarea opțională cu desktopul poate locui în `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
