# Instalare dual boot

Poți instala Omarchy pe o singură partiție alături de Windows sau de alte instalări.

Această metodă de instalare include în continuare criptarea LUKS pentru partiție în mod implicit, așa că, în practică, nu este cu nimic diferită de instalarea pe întregul disc și pur și simplu necesită spațiu liber disponibil pe disc.

## Eliberarea spațiului în Windows

Pentru a instala alături de Windows, tastează `disk management` în meniul de start și selectează opțiunea **Creare și formatare partiții de hard disk**.

 ![dual-boot-1](images/dual-boot-1.webp)

Dacă Windows folosește BitLocker, [dezactivează-l](#bitlocker) mai întâi. Apoi fă clic dreapta pe partiție și alege **Micșorare volum**.

![dual-boot-2](images/dual-boot-2.webp)

 Introdu cantitatea cu care dorești să micșorezi volumul. Reține că aceasta va fi dimensiunea viitoarei tale instalări Omarchy, inclusiv partiția de boot.

 ![dual-boot-3](images/dual-boot-3.webp)

Când ai terminat, ar trebui să vezi ceva asemănător, unde secțiunea de 50GB este locul în care vom instala Omarchy în acest exemplu.

 ![dual-boot-4](images/dual-boot-4.webp)

## Instalarea Omarchy

Procesul de instalare Omarchy este, în practică, același ca în mod normal. După ce îți selectezi discul, ți se va oferi opțiunea **Instalare în spațiul liber**. Selectează acea opțiune pentru a preveni ștergerea întregului disc.

 ![dual-boot-5](images/dual-boot-5.webp)

Confirmă că totul arată bine și așteaptă să se termine instalarea ca în mod normal.
 ![dual-boot-6](images/dual-boot-6.webp)

## Alegerea sistemului de operare la pornire

Rulează `omarchy-boot-backend` ca să vezi ce meniu de pornire ai:

- **`systemd-boot`:** Windows apare singur în meniu. Dacă meniul nu apare, ține apăsat `Space` în timp ce computerul pornește. Dacă Windows nu este în listă, alege în schimb Windows Boot Manager din meniul de pornire propriu al computerului tău.
- **`limine`:** Rulează `limine-scan` ca să adaugi Windows în meniu. Apasă orice tastă imediat ce pornește Limine ca să deschizi meniul.

## BitLocker

Programul de instalare se oprește dacă discul folosește încă BitLocker. În Windows, dezactivează BitLocker pentru fiecare unitate de pe acel disc din **Panou de control > Criptare unitate BitLocker** sau dezactivează **Setări > Confidențialitate și securitate > Criptare dispozitiv**. Așteaptă până se termină decriptarea înainte să micșorezi volumul. Suspendarea BitLocker nu este suficientă.

 ![dual-boot-7](images/dual-boot-7.webp)

Dacă reactivezi BitLocker mai târziu, [suspendă-l](48-security.md#windows-and-bitlocker) înainte să configurezi Secure Boot.

## Reinstalarea Windows

Dacă acest computer a fost livrat cu Windows, cheia lui de produs este stocată în firmware. Rulează `omarchy windows key` ca să o afișezi, pentru a putea activa din nou Windows dacă îl reinstalezi vreodată pe această mașină.
