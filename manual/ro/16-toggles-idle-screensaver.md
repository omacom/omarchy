# Comutatoare, Inactivitate și Economizorul de ecran

Multe dintre lucrurile pe care le schimbi zi de zi nu sunt, de fapt, o setare. Sunt un mod pe care îl pornești pentru o oră și îl oprești din nou: lumină de noapte cât lucrezi până târziu, nu deranja cât ții o prezentare, rămâi treaz cât te uiți la ceva. Omarchy le numește comutatoare și toate funcționează la fel: o tastă rapidă, o intrare în meniu și o comandă, toate acționând același întrerupător.

Acest capitol acoperă și ce se întâmplă când te îndepărtezi: economizorul de ecran, blocarea la inactivitate și ecranul de blocare.

### Meniul de comutatoare

`Super + Ctrl + O` deschide direct _Trigger > Toggle_, sau poți ajunge acolo din meniul Omarchy (`Super + Space`). Comutatoarele pentru aspectul desktopului stau alături, sub _Appearance_.

Din terminal, aceleași comutatoare sunt `omarchy toggle <thing>`. Rulează `omarchy toggle` singur ca să vezi tot grupul.

| Comutator | Tastă rapidă | Comandă |
| ------ | ------ | ------- |
| Lumină de noapte | — | `omarchy toggle nightlight` |
| Dezactivarea notificărilor | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Rămâi treaz (fără blocare la inactivitate) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Captură în caz de crash | — | `omarchy toggle crash-capture` |
| Economizor de ecran | — | `omarchy toggle screensaver` |
| Sincronizarea temei [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Bară superioară | `Super + Shift + Space` | `omarchy toggle bar` |
| Desktop pe tot ecranul (fără bară, fără spații) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animații, blur și umbre | — | `omarchy toggle animations` |
| Touchpad | tasta `Touchpad Toggle` | `omarchy device touchpad` |
| Ecran tactil | — | `omarchy device touchscreen` |
| Suspendare | — | `omarchy toggle suspend` |
| GPU hibrid | — | `omarchy device gpu hybrid` |

Comutatoarele pentru touchpad, ecran tactil și GPU hibrid se află sub _Trigger > Hardware_ (`Super + Ctrl + H`), nu sub Toggle, fiindcă apar numai când chiar ai hardware-ul respectiv. Un touchpad sau un ecran tactil pe care îl oprești rămâne oprit după o repornire.

_Appearance_ conține bara superioară (sub _Menu Bar_) și animațiile, plus câteva lucruri care nu sunt comenzi `omarchy toggle`, dar se comportă la fel: procentul bateriei în bara superioară, aspectul implicit al spațiului de lucru și, sub _Windows_, spațiile dintre ferestre (`Super + Shift + Backspace`) și aspectul pătrat pentru 1 fereastră (`Super + Ctrl + Backspace`).

Când desktopul nu are niciun GPU cu care să deseneze și trebuie să deseneze pe CPU, cum se întâmplă pe Mac-urile al căror GPU nu este încă acceptat, în majoritatea mașinilor virtuale sau când un driver grafic nu se încarcă, Omarchy oprește animațiile, blur-ul și umbrele pentru sesiunea respectivă și te anunță o singură dată printr-o notificare. _Appearance > Animations On_ le reactivează, iar Omarchy reține asta și pentru sesiunile ulterioare.

Ca să verifici un comutator dintr-un script, folosește `omarchy toggle enabled`, care răspunde prin codul său de ieșire:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Cele mai multe comutatoare sunt un fișier indicator sub `~/.local/state/omarchy/toggles/`. Indicatoarele sunt numite după starea oprită (`screensaver-off`, `suspend-off`, `bar-off`), deci prezența lor înseamnă că funcția este dezactivată.

### Indicatori în bara superioară

Când un mod este pornit, primești un mic glif în mijlocul barei superioare, lângă ceas. Dă clic pe el ca să oprești modul din nou. Vezi [indicatori](09-the-top-bar.md#indicators) pentru ce înseamnă fiecare și cum să le păstrezi mereu vizibile.

### Lumină de noapte

Lumina de noapte încălzește ecranul la 4000K, iar comutarea din nou îl readuce la 6500K. Comut-o din meniul de comutatoare (`Super + Ctrl + O`) sau cu `omarchy toggle nightlight`. Este acționată de un program numit hyprsunset, pe care comutatorul îl pornește pentru tine dacă nu rulează deja.

În mod implicit, ecranul rămâne neatins până când ceri căldură. Dacă preferi să se comute după ceas, deschide _Setup > Config > Hyprsunset_ și înlocuiește profilul cu un profil bazat pe timp:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Apoi pornește hyprsunset la autentificare adăugând `o.launch_on_start("hyprsunset")` în `~/.config/hypr/autostart.lua`. Perechea 4000K/6500K folosită de comutator este fixă, deci _Setup > Config > Hyprsunset_ este și locul unde mergi dacă vrei o altă temperatură.

### Nu deranja

`Super + Ctrl + Alt + ,` dezactivează notificările, iar indicatorul cu clopoțel tăiat stă în bara superioară cât timp este pornit. Nu se pierde nimic: notificările dezactivate sunt reținute, iar `Super + Shift + Alt + ,` le readuce pe ecran pe ultimele câteva. Vezi [dezactivarea notificărilor](12-notices.md#silencing-notifications) pentru ce mai trece totuși.

### Inactivitate

Când nu mai folosești mașina, economizorul de ecran pornește după două minute și jumătate, iar ecranul se blochează după cinci. Temporizările sunt un bloc `idle` de nivel superior în `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Ambele numere sunt secunde numărate din momentul în care ai intrat în inactivitate, nu unul de la celălalt. Deci, cu valorile implicite, ecranul de blocare preia controlul la cinci minute, indiferent dacă economizorul de ecran a rulat sau nu. Salvează fișierul și shell-ul preia imediat noile temporizări.

Dacă închizi economizorul de ecran înainte de termenul de blocare, asta contează ca activitate, iar blocarea în așteptare este anulată. Nu ești blocat afară pentru că ai aruncat o privire la mașina ta.

Ca să oprești complet blocarea la inactivitate, `Super + Ctrl + I` (sau `omarchy toggle idle`) pornește modul rămâi treaz, iar indicatorul cu ceașcă de cafea apare în bara superioară. Pe ăsta trebuie să-l apeși înainte de o prezentare lungă sau de un build pe care vrei să-l urmărești. Apasă-l din nou ca să revii la normal. `omarchy toggle idle status` afișează starea curentă ca JSON, dacă ai nevoie de ea dintr-un script.

Aici este vorba despre blocare și economizorul de ecran, nu despre alimentare. Suspendarea și hibernarea au propria lor configurare în [repausul sistemului](37-system-sleep.md).

### Economizorul de ecran

Economizorul de ecran din Omarchy este artă ASCII care trece prin efecte de text aleatorii, câte o instanță per monitor. Orice tastă, clic, derulare sau mișcare a mouse-ului îl închide.

Îl poți porni la cerere din _System > Screensaver_ (`Super + Esc` deschide meniul System), ceea ce îl forțează să apară chiar dacă ai oprit economizorul de ecran la inactivitate. În mod implicit, nu are o tastă rapidă proprie.

`omarchy toggle screensaver` este cel care îl oprește pe cel de la inactivitate, dacă preferi să treci direct de la lucru la blocat.

Logo-ul pe care îl desenează îl poți schimba tu, sub _Appearance > Branding > Screensaver_. Încarcă un png sau un svg, iar Omarchy îl convertește în ASCII. Vezi [personalizarea mărcii](42-branding.md).

### Ecranul de blocare

`Super + Ctrl + L` blochează mașina. Asta rulează ecranul de blocare din shell-ul Omarchy, stinge afișajul, resetează aspectul tastaturii la primul, ca să nu-ți tastezi parola în alfabetul greșit, și, dacă îl ai pornit, blochează 1Password la ieșire.

Ecranul de blocare acceptă o parolă și va accepta și o amprentă, odată ce ai configurat una. Asta, și celelalte modalități de autentificare, sunt tratate în [autentificarea hardware](38-hardware-authentication.md).
