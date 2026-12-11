# Notificări & anunțuri

Notificările de la aplicații și de la Omarchy însuși ajung în colțul din dreapta sus al ecranului focalizat. Anunțurile sunt notificări pe care le ceri tu cu o tastă rapidă: data și ora, starea bateriei și vremea actuală.

## Notificări

Notificările de la aceeași aplicație sau de pe același site se stivuiesc într-un teanc, ca un canal Slack gălăgios să nu-ți împingă de pe ecran eșecul unui build. Treci cu mouse-ul peste un teanc ca să-l desfaci; nimic nou nu alunecă sub cursor cât timp citești. Dă clic pe un card ca să sari la locul de unde a venit. Dă clic dreapta, clic mijlociu sau apasă ✕ ca să-l închizi.

Cardurile oferă ce poartă cu ele: _Copiază codul_ pentru codurile de verificare (ținute în afara [istoricului clipboard-ului](11-unified-clipboard-history.md) și șterse după un minut), plus orice butoane oferă aplicația. Linkurile din textul unei notificări se deschid când dai clic pe ele.

### Taste rapide pentru notificări

| Hotkey | Funcție |
| --- | --- |
| `Super + ,` | Închide cea mai recentă notificare sau deschide ce indică atunci când oferă opțiunea asta |
| `Super + Alt + ,` | Închide doar ultima |
| `Super + Shift + ,` | Închide-le pe toate |
| `Super + Shift + Alt + ,` | Deschide istoricul |
| `Super + Ctrl + ,` | Controlează notificările cu tastatura |
| `Super + Ctrl + Alt + ,` | Pune notificările pe silențios sau oprește modul silențios |

`Super + Ctrl + ,` îți permite să folosești notificările fără mouse. Cea mai recentă notificare este selectată, iar butoanele ei sunt numerotate: apasă un număr ca să folosești unul dintre ele, `Return` ca să dai clic pe notificare, `↑` și `↓` ca să te deplasezi între notificări, `Delete` ca să închizi una și `Esc` ca să eliberezi tastatura. Se eliberează și singură după câteva secunde de inactivitate.

### Punerea notificărilor pe silențios

`Super + Ctrl + Alt + ,` pune notificările pe silențios (nu deranja). Cât timp este activ, nu apare nimic, iar indicatorul cu clopoțelul tăiat stă în bara de sus ca să-ți amintească de ce s-a lăsat liniștea pe desktop. Îl găsești și la _Trigger > Toggle_ în meniul Omarchy, alături de celelalte [comutatoare](16-toggles-idle-screensaver.md).

Trei tipuri de mesaje tot reușesc să treacă: propriile confirmări ale Omarchy pentru ceva ce tocmai ai făcut („Theme changed”, „Screenshot saved”), alertele critice trimise din linia de comandă și codurile de verificare. Aplicațiile de chat care marchează totul drept critic ca să ți se bage cu forța în față nu se califică.

Notificările sunt reținute în același fel cât timp o fereastră este în ecran complet pe ecranul respectiv, ca un joc sau un videoclip să nu fie întrerupt.

Totuși, nu se pierde nimic. Adu înapoi pe ecran ultimele câteva, reținute sau nu, cu `Super + Shift + Alt + ,`. Istoricul este păstrat timp de o zi.

## Anunțuri prin taste rapide

### Data și ora

`Super + Ctrl + Alt + T`

![Un anunț care arată ziua, ora, data și numărul săptămânii](images/notice-datetime.webp)

### Vremea

`Super + Ctrl + Alt + W`

![Un anunț meteo cu temperatura actuală, vântul, umiditatea și o prognoză pe trei zile](images/notice-weather.webp)

Locația este detectată după adresa ta IP, ceea ce de obicei este suficient de aproape, dar nu întotdeauna. O poți fixa cu `omarchy weather location --set Malibu` sau poți fi precis adăugând coordonatele: `omarchy weather location --set Malibu 34.0259,-118.7798`. Rulează `omarchy weather location` de unul singur ca să vezi unde crede că te afli și `--clear` ca să revii la detectarea automată.

Unitățile (°C sau °F) urmează țara locului fixat atunci când este salvată una, iar alegerea unei sugestii de căutare salvează țara respectivă pentru tine. Din terminal, transmite un cod de țară format din două litere: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` păstrează Melbourne în °C chiar și atunci când limba sistemului tău este engleza din SUA. Fără o țară salvată, unitățile urmează țara raportată de serviciul meteo, apoi limba și formatele sistemului tău.

### Bateria

`Super + Ctrl + Alt + B`

![Un anunț care arată procentul bateriei, timpul rămas până la încărcarea completă și consumul de energie](images/notice-battery.webp)
