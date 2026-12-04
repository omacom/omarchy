# Instalare Dual Boot

Poți instala Omarchy pe o singură partiție alături de Windows sau de alte instalări.

Această metodă de instalare criptează totuși partiția cu LUKS, așa că, practic, nu diferă cu nimic de o instalare pe întregul disc și necesită pur și simplu spațiu liber disponibil pe disc.

## Crearea de spațiu în Windows

Pentru a instala alături de Windows, tastează `disk management` în meniul Start și selectează opțiunea **Creare și formatare partiții de hard disk**.

 ![dual-boot-1](images/dual-boot-1.webp)

Dacă Windows folosește BitLocker, [dezactivează-l](#bitlocker) mai întâi. Apoi fă clic dreapta pe partiție și alege **Micșorare volum**.

![dual-boot-2](images/dual-boot-2.webp)

 Introdu cantitatea cu care vrei să micșorezi volumul. Reține că aceasta va fi dimensiunea viitoarei tale instalări Omarchy, inclusiv partiția de boot.

 ![dual-boot-3](images/dual-boot-3.webp)

Când ai terminat, ar trebui să vezi ceva de genul acesta, unde secțiunea de 50GB este locul în care vom instala Omarchy în acest exemplu.

 ![dual-boot-4](images/dual-boot-4.webp)

## Instalarea Omarchy

Procesul de instalare pentru Omarchy este, practic, la fel ca cel normal. După ce îți selectezi discul, ți se va oferi opțiunea **Instalare în spațiul liber**. Selectează acea opțiune pentru a preveni ștergerea întregului disc.

 ![dual-boot-5](images/dual-boot-5.webp)

Confirmă că totul arată bine și așteaptă să se termine instalarea ca de obicei.
 ![dual-boot-6](images/dual-boot-6.webp)

## Alegerea sistemului de operare la pornire

Rulează `omarchy-boot-backend` pentru a vedea ce meniu de boot ai:

- **`systemd-boot`:** Windows apare singur în meniu. Dacă meniul nu apare, ține apăsat `Space` în timp ce pornește computerul. Dacă Windows nu este listat, alege în schimb Windows Boot Manager din meniul de boot propriu al computerului.
- **`limine`:** Rulează `limine-scan` pentru a adăuga Windows în meniu. Apasă orice tastă imediat ce pornește Limine pentru a deschide meniul.

## BitLocker

Programul de instalare se oprește dacă discul folosește încă BitLocker. În Windows, dezactivează BitLocker pentru fiecare unitate de pe acel disc din **Panou de control > Criptare unitate BitLocker** sau dezactivează **Setări > Confidențialitate și securitate > Criptare dispozitiv**. Așteaptă până se termină decriptarea înainte să micșorezi volumul. Suspendarea BitLocker nu este suficientă.

 ![dual-boot-7](images/dual-boot-7.webp)

Dacă reactivezi BitLocker mai târziu, pornește Windows din meniul de boot propriu al computerului, nu din cel al Omarchy. Pornit din meniul Omarchy, Windows îți cere cheia sa de recuperare BitLocker. Și [suspendă BitLocker](48-security.md#windows-and-bitlocker) înainte să configurezi Secure Boot.

## Reinstalarea Windows

Dacă acest computer a fost livrat cu Windows, cheia lui de produs este stocată în firmware. Rulează `omarchy windows key` ca s-o afișezi, astfel încât să poți activa Windows din nou dacă îl reinstalezi vreodată pe această mașină.
