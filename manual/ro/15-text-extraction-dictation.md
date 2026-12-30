# Extragerea textului și dictare

Două moduri de a obține text fără să-l tastezi: scoate-l din orice se află pe ecran sau rostește-l.

### Extragerea textului

Apasă `Super + Ctrl + Print Screen` pentru a selecta o regiune de pe ecran pentru extragerea textului. Tesseract, un motor OCR (recunoaștere a textului) open source, va converti apoi rapid acea selecție în text și o va plasa în clipboard. Apoi trebuie doar să apeși `Super + V` pentru a lipi. Se află și sub _Trigger > Capture_ în meniul Omarchy, alături de restul [instrumentelor de captură](14-screenshots-recording.md).

Este foarte util pentru a prelua adrese din subsolurile imaginilor sau numere de telefon încorporate în titlurile site-urilor web.

![O notificare care confirmă că textul din selecție a fost copiat în clipboard](images/text-extraction.webp)

### Dictare

Ține apăsat `Right Alt` și vorbește, iar textul dictat apare în zona de introducere activă. Sau apasă `Alt + Space` pentru a începe dictarea și din nou pentru a opri.

Sunt acceptate patru backenduri de dictare (programele care realizează transcrierea), iar aceleași comenzi rapide funcționează cu fiecare dintre ele. Alege unul prin _Setup > Defaults > Dictation_ în meniul Omarchy. Selectarea unui backend îl instalează, dacă este necesar, și îl face implicit pentru dictare.

| Backend | Cum funcționează | Setări |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Implicit pe instalările noi în toate celelalte limbi, folosește procesare în cloud fără descărcări de modele offline | Fereastra sa proprie de setări, unde alegi procesarea în cloud sau locală. Este menținut actualizat de `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Implicit pe instalările noi în arabă, chineză, neerlandeză, engleză, franceză, germană, greacă, italiană, japoneză, coreeană, poloneză, portugheză, spaniolă și vietnameză, și își dă seama singur în care dintre ele vorbești. Rulează în întregime pe computerul tău, fără cont sau serviciu în fundal. O descărcare de 430MB, plus aproximativ 440MB pe Intel Panther Lake, unde rulează pe NPU. De asemenea, elimină „um”-urile și începuturile false | Nimic de configurat. Scrie totul dintr-o dată când te oprești sau în timp ce vorbești, cu `omarchy dictation live on`. Cât timp ascultă, muzica și videoclipurile se întrerup, o pictogramă de microfon apare în bara de sus și o strălucire îți urmărește vocea de-a lungul marginii de jos a ferestrei |
| [Voxtype](https://voxtype.io/) | Rulează pe computerul tău. Încarcă un model de bază pentru engleză care ocupă 150MB | Schimbă modelul cu `voxtype setup model`, iar celelalte setări în `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Rulează pe computerul tău. Își descarcă modelul de vorbire în timpul configurării și rulează ca serviciul de utilizator `hex.service` | Deschide-i fereastra din pictograma din zona de notificare din bara de sus sau rulând `hex` pentru a schimba modelul și alte setări |

Rulează `omarchy default dictation` pentru a vedea care este selectat.

Câteva lucruri de știut despre taste:

- `Right Alt` pornește dictarea și atunci când este folosit împreună cu un alt modificator, așa că folosește `Left Alt` pentru comenzile rapide care necesită Alt.
- Pe configurațiile de tastatură unde `Right Alt` este AltGr, inclusiv atunci când o astfel de configurație este una la care comuți, ține-l apăsat singur pentru un moment ca să dictezi. AltGr apăsat împreună cu altă tastă tastează în continuare caracterul său.
- Selectarea Superwhisper îi dezactivează propria comandă rapidă de menținere și îi setează propria comutare la `Ctrl + Alt + Space`, menținând-o separată de tastele de înregistrare ale Omarchy. Superwhisper necesită cel puțin o comandă rapidă de înregistrare proprie, iar comanda sa rapidă de anulare rămâne disponibilă. Nu este necesară nicio configurare Superwhisper în `~/.config/hypr/`.
- Dacă ai configurat dictarea înainte ca `Alt + Space` să devină implicit, s-ar putea să ai încă `F9` pentru push-to-talk sau `Super + Ctrl + X` pentru comutarea dictării. Panoul de agenți folosește și el `Super + Ctrl + X`. Pentru a elibera aceste taste pentru aplicații și pentru panou, elimină orice legături vechi de dictare din _Setup > Keyboard > Keybindings_.

Pentru propriile comenzi rapide și scripturi, folosește `omarchy dictation start`, `omarchy dictation stop` și `omarchy dictation toggle`. Backendul selectat se ocupă de înregistrare și transcriere.

### Adăugarea unui alt backend

Backendurile suplimentare se pot integra fără modificarea Omarchy:

- Furnizează un executabil numit `omarchy-dictation-<backend>` în `PATH` care acceptă `start`, `stop` și `toggle` și returnează prompt, cu un status nenul la eșec. `stop` trebuie să reușească atunci când furnizorul este inactiv sau indisponibil.
- Furnizează `omarchy-install-dictation-<backend>` pentru configurare; `omarchy default dictation <backend>` îl lansează. Acesta configurează furnizorul și apelează `omarchy-dictation-use <backend>` după o configurare reușită, ceea ce oprește backendul anterior și salvează selecția.
- Numele backendurilor folosesc litere mici, cifre și cratime.
- Adaugă o intrare în meniul Defaults printr-o extensie de meniu Omarchy pentru a apela acel selector.
- Integrarea opțională pentru desktop poate fi plasată în `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
