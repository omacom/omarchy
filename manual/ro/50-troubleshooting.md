# Depanare

Acest capitol este pentru atunci când ceva nu merge. Găsește simptomul tău mai jos. Pentru întrebări de tipul „cum fac să...”, vezi [întrebările frecvente](51-faq.md).

Dacă problema ta nu se află aici, rulează `omarchy debug` într-un terminal. Alege _Upload log_ și partajează linkul în #omarchy-help pe [Discord](https://omarchy.org/discord). Dacă ești offline, alege _Save in current directory_ și partajează jurnalul când ești din nou online.

## Instalare și pornire

### Stickul USB nu pornește

Dezactivează **Secure Boot** în setările UEFI (ecranul de configurare al firmware-ului, numit și BIOS) înainte să pornești de pe stick, dar lasă **TPM 2.0** activat. Programul de instalare nu poate porni cu Secure Boot activat. Îl [configurezi din nou pe Secure Boot](49-security.md#secure-boot) după ce Omarchy este instalat. Vezi [Instalarea Omarchy](02-getting-started.md).

### Nu pot tasta parola discului la pornire

Probabil folosești o tastatură Bluetooth. Parola discului nu poate fi introdusă de pe una la pornire, la fel cum nu poți folosi o tastatură Bluetooth ca să intri în BIOS pe un PC. Folosește o tastatură cu cablu sau cu un dongle de 2.4GHz. Vezi [Instalarea Omarchy](02-getting-started.md).

### Windows a dispărut din meniul de pornire

Rulează `omarchy boot backend` ca să vezi ce bootloader ai. Cu `systemd-boot`, ține apăsat `Space` în timp ce pornește computerul ca să afișezi meniul, iar dacă Windows nu este listat, alege Windows Boot Manager din meniul de pornire propriu al computerului. Cu `limine`, rulează `limine-scan` ca să adaugi Windows. Vezi [pornirea duală](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows cere o cheie de recuperare BitLocker

Asta se întâmplă când Windows cu BitLocker este pornit din meniul de pornire Omarchy. Pornește-l în schimb din meniul de pornire propriu al computerului. Vezi [pornirea duală](04-dual-boot-install.md#turning-bitlocker-back-on).

### Configurarea Secure Boot eșuează sau raportează o eroare

Vezi [tabelul de depanare Secure Boot](49-security.md#troubleshooting).

## Actualizări

### O actualizare mi-a stricat sistemul

Revino la snapshot-ul făcut chiar înainte de actualizare: vezi [snapshot-urile de sistem](48-system-snapshots.md). Dacă asta nu rezolvă problema, rulează `omarchy debug`, alege _Upload log_ și partajează linkul în #omarchy-help pe [Discord](https://omarchy.org/discord). Ca ultimă soluție, `omarchy reinstall` repune fiecare pachet și fiecare configurație implicite și suprascrie modificările tale de configurație. Vezi [revenirea la valorile implicite](44-dotfiles.md#resetting-to-the-defaults).

## Autentificare

### Parola îmi este respinsă la autentificare sau la sudo

Probabil ai tastat-o greșit de zece ori și ai fost blocat. Blocarea se ridică singură după două minute.

Dacă ai un alt cont de administrator, apasă `Ctrl + Alt + F2` ca să te autentifici cu el într-o consolă text și rulează `sudo faillock --reset --user <your-username>`. Altfel, așteaptă să se ridice blocarea înainte să încerci din nou.

### Parola este acceptată, dar revin la ecranul de autentificare

Un fișier de mediu al sesiunii defect poate împiedica pornirea desktopului chiar și atunci când parola este corectă. Merită verificat mai ales după ce ai editat `~/.config/uwsm/env.d/`.

Apasă `Ctrl + Alt + F2`, autentifică-te cu numele de utilizator și parola obișnuite și inspectează jurnalul utilizatorului de la pornirea curentă:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Caută o eroare care numește unul dintre fișierele tale de mediu și mută acel fișier din `env.d` înainte să încerci să te autentifici din nou. De exemplu, dacă eroarea numește `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

O eroare fatală în timp ce rulează o suprascriere poate împiedica pornirea desktopului. O revenire la un snapshot de sistem lasă aceste fișiere în `/home` așa cum sunt.

După ce te poți autentifica, repară copia salvată înainte să o muți înapoi. `bash -n` prinde erorile de sintaxă fără să ruleze fișierul. Ține deschis un terminal funcțional în timp ce testezi modificările.

### Desktopul nu pornește sau mașina are prea puțină memorie pentru el

Tiny este Omarchy fără tot, în afară de managerul de ferestre. Primești Hyprland cu tastele rapide și ferestre reale, o mică bară de stare cu spațiile de lucru, ceasul și bateria și un mic lansator pe `Super + Space` care deschide aplicații și repornește sau oprește sistemul. Bara de sus, panourile, notificările și animațiile rămân oprite.

L-ai vrea în două cazuri: ca o cale de revenire atunci când desktopul complet nu pornește sau ca să rulezi o mașină cu foarte puțină memorie (un laptop de 2 GB, un Raspberry Pi) sau una care trebuie să dea toată memoria unui singur job, cum ar fi un model local.

Ca să intri pentru o singură pornire, când desktopul este stricat:

1. Afișează meniul de pornire la pornirea computerului. Pe systemd-boot, ține apăsat `Space`. Pe Limine, apasă orice tastă imediat ce apare. (`omarchy boot backend` ți-a spus pe care îl ai, pe vremea când lucrurile mergeau; dacă nu știi, încearcă-le pe amândouă.)
2. Pe systemd-boot, alege _Tiny Omarchy_. Pe Limine, apasă `e` pe intrarea Omarchy și adaugă `omarchy.tiny` la sfârșitul liniei de comandă a kernelului.
3. Autentifică-te, deschide un terminal și repară ce este stricat. La următoarea pornire ai din nou desktopul complet.

Ca să rămâi în Tiny până spui tu altfel:

1. Deschide meniul System (`Super + Escape`), ține apăsat `Ctrl`, iar _Reboot_ se transformă în _Reboot into Tiny_. Sau rulează `omarchy system tiny on`.
2. Ca să revii, rulează `omarchy system tiny off`, care repornește în desktopul complet.

`omarchy system tiny status` îți spune în care ești și în care va fi următoarea pornire.

Câteva lucruri funcționează diferit în Tiny, pentru că părțile care le fac în mod normal nu rulează:

- Blocarea cu `Super + Ctrl + L`, închiderea capacului sau suspendarea te deconectează și te duce la ecranul de autentificare. Nimic nu se blochează când mașina stă inactivă, dar pe un laptop ecranul se stinge după zece minute fără tastare sau mișcarea pointerului (derularea, clicul sau atingerea singure nu contează), iar orice tastă îl reaprinde. Videoclipurile și jocurile îl țin aprins.
- Nu există notificări.
- Wi-Fi și Bluetooth se configurează din terminal: `nmtui` pentru Wi-Fi și `omarchy bluetooth start` ca să pornești Bluetooth înainte să folosești `omarchy bluetooth`.
- Tot ce ar afișa în mod normal o solicitare de parolă are nevoie în schimb de `sudo` într-un terminal.
- Temele se schimbă cu `omarchy theme set`.

## Tastatură și afișaj

### Toate tastele mele rapide cu Super au încetat să funcționeze

Pe unele laptopuri ASUS ROG și TUF, `Fn + Super` este o combinație ușor de apăsat din greșeală care comută o blocare firmware a tastei Windows (gândită pentru jocuri, ca să nu ieși dintr-un joc din greșeală). Nimic pe ecran nu îți spune că s-a întâmplat. Cât timp blocarea este activă, Super nu emite absolut nimic, așa că fiecare tastă rapidă Omarchy care folosește Super pur și simplu se oprește, și pare că s-a stricat Hyprland.

Apasă `Fn + Super` o dată înainte să sapi prin `~/.config/hypr/`, iar dacă asta nu readuce Super, apasă-o din nou ca să nu lași blocarea activă. Asta nu este Fn-lock, care schimbă doar ce face rândul de taste F.

### Unele aplicații sunt prea mari sau prea mici pe afișajul meu

Aplicațiile GTK și X11 împart o singură scală pe toate afișajele. Cu mai multe ecrane conectate, aplicațiile pot arăta mici pe cel mai dens. Dacă aplicațiile sunt supradimensionate, verifică dacă există o suprascriere `GDK_SCALE` în `~/.config/hypr/monitors.lua`. Alege o scală pentru afișajul tău în panoul de afișaj (`Super + Ctrl + D`) și repornește aplicațiile afectate. Vezi [monitoarele](34-monitors.md#when-some-apps-come-out-oversized).

Pentru Spotify, poți folosi `Ctrl + Minus` ca să micșorezi interfața (și `Ctrl + Plus` ca să o mărești).

## Hardware

### Tot hardware-ul meu funcționează?

Rulează `omarchy rollcall` într-un terminal. Verifică lucrurile care tind să lipsească pe hardware nou sau neobișnuit și spune pass, fail sau skip pentru fiecare, împreună cu motivul:

| Verificare | Trece când |
| --- | --- |
| `wifi` | Adaptorul Wi-Fi are un driver și NetworkManager îl poate folosi |
| `bluetooth` | Controlerul Bluetooth are un driver și este pornit |
| `audio-output` | Difuzoarele sau căștile ajung la sistemul de sunet |
| `audio-input` | Microfonul încorporat ajunge și el (laptopuri) |
| `panel` | Ecranul încorporat este conectat (laptopuri) |
| `backlight` | Luminozitatea ecranului încorporat poate fi setată (laptopuri) |
| `touchpad` | Touchpadul încorporat este detectat (laptopuri) |
| `graphics` | Desktopul este desenat de GPU, nu de CPU |
| `battery` | Nivelul de încărcare și starea bateriei pot fi citite |
| `services` | Niciun serviciu de sistem nu a eșuat |

Hardware-ul pe care mașina ta nu îl are este sărit, la fel și un radio pe care l-ai oprit tu. Hardware-ul care este prezent fără un driver funcțional contează ca eșec.

Numește verificările ca să rulezi doar pe unele, cum ar fi `omarchy rollcall wifi bluetooth`. Nu schimbă nimic și nu are nevoie de parolă.

Raportul omite tot ce este personal, cum ar fi numele rețelelor, numerele de serie și numele tău de utilizator, așa că îl poți lipi direct într-o [problemă pe GitHub](https://github.com/omacom/omarchy/issues) sau în #omarchy-help pe Discord.

### Wi-Fi, Bluetooth, sunetul sau trackpadul tocmai au încetat să funcționeze

Înainte să repornești, încearcă să repornești singur componenta vinovată. _Update > Hardware_ din meniul Omarchy (`Super + Space`) are Wi-Fi, Bluetooth, Audio și Trackpad, iar reîncărcarea uneia dintre ele rezolvă majoritatea situațiilor de tipul „mergea acum cinci minute”: o cască Bluetooth care nu vrea să se reconecteze, un trackpad care a murit după o suspendare, sunetul care a dispărut când ai deconectat un monitor.

### Difuzoarele mele externe nu redau sunet

Probabil pentru că nu sunt setate ca ieșire principală. Fă clic pe pictograma difuzorului din partea dreaptă a barei de sus, și se deschide panoul de volum unde poți alege dispozitivul de ieșire (și poți regla și volumul separat pe aplicații).

### Difuzoarele laptopului meu sună prost

Pe unele laptopuri, Omarchy aplică automat o reglare a difuzoarelor care corectează răspunsul în frecvență al difuzoarelor încorporate. `omarchy audio tuning status` îți spune dacă una este activă pe mașina ta, iar `omarchy audio tuning off` o oprește dacă preferi să auzi difuzoarele fără corecție.

### Suspendarea sau hibernarea nu funcționează fiabil

Nu tot hardware-ul doarme bine. Poți ascunde suspendarea cu `omarchy toggle suspend` și elimina hibernarea cu `omarchy hibernation remove`. Vezi [alimentarea, repausul și hibernarea](37-system-sleep.md).

### Camera de pe Mac-ul meu Intel nu apare

Firmware-ul ei este descărcat odată ce Mac-ul a fost online. Vezi [camera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplicații

### Solicitările de autorizare 1Password pentru agentul SSH sau pentru CLI nu apar

Există două motive posibile:

1. Accelerația hardware este oprită. Pentru ca solicitarea bogată de aprobare să apară, _Settings > Advanced > Use Hardware Acceleration_ trebuie să fie activată în 1Password. Asta necesită o repornire ca să înceapă să funcționeze.
2. Nu ai lansat 1Password de la pornire. Pornește-l, și solicitările apar.

![Setările Advanced din 1Password cu Use Hardware Acceleration bifat](images/troubleshooting-1password.webp)
