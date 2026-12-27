# Windows VM

Când ai un program Windows de care ai neapărată nevoie, cum ar fi Microsoft Office, poți rula Windows 11 într-o mașină virtuală (VM) direct pe desktopul tău Omarchy. Este gândită pentru aplicații obișnuite: nu există GPU passthrough, așa că nu este potrivită pentru gaming sau editare video. Este disponibilă pe mașini x86_64 și aarch64 (instalând Windows 11 on Arm pe aarch64, inclusiv pe Mac-uri Apple Silicon care rulează Omarchy).

## Instalare

Înainte să începi, verifică două lucruri:

- **Virtualizarea.** Mașina ta are nevoie de KVM, virtualizarea integrată în Linux, pe care o acceptă majoritatea mașinilor. Pe x86_64 este uneori dezactivată din BIOS; pe aarch64, Linux trebuie să pornească cu acces la modul hypervisor (EL2). Programul de instalare îți va spune dacă KVM nu este disponibil.
- **Spațiul pe disc.** Ai nevoie de cât îi dai lui Windows, plus aproximativ 10GB pentru imaginea în sine.

Apoi:

1. Alege _Install > Windows_ din meniul Omarchy (`Super + Space`).
2. Răspunde câtă RAM, câte nuclee CPU și cât spațiu pe disc îi predai (64GB sau mai mult este pragul rezonabil).
3. Alege un nume de utilizator și o parolă pentru Windows. Lasă-le necompletate și primești `docker` / `admin`.
4. Așteaptă descărcarea. 10-15 minute este normal și poți urmări progresul în browser la `http://127.0.0.1:8006`. Browserul cere același nume de utilizator și aceeași parolă înainte de a deschide consola.

![Un desktop Windows cu Outlook deschis, rulând într-o fereastră pe Omarchy](images/windows-vm.webp)

## Utilizare

Odată instalat, lansează _Windows_ din meniul Omarchy (`Super + Space`). Asta pornește VM-ul dacă nu rulează deja și te conectează la el pe tot ecranul prin RDP, protocolul propriu de desktop la distanță al Windows. Acordă-i 15-30 de secunde la o pornire la rece.

Sesiunea transmite sunetul, microfonul tău și un clipboard partajat, așa că copierea textului între Linux și Windows pur și simplu funcționează. Rezoluția urmează fereastra ta, iar Omarchy transmite mai departe scalarea afișajului tău, așa că nu este o mizerie neclară pe un ecran HiDPI.

Când închizi fereastra, VM-ul se oprește automat. Dacă preferi să îl lași pornit, să zicem că ai ceva care lucrează acolo, lansează-l în schimb cu `omarchy windows vm launch --keep-alive`.

Restul opțiunilor de control se află la aceeași comandă:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Partajarea fișierelor

Directorul `~/Windows` din directorul tău home este partajat automat cu VM-ul. Pune fișiere acolo dacă vrei să fie accesibile pentru Windows. Discul virtual propriu al VM-ului se află în `~/.windows`.

Windows nu poate ajunge la nimic altceva din sistemul tău de fișiere, așa că ești în siguranță față de orice lucru urât de pe partea Windows. Nimic din rețeaua ta nu poate ajunge nici la Windows: porturile sale răspund doar pe localhost, iar consola web de pe portul 8006 cere numele de utilizator și parola Windows, așa că un alt cont local nu poate conduce VM-ul.

Ambele foldere pot fi symlink-uri către directoare pe care le deții, ceea ce este util când vrei discul virtual pe o unitate mai mare. Programul de instalare măsoară spațiul liber pe sistemul de fișiere care găzduiește de fapt `~/.windows`. Păstrează-le pe cele două ca directoare separate și nu pune unul în interiorul celuilalt: eliminarea golește directorul discului și îl păstrează pe cel partajat, iar Omarchy refuză să elimine orice dacă nu le poate distinge pe cele două.

## Licențiere

Versiunea instalată este Windows 11 Pro, neactivată. Vei avea nevoie de propria ta cheie de licență pentru a folosi funcțiile restricționate.

Dacă acest computer a fost livrat cu Windows, cheia OEM este încă în firmware chiar și după instalarea Omarchy. Afișeaz-o cu `omarchy windows key`. Cheia respectivă este legată de această mașină. Va activa Windows reinstalat pe acest hardware, dar de obicei nu va activa VM-ul.

## Modificarea sau eliminarea

Ca să schimbi ulterior alocarea resurselor, rulează `omarchy windows vm install` într-un terminal, ceea ce rescrie configurația VM-ului pe baza răspunsurilor tale.

Fișierul Docker Compose al VM-ului se află la `/var/lib/omarchy/windows/docker-compose.yml` și este deținut de root, așa că un proces care rulează ca tine nu îl poate rescrie. Dacă trebuie să îl editezi manual (de exemplu pentru a monta un dispozitiv USB), editează-l cu `sudo` și vezi toate opțiunile în [proiectul Dockur Windows](https://github.com/dockur/windows).

Ca să scapi de tot, folosește _Remove > Windows_ din meniul Omarchy. Asta șterge discul VM-ului din `~/.windows` și tot ce este instalat în interiorul Windows, așa că mai întâi copiază din VM tot ce ai nevoie. Folderul tău partajat `~/Windows` este lăsat în pace.
