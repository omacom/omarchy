# Depanare

Acest capitol este pentru situațiile în care ceva nu funcționează. Găsiți mai jos simptomul dumneavoastră. Pentru întrebări de tipul „cum fac să...”, consultați [întrebările frecvente](51-faq.md).

Dacă problema dumneavoastră nu apare aici, rulați `omarchy debug` într-un terminal. Alegeți _Upload log_ și distribuiți linkul în #omarchy-help pe [Discord](https://omarchy.org/discord). Dacă sunteți offline, alegeți _Save in current directory_ și distribuiți jurnalul când reveniți online.

## Instalare și pornire

### Stickul USB nu pornește

Dezactivați **Secure Boot** din setările UEFI (ecranul de configurare a firmware-ului, numit și BIOS) înainte de a porni de pe stick, dar lăsați **TPM 2.0** activat. Programul de instalare nu poate porni cu Secure Boot activat. [Configurați Secure Boot din nou](49-security.md#secure-boot) după ce Omarchy este instalat. Consultați [Instalarea Omarchy](02-getting-started.md).

### Nu pot introduce parola pentru disc la pornire

Probabil folosiți o tastatură Bluetooth. Parola pentru disc nu poate fi introdusă de pe una la pornire, la fel cum nu puteți folosi o tastatură Bluetooth pentru a intra în BIOS pe un PC. Folosiți o tastatură cu cablu sau cu un dongle de 2.4GHz. Consultați [Instalarea Omarchy](02-getting-started.md).

### Windows a dispărut din meniul de pornire

Rulați `omarchy boot backend` pentru a vedea ce bootloader aveți. Cu `systemd-boot`, țineți apăsat `Space` în timp ce computerul pornește pentru a afișa meniul, iar dacă Windows nu este listat, alegeți în schimb Windows Boot Manager din meniul propriu de pornire al computerului dumneavoastră. Cu `limine`, rulați `limine-scan` pentru a adăuga Windows. Consultați [pornirea duală](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows cere o cheie de recuperare BitLocker

Acest lucru se întâmplă atunci când Windows cu BitLocker este pornit din meniul de pornire al Omarchy. Porniți-l în schimb din meniul propriu de pornire al computerului dumneavoastră. Consultați [pornirea duală](04-dual-boot-install.md#turning-bitlocker-back-on).

### Configurarea Secure Boot eșuează sau raportează o eroare

Consultați [tabelul de depanare pentru Secure Boot](49-security.md#troubleshooting).

## Actualizări

### O actualizare mi-a stricat sistemul

Reveniți la instantaneul creat chiar înainte de actualizare: consultați [instantaneele de sistem](48-system-snapshots.md). Dacă acest lucru nu rezolvă problema, rulați `omarchy debug`, alegeți _Upload log_ și distribuiți linkul în #omarchy-help pe [Discord](https://omarchy.org/discord). Ca ultimă soluție, `omarchy reinstall` reinstalează toate pachetele și configurațiile implicite și suprascrie modificările dumneavoastră de configurare. Consultați [revenirea la valorile implicite](44-dotfiles.md#resetting-to-the-defaults).

## Autentificare

### Parola îmi este respinsă la autentificare sau la sudo

Probabil ați introdus-o greșit de zece ori și ați fost blocat. Blocarea se ridică singură după două minute.

Dacă aveți un alt cont de administrator, apăsați `Ctrl + Alt + F2` pentru a vă autentifica cu acesta într-o consolă text și rulați `sudo faillock --reset --user <your-username>`. În caz contrar, așteptați ridicarea blocării înainte de a încerca din nou.

### Parola este acceptată, dar revin la ecranul de autentificare

Un fișier de mediu de sesiune defect poate împiedica pornirea desktopului chiar și atunci când parola este corectă. Acest lucru merită verificat în special după ce ați editat `~/.config/uwsm/env.d/`.

Apăsați `Ctrl + Alt + F2`, autentificați-vă cu numele de utilizator și parola obișnuite și inspectați jurnalul utilizatorului pentru pornirea curentă:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Căutați o eroare care numește unul dintre fișierele dumneavoastră de mediu și mutați fișierul respectiv din `env.d` înainte de a încerca să vă autentificați din nou. De exemplu, dacă eroarea numește `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

O eroare fatală în timpul rulării unei suprascrieri poate împiedica pornirea desktopului. Revenirea la un instantaneu de sistem lasă aceste fișiere din `/home` așa cum sunt.

După ce vă puteți autentifica, reparați copia salvată înainte de a o muta înapoi. `bash -n` detectează erorile de sintaxă fără a rula fișierul. Țineți deschis un terminal funcțional în timp ce testați modificările.

### Desktopul nu pornește sau mașina are prea puțină memorie pentru el

Tiny este Omarchy fără tot ce nu este manager de ferestre. Primiți Hyprland cu comenzile rapide de la tastatură și ferestre reale, o mică bară de stare cu spațiile de lucru, ceasul și bateria și un mic lansator pe `Super + Space` care deschide aplicații și repornește sau oprește sistemul. Bara superioară, panourile, notificările și animațiile rămân dezactivate.

L-ați dori în două cazuri: ca o cale de revenire atunci când desktopul complet nu pornește sau pentru a rula o mașină cu foarte puțină memorie (un laptop de 2 GB, un Raspberry Pi) ori una care ar trebui să-și dedice toată memoria unei singure sarcini, cum ar fi un model local.

Pentru a intra pentru o singură pornire, atunci când desktopul este defect:

1. Deschideți meniul de pornire pe măsură ce computerul pornește. Pe systemd-boot, țineți apăsat `Space`. Pe Limine, apăsați orice tastă imediat ce apare. (`omarchy boot backend` v-a spus pe care îl aveți, pe vremea când lucrurile funcționau; dacă nu știți, încercați-le pe amândouă.)
2. Pe systemd-boot, alegeți _Tiny Omarchy_. Pe Limine, apăsați `e` pe intrarea Omarchy și adăugați `omarchy.tiny` la sfârșitul liniei de comandă a nucleului.
3. Autentificați-vă, deschideți un terminal și reparați ce este defect. La următoarea pornire veți avea din nou desktopul complet.

Pentru a rămâne în Tiny până când spuneți altfel:

1. Deschideți meniul System (`Super + Escape`), țineți apăsat `Ctrl`, iar _Reboot_ se transformă în _Reboot into Tiny_. Sau rulați `omarchy system tiny on`.
2. Pentru a reveni, rulați `omarchy system tiny off`, care repornește în desktopul complet.

`omarchy system tiny status` vă spune în care dintre ele sunteți și care va fi la următoarea pornire.

Câteva lucruri funcționează diferit în Tiny, pentru că părțile care le fac în mod normal nu rulează:

- Blocarea cu `Super + Ctrl + L`, închiderea capacului sau suspendarea vă deconectează și vă duce la ecranul de autentificare. Nimic nu se blochează atunci când mașina stă inactivă, dar pe un laptop ecranul se stinge după zece minute fără tastare sau mișcare a indicatorului (derularea, clicul sau atingerea singure nu contează), iar orice tastă îl reaprinde. Videoclipurile și jocurile îl mențin aprins.
- Nu există notificări.
- Wi-Fi și Bluetooth se configurează din terminal: `nmtui` pentru Wi-Fi și `omarchy bluetooth start` pentru a activa Bluetooth înainte de a folosi `omarchy bluetooth`.
- Orice ar afișa o solicitare de parolă are nevoie în schimb de `sudo` într-un terminal.
- Temele se schimbă cu `omarchy theme set`.

## Tastatură și afișaj

### Toate comenzile mele rapide cu Super au încetat să funcționeze

Pe unele laptopuri ASUS ROG și TUF, `Fn + Super` este o combinație ușor de apăsat din greșeală care activează sau dezactivează o blocare a tastei Windows din firmware (concepută pentru jocuri, ca să nu ieșiți dintr-un joc accidental). Nimic de pe ecran nu vă spune că s-a întâmplat. Cât timp blocarea este activă, Super nu emite absolut nimic, așa că fiecare comandă rapidă Omarchy care folosește Super pur și simplu încetează să funcționeze și pare că s-a stricat Hyprland.

Apăsați `Fn + Super` o dată înainte de a căuta prin `~/.config/hypr/`, iar dacă acest lucru nu readuce Super, apăsați-l din nou ca să nu lăsați blocarea activă. Aceasta nu este Fn-lock, care schimbă doar ce face rândul de taste F.

### Unele aplicații sunt uriașe pe afișajul meu

Aplicațiile GTK și X11 sunt desenate inițial pentru un afișaj 2x. Dacă sunteți pe un afișaj 1x, alegeți 1x pentru el în panoul de afișaj (`Super + Ctrl + D`), apoi reporniți orice aplicație supradimensionată. Consultați [monitoarele](34-monitors.md#when-some-apps-come-out-oversized).

Pentru Spotify, puteți folosi `Ctrl + Minus` pentru a micșora interfața (și `Ctrl + Plus` pentru a o mări).

## Hardware

### Tot hardware-ul meu funcționează?

Rulați `omarchy rollcall` într-un terminal. Verifică lucrurile care tind să lipsească pe hardware nou sau neobișnuit și spune pentru fiecare dacă trece, eșuează sau este omis, împreună cu motivul:

| Verificare | Trece atunci când |
| --- | --- |
| `wifi` | Adaptorul Wi-Fi are un driver și NetworkManager îl poate folosi |
| `bluetooth` | Controlerul Bluetooth are un driver și este alimentat |
| `audio-output` | Difuzoarele sau căștile ajung la sistemul de sunet |
| `audio-input` | Microfonul încorporat ajunge și el (laptopuri) |
| `panel` | Ecranul încorporat este conectat (laptopuri) |
| `backlight` | Luminozitatea ecranului încorporat poate fi setată (laptopuri) |
| `touchpad` | Touchpadul încorporat este detectat (laptopuri) |
| `graphics` | Desktopul este desenat de GPU, nu de CPU |
| `battery` | Nivelul de încărcare și starea bateriei pot fi citite |
| `services` | Niciun serviciu de sistem nu a eșuat |

Hardware-ul pe care mașina dumneavoastră nu îl are este omis, la fel și un modul radio pe care l-ați oprit dumneavoastră. Hardware-ul care este prezent fără un driver funcțional este un eșec.

Numiți verificările pentru a rula doar unele dintre ele, de exemplu `omarchy rollcall wifi bluetooth`. Nu schimbă nimic și nu are nevoie de parolă.

Raportul omite orice date personale, cum ar fi numele rețelelor, numerele de serie și numele dumneavoastră de utilizator, așa că îl puteți lipi direct într-o [sesizare GitHub](https://github.com/omacom/omarchy/issues) sau în #omarchy-help pe Discord.

### Wi-Fi, Bluetooth, sunetul sau trackpadul tocmai au încetat să funcționeze

Înainte de a reporni, încercați să reporniți singură componenta problematică. _Update > Hardware_ din meniul Omarchy (`Super + Space`) conține Wi-Fi, Bluetooth, Audio și Trackpad, iar reîncărcarea uneia dintre ele rezolvă majoritatea situațiilor de tipul „funcționa acum cinci minute”: o pereche de căști Bluetooth care nu vrea să se reconecteze, un trackpad care a murit după o suspendare, sunetul care a dispărut când ați deconectat un monitor.

### Difuzoarele mele externe nu redau sunet

Probabil pentru că nu sunt setate ca ieșire principală. Faceți clic pe pictograma difuzorului din partea dreaptă a barei superioare, iar aceasta deschide panoul de volum, unde puteți alege dispozitivul de ieșire (și puteți regla și volumele per aplicație).

### Difuzoarele laptopului meu sună ciudat

Pe unele laptopuri, Omarchy aplică automat o reglare a difuzoarelor care corectează răspunsul în frecvență al difuzoarelor încorporate. `omarchy audio tuning status` vă spune dacă una este activă pe mașina dumneavoastră, iar `omarchy audio tuning off` o dezactivează dacă preferați să auziți difuzoarele fără corecții.

### Suspendarea sau hibernarea nu funcționează fiabil

Nu tot hardware-ul intră bine în repaus. Puteți ascunde suspendarea cu `omarchy toggle suspend` și puteți elimina hibernarea cu `omarchy hibernation remove`. Consultați [alimentarea, repausul și hibernarea](37-system-sleep.md).

### Camera de pe Intel Mac-ul meu nu apare

Firmware-ul acesteia este descărcat după ce Mac-ul a fost online. Consultați [camera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplicații

### Solicitările de autorizare ale 1Password pentru agentul SSH sau CLI nu apar

Există două motive posibile:

1. Accelerarea hardware este dezactivată. Pentru ca solicitarea bogată de aprobare să apară, în 1Password trebuie să fie activată opțiunea _Settings > Advanced > Use Hardware Acceleration_. Aceasta necesită o repornire pentru a începe să funcționeze.
2. Nu ați lansat 1Password de la pornire. Porniți-l și solicitările vor apărea.

![Setările avansate ale 1Password cu Use Hardware Acceleration bifat](images/troubleshooting-1password.webp)
