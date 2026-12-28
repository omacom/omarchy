# Extragerea textului și dictarea

Două moduri de a obține text fără să-l tastezi: îl extragi din orice se află pe ecran sau îl rostești.

### Extragerea textului

Apasă `Super + Ctrl + Print Screen` ca să selectezi o regiune de pe ecran pentru extragerea textului. Tesseract, un motor OCR (recunoașterea textului) cu sursă deschisă, va converti apoi rapid selecția respectivă în text și o va pune în clipboard. Apoi apeși pur și simplu `Super + V` ca să lipești. Se află și sub _Declanșator > Captură_ în meniul Omarchy, alături de restul [instrumentelor de captură](14-screenshots-recording.md).

Te ajută mult să extragi adrese din subsolurile imaginilor sau numere de telefon încorporate în titlurile site-urilor web.

![O notificare care confirmă că textul din selecție a fost copiat în clipboard](images/text-extraction.webp)

### Dictarea

Ține apăsat `Right Alt` și vorbește, iar textul dictat apare în zona de introducere activă când dai drumul. Sau apasă `Alt + Space` ca să începi dictarea și din nou ca să o oprești.

Sunt acceptate patru backend-uri de dictare (programele care fac transcrierea), iar aceleași taste rapide funcționează cu fiecare dintre ele. Alege unul prin _Configurare > Valori implicite > Dictare_ din meniul Omarchy. Selectarea unui backend îl instalează dacă e nevoie și îl face implicit pentru dictare.

| Backend | Cum funcționează | Setări |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Implicit pe instalările noi, folosește procesare în cloud fără descărcări de modele offline | Propria fereastră de setări, unde alegi procesarea în cloud sau locală. Este menținut la zi de `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Rulează în întregime pe mașina ta, fără cont sau serviciu în fundal. O descărcare de 430MB, plus aproximativ 440MB pe Intel Panther Lake, unde rulează pe NPU. Elimină și „um”-urile și începuturile false | Nimic de configurat. Cât timp ascultă, o pictogramă de microfon apare în bara de sus, iar o strălucire îți urmărește vocea de-a lungul marginii de jos a ferestrei |
| [Voxtype](https://voxtype.io/) | Rulează pe mașina ta. Încarcă un model de bază pentru engleză care ocupă 150MB | Schimbă modelul cu `voxtype setup model`, iar alte setări în `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Rulează pe mașina ta. Își descarcă modelul de vorbire în timpul configurării și rulează ca serviciul de utilizator `hex.service` | Deschide-i fereastra din pictograma din zona de notificare din bara de sus sau rulând `hex` ca să schimbi modelul și alte setări |

Rulează `omarchy default dictation` ca să vezi care este selectat.

Câteva lucruri de știut despre taste:

- `Right Alt` pornește dictarea și atunci când este folosit împreună cu un alt modificator, așa că folosește `Left Alt` pentru tastele rapide care au nevoie de Alt.
- Pe aranjamentele de tastatură unde `Right Alt` este AltGr, inclusiv atunci când un astfel de aranjament este unul la care comuți, ține-l apăsat singur pentru un moment ca să dictezi. AltGr apăsat împreună cu o altă tastă tastează în continuare caracterul său.
- Selectarea Superwhisper îi dezactivează propria tastă rapidă de menținere și îi setează propria comutare la `Ctrl + Alt + Space`, menținând-o separat de tastele de înregistrare ale Omarchy. Superwhisper are nevoie de cel puțin o tastă rapidă de înregistrare proprie, iar tasta sa rapidă de anulare rămâne disponibilă. Nu este necesară nicio configurare Superwhisper în `~/.config/hypr/`.
- Dacă ai configurat dictarea înainte ca `Alt + Space` să devină valoarea implicită, este posibil să ai încă `F9` pentru apasă-și-vorbește sau `Super + Ctrl + X` pentru a comuta dictarea. Panoul de agenți folosește și el `Super + Ctrl + X`. Ca să eliberezi aceste taste pentru aplicații și pentru panou, elimină orice asocieri vechi de dictare de sub _Configurare > Tastatură > Combinații de taste_.

Pentru propriile taste rapide și scripturi, folosește `omarchy dictation start`, `omarchy dictation stop` și `omarchy dictation toggle`. Backend-ul selectat se ocupă de înregistrare și transcriere.

### Adăugarea unui alt backend

Backend-uri suplimentare se pot integra fără să schimbe Omarchy:

- Furnizează un executabil numit `omarchy-dictation-<backend>` în `PATH` care acceptă `start`, `stop` și `toggle` și se încheie prompt, cu o stare diferită de zero în caz de eșec. `stop` trebuie să reușească atunci când furnizorul este inactiv sau indisponibil.
- Furnizează `omarchy-install-dictation-<backend>` pentru configurare; `omarchy default dictation <backend>` îl lansează. Acesta configurează furnizorul și apelează `omarchy-dictation-use <backend>` după o configurare reușită, ceea ce oprește backend-ul anterior și salvează selecția.
- Numele backend-urilor folosesc litere mici, cifre și cratime.
- Adaugă o intrare în meniul Valori implicite printr-o extensie de meniu Omarchy ca să apelezi acel selector.
- Integrarea opțională cu desktopul poate locui în `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
