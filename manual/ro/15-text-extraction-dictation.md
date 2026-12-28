# Extragerea textului și dictarea

Două moduri de a obține text fără să-l tastezi: îl scoți din orice de pe ecran sau îl rostești.

### Extragerea textului

Apasă `Super + Ctrl + Print Screen` pentru a selecta o regiune de pe ecran pentru extragerea textului. Tesseract, un motor OCR (recunoaștere a textului) open source, va converti apoi rapid selecția respectivă în text și o va pune în clipboard. Apoi apeși doar `Super + V` pentru a lipi. Se află și sub _Declanșare > Captură_ în meniul Omarchy, împreună cu restul [instrumentelor de captură](14-screenshots-recording.md).

Este foarte util pentru a prelua adrese din subsolurile imaginilor sau numere de telefon încorporate în titlurile site-urilor web.

![O notificare care confirmă că textul din selecție a fost copiat în clipboard](images/text-extraction.webp)

### Dictarea

Ține apăsat `Right Alt` și vorbește, iar textul dictat apare în zona de introducere activă când dai drumul tastei. Sau apasă `Alt + Space` pentru a începe dictarea și din nou pentru a o opri.

Sunt acceptate patru backend-uri de dictare (programele care fac transcrierea), iar aceleași comenzi rapide funcționează cu fiecare dintre ele. Alege unul prin _Configurare > Valori implicite > Dictare_ în meniul Omarchy. Selectarea unui backend îl instalează dacă este nevoie și îl face implicit pentru dictare.

| Backend | Cum funcționează | Setări |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Implicit pe instalările noi, folosește procesare în cloud fără descărcări de modele offline | Fereastra sa proprie de setări, unde alegi procesarea în cloud sau locală. Este menținut la zi de `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Rulează în întregime pe mașina ta, fără cont sau serviciu în fundal. O descărcare de 420MB. Elimină și „um”-urile și începuturile ratate, doar în engleză | Nimic de configurat. O pictogramă de microfon apare în bara de sus cât timp ascultă |
| [Voxtype](https://voxtype.io/) | Rulează pe mașina ta. Încarcă un model de engleză de bază care ocupă 150MB | Schimbă modelul cu `voxtype setup model`, iar celelalte setări în `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Rulează pe mașina ta. Își descarcă modelul de vorbire în timpul configurării și rulează ca serviciu de utilizator `hex.service` | Deschide-i fereastra din pictograma din bara de sistem din bara de sus sau rulând `hex` pentru a schimba modelul și alte setări |

Rulează `omarchy default dictation` pentru a vedea care este selectat.

Câteva lucruri de știut despre taste:

- `Right Alt` pornește dictarea și când este folosit împreună cu alt modificator, așa că folosește `Left Alt` pentru comenzile rapide care au nevoie de Alt.
- Pe aranjamentele de tastatură unde `Right Alt` este AltGr, inclusiv atunci când un astfel de aranjament este unul la care comuți, ține-l apăsat singur o clipă pentru a dicta. AltGr apăsat împreună cu altă tastă tastează în continuare caracterul său.
- Selectarea Superwhisper dezactivează propria sa comandă rapidă de menținere apăsată și îi setează comutarea proprie la `Ctrl + Alt + Space`, păstrând-o separat de tastele de înregistrare ale Omarchy. Superwhisper necesită cel puțin o comandă rapidă de înregistrare proprie, iar comanda sa rapidă de anulare rămâne disponibilă. Nu este nevoie de nicio configurare Superwhisper în `~/.config/hypr/`.
- Dacă ai configurat dictarea înainte ca `Alt + Space` să devină implicit, este posibil să ai încă `F9` pentru push-to-talk sau `Super + Ctrl + X` pentru comutarea dictării. Panoul de agenți folosește și el `Super + Ctrl + X`. Pentru a elibera tastele respective pentru aplicații și pentru panou, elimină orice asocieri vechi de dictare de sub _Configurare > Tastatură > Asocieri de taste_.

Pentru propriile comenzi rapide și scripturi, folosește `omarchy dictation start`, `omarchy dictation stop` și `omarchy dictation toggle`. Backend-ul selectat se ocupă de înregistrare și transcriere.

### Adăugarea altui backend

Backend-urile suplimentare se pot integra fără a modifica Omarchy:

- Furnizează un executabil numit `omarchy-dictation-<backend>` în `PATH` care acceptă `start`, `stop` și `toggle` și returnează imediat, cu un cod de stare diferit de zero în caz de eșec. `stop` trebuie să reușească atunci când furnizorul este inactiv sau indisponibil.
- Furnizează `omarchy-install-dictation-<backend>` pentru configurare; `omarchy default dictation <backend>` îl lansează. Acesta configurează furnizorul și apelează `omarchy-dictation-use <backend>` după configurarea reușită, ceea ce oprește backend-ul anterior și salvează selecția.
- Numele backend-urilor folosesc litere mici, cifre și cratime.
- Adaugă o intrare în meniul Valori implicite printr-o extensie de meniu Omarchy pentru a apela selectorul respectiv.
- Integrarea opțională cu desktopul poate locui în `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
