# Actualizări

Omarchy și pachetele tale sunt menținute la zi prin _Actualizare > Omarchy_ în meniul Omarchy (`Super + Space`).

Omarchy în sine este instalat ca pachete pacman obișnuite din [Depozitul de pachete Omarchy](https://github.com/omacom-io/omarchy-pkgs), așa că o actualizare instalează [cea mai recentă versiune Omarchy](https://github.com/omacom/omarchy/releases), rulează orice migrări rămase pentru a-ți aduce sistemul în sincronizare cu cea mai recentă versiune și actualizează toate pachetele de sistem din [Oglinda Arch Omarchy](https://github.com/omacom-io/omarchy-mirror) și din [AUR](https://aur.archlinux.org/) (dacă ai instalat vreun pachet AUR).

Când sunt lansate versiuni noi, în dreapta ceasului va apărea o pictogramă cu o săgeată circulară. Fă clic pe ea și procesul de actualizare va începe.

![update-available](images/update-available.webp)

### Patru canale

Omarchy este actualizat pe patru canale: stable, RC, edge și dev. Instalațiile noi încep pe canalul stable (edge pe Apple Silicon, unde poți alege stable din _Actualizare > Canal_), care urmărește [versiunile oficiale](https://github.com/omacom/omarchy/releases/), precum și [oglinda Arch Omarchy stable](https://github.com/omacom-io/omarchy-mirror), care este cu o lună în urma celei mai recente versiuni, astfel încât să putem depista orice incompatibilități noi care necesită modificări de configurare înainte ca acestea să le creeze probleme oamenilor.

Dar dacă vrei să ajuți la depistarea acestor probleme potențiale, poți rula pe canalul edge. Astfel, pachetele tale Omarchy vor urmări cele mai recente versiuni de dezvoltare și îți vei putea face actualizarea la cele mai recente pachete Arch de îndată ce acestea devin disponibile. Ar trebui să faci asta doar dacă ai experiență cu Linux și știi cum să recuperezi un sistem care are probleme.

Înainte de orice lansare majoră nouă, vom face validarea finală folosind canalul RC. Dacă te interesează să ajuți la finisările finale, treci pe la #omarchy-release-candidates pe Discord.

În sfârșit, există canalul dev, care leagă Omarchy direct de o copie git a codului sursă din `~/omarchy`, combinată cu pachetele edge. Ar trebui să folosești acest canal doar dacă ești un utilizator Linux experimentat, lucrezi direct la Omarchy și ești dispus să tolerezi defecțiuni.

Poți comuta între canale folosind _Actualizare > Canal_ din meniul Omarchy (sau `omarchy channel set <stable|rc|edge|dev>` în terminal, cu `omarchy channel current` pentru a vedea unde te afli).

### Schimbarea kernelurilor

Omarchy pornește cu propriul kernel `linux-omarchy`, dar poți păstra altele instalate alături de el, cum ar fi kernelul Arch standard `linux` sau o versiune experimentală pe care o testezi. Când există mai multe, _Actualizare > Kernel_ în meniul Omarchy le afișează cu o bifă lângă cel care pornește în mod implicit. Alege altul, introdu parola o dată și acesta va porni după următoarea repornire. Celelalte kerneluri rămân în meniul de pornire, așa că poți alege în continuare unul manual dacă noua valoare implicită îți creează probleme. În terminal, este `omarchy kernel` pentru a vedea valoarea implicită curentă, `omarchy kernel list` pentru ce este instalat și `omarchy kernel set <kernel>` pentru a comuta.

### Actualizări de firmware

Pachetele tale nu sunt singurele care rămân în urmă. Multe laptopuri și periferice furnizează firmware pentru BIOS, SSD și dock prin Linux Vendor Firmware Service, iar _Actualizare > Firmware_ în meniul Omarchy va prelua și instala tot ce așteaptă pentru hardware-ul tău. La prima rulare instalează `fwupd`. Mult firmware poate fi scris doar în timpul unei reporniri, așa că nu te mira dacă ți se cere una.

Când trebuie să schimbi o setare în BIOS-ul propriu-zis, ține apăsat `Alt` în meniul de sistem (`Super + Escape`), iar _Repornire_ se transformă în _Repornire în BIOS_, care repornește direct în configurarea firmware-ului, fără să fie nevoie să prinzi tasta potrivită la pornire. Din terminal, este `omarchy system firmware`.

### Avertisment despre actualizările directe pacman/yay

Dacă ești deja familiarizat cu Arch, ai putea fi tentat să rulezi pur și simplu `pacman -Syu` sau `yay -Syu` pe cont propriu, dar dacă faci asta, vei rata instantaneul, migrările și actualizările de configurare pe care Omarchy le rulează împreună cu pachetele noi. De aceea Omarchy va opri de fapt o actualizare directă a sistemului și te va îndruma către `omarchy update`. (Dacă știi cu adevărat ce faci, protecția îți va spune cum să o ocolești pentru o singură tranzacție.)

### Revenirea după actualizări nereușite

Dacă ai vreodată o problemă după o actualizare, poți readuce sistemul la instantaneul făcut înainte de actualizare. Pe instalațiile noi, alege _Sistem > Instantanee_ în meniul Omarchy sau ține apăsat `Space` în timp ce mașina pornește și alege instantaneul de dinaintea actualizării. Pe instalațiile mai vechi care pornesc cu Limine, apasă orice tastă când pornește Limine și alege instantaneul de acolo. Vezi [instantanee de sistem](47-system-snapshots.md) pentru a face dintr-un instantaneu din nou sistemul tău.

![bootloader](images/bootloader.webp)

Dacă, în vreun fel, fișierele tale de configurare au fost corupte, poți efectua și o reinstalare Omarchy folosind `omarchy reinstall` în terminal. Aceasta va reinstala toate pachetele Omarchy implicite, te va trece pe stable (edge pe Apple Silicon) și va retrograda orice pachete care sunt prea noi și va reseta toate fișierele de configurare. Reține că toate modificările tale de utilizator asupra valorilor implicite Omarchy vor fi suprascrise dacă faci asta!
