# Dual Boot cu Windows

Poți instala Omarchy alături de Windows (sau de alt sistem de operare) pe aceeași unitate și poți alege între ele atunci când pornește computerul. Omarchy are nevoie doar de spațiu nealocat, pe care îl obții micșorând Windows. Partea cu Omarchy este criptată exact ca la o instalare pe întreaga unitate, cu LUKS, criptarea standard de disc din Linux.

Totul se rezumă la patru pași:

1. Dezactivează [BitLocker](#bitlocker) în Windows, dacă este activat.
2. [Creează spațiu](#making-space-on-windows) micșorând partiția Windows.
3. [Instalează Omarchy](#installing-omarchy) în spațiul liber.
4. [Alege sistemul de operare](#choosing-your-os-at-boot) la pornire.

Fă backup la tot ce nu-ți permiți să pierzi înainte să începi. Redimensionarea partițiilor este o operațiune de rutină, dar tot o intervenție chirurgicală pe unitatea ta rămâne.

## BitLocker

BitLocker este criptarea de disc din Windows, iar programul de instalare Omarchy se oprește dacă discul încă o folosește. Așa că dezactiveaz-o mai întâi:

1. În Windows, dezactivează BitLocker pentru fiecare unitate de pe acel disc din **Control Panel > BitLocker Drive Encryption** sau dezactivează **Settings > Privacy & security > Device encryption**.
2. Așteaptă până termină decriptarea înainte să micșorezi volumul.

Suspendarea BitLocker nu este suficientă aici. (Suspendarea este ceea ce faci înainte de [configurarea Secure Boot](49-security.md#windows-and-bitlocker), care este o altă treabă.)

![Setările Windows cu Device encryption dezactivat](images/dual-boot-7.webp)

## Crearea spațiului în Windows

1. Tastează `disk management` în meniul Start și selectează opțiunea **Create and format hard disk partitions**.

![Căutarea expresiei "disk management" în meniul Start din Windows](images/dual-boot-1.webp)

2. Fă clic dreapta pe partiția Windows și alege **Shrink Volume**.

![Clic dreapta pe partiția C: în Disk Management și alegerea opțiunii Shrink Volume](images/dual-boot-2.webp)

3. Introdu cantitatea cu care vrei să micșorezi volumul. Aceasta va fi dimensiunea viitoarei tale instalări Omarchy, inclusiv partiția ei de pornire.

![Dialogul de micșorare cu 51200 MB introduși drept cantitate de micșorat](images/dual-boot-3.webp)

Când ai terminat, ar trebui să vezi ceva de genul acesta, unde secțiunea de 50GB este locul în care va fi instalat Omarchy în acest exemplu.

![Disk Management afișând 50 GB de spațiu nealocat după partiția C:](images/dual-boot-4.webp)

## Instalarea Omarchy

Pornește de pe stickul USB Omarchy și parcurge programul de instalare ca în [Instalarea Omarchy](02-getting-started.md). Singura diferență apare după ce selectezi discul: ți se oferă opțiunea **Free space install**. Selecteaz-o pentru a împiedica programul de instalare să șteargă întregul disc.

![Programul de instalare cu "Free space install (alongside existing data)" selectat](images/dual-boot-5.webp)

Confirmă că totul arată bine și așteaptă să se termine instalarea, ca de obicei.

![Programul de instalare cerând confirmarea instalării Omarchy în cei 50 GB de spațiu liber](images/dual-boot-6.webp)

## Alegerea sistemului de operare la pornire

Modul în care alegi între Omarchy și Windows depinde de bootloaderul tău, micul program care pornește sistemul de operare. Rulează `omarchy boot backend` ca să vezi pe care îl ai:

| Ce afișează | Cum ajungi la Windows |
| --- | --- |
| `systemd-boot` | Windows apare singur în meniul de pornire. Dacă meniul nu apare, ține apăsat `Space` în timp ce pornește computerul. Dacă Windows nu este listat, alege în schimb Windows Boot Manager din meniul de pornire propriu al computerului. |
| `limine` | Rulează `limine-scan` ca să adaugi Windows în meniu. Apasă orice tastă imediat ce pornește Limine, ca să deschizi meniul. |

## Reactivarea BitLocker

Dacă reactivezi BitLocker mai târziu, pornește Windows din meniul de pornire propriu al computerului, nu din cel al Omarchy. Pornit din meniul Omarchy, Windows îți cere cheia de recuperare BitLocker.

Și dacă ulterior configurezi Secure Boot, [suspendă BitLocker](49-security.md#windows-and-bitlocker) înainte să o faci.

## Reinstalarea Windows

Dacă acest computer a fost livrat cu Windows, cheia lui de produs este stocată în firmware. Rulează `omarchy windows key` ca să o afișezi, pentru a putea activa Windows din nou dacă îl reinstalezi vreodată pe această mașină.
