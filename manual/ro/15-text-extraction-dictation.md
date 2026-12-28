# Extragerea textului și dictarea

Două moduri de a obține text fără să-l tastezi: îl scoți din orice apare pe ecran sau îl rostești.

### Extragerea textului

Apasă `Super + Ctrl + Print Screen` pentru a selecta o regiune de pe ecran pentru extragerea textului. Tesseract, un motor OCR (recunoaștere a textului) open source, va converti apoi rapid selecția respectivă în text și o va plasa în clipboard. Apoi apeși doar `Super + V` pentru a lipi. Se află și sub _Trigger > Capture_ în meniul Omarchy, alături de restul [instrumentelor de captură](14-screenshots-recording.md).

Este foarte util pentru a extrage adrese din subsolurile imaginilor sau numere de telefon încorporate în titlurile site-urilor web.

![O notificare care confirmă că textul din selecție a fost copiat în clipboard](images/text-extraction.webp)

### Dictarea

Ține apăsat `Right Alt` și vorbește, iar textul dictat apare în zona de introducere activă atunci când eliberezi tasta. Sau apasă `Alt + Space` pentru a începe dictarea și din nou pentru a o opri.

Sunt acceptate patru backend-uri de dictare (programele care realizează transcrierea), iar aceleași taste rapide funcționează cu fiecare dintre ele. Alege unul prin _Setup > Defaults > Dictation_ în meniul Omarchy. Selectarea unui backend îl instalează dacă este necesar și îl face implicit pentru dictare.

| Backend | Cum funcționează | Setări |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Implicit pe instalările noi, folosește procesare în cloud fără descărcări de modele offline | Fereastra proprie de setări, unde alegi procesarea în cloud sau locală. Este menținut la zi de `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Rulează în întregime pe computerul tău, fără cont sau serviciu în fundal. O descărcare de 420MB. De asemenea, elimină „um”-urile și începuturile false, numai în limba engleză | Nu ai nimic de configurat. În timp ce ascultă, o pictogramă de microfon apare în bara de sus și o strălucire îți urmărește vocea de-a lungul marginii de jos a ferestrei |
| [Voxtype](https://voxtype.io/) | Rulează pe computerul tău. Încarcă un model de bază pentru limba engleză care ocupă 150MB | Schimbă modelul cu `voxtype setup model` și alte setări în `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Rulează pe computerul tău. Își descarcă modelul de vorbire în timpul configurării și rulează ca serviciu de utilizator `hex.service` | Deschide-i fereastra din pictograma din tavă din bara de sus sau rulând `hex` pentru a schimba modelul și alte setări |

Rulează `omarchy default dictation` pentru a vedea care este selectat.

Câteva lucruri de știut despre taste:

- `Right Alt` pornește dictarea și atunci când este folosit împreună cu un alt modificator, așa că folosește `Left Alt` pentru tastele rapide care au nevoie de Alt.
- Pe aranjamentele de tastatură unde `Right Alt` este AltGr, inclusiv atunci când un astfel de aranjament este unul la care comuți, ține-l apăsat singur pentru o clipă ca să dictezi. AltGr apăsat împreună cu altă tastă tastează în continuare caracterul său.
- Selectarea Superwhisper îi dezactivează propria tastă rapidă de menținere și îi setează propria tastă de comutare la `Ctrl + Alt + Space`, păstrând-o separată de tastele de înregistrare ale Omarchy. Superwhisper necesită cel puțin o tastă rapidă de înregistrare proprie, iar tasta sa rapidă de anulare rămâne disponibilă. Nu este necesară nicio configurare Superwhisper în `~/.config/hypr/`.
- Dacă ai configurat dictarea înainte ca `Alt + Space` să devină implicit, este posibil să ai încă `F9` pentru push-to-talk sau `Super + Ctrl + X` pentru a comuta dictarea. Panoul de agenți folosește și el `Super + Ctrl + X`. Pentru a elibera aceste taste pentru aplicații și pentru panou, elimină orice asocieri vechi de dictare din _Setup > Keyboard > Keybindings_.

Pentru propriile taste rapide și scripturi, folosește `omarchy dictation start`, `omarchy dictation stop` și `omarchy dictation toggle`. Backend-ul selectat se ocupă de înregistrare și transcriere.

### Adăugarea altui backend

Backend-uri suplimentare se pot integra fără să modifice Omarchy:

- Furnizează un executabil numit `omarchy-dictation-<backend>` în `PATH`, care acceptă `start`, `stop` și `toggle` și se încheie prompt, cu o stare diferită de zero în caz de eșec. `stop` trebuie să reușească atunci când furnizorul este inactiv sau indisponibil.
- Furnizează `omarchy-install-dictation-<backend>` pentru configurare; `omarchy default dictation <backend>` îl lansează. Acesta configurează furnizorul și apelează `omarchy-dictation-use <backend>` după configurarea reușită, ceea ce oprește backend-ul anterior și salvează selecția.
- Numele backend-urilor folosesc litere mici, cifre și cratime.
- Adaugă o intrare în meniul Defaults printr-o extensie a meniului Omarchy pentru a apela selectorul respectiv.
- Integrarea opțională cu desktopul poate locui în `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
