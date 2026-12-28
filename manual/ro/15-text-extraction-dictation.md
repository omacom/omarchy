# Extragerea de text și dictarea

Două moduri de a obține text fără să-l tastezi: îl scoți din orice apare pe ecran sau îl rostești.

### Extragerea de text

Apasă `Super + Ctrl + Print Screen` pentru a selecta o regiune de pe ecran pentru extragerea de text. Tesseract, un motor OCR (recunoaștere a textului) open source, va converti apoi rapid selecția aceea în text și o va pune în clipboard. Apoi apeși pur și simplu `Super + V` ca să-l lipești. O găsești și în _Trigger > Capture_ din meniul Omarchy, împreună cu restul [instrumentelor de captură](14-screenshots-recording.md).

Este foarte utilă pentru a lua adrese din subsolurile imaginilor sau numere de telefon înglobate în titlurile site-urilor web.

![O notificare care confirmă că textul din selecție a fost copiat în clipboard](images/text-extraction.webp)

### Dictarea

Ține apăsat `Right Alt` și vorbește, iar textul dictat apare în zona de introducere activă când dai drumul tastei. Sau apasă `Alt + Space` pentru a începe dictarea și din nou pentru a o opri.

Sunt acceptate patru backenduri de dictare (programele care se ocupă de transcriere), iar aceleași taste rapide funcționează cu fiecare dintre ele. Alege unul prin _Setup > Defaults > Dictation_ din meniul Omarchy. Selectarea unui backend îl instalează dacă este necesar și îl face implicit pentru dictare.

| Backend | Cum funcționează | Setări |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Cel implicit pe instalările noi, folosind procesare în cloud fără descărcări de modele offline | Propria sa fereastră de setări, unde alegi procesarea în cloud sau locală. Este menținut la zi de `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Rulează în întregime pe mașina ta, fără cont sau serviciu în fundal. O descărcare de 430MB, plus aproximativ 440MB pe Intel Panther Lake, unde rulează pe NPU. Scoate și „um”-urile și începuturile false | Nimic de configurat. În timp ce ascultă, muzica și videoclipurile se pun pe pauză, o pictogramă de microfon apare în bara de sus și o strălucire îți urmărește vocea de-a lungul părții de jos a ferestrei |
| [Voxtype](https://voxtype.io/) | Rulează pe mașina ta. Încarcă un model de bază pentru limba engleză care ocupă 150MB | Schimbă modelul cu `voxtype setup model`, și alte setări în `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Rulează pe mașina ta. Își descarcă modelul de vorbire în timpul configurării și rulează ca serviciul de utilizator `hex.service` | Deschide-i fereastra din pictograma din tavă din bara de sus sau rulând `hex` pentru a schimba modelul și alte setări |

Rulează `omarchy default dictation` ca să vezi care este selectat.

Câteva lucruri de știut despre taste:

- `Right Alt` pornește, de asemenea, dictarea atunci când este folosită împreună cu un alt modificator, așa că folosește `Left Alt` pentru tastele rapide care au nevoie de Alt.
- Pe configurațiile de tastatură unde `Right Alt` este AltGr, inclusiv atunci când o astfel de configurație este una la care comuți, ține-o apăsată singură pentru o clipă ca să dictezi. AltGr apăsat împreună cu altă tastă tastează în continuare caracterul său.
- Selectarea Superwhisper îi dezactivează propria tastă rapidă de menținere și îi setează comutarea proprie pe `Ctrl + Alt + Space`, păstrând-o separată de tastele de înregistrare ale Omarchy. Superwhisper necesită cel puțin o tastă rapidă de înregistrare proprie, iar tasta sa rapidă de anulare rămâne disponibilă. Nu este necesară nicio configurare Superwhisper în `~/.config/hypr/`.
- Dacă ai configurat dictarea înainte ca `Alt + Space` să devină opțiunea implicită, este posibil să ai încă `F9` pentru push-to-talk sau `Super + Ctrl + X` pentru a comuta dictarea. Panoul de agenți folosește și el `Super + Ctrl + X`. Pentru a elibera tastele acelea pentru aplicații și pentru panou, elimină orice legături vechi de dictare din _Setup > Keyboard > Keybindings_.

Pentru propriile tale taste rapide și scripturi, folosește `omarchy dictation start`, `omarchy dictation stop` și `omarchy dictation toggle`. Backendul selectat se ocupă de înregistrare și de transcriere.

### Adăugarea unui alt backend

Backenduri suplimentare se pot integra fără să modifice Omarchy:

- Furnizează un executabil numit `omarchy-dictation-<backend>` în `PATH` care acceptă `start`, `stop` și `toggle` și se întoarce prompt, cu un status diferit de zero la eșec. `stop` trebuie să reușească atunci când furnizorul este inactiv sau indisponibil.
- Furnizează `omarchy-install-dictation-<backend>` pentru configurare; `omarchy default dictation <backend>` îl lansează. Acesta configurează furnizorul și apelează `omarchy-dictation-use <backend>` după configurarea reușită, ceea ce oprește backendul anterior și salvează selecția.
- Numele backendurilor folosesc litere mici, cifre și cratime.
- Adaugă o intrare în meniul Defaults printr-o extensie a meniului Omarchy pentru a apela selectorul acela.
- Integrarea opțională pentru desktop poate locui în `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
