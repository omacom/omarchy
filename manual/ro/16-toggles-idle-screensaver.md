# Comutatoare, inactivitatea și screensaverul

O mare parte din ce schimbi zi de zi nu e, de fapt, o setare. E un mod pe care îl pornești pentru o oră și apoi îl oprești: lumina de noapte cât lucrezi până târziu, nu deranja cât ții o prezentare, rămâi treaz cât te uiți la ceva. Omarchy le numește comutatoare și toate funcționează la fel: o tastă rapidă, o intrare în meniu și o comandă, toate acționând același întrerupător.

Acest capitol acoperă și ce se întâmplă când te îndepărtezi: screensaverul, blocarea la inactivitate și ecranul de blocare.

### Meniul de comutatoare

`Super + Ctrl + O` deschide direct _Trigger > Toggle_, sau poți ajunge acolo din meniul Omarchy (`Super + Space`). Comutatoarele pentru aspectul desktopului stau alături, sub _Appearance_.

Din terminal, aceleași comutatoare sunt `omarchy toggle <thing>`. Rulează `omarchy toggle` singur ca să vezi tot grupul.

| Comutator | Tastă rapidă | Comandă |
| ------ | ------ | ------- |
| Lumină de noapte | — | `omarchy toggle nightlight` |
| Notificări silențioase | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Rămâi treaz (fără blocare la inactivitate) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Captură în caz de crash | — | `omarchy toggle crash-capture` |
| Screensaver | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) sincronizarea temei | — | `omarchy toggle theme sync` |
| Bara superioară | `Super + Shift + Space` | `omarchy toggle bar` |
| Desktop pe tot ecranul (fără bară, fără spații) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animații, blur și umbre | — | `omarchy toggle animations` |
| Touchpad | tasta `Touchpad Toggle` | `omarchy device touchpad` |
| Ecran tactil | — | `omarchy device touchscreen` |
| Suspendare | — | `omarchy toggle suspend` |
| GPU hibrid | — | `omarchy device gpu hybrid` |

Comutatoarele pentru touchpad, ecran tactil și GPU hibrid se află sub _Trigger > Hardware_ (`Super + Ctrl + H`), nu sub Toggle, pentru că apar numai când ai, într-adevăr, hardware-ul respectiv. Un touchpad sau un ecran tactil pe care îl oprești rămâne oprit după o repornire.

_Appearance_ conține bara superioară (sub _Menu Bar_) și animațiile, plus câteva lucruri care nu sunt comenzi `omarchy toggle`, dar se comportă la fel: procentul bateriei în bara superioară, aspectul implicit al spațiului de lucru și, sub _Windows_, spațiile dintre ferestre (`Super + Shift + Backspace`) și aspectul pătrat pentru 1 fereastră (`Super + Ctrl + Backspace`).

Când desktopul nu are niciun GPU cu care să deseneze și trebuie să deseneze cu CPU-ul, ca pe Mac-urile al căror GPU nu e încă acceptat, în majoritatea mașinilor virtuale sau când un driver grafic nu se încarcă, Omarchy oprește animațiile, blur-ul și umbrele pentru sesiunea respectivă și îți spune acest lucru o singură dată, printr-o notificare. _Appearance > Animations On_ le aduce înapoi, iar Omarchy reține acest lucru și pentru sesiunile ulterioare.

Ca să verifici un comutator dintr-un script, folosește `omarchy toggle enabled`, care răspunde prin codul său de ieșire:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Majoritatea comutatoarelor sunt un fișier indicator sub `~/.local/state/omarchy/toggles/`. Indicatoarele sunt numite după starea oprită (`screensaver-off`, `suspend-off`, `bar-off`), așa că prezența lor înseamnă că funcția e dezactivată.

### Indicatori în bara superioară

