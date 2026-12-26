# Comutatoare, inactivitatea și screensaverul

O mare parte din ce schimbi zi de zi nu e, de fapt, o setare. E un mod pe care îl pornești pentru o oră și îl oprești la loc: lumina de noapte cât lucrezi până târziu, nu deranja cât prezinți, rămâi treaz cât te uiți la ceva. Omarchy le numește comutatoare, și toate funcționează la fel: o tastă rapidă, o intrare în meniu și o comandă, toate apasă pe același întrerupător.

Acest capitol acoperă și ce se întâmplă când te îndepărtezi: screensaverul, blocarea la inactivitate și ecranul de blocare.

### Meniul de comutatoare

`Super + Ctrl + O` deschide direct _Declanșator > Comutator_, sau poți ajunge acolo din meniul Omarchy (`Super + Space`). Comutatoarele pentru cum arată desktopul stau lângă el, sub _Aspect_.

Din terminal, aceleași comutatoare sunt `omarchy toggle <thing>`. Rulează `omarchy toggle` singur ca să vezi tot grupul.

| Comutator | Tastă rapidă | Comandă |
| ------ | ------ | ------- |
| Lumină de noapte | — | `omarchy toggle nightlight` |
| Oprire notificări | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Rămâi treaz (fără blocare la inactivitate) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Captură în caz de prăbușire | — | `omarchy toggle crash-capture` |
| Screensaver | — | `omarchy toggle screensaver` |
| Sincronizare temă [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Bara de sus | `Super + Shift + Space` | `omarchy toggle bar` |
| Desktop pe tot ecranul (fără bară, fără spații) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animații, blur și umbre | — | `omarchy toggle animations` |
| Touchpad | tasta `Touchpad Toggle` | `omarchy device touchpad` |
| Ecran tactil | — | `omarchy device touchscreen` |
| Suspendare | — | `omarchy toggle suspend` |
| GPU hibrid | — | `omarchy device gpu hybrid` |

Comutatoarele pentru touchpad, ecran tactil și GPU hibrid se află sub _Declanșator > Hardware_ (`Super + Ctrl + H`), nu sub Comutator, pentru că apar numai când chiar ai hardware-ul respectiv. Un touchpad sau un ecran tactil pe care îl oprești rămâne oprit și după o repornire.

_Aspect_ conține bara de sus (sub _Bara de meniu_) și animațiile, plus câteva lucruri care nu sunt comenzi `omarchy toggle`, dar se comportă la fel: procentul bateriei în bara de sus, aranjamentul implicit al spațiului de lucru și, sub _Ferestre_, spațiile dintre ferestre (`Super + Shift + Backspace`) și aspectul pătrat cu 1 fereastră (`Super + Ctrl + Backspace`).

Când desktopul nu are niciun GPU cu care să deseneze și trebuie să deseneze pe CPU în schimb, ca pe Mac-urile al căror GPU nu e încă acceptat, în majoritatea mașinilor virtuale sau când un driver grafic nu se încarcă, Omarchy oprește animațiile, blur-ul și umbrele pentru sesiunea aceea și îți spune asta o singură dată, printr-o notificare. _Aspect > Animații pornite_ le readuce, iar Omarchy ține minte asta și pentru sesiunile ulterioare.

Ca să verifici un comutator dintr-un script, folosește `omarchy toggle enabled`, care răspunde prin codul său de ieșire:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Majoritatea comutatoarelor sunt un fișier indicator sub `~/.local/state/omarchy/toggles/`. Indicatoarele sunt numite după starea oprită (`screensaver-off`, `suspend-off`, `bar-off`), așa că prezența lor înseamnă că funcția e dezactivată.

### Indicatori în bara de sus

Când un mod e pornit, primești un mic glif în mijlocul barei de sus, lângă ceas. Dă clic pe el ca să oprești modul la loc. Vezi [indicatori](09-the-top-bar.md#indicators) pentru ce înseamnă fiecare și cum să-i ții mereu vizibili.

### Lumina de noapte

Lumina de noapte încălzește ecranul la 4000K, iar o nouă comutare îl readuce la 6500K. Comut-o din meniul de comutatoare (`Super + Ctrl + O`) sau cu `omarchy toggle nightlight`. E acționată de un program numit hyprsunset, pe care comutatorul îl pornește pentru tine dacă nu rulează deja.

Implicit, ecranul rămâne neatins până când ceri căldură. Dacă preferi să se schimbe după ceas, deschide _Configurare > Config > Hyprsunset_ și înlocuiește profilul cu un profil bazat pe oră:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Apoi pornește hyprsunset la autentificare adăugând `o.launch_on_start("hyprsunset")` în `~/.config/hypr/autostart.lua`. Perechea 4000K/6500K folosită de comutator e fixă, așa că _Configurare > Config > Hyprsunset_ e și locul unde mergi dacă vrei o altă temperatură.

### Nu deranja

`Super + Ctrl + Alt + ,` oprește notificările, iar indicatorul cu clopoțel tăiat stă în bara de sus cât e pornit. Nimic nu se pierde: notificările oprite sunt reținute, iar `Super + Shift + Alt + ,` le pune pe ultimele câteva înapoi pe ecran. Vezi [oprirea notificărilor](12-notices.md#silencing-notifications) pentru ce trece totuși.

### Inactivitatea

Când nu mai folosești mașina, screensaverul pornește după două minute și jumătate, iar ecranul se blochează după cinci. Timpii stau într-un bloc `idle` de nivel superior în `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Ambele numere sunt secunde numărate din momentul în care ai intrat în inactivitate, nu unul de la celălalt. Așa că, cu valorile implicite, ecranul de blocare preia controlul la cinci minute, indiferent dacă screensaverul a rulat sau nu. Salvează fișierul, iar shell-ul preia noii timpi imediat.

Dacă închizi screensaverul înainte de termenul de blocare, asta contează ca activitate, iar blocarea aflată în așteptare e anulată. Nu rămâi blocat afară doar pentru că ai aruncat o privire la mașină.

Ca să oprești complet blocarea la inactivitate, `Super + Ctrl + I` (sau `omarchy toggle idle`) activează rămâi treaz, iar indicatorul cu ceașcă de cafea apare în bara de sus. Pe acela îl apeși înaintea unei prezentări lungi sau a unei compilări pe care vrei s-o urmărești. Apasă-l din nou ca să revii la normal. `omarchy toggle idle status` afișează starea curentă ca JSON, dacă ai nevoie de ea dintr-un script.

Aici e vorba despre blocare și screensaver, nu despre alimentare. Suspendarea și hibernarea au configurarea lor în [repausul sistemului](37-system-sleep.md).

### Screensaverul

Screensaverul Omarchy e artă ASCII care trece prin efecte de text aleatorii, câte o instanță pentru fiecare monitor. Orice tastă, clic, derulare sau mișcare a mouse-ului îl închide.

Îl poți porni la cerere din _Sistem > Screensaver_ (`Super + Esc` deschide meniul Sistem), ceea ce îl forțează pe ecran chiar dacă ai oprit screensaverul la inactivitate. Implicit, nu are o tastă rapidă proprie.

`omarchy toggle screensaver` e ce oprește varianta la inactivitate, dacă preferi să treci direct de la lucru la blocat.

Logo-ul pe care îl desenează îl poți schimba tu, sub _Aspect > Identitate vizuală > Screensaver_. Încarcă un png sau svg, iar Omarchy îl convertește în ASCII. Vezi [identitatea vizuală](42-branding.md).

Acela se numește Terminal Effects și e cel implicit, dar nu e singurul. Alege _Medusa_ sub _Aspect > Screensaver_ pentru meduze translucide care înoată spre lumină, în culorile temei tale. Dacă alegi unul, ți-l arată imediat.

_Instalare_, sub listă, adaugă unul dintr-un depozit git (`omarchy screensaver install <url>`), iar _Actualizare_ și _Eliminare_ apar odată ce ai câteva ale tale. Sau pune-ți agentul să facă unul de la zero: cere-i prăjitoare zburătoare, un câmp de stele sau orice îți amintești cu drag, iar skill-ul omarchy-make-screensaver o ia de acolo. Un screensaver făcut de altcineva e cod care rulează pe mașina ta, ca un [plugin](46-shell-plugins.md), așa că instalează numai de la oameni în care ai încredere. Pe o mașină fără GPU cu care să deseneze, ca majoritatea mașinilor virtuale, Omarchy arată Terminal Effects indiferent ce ai ales.

### Ecranul de blocare

`Super + Ctrl + L` blochează mașina. Asta rulează ecranul de blocare din shell-ul Omarchy, stinge afișajul, îți resetează aranjamentul tastaturii la primul, ca să nu-ți tastezi parola în alfabetul greșit, și, dacă îl ai pornit, blochează 1Password la ieșire.

Ecranul de blocare acceptă o parolă și va accepta și o amprentă, odată ce ai configurat una. Asta, și celelalte moduri de autentificare, sunt acoperite în [autentificarea hardware](38-hardware-authentication.md).
