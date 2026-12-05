# Notificări

Notificările apar în colțul din dreapta sus al ecranului activ. Poți accesa rapid și data și ora, starea bateriei și vremea curentă folosind notificările prin taste rapide.

## Notificări

Notificările de la aceeași aplicație sau același site se strâng într-un teanc, ca un canal Slack vorbăreț să nu-ți împingă eșecul de build în afara ecranului. Treci cu cursorul peste un teanc ca să-l desfășori; nimic nou nu alunecă sub cursor cât timp citești. Fă clic pe un card ca să sari la sursa lui, fă clic dreapta, clic mijlociu sau apasă ✕ ca să-l închizi.

Cardurile oferă ce conțin: _Copy code_ pentru codurile de verificare (ținute în afara [istoricului clipboardului](08-unified-clipboard-history.md) și șterse după un minut), plus orice butoane oferă aplicația. Linkurile din textul unei notificări se deschid când faci clic pe ele.

`Super + ,` închide cea mai nouă notificare sau deschide ținta ei când oferă această opțiune, `Super + Alt + ,` închide doar ultima, `Super + Shift + ,` le închide pe toate, iar `Super + Shift + Alt + ,` deschide istoricul. Ca să le folosești fără mouse, apasă `Super + Ctrl + ,`. Cea mai nouă notificare este selectată, iar butoanele ei sunt numerotate: apasă un număr ca să folosești unul, `Enter` ca să faci clic pe notificare, `↑` și `↓` ca să te muți între notificări, `Delete` ca să închizi una și `Esc` ca să eliberezi tastatura. Se eliberează și singură după câteva secunde de inactivitate.

Silențierea notificărilor le reține, cu excepția confirmărilor proprii Omarchy, a alertelor de urgență și a codurilor de verificare, pe care le-ai cerut acum un moment. Notificările sunt reținute la fel cât timp o fereastră este pe tot ecranul pe acel afișaj, ca un joc sau un videoclip să nu fie întrerupt. Readu pe ecran ultimele câteva, reținute sau nu, cu `Super + Shift + Alt + ,`. Istoricul este păstrat o zi.

## Notificări prin taste rapide

### Data și ora

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Vremea

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Locația este detectată după adresa ta IP, ceea ce de obicei este suficient de precis, dar nu întotdeauna. O poți fixa cu `omarchy weather location --set Malibu` sau poți fi exact adăugând coordonate: `omarchy weather location --set Malibu 34.0259,-118.7798`. Rulează `omarchy weather location` singur ca să vezi unde crede că ești și `--clear` ca să revii la detectarea automată.

Unitățile urmează țara locului fixat când una este salvată, iar alegerea unei sugestii din căutare îi salvează țara pentru tine. Din CLI, pasează un cod de două litere: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` păstrează Melbourne în °C într-o sesiune `en_US` chiar și când wttr.in este indisponibil. Fără o țară salvată, unitățile urmează țara raportată de wttr.in, apoi setarea regională a sesiunii.

### Bateria

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
