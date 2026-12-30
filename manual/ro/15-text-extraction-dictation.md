# Extragerea textului și dictarea

Două moduri de a obține text fără să îl tastezi: îl scoți din orice apare pe ecran sau îl dictezi vorbind.

### Extragerea textului

Apasă `Super + Ctrl + Print Screen` ca să selectezi o regiune de pe ecran pentru extragerea textului. Tesseract, un motor OCR (recunoaștere a textului) open source, va converti apoi rapid selecția respectivă în text și o va pune în clipboard. După aceea trebuie doar să apeși `Super + V` ca să lipești. Se află și sub _Declanșator > Captură_ în meniul Omarchy, împreună cu restul [instrumentelor de captură](14-screenshots-recording.md).

Acest lucru este foarte util pentru a prelua adrese din subsolurile imaginilor sau numere de telefon încorporate în titlurile de pe site-uri.

![O notificare care confirmă că textul din selecție a fost copiat în clipboard](images/text-extraction.webp)

### Dictarea

Ține apăsat `Right Alt` și vorbește, iar textul dictat apare în zona de introducere focalizată. Sau apasă `Alt + Space` ca să începi să dictezi și din nou ca să te oprești.

Sunt acceptate patru backenduri de dictare (programele care fac transcrierea), iar aceleași taste rapide funcționează cu fiecare dintre ele. Alege unul prin _Configurare > Valori implicite > Dictare_ în meniul Omarchy. Selectarea unui backend îl instalează dacă este nevoie și îl face implicit pentru dictare.

| Backend | Cum funcționează | Setări |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Opțiunea implicită la instalările proaspete în orice altă limbă, folosind procesare în cloud fără descărcări de modele offline | Propria sa fereastră de setări, în care alegi procesarea în cloud sau locală. Este menținut la zi de `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Opțiunea implicită la instalările proaspete în arabă, chineză, olandeză, engleză, franceză, germană, greacă, italiană, japoneză, coreeană, poloneză, portugheză, spaniolă și vietnameză, și își dă seama singur în care dintre ele vorbești. Rulează în întregime pe mașina ta, fără cont sau serviciu în fundal. O descărcare de 430MB, plus aproximativ 440MB pe Intel Panther Lake, unde rulează pe NPU. De asemenea, elimină „um”-urile și falsurile începuturi | Nu ai nimic de configurat. Tastează pe măsură ce vorbești sau totul dintr-o dată atunci când te oprești cu `omarchy dictation live off`. Cât timp ascultă, muzica și videoclipurile se pun pe pauză, o pictogramă cu microfon apare în bara de sus și o strălucire îți urmărește vocea de-a lungul părții de jos a ferestrei |
| [Voxtype](https://voxtype.io/) | Rulează pe mașina ta. Încarcă un model de bază pentru engleză care ocupă 150MB | Schimbă modelul cu `voxtype setup model` și alte setări în `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Rulează pe mașina ta. Își descarcă modelul de vorbire în timpul configurării și rulează ca serviciul de utilizator `hex.service` | Deschide-i fereastra din pictograma din bara de sistem din bara de sus sau rulând `hex` ca să schimbi modelul și alte setări |

Rulează `omarchy default dictation` ca să vezi care este selectat.

Câteva lucruri de știut despre taste:

- `Right Alt` pornește, de asemenea, dictarea atunci când este folosit împreună cu un alt modificator, așa că folosește `Left Alt` pentru tastele rapide care au nevoie de Alt.
- În aranjamentele de tastatură în care `Right Alt` este AltGr, inclusiv atunci când un astfel de aranjament este unul la care comuți, ține-l apăsat singur pentru un moment ca să dictezi. AltGr apăsat împreună cu o altă tastă tastează în continuare caracterul său.
- Selectarea Superwhisper îi dezactivează propria tastă rapidă de menținere apăsată și îi setează propria comutare la `Ctrl + Alt + Space`, menținând-o separată de tastele de înregistrare ale Omarchy. Superwhisper necesită cel puțin o tastă rapidă de înregistrare proprie, iar tasta sa rapidă de anulare rămâne disponibilă. Nu este nevoie de nicio configurare a Superwhisper în `~/.config/hypr/`.
- Dacă ai configurat dictarea înainte ca `Alt + Space` să devină opțiunea implicită, este posibil să ai în continuare `F9` pentru push-to-talk sau `Super + Ctrl + X` pentru a comuta dictarea. Panoul agenților folosește, de asemenea, `Super + Ctrl + X`. Ca să eliberezi acele taste pentru aplicații și pentru panou, elimină orice asocieri vechi pentru dictare din _Configurare > Tastatură > Asocieri de taste_.

Pentru propriile tale taste rapide și scripturi, folosește `omarchy dictation start`, `omarchy dictation stop` și `omarchy dictation toggle`. Backendul selectat se ocupă de înregistrare și transcriere.

### Adăugarea unui alt backend

Backenduri suplimentare se pot integra fără să modifice Omarchy:

- Furnizează un executabil numit `omarchy-dictation-<backend>` în `PATH` care acceptă `start`, `stop` și `toggle` și returnează prompt, cu o stare diferită de zero în caz de eșec. `stop` trebuie să reușească atunci când furnizorul este inactiv sau indisponibil.
- Furnizează `omarchy-install-dictation-<backend>` pentru configurare; `omarchy default dictation <backend>` îl lansează. Acesta configurează furnizorul și apelează `omarchy-dictation-use <backend>` după o configurare reușită, ceea ce oprește backendul anterior și salvează selecția.
- Numele backendurilor folosesc litere mici, cifre și cratime.
- Adaugă o intrare în meniul Valori implicite printr-o extensie a meniului Omarchy ca să apelezi acel selector.
- Integrarea opțională cu desktopul poate locui în `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
