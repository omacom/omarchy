# Extragerea textului și dictarea

Două moduri de a obține text fără să-l tastezi: îl scoți din orice se află pe ecran sau îl rostești.

### Extragerea textului

Apasă `Super + Ctrl + Print Screen` ca să selectezi o regiune de pe ecran pentru extragerea textului. Tesseract, un motor OCR (recunoaștere a textului) open source, va converti apoi rapid selecția aceea în text și o va pune în clipboard. Apoi apeși pur și simplu `Super + V` ca să lipești. Se află și sub _Declanșator > Captură_ în meniul Omarchy, împreună cu restul [instrumentelor de captură](14-screenshots-recording.md).

Acest lucru este foarte util ca să iei adrese din subsolurile imaginilor sau numere de telefon încorporate în titlurile site-urilor web.

![O notificare care confirmă că textul din selecție a fost copiat în clipboard](images/text-extraction.webp)

### Dictarea

Ține apăsat `Right Alt` și vorbește, iar textul dictat apare în zona de introducere focalizată. Sau apasă `Alt + Space` ca să începi să dictezi și din nou ca să te oprești.

Sunt acceptate patru backenduri de dictare (programele care fac transcrierea), iar aceleași combinații de taste funcționează cu fiecare dintre ele. Alege unul prin _Configurare > Dictare > Motor_ în meniul Omarchy. Selectarea unui backend îl instalează dacă este necesar și îl face implicit pentru dictare.

| Backend | Cum funcționează | Setări |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Opțiunea implicită la instalările noi în orice altă limbă, unde prima apăsare a `Alt + Space` îl instalează (o descărcare de 65MB). Folosește procesare în cloud, fără descărcări de modele offline | Fereastra lui proprie de setări, unde alegi procesarea în cloud sau locală. Este menținut la zi de `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Opțiunea implicită la instalările noi în arabă, chineză, neerlandeză, engleză, franceză, germană, greacă, italiană, japoneză, coreeană, poloneză, portugheză, spaniolă și vietnameză, și își dă seama singur în care dintre ele vorbești. Rulează în întregime pe mașina ta, fără cont și fără serviciu în fundal. O descărcare de 430MB, plus aproximativ 440MB pe Intel Panther Lake, unde rulează pe NPU. Elimină și „um”-urile și începuturile false | Nimic de configurat. Tastează totul dintr-odată când te oprești sau pe măsură ce vorbești, cu _Configurare > Dictare > În direct_. Numele din fereastra în care dictezi ies corect, pentru că citește fereastra în timp ce vorbești, fără să stocheze sau să trimită nimic. Enumeră alte nume și termeni pe care îi greșește sub _Configurare > Dictare > Cuvinte_, câte unul pe linie. Cât timp ascultă, muzica și videoclipurile se pun pe pauză, o pictogramă de microfon apare în bara de sus și o strălucire îți urmărește vocea de-a lungul marginii de jos a ferestrei |
| [Voxtype](https://voxtype.io/) | Rulează pe mașina ta. Încarcă un model de bază pentru engleză care ocupă 150MB | Schimbă modelul cu `voxtype setup model` și alte setări în `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Rulează pe mașina ta. Își descarcă modelul de vorbire în timpul configurării și rulează ca serviciul de utilizator `hex.service` | Deschide-i fereastra din pictograma din tavă din bara de sus sau rulând `hex` ca să schimbi modelul și alte setări |

Rulează `omarchy default dictation` ca să vezi care este selectat.

Câteva lucruri de știut despre taste:

- `Right Alt` pornește și el dictarea când este folosit împreună cu un alt modificator, așa că folosește `Left Alt` pentru combinațiile de taste care au nevoie de Alt.
- Pe dispozițiile de tastatură unde `Right Alt` este AltGr, inclusiv când o astfel de dispoziție este una la care comuți, ține-l apăsat singur o clipă ca să dictezi. AltGr apăsat împreună cu o altă tastă tastează în continuare caracterul ei.
- Selectarea Superwhisper dezactivează propria lui combinație de taste pentru menținere apăsată și îi setează propria comutare la `Ctrl + Alt + Space`, menținând-o separată de tastele de înregistrare ale Omarchy. Superwhisper necesită cel puțin o combinație de taste de înregistrare proprie, iar combinația lui de taste pentru anulare rămâne disponibilă. Nu este necesară nicio configurare Superwhisper în `~/.config/hypr/`.
- Dacă ai configurat dictarea înainte ca `Alt + Space` să devină opțiunea implicită, s-ar putea să ai încă `F9` pentru push-to-talk sau `Super + Ctrl + X` pentru comutarea dictării. Panoul de agenți folosește și el `Super + Ctrl + X`. Ca să eliberezi tastele acelea pentru aplicații și pentru panou, elimină orice asocieri vechi de dictare din _Configurare > Tastatură > Asocieri de taste_.

Pentru propriile combinații de taste și scripturi, folosește `omarchy dictation start`, `omarchy dictation stop` și `omarchy dictation toggle`. Backendul selectat se ocupă de înregistrare și transcriere.

### Adăugarea unui alt backend

Backenduri suplimentare se pot integra fără să schimbe Omarchy:

- Furnizează un executabil numit `omarchy-dictation-<backend>` în `PATH` care acceptă `start`, `stop` și `toggle` și se întoarce prompt, cu un status diferit de zero la eșec. `stop` trebuie să reușească atunci când furnizorul este inactiv sau indisponibil.
- Furnizează `omarchy-install-dictation-<backend>` pentru configurare; `omarchy default dictation <backend>` îl lansează. Acesta configurează furnizorul și apelează `omarchy-dictation-use <backend>` după o configurare reușită, ceea ce oprește backendul anterior și salvează selecția.
- Numele backendurilor folosesc litere mici, cifre și cratime.
- Adaugă o intrare de meniu sub `setup.dictation.engine` printr-o extensie de meniu Omarchy ca să apelezi selectorul acela.
- Integrarea opțională pentru desktop poate locui în `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
