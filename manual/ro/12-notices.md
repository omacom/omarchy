# Notificări și afișări

Notificările de la aplicații și de la Omarchy însuși ajung în colțul din dreapta sus al ecranului focalizat, cu excepția cazului în care tema ta le pune în altă parte. Afișările sunt notificări pe care le ceri cu o tastă rapidă: data și ora, starea bateriei și vremea curentă.

## Notificări

Notificările de la aceeași aplicație sau același site se strâng într-un teanc, ca un canal Slack vorbăreț să nu-ți împingă eșecul build-ului de pe ecran. Treci cu mouse-ul peste un teanc ca să-l desfaci în evantai; nimic nou nu alunecă sub cursor cât timp citești. Dă clic pe un card ca să sari acolo de unde a venit. Dă clic dreapta, clic mijlociu sau apasă pe ✕ ca să-l închizi.

Cardurile oferă ce conțin: _Copy code_ pentru codurile de verificare (ținute în afara [istoricului clipboard-ului](11-unified-clipboard-history.md) și șterse după un minut), plus orice butoane oferă aplicația. Linkurile din textul unei notificări se deschid la clic.

### Taste rapide pentru notificări

| Tastă rapidă | Funcție |
| --- | --- |
| `Super + ,` | Închide cea mai nouă notificare sau deschide ce indică ea atunci când oferă asta |
| `Super + Alt + ,` | Închide doar pe ultima |
| `Super + Shift + ,` | Le închide pe toate |
| `Super + Shift + Alt + ,` | Deschide istoricul |
| `Super + Ctrl + ,` | Controlează notificările cu tastatura |
| `Super + Ctrl + Alt + ,` | Reduce notificările la tăcere sau oprește reducerea la tăcere |

`Super + Ctrl + ,` îți permite să folosești notificările fără mouse. Cea mai nouă notificare este selectată, iar butoanele ei sunt numerotate: apasă un număr ca să folosești unul, `Return` ca să dai clic pe notificare, `↑` și `↓` ca să te muți între notificări, `Delete` ca să închizi una și `Esc` ca să dai tastatura înapoi. De asemenea, se eliberează singură după câteva secunde de inactivitate.

### Reducerea notificărilor la tăcere

`Super + Ctrl + Alt + ,` reduce notificările la tăcere (nu deranja). Nimic nu apare cât timp este activ, iar indicatorul cu clopoțelul tăiat stă în bara de sus ca să-ți amintească de ce desktopul a tăcut. Se află și sub _Trigger > Toggle_ în meniul Omarchy, împreună cu celelalte [comutatoare](16-toggles-idle-screensaver.md).

Trei tipuri de mesaje tot trec: confirmările proprii ale Omarchy pentru ceva ce tocmai ai făcut ("Theme changed", "Screenshot saved"), alertele critice trimise din linia de comandă și codurile de verificare. Aplicațiile de chat care marchează totul drept critic ca să se bage cu forța în fața ta nu se califică.

Notificările sunt reținute în același fel cât timp o fereastră este pe tot ecranul pe acel afișaj, ca un joc sau un videoclip să nu fie întrerupt.

Nimic nu se pierde, totuși. Readu pe ecran ultimele câteva, reținute sau nu, cu `Super + Shift + Alt + ,`. Istoricul este păstrat timp de o zi.

## Afișări prin taste rapide

### Data și ora

`Super + Ctrl + Alt + T`

![O afișare care arată ziua, ora, data și numărul săptămânii](images/notice-datetime.webp)

### Vremea

`Super + Ctrl + Alt + W`

![O afișare meteo cu temperatura curentă, vântul, umiditatea și o prognoză pe trei zile](images/notice-weather.webp)

Locația este detectată după adresa ta IP, ceea ce de obicei este suficient de aproape, dar nu întotdeauna. O poți fixa cu `omarchy weather location --set Malibu` sau poți fi exact în privința ei adăugând coordonate: `omarchy weather location --set Malibu 34.0259,-118.7798`. Rulează `omarchy weather location` singur ca să vezi unde crede că ești și `--clear` ca să revii la detectarea automată.

Unitățile (°C sau °F) urmează țara locului fixat atunci când una este salvată, iar alegerea unei sugestii din căutare îi salvează țara pentru tine. Din terminal, pasează un cod de țară din două litere: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` păstrează Melbourne în °C chiar și atunci când limba sistemului tău este engleza americană. Fără o țară salvată, unitățile urmează țara pe care o raportează serviciul meteo, apoi limba și formatele sistemului tău.

### Bateria

`Super + Ctrl + Alt + B`

![O afișare care arată procentul bateriei, timpul până la încărcare completă și consumul de energie](images/notice-battery.webp)
