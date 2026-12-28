# Comutatoare, inactivitate și protectorul de ecran

Multe dintre lucrurile pe care le schimbi zi de zi nu sunt, de fapt, o setare. Sunt un mod pe care îl activezi pentru o oră și apoi îl dezactivezi din nou: lumină de noapte cât lucrezi până târziu, nu deranja cât ții o prezentare, rămâi treaz cât te uiți la ceva. Omarchy le numește comutatoare și toate funcționează la fel: o tastă rapidă, o intrare în meniu și o comandă, toate acționând același întrerupător.

Acest capitol acoperă și ce se întâmplă când te îndepărtezi: protectorul de ecran, blocarea la inactivitate și ecranul de blocare.

### Meniul de comutatoare

`Super + Ctrl + O` deschide direct _Declanșator > Comutator_, sau poți ajunge acolo din meniul Omarchy (`Super + Space`). Comutatoarele pentru aspectul desktopului se află lângă acesta, sub _Aspect_.

Din terminal, aceleași comutatoare sunt `omarchy toggle <thing>`. Rulează `omarchy toggle` singur pentru a vedea întregul grup.

| Comutator | Tastă rapidă | Comandă |
| ------ | ------ | ------- |
| Lumină de noapte | — | `omarchy toggle nightlight` |
| Dezactivarea sunetului notificărilor | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Rămâi treaz (fără blocare la inactivitate) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Captură în caz de blocare | — | `omarchy toggle crash-capture` |
| Protector de ecran | — | `omarchy toggle screensaver` |
| Sincronizarea temei [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Bara superioară | `Super + Shift + Space` | `omarchy toggle bar` |
| Desktop pe tot ecranul (fără bară, fără spații) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animații, neclaritate și umbre | — | `omarchy toggle animations` |
| Touchpad | tasta `Touchpad Toggle` | `omarchy device touchpad` |
| Ecran tactil | — | `omarchy device touchscreen` |
| Suspendare | — | `omarchy toggle suspend` |
| GPU hibrid | — | `omarchy device gpu hybrid` |

Comutatoarele pentru touchpad, ecran tactil și GPU hibrid se află sub _Declanșator > Hardware_ (`Super + Ctrl + H`), nu sub Comutator, deoarece apar doar atunci când ai într-adevăr acel hardware. Un touchpad sau un ecran tactil pe care îl oprești rămâne oprit și după o repornire.

_Aspect_ conține bara superioară (sub _Bară de meniu_) și animațiile, plus câteva lucruri care nu sunt comenzi `omarchy toggle`, dar se comportă la fel: procentul bateriei în bara superioară, structura implicită a spațiului de lucru și, sub _Ferestre_, spațiile dintre ferestre (`Super + Shift + Backspace`) și aspectul pătrat pentru 1 fereastră (`Super + Ctrl + Backspace`).

Când desktopul nu are un GPU cu care să deseneze și trebuie să deseneze folosind CPU, ca pe Mac-urile al căror GPU nu este încă acceptat, în majoritatea mașinilor virtuale sau când un driver grafic nu reușește să se încarce, Omarchy oprește animațiile, neclaritatea și umbrele pentru sesiunea respectivă și te anunță o singură dată printr-o notificare. _Aspect > Animații activate_ le readuce, iar Omarchy reține acest lucru și pentru sesiunile ulterioare.

Pentru a verifica un comutator dintr-un script, folosește `omarchy toggle enabled`, care răspunde prin codul său de ieșire:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Majoritatea comutatoarelor sunt un fișier indicator sub `~/.local/state/omarchy/toggles/`. Indicatoarele sunt numite după starea oprită (`screensaver-off`, `suspend-off`, `bar-off`), așa că prezența lor înseamnă că funcția este dezactivată.

### Indicatori în bara superioară

Când un mod este activ, primești un mic glif în mijlocul barei superioare, lângă ceas. Fă clic pe el pentru a dezactiva din nou modul. Vezi [indicatori](09-the-top-bar.md#indicators) pentru ce înseamnă fiecare și cum să le păstrezi mereu vizibile.

### Lumină de noapte

Lumina de noapte încălzește ecranul la 4000K, iar comutarea din nou îl readuce la 6500K. Comut-o din meniul de comutatoare (`Super + Ctrl + O`) sau cu `omarchy toggle nightlight`. Este controlată de un program numit hyprsunset, pe care comutatorul îl pornește pentru tine dacă nu rulează deja.

În mod implicit, ecranul rămâne neatins până când ceri căldură. Dacă preferi să comute după ceas, deschide _Configurare > Configurație > Hyprsunset_ și înlocuiește profilul cu un profil bazat pe timp:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Apoi pornește hyprsunset la autentificare adăugând `o.launch_on_start("hyprsunset")` în `~/.config/hypr/autostart.lua`. Perechea 4000K/6500K folosită de comutator este fixă, așa că _Configurare > Configurație > Hyprsunset_ este și locul unde mergi dacă vrei o altă temperatură.

### Nu deranja

`Super + Ctrl + Alt + ,` dezactivează sunetul notificărilor, iar indicatorul cu clopoțelul tăiat rămâne în bara superioară cât timp este activ. Nu se pierde nimic: notificările silențioase sunt reținute, iar `Super + Shift + Alt + ,` readuce ultimele câteva pe ecran. Vezi [dezactivarea sunetului notificărilor](12-notices.md#silencing-notifications) pentru ce anume trece totuși.

### Inactivitate

Când nu mai folosești mașina, protectorul de ecran pornește după două minute și jumătate, iar ecranul se blochează după cinci. Temporizările sunt un bloc `idle` de nivel superior în `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Ambele numere sunt secunde numărate din momentul în care ai devenit inactiv, nu unul față de celălalt. Așa că, cu valorile implicite, ecranul de blocare preia controlul la cinci minute, indiferent dacă protectorul de ecran a rulat sau nu. Salvează fișierul, iar shell-ul preia imediat noile temporizări.

Dacă închizi protectorul de ecran înainte de termenul de blocare, acest lucru contează ca activitate, iar blocarea aflată în așteptare este anulată. Nu rămâi blocat afară doar pentru că te-ai uitat la mașina ta.

Pentru a opri complet blocarea la inactivitate, `Super + Ctrl + I` (sau `omarchy toggle idle`) activează modul rămâi treaz, iar indicatorul cu ceașca de cafea apare în bara superioară. Pe acela trebuie să îl apeși înaintea unei prezentări lungi sau a unei compilări pe care vrei să o urmărești. Apasă-l din nou pentru a reveni la normal. `omarchy toggle idle status` afișează starea curentă ca JSON, dacă ai nevoie de ea dintr-un script.

Aici este vorba despre blocare și protectorul de ecran, nu despre alimentare. Suspendarea și hibernarea au propria lor configurare în [repausul sistemului](37-system-sleep.md).

### Protectorul de ecran

Protectorul de ecran al Omarchy este artă ASCII care trece prin efecte de text aleatorii, câte o instanță pe monitor. Orice tastă, clic, derulare sau mișcare a mouse-ului îl închide.

Poți să îl pornești la cerere din _Sistem > Protector de ecran_ (`Super + Esc` deschide meniul Sistem), ceea ce îl forțează să apară chiar dacă ai oprit protectorul de ecran la inactivitate. În mod implicit, nu are o tastă rapidă proprie.

`omarchy toggle screensaver` este comanda care îl oprește pe cel de la inactivitate, dacă preferi să treci direct de la lucru la blocat.

Sigla pe care o desenează este a ta și o poți schimba, sub _Aspect > Identitate vizuală > Protector de ecran_. Încarcă un png sau svg, iar Omarchy îl convertește în ASCII. Vezi [identitate vizuală](42-branding.md).

Acela se numește Terminal Effects și este cel implicit, dar nu este singurul. Alege _Medusa_ sub _Aspect > Protector de ecran_ pentru meduze translucide care înoată spre lumină, în culorile temei tale. Alegerea uneia o afișează imediat.

_Instalare_ de sub listă adaugă unul dintr-un depozit git (`omarchy screensaver install <url>`), iar _Actualizare_ și _Eliminare_ apar odată ce ai câteva ale tale. Sau pune-ți agentul să creeze unul de la zero: cere toastere zburătoare, un câmp de stele sau orice îți amintești cu drag, iar abilitatea omarchy-make-screensaver preia de acolo. Un protector de ecran creat de altcineva este cod care rulează pe mașina ta, ca un [plugin](46-shell-plugins.md), așa că instalează doar de la persoane în care ai încredere. Pe o mașină fără GPU cu care să deseneze, ca majoritatea mașinilor virtuale, Omarchy afișează Terminal Effects indiferent ce ai ales.

### Ecranul de blocare

`Super + Ctrl + L` blochează mașina. Aceasta rulează ecranul de blocare din shell-ul Omarchy, stinge afișajul, resetează structura tastaturii la prima, ca să nu îți tastezi parola în alfabetul greșit, și, dacă îl ai pornit, blochează 1Password la ieșire.

Ecranul de blocare acceptă o parolă și va accepta și o amprentă odată ce ai configurat una. Acest lucru și celelalte moduri de autentificare sunt acoperite în [autentificare hardware](38-hardware-authentication.md).

`omarchy lock screen layout` alege cum arată: `field` pentru doar câmpul de parolă, `clock` pentru un ceas mare peste el, `corner` pentru un ceas mic în colț sau `splash` pentru același ecran care îți deblochează unitatea. `omarchy lock screen blur off` lasă fundalul clar, iar `omarchy-shell lock preview` arată rezultatul fără blocare. Unele teme vin cu un ecran de blocare propriu, iar al tău revine când treci la tema următoare.
