# Depanare

### Mi-am stricat sistemul cu o actualizare!

Încearcă mai întâi să [revii la o versiune anterioară a sistemului](47-system-snapshots.md), la versiunea de dinaintea actualizării recente. Dacă nu funcționează, folosește `omarchy-debug` pentru a-ți împărtăși problema pe #omarchy-help în Discord. Și dacă toate acestea eșuează, poți reinstala configurațiile și pachetele implicite folosind `omarchy-reinstall`.

### De ce sunt unele aplicații atât de mari pe ecranul meu?

Omarchy presupune un ecran de înaltă rezoluție cu scalare 2x pentru aplicațiile GTK și X11, așa că setează `GDK_SCALE` la 2 până când alegi o scalare în panoul de afișare (`Super + Ctrl + D`). Dacă ești pe un ecran 1x și aplicațiile GTK sau X11 ies supradimensionate, alege 1x pentru el în panoul de afișare sau adaugă `hl.env("GDK_SCALE", "1")` în `~/.config/hypr/monitors.lua` (și apoi repornește orice aplicație care este supradimensionată). Vezi [manualul despre monitoare](33-monitors.md).

Pentru Spotify, poți folosi `Ctrl + Minus` pentru a micșora interfața (și `Ctrl + Plus` pentru a o mări).

### De ce au încetat toate combinațiile mele de taste cu Super să funcționeze?

Pe unele laptopuri ASUS ROG și TUF, `Fn + Super` este o combinație ușor de apăsat din greșeală care comută o blocare firmware a tastei Windows (gândită pentru gaming, ca să nu ieși dintr-un joc din greșeală). Nimic de pe ecran nu îți spune că s-a întâmplat. Cât timp blocarea este activă, Super nu emite absolut nimic — așa că fiecare combinație Omarchy care folosește Super pur și simplu încetează să funcționeze și pare că s-a stricat Hyprland.

Apasă `Fn + Super` o dată înainte să sapi prin `~/.config/hypr/`, iar dacă asta nu readuce Super, apasă din nou ca să nu lași blocarea activată. Aceasta nu este Fn-lock, care schimbă doar ce face rândul de taste F.

### Wi-Fi-ul, Bluetooth-ul, sunetul sau trackpadul meu tocmai au încetat să funcționeze

Înainte să repornești, încearcă să repornești subsistemul problematic separat. _Update > Hardware_ din meniul Omarchy are Wi-Fi, Bluetooth, Audio și Trackpad, iar reîncărcarea unuia dintre ele rezolvă majoritatea situațiilor de tipul „funcționa acum cinci minute” — un set de căști Bluetooth care nu vrea să se reconecteze, un trackpad care a murit după o suspendare, sunet care a dispărut când ai scos un monitor.

### De ce nu se aude nimic în difuzoarele mele externe?

Probabil pentru că nu sunt setate ca ieșire principală. Dă clic pe pictograma difuzorului din partea dreaptă a barei și se va deschide fereastra pop-up de volum, unde poți alege dispozitivul de ieșire (și poți regla și volumele per aplicație).

### Difuzoarele laptopului meu sună ciudat

Pe unele laptopuri, Omarchy aplică automat o reglare a difuzoarelor care corectează răspunsul în frecvență al difuzoarelor încorporate. `omarchy audio tuning status` îți spune dacă una este activă pe mașina ta, iar `omarchy audio tuning off` o dezactivează dacă preferi să auzi difuzoarele fără corecții.

### De ce nu mă pot autentifica sau folosi sudo cu parola mea?

Probabil ai tastat-o greșit de zece ori și ai fost blocat. Blocarea se ridică singură după două minute. Dacă nu poți aștepta și asta se întâmplă pe ecranul de blocare, poți apăsa `CTRL + ALT + F2` pentru a porni un TTY nou, unde te poți autentifica ca root, apoi rulezi `faillock --reset --user [your-username]`. Asta va reseta blocarea și ești gata.

### Parola mea este acceptată, dar revin la ecranul de autentificare

Un fișier de mediu al sesiunii stricat poate împiedica pornirea desktopului chiar și atunci când parola ta este corectă. Merită verificat în special după editarea `~/.config/uwsm/env.d/`.

Apasă `Ctrl + Alt + F2`, autentifică-te cu numele de utilizator și parola tale normale și inspectează jurnalul utilizatorului pentru pornirea curentă:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Caută o eroare care numește unul dintre fișierele tale de mediu, cum ar fi `bad substitution`, chiar înainte de un mesaj că marcajul de ieșire env nu a fost găsit. Mută acel fișier din `env.d` înainte să încerci să te autentifici din nou. De exemplu, dacă eroarea numește `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM sare peste un fișier cu o eroare de sintaxă, dar o eroare fatală care apare doar în timp ce fișierul rulează, cum ar fi `bad substitution`, poate totuși împiedica pornirea desktopului. O revenire la un snapshot de sistem nu repară aceste fișiere, deoarece `/home` nu este readus la o versiune anterioară.

Odată ce te poți autentifica, repară copia salvată înainte să o muți înapoi. `sh -n` detectează erorile de sintaxă fără să ruleze fișierul, dar nu poate detecta fiecare eroare care apare atunci când este sursat. Ține un terminal funcțional deschis în timp ce testezi modificările.

### De ce nu apar solicitările mele de autorizare 1Password pentru 1Password SSH Agent / CLI?

Asta se poate întâmpla din 2 motive:

Pentru ca solicitarea detaliată de aprobare să apară, Settings > Advanced > Use Hardware Acceleration trebuie să fie activat. _Notă: Acest lucru necesită o repornire pentru a începe să funcționeze._

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

Sau, dacă nu ai lansat 1Password de la pornire, solicitarea nu va apărea.
