# Depanare

Acest capitol este pentru situațiile în care ceva s-a stricat. Găsește simptomul tău mai jos. Pentru întrebări de tipul „cum fac să...”, vezi [întrebările frecvente](51-faq.md).

Dacă problema ta nu este aici, rulează `omarchy debug` într-un terminal. Alege _Upload log_ și distribuie linkul în #omarchy-help pe [Discord](https://omarchy.org/discord). Dacă ești offline, alege _Save in current directory_ și distribuie jurnalul când revii online.

## Instalare și pornire

### Stickul USB nu pornește

Dezactivează **Secure Boot** în setările UEFI (ecranul de configurare al firmware-ului, numit și BIOS) înainte să pornești de pe stick, dar lasă **TPM 2.0** activat. Programul de instalare nu poate porni cu Secure Boot activat. [Configurezi Secure Boot](49-security.md#secure-boot) din nou după ce Omarchy este instalat. Vezi [Instalarea Omarchy](02-getting-started.md).

### Nu pot tasta parola de disc la pornire

Probabil ești pe o tastatură Bluetooth. Parola de disc nu poate fi introdusă de pe una la pornire, la fel cum nu poți folosi o tastatură Bluetooth ca să intri în BIOS pe un PC. Folosește o tastatură cu cablu sau cu un dongle de 2.4GHz. Vezi [Instalarea Omarchy](02-getting-started.md).

### Windows a dispărut din meniul de pornire

Rulează `omarchy boot backend` ca să vezi ce bootloader ai. Cu `systemd-boot`, ține apăsat `Space` în timp ce pornește computerul ca să afișezi meniul, iar dacă Windows nu este listat, alege Windows Boot Manager din meniul de pornire propriu al computerului. Cu `limine`, rulează `limine-scan` ca să adaugi Windows. Vezi [pornirea duală](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows cere o cheie de recuperare BitLocker

Asta se întâmplă când Windows cu BitLocker este pornit din meniul de pornire Omarchy. Pornește-l în schimb din meniul de pornire propriu al computerului. Vezi [pornirea duală](04-dual-boot-install.md#turning-bitlocker-back-on).

### Configurarea Secure Boot eșuează sau raportează o eroare

Vezi [tabelul de depanare Secure Boot](49-security.md#troubleshooting).

## Actualizări

### O actualizare mi-a stricat sistemul

Revino la snapshot-ul făcut chiar înainte de actualizare: vezi [snapshot-uri de sistem](48-system-snapshots.md). Dacă asta nu rezolvă problema, rulează `omarchy debug`, alege _Upload log_ și distribuie linkul în #omarchy-help pe [Discord](https://omarchy.org/discord). Ca ultimă soluție, `omarchy reinstall` repune fiecare pachet și configurație implicite și suprascrie modificările tale de configurație. Vezi [resetarea la valorile implicite](44-dotfiles.md#resetting-to-the-defaults).

## Autentificare

### Parola îmi este respinsă la autentificare sau la sudo

Probabil ai tastat-o greșit de zece ori și ai fost blocat. Blocarea dispare singură după două minute.

Dacă ai un alt cont de administrator, apasă `Ctrl + Alt + F2` ca să te autentifici cu el într-o consolă text și rulează `sudo faillock --reset --user <your-username>`. În caz contrar, așteaptă să dispară blocarea înainte să încerci din nou.

### Parola este acceptată, dar revin la ecranul de autentificare

Un fișier de mediu de sesiune defect poate împiedica pornirea desktopului chiar și când parola este corectă. Merită verificat mai ales după editarea `~/.config/uwsm/env.d/`.

Apasă `Ctrl + Alt + F2`, autentifică-te cu numele de utilizator și parola obișnuite și inspectează jurnalul de utilizator al pornirii curente:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Caută o eroare care numește unul dintre fișierele tale de mediu, cum ar fi `bad substitution`, chiar înainte de un mesaj că marca de ieșire env nu a fost găsită. Mută acel fișier din `env.d` înainte să încerci să te autentifici din nou. De exemplu, dacă eroarea numește `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, managerul de sesiune care pornește desktopul, sare peste un fișier cu o eroare de sintaxă, dar o eroare fatală care apare doar în timp ce fișierul rulează, cum ar fi `bad substitution`, poate împiedica totuși pornirea desktopului. O revenire la un snapshot de sistem nu repară aceste fișiere, deoarece `/home` nu este readus la starea anterioară.

După ce te poți autentifica, repară copia salvată înainte să o muți înapoi. `sh -n` detectează erorile de sintaxă fără să ruleze fișierul, dar nu poate detecta fiecare eroare care apare când fișierul este încărcat ca sursă. Ține deschis un terminal funcțional în timp ce testezi modificările.

### Desktopul nu pornește sau mașina are prea puțină memorie pentru el

Tiny este Omarchy fără tot, mai puțin managerul de ferestre. Primești Hyprland cu scurtăturile tale și ferestre reale, o bară de stare mică cu spațiile de lucru, ceasul și bateria și un lansator mic pe `Super + Space` care deschide aplicații și repornește sau oprește sistemul. Bara superioară, panourile, notificările și animațiile rămân oprite.

Îl vrei în două cazuri: ca modalitate de a intra înapoi când desktopul complet nu pornește sau ca să rulezi o mașină cu foarte puțină memorie (un laptop de 2 GB, un Raspberry Pi) ori una care trebuie să dea toată memoria unei singure sarcini, cum ar fi un model local.

Ca să intri pentru o singură pornire, când desktopul este stricat:

1. Deschide meniul de pornire în timp ce pornește computerul. Pe systemd-boot, ține apăsat `Space`. Pe Limine, apasă orice tastă imediat ce apare. (`omarchy boot backend` ți-a spus pe care îl ai, pe vremea când lucrurile mergeau; dacă nu știi, încearcă-le pe amândouă.)
2. Pe systemd-boot, alege _Tiny Omarchy_. Pe Limine, apasă `e` pe intrarea Omarchy și adaugă `omarchy.tiny` la sfârșitul liniei de comandă a kernelului.
3. Autentifică-te, deschide un terminal și repară ce s-a stricat. La următoarea pornire ai din nou desktopul complet.

Ca să rămâi în Tiny până spui tu altceva:

1. Deschide meniul System (`Super + Escape`), ține apăsat `Ctrl`, iar _Reboot_ se transformă în _Reboot into Tiny_. Sau rulează `omarchy system tiny on`.
2. Ca să revii, rulează `omarchy system tiny off`, care repornește în desktopul complet.

`omarchy system tiny status` îți spune în care ești și care va fi la următoarea pornire.

Câteva lucruri funcționează diferit în Tiny, deoarece componentele care le fac în mod normal nu rulează:

- Blocarea cu `Super + Ctrl + L`, închiderea capacului sau suspendarea te deconectează și te duce la ecranul de autentificare. Nimic nu se blochează când mașina stă inactivă.
- Nu există notificări.
- Wi-Fi și Bluetooth se configurează din terminal: `nmtui` pentru Wi-Fi și `omarchy bluetooth start` ca să pornești Bluetooth înainte să folosești `omarchy bluetooth`.
- Orice ar afișa o solicitare de parolă are nevoie în schimb de `sudo` într-un terminal.
- Temele se schimbă cu `omarchy theme set`.

## Tastatură și afișaj

### Toate scurtăturile mele cu Super au încetat să funcționeze

Pe unele laptopuri ASUS ROG și TUF, `Fn + Super` este o combinație ușor de apăsat din greșeală care comută o blocare firmware a tastei Windows (gândită pentru gaming, ca să nu ieși dintr-un joc din greșeală). Nimic de pe ecran nu îți spune că s-a întâmplat. Cât timp blocarea este activă, Super nu emite absolut nimic, așa că fiecare scurtătură Omarchy care folosește Super pur și simplu se oprește și pare că s-a stricat Hyprland.

Apasă `Fn + Super` o dată înainte să sapi prin `~/.config/hypr/`, iar dacă asta nu readuce Super, apasă din nou ca să nu lași blocarea activă. Aceasta nu este Fn-lock, care schimbă doar ce face rândul de taste F.

### Unele aplicații sunt uriașe pe afișajul meu

Aplicațiile GTK și X11 pornesc desenate pentru un afișaj 2x. Dacă ești pe un afișaj 1x, alege 1x pentru el în panoul de afișaj (`Super + Ctrl + D`), apoi repornește orice aplicație supradimensionată. Vezi [monitoare](34-monitors.md#when-some-apps-come-out-oversized).

Pentru Spotify, poți folosi `Ctrl + Minus` ca să micșorezi UI-ul (și `Ctrl + Plus` ca să îl mărești).

## Hardware

### Funcționează tot hardware-ul meu?

Rulează `omarchy rollcall` într-un terminal. Verifică lucrurile care tind să lipsească pe hardware nou sau neobișnuit și spune pass, fail sau skip pentru fiecare, cu motivul:

| Verificare | Trece când |
| --- | --- |
| `wifi` | Adaptorul Wi-Fi are un driver și NetworkManager îl poate folosi |
| `bluetooth` | Controlerul Bluetooth are un driver și este pornit |
| `audio-output` | Difuzoarele sau căștile ajung la sistemul de sunet |
| `audio-input` | Microfonul încorporat ajunge și el (laptopuri) |
| `panel` | Ecranul încorporat este conectat (laptopuri) |
| `backlight` | Luminozitatea ecranului încorporat poate fi setată (laptopuri) |
| `touchpad` | Touchpad-ul încorporat este detectat (laptopuri) |
| `graphics` | Desktopul este desenat de GPU, nu de CPU |
| `battery` | Nivelul și starea bateriei pot fi citite |
| `services` | Niciun serviciu de sistem nu a eșuat |

Hardware-ul pe care mașina ta nu îl are este sărit, la fel și un radio pe care l-ai oprit tu. Hardware-ul care este prezent fără un driver funcțional este un eșec.

Numește verificările ca să rulezi doar unele, cum ar fi `omarchy rollcall wifi bluetooth`. Nu schimbă nimic și nu are nevoie de parolă.

Raportul omite orice informație personală, cum ar fi numele rețelelor, numerele de serie și numele tău de utilizator, așa că îl poți lipi direct într-un [issue pe GitHub](https://github.com/omacom/omarchy/issues) sau în #omarchy-help pe Discord.

### Wi-Fi, Bluetooth, audio sau trackpad-ul tocmai au încetat să funcționeze

Înainte să repornești, încearcă să repornești separat componenta cu probleme. _Update > Hardware_ în meniul Omarchy (`Super + Space`) are Wi-Fi, Bluetooth, Audio și Trackpad, iar reîncărcarea uneia dintre ele rezolvă majoritatea situațiilor de tipul „mergea acum cinci minute”: o pereche de căști Bluetooth care nu se reconectează, un trackpad care a murit după o suspendare, un sunet care a dispărut când ai deconectat un monitor.

### Difuzoarele mele externe nu redau sunet

Probabil pentru că nu sunt setate ca ieșire principală. Dă clic pe pictograma difuzorului din partea dreaptă a barei superioare și se deschide panoul de volum unde poți alege dispozitivul de ieșire (și poți regla și volumele pentru fiecare aplicație).

### Difuzoarele laptopului meu sună ciudat

Pe unele laptopuri, Omarchy aplică automat o reglare a difuzoarelor care corectează răspunsul în frecvență al difuzoarelor încorporate. `omarchy audio tuning status` îți spune dacă una este activă pe mașina ta, iar `omarchy audio tuning off` o oprește dacă preferi să auzi difuzoarele în forma lor brută.

### Suspendarea sau hibernarea nu funcționează fiabil

Nu tot hardware-ul intră bine în repaus. Poți ascunde suspendarea cu `omarchy toggle suspend` și poți elimina hibernarea cu `omarchy hibernation remove`. Vezi [alimentare, repaus și hibernare](37-system-sleep.md).

### Camera de pe Mac-ul meu Intel nu apare

Firmware-ul ei este descărcat după ce Mac-ul a fost online. Vezi [camera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplicații

### Solicitările de autorizare 1Password pentru agentul SSH sau CLI nu apar

Există două motive posibile:

1. Accelerarea hardware este oprită. Pentru ca promptul complex de aprobare să apară, _Settings > Advanced > Use Hardware Acceleration_ trebuie să fie activat în 1Password. Este nevoie de o repornire ca să înceapă să funcționeze.
2. Nu ai lansat 1Password de când ai pornit sistemul. Pornește-l și solicitările apar.

![Setările Advanced din 1Password cu Use Hardware Acceleration bifat](images/troubleshooting-1password.webp)