Când un mod e pornit, primești un mic glif în mijlocul barei superioare, lângă ceas. Dă clic pe el ca să oprești din nou modul. Vezi [indicatori](09-the-top-bar.md#indicators) pentru ce înseamnă fiecare și cum le poți păstra mereu vizibile.

### Lumina de noapte

Lumina de noapte încălzește ecranul la 4000K, iar comutarea ei din nou îl readuce la 6500K. Comut-o din meniul de comutatoare (`Super + Ctrl + O`) sau cu `omarchy toggle nightlight`. E acționată de un program numit hyprsunset, pe care comutatorul îl pornește pentru tine dacă nu rulează deja.

În mod implicit, ecranul rămâne neatins până când ceri căldură. Dacă preferi să comute după ceas, deschide _Setup > Config > Hyprsunset_ și înlocuiește profilul cu un profil orar:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Apoi pornește hyprsunset la autentificare adăugând `o.launch_on_start("hyprsunset")` în `~/.config/hypr/autostart.lua`. Perechea 4000K/6500K folosită de comutator e fixă, așa că _Setup > Config > Hyprsunset_ e și locul unde mergi dacă vrei o altă temperatură.

### Nu deranja

`Super + Ctrl + Alt + ,` face notificările silențioase, iar indicatorul cu clopoțelul tăiat stă în bara superioară cât e pornit. Nu se pierde nimic: notificările silențioase sunt reținute, iar `Super + Shift + Alt + ,` le readuce pe ecran pe ultimele câteva. Vezi [dezactivarea sunetului notificărilor](12-notices.md#silencing-notifications) pentru ce trece totuși.

### Inactivitatea

Când nu mai folosești mașina, screensaverul pornește după două minute și jumătate, iar ecranul se blochează după cinci. Temporizările sunt un bloc `idle` de nivel superior în `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Ambele numere sunt secunde numărate din momentul în care ai devenit inactiv, nu unul de la celălalt. Așa că, cu valorile implicite, ecranul de blocare preia controlul la cinci minute, indiferent dacă screensaverul a rulat sau nu. Salvează fișierul și shell-ul preia imediat noile temporizări.

Dacă închizi screensaverul înainte de termenul de blocare, acest lucru contează ca activitate, iar blocarea aflată în așteptare e anulată. Nu ajungi blocat afară pentru că ai aruncat o privire la mașina ta.

Ca să oprești complet blocarea la inactivitate, `Super + Ctrl + I` (sau `omarchy toggle idle`) activează rămânerea treaz, iar indicatorul cu ceașca de cafea apare în bara superioară. Pe acela trebuie să apeși înaintea unei prezentări lungi sau a unui build pe care vrei să-l urmărești. Apasă-l din nou ca să revii la normal. `omarchy toggle idle status` tipărește starea curentă ca JSON, dacă ai nevoie de ea dintr-un script.

Aici e vorba despre blocare și screensaver, nu despre alimentare. Suspendarea și hibernarea au configurarea lor în [repausul sistemului](37-system-sleep.md).

### Screensaverul

Screensaverul Omarchy e artă ASCII care trece prin efecte de text aleatorii, câte o instanță pentru fiecare monitor. Orice tastă, clic, derulare sau mișcare a mouse-ului îl închide.

Îl poți porni la cerere din _System > Screensaver_ (`Super + Esc` deschide meniul System), ceea ce îl forțează să apară chiar dacă ai oprit screensaverul la inactivitate. În mod implicit, nu are o tastă rapidă proprie.

`omarchy toggle screensaver` e comanda care îl oprește pe cel de la inactivitate, dacă preferi să treci direct de la lucru la blocat.

Logo-ul pe care îl desenează e al tău și îl poți schimba, sub _Appearance > Branding > Screensaver_. Încarcă un png sau un svg, iar Omarchy îl convertește în ASCII. Vezi [branding](42-branding.md).

Acesta se numește Terminal Effects și e cel implicit, dar nu e singurul. Alege _Medusa_ sub _Appearance > Screensaver_ pentru meduze translucide care înoată spre lumină, în culorile temei tale. Alegerea uneia o arată imediat.

_Install_, sub listă, adaugă unul dintr-un depozit git (`omarchy screensaver install <url>`), iar _Update_ și _Remove_ apar odată ce ai câteva ale tale. Sau pune-ți agentul să facă unul de la zero: cere-i prăjitoare de pâine zburătoare, un câmp de stele sau orice îți amintești cu drag, iar skill-ul omarchy-make-screensaver duce lucrurile mai departe de acolo. Un screensaver făcut de altcineva e cod care rulează pe mașina ta, ca un [plugin](46-shell-plugins.md), așa că instalează numai de la oameni în care ai încredere. Pe o mașină fără GPU cu care să deseneze, ca majoritatea mașinilor virtuale, Omarchy arată Terminal Effects, indiferent ce ai ales.

### Ecranul de blocare

`Super + Ctrl + L` blochează mașina. Aceasta rulează ecranul de blocare din shell-ul Omarchy, stinge afișajul, îți resetează aspectul tastaturii la primul, ca să nu-ți tastezi parola în alfabetul greșit, și, dacă îl ai pornit, blochează 1Password la ieșire.

Ecranul de blocare acceptă o parolă și va accepta și o amprentă, odată ce ai configurat una. Acest lucru, precum și celelalte moduri de autentificare, sunt acoperite în [autentificarea hardware](38-hardware-authentication.md).

`omarchy lock screen layout` alege cum arată: `field` pentru doar câmpul de parolă, `clock` pentru un ceas mare peste el, `corner` pentru un ceas mic în colț sau `splash` pentru același ecran care îți deblochează unitatea. `omarchy lock screen blur off` lasă fundalul clar, iar `omarchy-shell lock preview` arată rezultatul fără blocare. Unele teme aduc un ecran de blocare propriu, iar al tău revine când treci la tema următoare. Dacă alegi un alt aspect peste el, `omarchy lock screen layout theme` revine la cel al temei.
