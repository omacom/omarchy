# Extragere de text și dictare

Două moduri de a obține text fără să-l tastezi: îl scoți din orice apare pe ecran sau îl rostești.

### Extragerea textului

Apasă `Super + Ctrl + Print Screen` pentru a selecta o regiune de pe ecran pentru extragerea textului. Tesseract, un motor OCR (recunoaștere de text) open source, va converti apoi rapid acea selecție în text și o va pune în clipboard. Apoi apeși pur și simplu `Super + V` pentru a lipi. Se află și sub _Trigger > Capture_ în meniul Omarchy, alături de restul [instrumentelor de captură](14-screenshots-recording.md).

Este foarte util pentru a prelua adrese din subsolurile imaginilor sau numere de telefon încorporate în titlurile site-urilor web.

![O notificare care confirmă că textul din selecție a fost copiat în clipboard](images/text-extraction.webp)

### Dictarea

Ține apăsat `Right Alt` și vorbește, iar textul dictat apare în zona de introducere focalizată. Sau apasă `Alt + Space` pentru a începe dictarea și din nou pentru a o opri.

Sunt acceptate patru backend-uri de dictare (programele care fac transcrierea), iar aceleași taste rapide funcționează cu fiecare dintre ele. Alege unul prin _Setup > Dictation > Engine_ în meniul Omarchy. Selectarea unui backend îl instalează dacă este necesar și îl face implicit pentru dictare.

| Backend | Cum funcționează | Setări |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Implicitul pe instalările noi în orice altă limbă, folosind procesare în cloud fără descărcări de modele offline | Fereastra sa proprie de setări, unde alegi procesarea în cloud sau locală. Este menținut la zi de `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Implicitul pe instalările noi în arabă, chineză, olandeză, engleză, franceză, germană, greacă, italiană, japoneză, coreeană, poloneză, portugheză, spaniolă și vietnameză, și își dă seama singur în care dintre ele vorbești. Rulează în întregime pe mașina ta, fără cont sau serviciu în fundal. O descărcare de 430MB, plus aproximativ 440MB pe Intel Panther Lake, unde rulează pe NPU. Elimină și „um”-urile și începuturile false | Nimic de configurat. Tastează totul dintr-o dată când te oprești sau pe măsură ce vorbești cu _Setup > Dictation > Live_. Enumeră numele și termenii pe care îi greșește sub _Setup > Dictation > Words_, câte unul pe linie. Cât timp ascultă, muzica și videoclipurile se întrerup, o pictogramă de microfon apare în bara de sus, iar o strălucire îți urmărește vocea de-a lungul părții de jos a ferestrei |
| [Voxtype](https://voxtype.io/) | Rulează pe mașina ta. Încarcă un model de bază pentru engleză care ocupă 150MB | Schimbă modelul cu `voxtype setup model`, iar alte setări în `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Rulează pe mașina ta. Își descarcă modelul de vorbire în timpul configurării și rulează ca serviciul de utilizator `hex.service` | Deschide-i fereastra din pictograma din tavă din bara de sus sau rulând `hex` pentru a schimba modelul și alte setări |

Rulează `omarchy default dictation` pentru a vedea care este selectat.

Câteva lucruri de știut despre taste:

- `Right Alt` pornește și dictarea atunci când este folosit împreună cu un alt modificator, așa că folosește `Left Alt` pentru tastele rapide care au nevoie de Alt.
- Pe aranjamentele de tastatură unde `Right Alt` este AltGr, inclusiv atunci când un astfel de aranjament este unul la care comuți, ține-l apăsat singur pentru un moment ca să dictezi. AltGr apăsat împreună cu altă tastă tastează în continuare caracterul său.
- Selectarea Superwhisper dezactivează propria sa tastă rapidă de tip ține-apăsat și setează propriul său comutator la `Ctrl + Alt + Space`, menținându-l separat de tastele de înregistrare ale Omarchy. Superwhisper necesită cel puțin o tastă rapidă de înregistrare proprie, iar tasta sa rapidă de anulare rămâne disponibilă. Nu este necesară nicio configurare Superwhisper în `~/.config/hypr/`.
- Dacă ai configurat dictarea înainte ca `Alt + Space` să devină implicitul, este posibil să ai încă `F9` pentru push-to-talk sau `Super + Ctrl + X` pentru a comuta dictarea. Panoul de agenți folosește și el `Super + Ctrl + X`. Pentru a elibera acele taste pentru aplicații și pentru panou, elimină orice legături vechi de dictare sub _Setup > Keyboard > Keybindings_.

Pentru propriile taste rapide și scripturi, folosește `omarchy dictation start`, `omarchy dictation stop` și `omarchy dictation toggle`. Backend-ul selectat se ocupă de înregistrare și transcriere.

### Adăugarea unui alt backend

Backend-urile suplimentare se pot integra fără să modifice Omarchy:

- Oferă un executabil numit `omarchy-dictation-<backend>` în `PATH`, care acceptă `start`, `stop` și `toggle` și revine prompt, cu un status diferit de zero în caz de eșec. `stop` trebuie să reușească atunci când furnizorul este inactiv sau indisponibil.
- Oferă `omarchy-install-dictation-<backend>` pentru configurare; `omarchy default dictation <backend>` îl lansează. Acesta configurează furnizorul și apelează `omarchy-dictation-use <backend>` după o configurare reușită, ceea ce oprește backend-ul anterior și salvează selecția.
- Numele backend-urilor folosesc litere mici, cifre și cratime.
- Adaugă o intrare de meniu sub `setup.dictation.engine` printr-o extensie de meniu Omarchy pentru a apela acel selector.
- Integrarea desktop opțională poate locui în `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
