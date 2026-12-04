# Comutatoare, inactivitate și screensaverul

O mare parte din ce schimbi zi de zi nu e, de fapt, o setare. E un mod pe care îl pornești pentru o oră și îl oprești la loc: lumină de noapte cât lucrezi până târziu, nu deranja cât ții o prezentare, rămâi treaz cât te uiți la ceva. Omarchy le numește comutatoare și toate funcționează la fel — o tastă rapidă, o intrare în meniu și o comandă, toate apasă același întrerupător.

### Meniul de comutatoare

`Super + Ctrl + O` deschide direct _Declanșator > Comutatoare_, sau poți ajunge acolo din meniul Omarchy (`Super + Space`). Tot ce e în lista aceea e un comutator pe care îl poți acționa fără să te gândești unde trăiește starea. Comutatoarele pentru cum arată desktopul stau lângă el, sub _Aspect_.

Din terminal, aceleași comutatoare sunt `omarchy toggle <thing>`. Rulează `omarchy toggle` singur ca să vezi tot grupul.

| Comutator | Tastă rapidă | Comandă |
| ------ | ------ | ------- |
| Lumină de noapte | — | `omarchy toggle nightlight` |
| Dezactivează sunetul notificărilor | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Rămâi treaz (fără blocare la inactivitate) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Captură în caz de crash | — | `omarchy toggle crash-capture` |
| Screensaver | — | `omarchy toggle screensaver` |
| Sincronizarea temei [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Bara de meniu | `Super + Shift + Space` | `omarchy toggle bar` |
| Desktop pe tot ecranul (fără bară, fără spații) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animații, blur și umbre | — | `omarchy toggle animations` |
| Touchpad | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Ecran tactil | — | `omarchy device touchscreen` |
| Suspendare | — | `omarchy toggle suspend` |
| GPU hibrid | — | `omarchy device gpu hybrid` |

Comutatoarele pentru touchpad, ecran tactil și GPU hibrid se află sub _Declanșator > Hardware_ (`Super + Ctrl + H`), nu sub Comutatoare, pentru că apar numai când chiar ai hardware-ul respectiv. Cele pentru touchpad și ecran tactil supraviețuiesc unei reîncărcări Hyprland — numele dispozitivului dezactivat este salvat într-un mic fișier de stare pe care Hyprland îl citește la pornire ca să îl dezactiveze din nou.

_Aspect_ conține bara de meniu și animațiile, plus câteva lucruri care nu sunt comenzi `omarchy toggle`, dar se comportă la fel: procentul bateriei în bară, aranjamentul implicit al spațiului de lucru și, sub _Ferestre_, spațiile dintre ferestre (`Super + Shift + Backspace`) și aspectul pătrat pentru 1 fereastră (`Super + Ctrl + Backspace`).

Când Hyprland nu are niciun GPU cu care să deseneze și randează în schimb pe CPU (llvmpipe), ca pe Mac-urile al căror GPU nu este încă suportat, în majoritatea mașinilor virtuale sau când un driver grafic nu se încarcă, Omarchy oprește animațiile, blur-ul și umbrele pentru sesiunea aceea și îți spune o singură dată, printr-o notificare. _Aspect > Animații activate_ le aduce înapoi, iar Omarchy reține asta și pentru sesiunile ulterioare.

Majoritatea acestora sunt doar un fișier indicator sub `~/.local/state/omarchy/toggles/`. Dacă vrei să ramifici pe baza unuia într-un script, `omarchy-toggle-enabled` îți dă un cod de ieșire în loc să te pună să îl cauți:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

Fișierele indicatoare sunt numite după starea oprită — `screensaver-off`, `suspend-off`, `bar-off` — așa că prezența lor înseamnă că funcția este dezactivată.

### Indicatorii din bară

Când un mod este pornit, primești un mic glif în mijlocul barei de sus, lângă ceas. Acesta este widgetul de indicatori și conține înregistrarea ecranului, mementourile în așteptare, lumina de noapte, nu deranja și rămâi treaz, plus avertismente cât timp sudo fără parolă sau autentificarea fără parolă este activă sau cineva este conectat la o sesiune la distanță.

Indicatorii inactivi sunt ascunși. Treci cu mouse-ul chiar lângă cei activi, unde ar sta cei ascunși, și apar estompați, ca să poți face clic pe unul ca să îl pornești fără să îi știi tasta rapidă. Un clic pe unul activ îl oprește la loc. Dacă preferi să îi vezi pe toți tot timpul, setează `alwaysShow` la `true` pe intrarea `omarchy.indicators` din `~/.config/omarchy/shell.json` — vezi [bara de sus](05-the-top-bar.md) pentru cum se configurează widgeturile barei.

### Lumina de noapte

Lumina de noapte încălzește ecranul la 4000K, iar comutarea ei din nou îl readuce la 6500K. Acționeaz-o din meniul de comutatoare (`Super + Ctrl + O`) sau cu `omarchy toggle nightlight`. Este condusă de hyprsunset, pe care comutatorul îl pornește pentru tine dacă nu rulează deja.

În mod implicit, hyprsunset nu face absolut nimic ecranului tău. `~/.config/hypr/hyprsunset.conf` vine cu un profil de identitate tocmai ca afișajul să rămână neatins până când ceri căldură. Dacă preferi să comute după ceas, înlocuiește-l cu un profil bazat pe oră:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Apoi pornește hyprsunset la autentificare adăugând `o.launch_on_start("hyprsunset")` în `~/.config/hypr/autostart.lua`. Perechea 4000K/6500K folosită de comutator este fixă, așa că în fișierul de configurare te duci dacă vrei o altă temperatură.

### Nu deranja

`Super + Ctrl + Alt + ,` dezactivează sunetul notificărilor. Cât timp este pornit, nu apare niciun toast, iar indicatorul cu clopoțelul tăiat stă în bară ca să îți amintească de ce desktopul a tăcut.

Nu se pierde nimic, totuși. Notificările silențioase sunt reținute: pune-le pe ultimele câteva înapoi pe ecran cu `Super + Shift + Alt + ,`. Vezi [notificări](10-notices.md) pentru restul.

Trei tipuri de mesaje trec totuși: toasturile de confirmare ale Omarchy pentru ceva ce tocmai ai făcut ("Theme changed", "Screenshot saved"), alertele critice trimise din linia de comandă și codurile de verificare. Aplicațiile de chat care marchează totul drept critic ca să se bage cu forța în fața ta nu se califică.

### Inactivitate

Shell-ul Omarchy deține comportamentul la inactivitate, iar timpii sunt un bloc `idle` de nivel superior în `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Ambele numere sunt secunde numărate din momentul în care ai devenit inactiv — nu unul de la celălalt. Așa că, cu valorile implicite, screensaverul apare după două minute și jumătate, iar ecranul de blocare preia controlul la cinci minute, indiferent dacă screensaverul a rulat sau nu. Salvează fișierul și shell-ul preia noii timpi imediat.

Dacă închizi screensaverul înainte de termenul de blocare, asta contează ca activitate și blocarea în așteptare este anulată. Nu ajungi să fii blocat doar pentru că ai aruncat o privire la mașina ta.

Ca să oprești complet blocarea la inactivitate, `Super + Ctrl + I` — sau `omarchy toggle idle` — activează rămâi treaz, iar indicatorul cu ceașca de cafea apare în bară. Pe ăsta îl apeși înaintea unei prezentări lungi sau a unui build pe care vrei să îl urmărești. Apasă-l din nou ca să revii la normal. `omarchy toggle idle status` tipărește starea curentă ca JSON, dacă ai nevoie de ea dintr-un script.

Aici e vorba despre blocare și screensaver, nu despre alimentare. Suspendarea și hibernarea au configurarea lor în [repausul sistemului](36-system-sleep.md).

### Screensaverul

Screensaverul Omarchy este artă ASCII care trece prin efecte de text aleatorii, câte o instanță per monitor. Orice tastă sau mișcare a mouse-ului îl închide.

Îl poți porni la cerere din _Sistem > Screensaver_ (`Super + Esc`), ceea ce îl forțează să apară chiar dacă ai oprit screensaverul la inactivitate. În mod implicit, nu are nicio tastă rapidă asociată.

`omarchy toggle screensaver` este ce oprește pe cel de la inactivitate, dacă preferi să treci direct de la lucru la blocat. Orice tastă, clic, derulare sau mișcare a mouse-ului îl închide.

Logo-ul pe care îl desenează e al tău de schimbat, sub _Aspect > Branding > Screensaver_. Încarcă un png sau un svg și Omarchy îl convertește în ASCII. Vezi [branding](41-branding.md).

### Ecranul de blocare

`Super + Ctrl + L` blochează mașina. Asta rulează ecranul de blocare din shell-ul Omarchy, stinge afișajul, îți resetează aranjamentul tastaturii la primul, ca să nu îți tastezi parola în alfabetul greșit, și — dacă îl ai pornit — blochează 1Password la ieșire.

Ecranul de blocare acceptă o parolă și va accepta și o amprentă odată ce ai configurat una. Asta, și celelalte moduri de autentificare, sunt tratate în [autentificarea hardware](37-hardware-authentication.md).
