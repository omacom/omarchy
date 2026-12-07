# Instalarea Omarchy

Pe un Mac cu Apple Silicon, instalezi în schimb din macOS, fără ISO sau stick USB. Vezi [Omarchy pentru Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Pe alte mașini acceptate, Omarchy se instalează de pe un stick USB în mai puțin de un minut pe cele mai rapide mașini moderne și în cel mult 5 minute chiar și pe un computer mai vechi. Instalarea este întotdeauna complet criptată, iar o instalare pe întregul disc șterge unitatea selectată, așa că asigură-te că faci o copie de rezervă înainte să folosești una existentă!

1. [Descarcă ISO-ul Omarchy](https://omarchy.org/) pentru mașina ta (vezi [care ISO](#which-iso) mai jos).
2. Pune-l pe un stick USB. Folosește [Rufus](https://rufus.ie/) pe Windows, [balenaEtcher](https://etcher.balena.io/) pe Mac sau [caligula](https://github.com/ifd3f/caligula) pe Linux.
3. Dezactivează **Secure Boot** în setările UEFI (ecranul de firmware pe care PC-urile mai vechi îl numesc BIOS), dar lasă **TPM 2.0** activat. Omarchy acceptă Secure Boot, dar stickul USB în sine nu poate porni încă cu acesta activat, așa că îl [configurezi](49-security.md#secure-boot) după ce Omarchy este instalat.
4. Pornește de pe stick.
5. Răspunde la întrebările de configurare și confirmă-le astfel:

![Tabelul de verificare al programului de instalare cu răspunsurile tale, cu Yes și „No, change it” dedesubt](images/install-config.webp)

6. Selectează o unitate pentru instalarea ta și relaxează-te și urmărește spectacolul instalării.

![Programul de instalare raportând că Omarchy a fost instalat în 2.51 secunde, cu un buton Reboot Now](images/install-done.webp)

Acum ești gata de Omarchy!

Nu ești gata să instalezi? Apasă `Space` pe ecranul de bun venit al programului de instalare pentru a încerca întregul desktop Omarchy fără să îți atingi discurile. Hardware-ul și driverele mașinii tale sunt configurate pentru sesiune, așa că poți testa Wi-Fi, sunetul, temele și aplicațiile pe bune.

### Care ISO

Există trei ISO-uri, așa că alege-l pe cel pentru mașina ta:

- **x86** pentru PC-uri cu un procesor Intel sau AMD.
- **ARM** pentru NVIDIA DGX Spark, laptopurile RTX Spark de la ASUS și Dell și Raspberry Pi 4.
- **Snapdragon** pentru laptopuri cu un procesor Qualcomm Snapdragon.

În China continentală, descarcă în schimb ISO-urile ediției China de pe [omarchy.cn](https://omarchy.cn/).

### Disc întreg sau dual boot

Programul de instalare oferă două tipuri de instalare:

- O **instalare pe întregul disc** preia întreaga unitate și o șterge.
- O **instalare în spațiul liber** pune Omarchy în spațiul nealocat de pe o unitate. Așa faci dual boot alături de Windows sau de alt OS. Va trebui mai întâi să dezactivezi BitLocker în Windows. Vezi [instalarea dual-boot](04-dual-boot-install.md).

### Folosește o tastatură cu fir sau 2.4ghz!

Criptarea întregului disc nu îți va permite să introduci parola de la o tastatură Bluetooth la pornire, la fel cum nu poți folosi o tastatură Bluetooth pentru a intra în BIOS pe un PC. Vei avea nevoie de o tastatură care fie folosește un dongle 2.4ghz, fie un cablu (care oricum este mult mai plăcut pentru latență!). Personal, ador [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalarea pentru alt proprietar

Dacă configurezi o mașină pentru altcineva (un membru al familiei, un angajat nou, un cumpărător), nu ar trebui să răspunzi în locul lui la întrebările personale. Apasă `Ctrl + C` chiar pe primul ecran al programului de instalare (selectarea tastaturii), iar Omarchy îți va oferi în schimb să pregătească mașina pentru alt proprietar.

Sistemul se instalează imediat, dar toată configurarea personală (aspectul tastaturii, numele de utilizator, parola) este amânată până când mașina pornește pentru prima dată. Unitatea este în continuare criptată, iar parola pe care noul proprietar o alege la acea primă pornire devine și parola de criptare.

O mașină pe care ai folosit-o deja poate fi predată și fără o reinstalare. Vezi [resetarea computerului](49-security.md).

### Instalări nesupravegheate

ISO-ul se poate instala și complet singur, fără tastatură și fără asistent, atunci când îi este predată configurația pe o a doua unitate. Așa tratezi Omarchy ca pe o imagine de bază pentru VM-uri și mașini dintr-un parc de dispozitive. Vezi [instalări nesupravegheate](06-unattended-installs.md).

### Criptare

Nu există opțiunea de a instala fără criptare. Este alegerea sigură și responsabilă pentru orice computer care poate fi pierdut sau furat. Nu vrei ca oricine are acces la hardware-ul tău să poată ajunge la datele tale!

Pentru o mașină care trebuie să pornească fără nimeni acolo care să tasteze parola discului, cum ar fi o mașină la distanță sau una pe care ai predat-o unui agent, activează în schimb [autentificarea fără parolă](49-security.md#passwordless-login).

### Limbă

Omarchy vorbește 50 de limbi, același set ca omarchy.org, iar engleza este limba implicită. Pentru a o schimba, deschide meniul Omarchy și mergi la _Configurare > Regiune > Limbă_ sau rulează `omarchy language <code>` într-un terminal (`omarchy language list` afișează codurile). Meniul, desktopul și notificările proprii ale Omarchy își schimbă limba imediat, iar fiecare aplicație pe care o deschizi după aceea urmează și ea. Aplicațiile care erau deja deschise se schimbă odată ce le repornești.

![Meniul Omarchy comutând între engleză, catalană, greacă, poloneză și singhaleză](images/language-menu.webp)

Pentru a păstra limba, dar a scrie datele, orele, numerele, banii, unitățile și dimensiunile hârtiei așa cum se face în altă regiune (engleză cu date europene și ceas de 24 de ore, să zicem), alege o regiune la _Configurare > Regiune > Formate_, unde fiecare alegere arată un exemplu, sau rulează `omarchy region formats <code>` (`omarchy region formats list` afișează codurile). _La fel ca limba_ revine la formatele proprii ale limbii. La fel ca o schimbare de limbă, ajunge la aplicațiile pe care le deschizi după aceea.

Omarchy vine în două ediții. Ediția China are mirror-urile China ale Omarchy (serverele de pe care se descarcă actualizările) și aplicații care funcționează în China continentală în locul celor blocate, cu hotkeys-urile lor. Ediția globală este tot restul. Programul de instalare alege ediția China după un fus orar din China continentală.

Pentru a schimba, alege _China_ sau _Global_ la _Configurare > Regiune > Ediție_ sau rulează `omarchy region set cn` sau `omarchy region set global`. Adaugă imediat aplicațiile și hotkeys-urile ediției și actualizează sistemul de pe mirror-urile ei; instrumentele pentru dezvoltatori, cum ar fi npm, pip și Go, urmează după următoarea ta repornire.

### Ajutor dacă te blochezi

Dacă te blochezi, de obicei poți găsi pe cineva dispus să ajute pe canalul _#omarchy-help_ de pe [Discordul comunității](https://omarchy.org/discord).
