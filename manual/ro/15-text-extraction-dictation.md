# Extragerea textului și dictare

Două moduri de a obține text fără să îl tastezi: îl scoți din orice apare pe ecran sau îl rostești.

### Extragerea textului

Apasă `Super + Ctrl + Print Screen` pentru a selecta o regiune de pe ecran pentru extragerea textului. Tesseract, un motor OCR (recunoaștere a textului) open source, va converti apoi rapid acea selecție în text și o va pune în clipboard. Apoi apeși pur și simplu `Super + V` pentru a lipi. O găsești și în _Trigger > Capture_ din meniul Omarchy, alături de restul [instrumentelor de captură](14-screenshots-recording.md).

Este foarte utilă pentru a prelua adrese din subsolurile imaginilor sau numere de telefon încorporate în titlurile de pe site-uri web.

![O notificare care confirmă că textul din selecție a fost copiat în clipboard](images/text-extraction.webp)

### Dictare

Ține apăsat `Right Alt` și vorbește, iar textul dictat apare în zona de introducere activă când eliberezi tasta. Sau apasă `Alt + Space` pentru a începe dictarea și din nou pentru a o opri.

Trei backend-uri de dictare (programele care fac transcrierea) sunt acceptate, iar aceleași taste rapide funcționează cu fiecare dintre ele. Alege unul din _Setup > Defaults > Dictation_ în meniul Omarchy. Selectarea unui backend îl instalează dacă este necesar și îl face implicit pentru dictare.

| Backend | Cum funcționează | Setări |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Implicit pe instalările noi, folosind procesare în cloud fără descărcări de modele offline | Fereastra sa proprie de setări, unde alegi procesarea în cloud sau locală. Este menținut la zi de `omarchy update` |
| [Voxtype](https://voxtype.io/) | Rulează pe mașina ta. Încarcă un model de bază pentru engleză care ocupă 150MB | Schimbă modelul cu `voxtype setup model` și alte setări în `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Rulează pe mașina ta. Își descarcă modelul vocal în timpul configurării și rulează ca serviciul de utilizator `hex.service` | Deschide-i fereastra din pictograma din tavă din bara de sus sau rulând `hex` pentru a schimba modelul și alte setări |

Rulează `omarchy default dictation` pentru a vedea care este selectat.

Câteva lucruri de știut despre taste:

- `Right Alt` pornește dictarea și atunci când este folosit împreună cu alt modificator, așa că folosește `Left Alt` pentru tastele rapide care au nevoie de Alt.
- Pe configurațiile de tastatură unde `Right Alt` este AltGr, inclusiv când o astfel de configurație este una la care comuți, ține-l apăsat singur pentru o clipă pentru a dicta. AltGr apăsat împreună cu altă tastă tastează în continuare caracterul său.
- Selectarea Superwhisper îi dezactivează propria tastă rapidă de tip hold și îi setează comutatorul propriu pe `Ctrl + Alt + Space`, păstrându-l separat de tastele de înregistrare ale Omarchy. Superwhisper necesită cel puțin o tastă rapidă de înregistrare proprie, iar tasta sa rapidă de anulare rămâne disponibilă. Nu este necesară nicio configurare Superwhisper în `~/.config/hypr/`.
- Dacă ai configurat dictarea înainte ca `Alt + Space` să devină valoarea implicită, este posibil să ai încă `F9` pentru push-to-talk sau `Super + Ctrl + X` pentru a comuta dictarea. Panoul de agenți folosește și el `Super + Ctrl + X`. Pentru a elibera aceste taste pentru aplicații și pentru panou, elimină orice asocieri vechi de dictare din _Setup > Keyboard > Keybindings_.

Pentru propriile tale taste rapide și scripturi, folosește `omarchy dictation start`, `omarchy dictation stop` și `omarchy dictation toggle`. Backend-ul selectat se ocupă de înregistrare și transcriere.

### Adăugarea altui backend

Backend-uri suplimentare se pot integra fără a modifica Omarchy:

- Furnizează un executabil numit `omarchy-dictation-<backend>` pe `PATH` care acceptă `start`, `stop` și `toggle` și returnează prompt, cu un status diferit de zero în caz de eșec. `stop` trebuie să reușească atunci când furnizorul este inactiv sau indisponibil.
- Furnizează `omarchy-install-dictation-<backend>` pentru configurare; `omarchy default dictation <backend>` îl lansează. Acesta configurează furnizorul și apelează `omarchy-dictation-use <backend>` după o configurare reușită, ceea ce oprește backend-ul anterior și salvează selecția.
- Numele backend-urilor folosesc litere mici, cifre și cratime.
- Adaugă o intrare în meniul Defaults printr-o extensie a meniului Omarchy pentru a apela acel selector.
- Integrarea opțională pentru desktop poate locui în `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
