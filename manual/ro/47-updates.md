# Actualizări

Un singur element de meniu ține totul la zi: _Actualizare > Omarchy_ în meniul Omarchy (`Super + Space`) sau `omarchy update` în terminal. Actualizează Omarchy însuși și fiecare pachet de pe sistem și face mai întâi un [instantaneu](48-system-snapshots.md), așa că o actualizare nereușită nu este niciodată la mai mult de o repornire distanță de a fi anulată.

Când apare o versiune nouă, la dreapta ceasului apare o pictogramă cu o săgeată circulară. Dă clic pe ea și procesul de actualizare va porni.

![Pictograma de actualizare de lângă ceas, în bara de sus](images/update-available.webp)

### Ce face o actualizare

Omarchy însuși este instalat ca pachete pacman obișnuite (pacman este managerul de pachete al Arch) din [Depozitul de pachete Omarchy](https://github.com/omacom-io/omarchy-pkgs). O actualizare:

1. Face un instantaneu al sistemului așa cum este.
2. Instalează [cea mai recentă versiune Omarchy](https://github.com/omacom/omarchy/releases) și actualizează toate pachetele de sistem din [Oglinda Arch Omarchy](https://github.com/omacom-io/omarchy-mirror).
3. Rulează eventualele migrări aflate în așteptare, micile scripturi care îți aduc configurația existentă la nivelul noii versiuni.
4. Actualizează pachetele din [AUR](https://aur.archlinux.org/), dacă ai instalat vreunul.

### Nu actualiza direct cu pacman sau yay

Dacă ești deja familiarizat cu Arch, ai putea fi tentat să rulezi pur și simplu `pacman -Syu` sau `yay -Syu` pe cont propriu. Dar atunci ai rata instantaneul, migrările și actualizările de configurare pe care Omarchy le rulează împreună cu pachetele noi. De aceea Omarchy oprește o actualizare directă a sistemului și te îndrumă în schimb către `omarchy update`. (Dacă chiar știi ce faci, protecția îți va spune cum s-o ocolești pentru o singură tranzacție.)

### Revenirea la starea dinaintea actualizărilor nereușite

Dacă ai o problemă după o actualizare, readu sistemul la instantaneul făcut chiar înaintea ei. Alege _Sistem > Instantanee_ în meniul Omarchy sau ține apăsat `Space` în timp ce pornește computerul și alege instantaneul de dinaintea actualizării. Pe instalările mai vechi care pornesc cu Limine, apasă orice tastă când pornește Limine și alege instantaneul de acolo. Vezi [instantanee de sistem](48-system-snapshots.md) pentru procedura completă, inclusiv ce să faci când computerul nu pornește deloc.

Dacă fișierele tale de configurare sunt cele stricate, nu actualizarea, vezi [resetarea la valorile implicite](44-dotfiles.md#resetting-to-the-defaults).

### Actualizări de firmware

Nu doar pachetele tale rămân în urmă. Multe laptopuri și periferice furnizează firmware pentru BIOS, SSD și dock prin Linux Vendor Firmware Service, iar _Actualizare > Firmware_ în meniul Omarchy va prelua și instala tot ce așteaptă hardware-ul tău. Instalează `fwupd` prima dată când îl rulezi. Mult firmware poate fi scris doar în timpul unei reporniri, așa că nu te mira dacă ți se cere una.

Când trebuie să schimbi o setare chiar în BIOS, ține apăsat `Alt` în meniul de sistem (`Super + Escape`), iar _Reboot_ se transformă în _Reboot to BIOS_, care repornește direct în configurarea firmware-ului, fără să trebuiască să prinzi tasta potrivită la pornire. Din terminal, este `omarchy system firmware`.

### Patru canale

Un canal decide cât de proaspete sunt actualizările tale. Majoritatea oamenilor ar trebui să rămână pe stable.

| Canal | Ce primești | Pentru cine este |
| --- | --- | --- |
| stable | [Versiunile oficiale](https://github.com/omacom/omarchy/releases/), plus [oglinda Arch Omarchy stabilă](https://github.com/omacom-io/omarchy-mirror), care rămâne cu o lună în urma celor mai recente pachete Arch, astfel încât noile incompatibilități să fie prinse înainte să-ți creeze probleme | Toată lumea. Instalările noi încep aici (edge pe Apple Silicon, unde poți alege stable din _Actualizare > Canal_). |
| RC | Versiunea candidată pentru următoarea versiune majoră, pentru validarea finală | Oricine vrea să ajute la finisajele finale. Vino pe #omarchy-release-candidates pe Discord. |
| edge | Cele mai recente build-uri de dezvoltare Omarchy și cele mai recente pachete Arch, de îndată ce devin disponibile | Persoane cu experiență în Linux, care știu cum să recupereze un sistem care are probleme și vor să ajute la depistarea timpurie a problemelor. |
| dev | Omarchy legat direct de un checkout git al codului sursă din `~/omarchy`, combinat cu pachetele edge | Utilizatori Linux cu experiență care lucrează direct la Omarchy și sunt dispuși să tolereze stricăciuni. |

Comută între canale folosind _Actualizare > Canal_ din meniul Omarchy sau `omarchy channel set <stable|rc|edge|dev>` în terminal, cu `omarchy channel current` ca să vezi unde ești.

### Schimbarea nucleelor

Nucleul este inima Linuxului, partea care vorbește cu hardware-ul tău. Omarchy pornește cu propriul nucleu `linux-omarchy`, dar poți păstra altele instalate alături de el, cum ar fi nucleul standard Arch `linux` sau un build experimental pe care îl testezi.

Când există mai multe, _Actualizare > Kernel_ în meniul Omarchy le listează cu o bifă lângă cel care pornește implicit. Alege altul, introdu parola o dată și va porni după următoarea repornire. Celelalte nuclee rămân în meniul de pornire, așa că poți totuși alege unul manual dacă noul implicit îți creează probleme.

În terminal:

- `omarchy kernel` arată valoarea implicită curentă.
- `omarchy kernel list` arată ce este instalat.
- `omarchy kernel set <kernel>` comută.
