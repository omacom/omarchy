# Instalarea Omarchy

Pe un Mac cu Apple Silicon, instalezi direct din macOS, fără ISO sau stick USB. Vezi [Omarchy pentru Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Pe alte mașini acceptate, Omarchy se instalează de pe un stick USB în doar câteva secunde pe cele mai rapide mașini moderne și în cel mult 30 de secunde chiar și pe un computer mai vechi. Instalarea este întotdeauna complet criptată, iar o instalare pe disc complet șterge discul selectat, așa că asigură-te că faci o copie de rezervă înainte să folosești unul existent!

1. [Descarcă ISO-ul Omarchy](https://omarchy.org/) pentru mașina ta (vezi [care ISO](#which-iso) mai jos).
2. Pune-l pe un stick USB. Folosește [Rufus](https://rufus.ie/) pe Windows, [balenaEtcher](https://etcher.balena.io/) pe Mac sau [caligula](https://github.com/ifd3f/caligula) pe Linux.
3. Dezactivează **Secure Boot** în setările UEFI (ecranul de firmware pe care PC-urile mai vechi îl numesc BIOS), dar lasă **TPM 2.0** activat. Omarchy acceptă Secure Boot, dar stickul USB în sine nu poate porni încă cu el activat, așa că îl [configurezi](49-security.md#secure-boot) după ce Omarchy este instalat.
4. Pornește de pe stick.
5. Răspunde la întrebările de configurare și confirmă-le astfel:

   ![Tabelul de verificare al instalatorului cu răspunsurile tale, cu Da și „Nu, modifică-l” dedesubt](images/install-config.webp)

6. Selectează un disc pentru instalare și relaxează-te în timp ce urmărești spectacolul instalării.

   ![Instalatorul care raportează că Omarchy a fost instalat în 2.51 secunde, cu un buton Reboot Now](images/install-done.webp)

Acum ești gata de Omarchy!

Nu ești gata să instalezi? Apasă `Space` pe ecranul de bun venit al instalatorului ca să încerci întregul desktop Omarchy fără să-ți atingi discurile. Hardware-ul și driverele mașinii tale sunt configurate pentru sesiune, așa că poți testa Wi-Fi, sunetul, temele și aplicațiile pe bune.

### Care ISO

Există trei ISO-uri, așa că alege-l pe cel pentru mașina ta:

- **x86** pentru PC-uri cu procesor Intel sau AMD.
- **ARM** pentru NVIDIA DGX Spark, laptopuri RTX Spark de la ASUS și Dell și Raspberry Pi 4.
- **Snapdragon** pentru laptopuri cu procesor Qualcomm Snapdragon.

În China continentală, descarcă în schimb ISO-urile ediției pentru China de pe [omarchy.cn](https://omarchy.cn/).

### Disc complet sau dual boot

Instalatorul oferă două tipuri de instalare:

- O **instalare pe disc complet** preia întregul disc și îl șterge.
- O **instalare în spațiul liber** pune Omarchy în spațiul nealocat de pe un disc. Așa faci dual boot alături de Windows sau de alt sistem de operare. Mai întâi va trebui să dezactivezi BitLocker în Windows. Vezi [instalarea dual boot](04-dual-boot-install.md).

### Folosește o tastatură cu fir sau de 2.4ghz!

Criptarea întregului disc nu-ți va permite să introduci parola de la o tastatură Bluetooth la pornire, la fel cum nu poți folosi o tastatură Bluetooth ca să intri în BIOS pe un PC. Vei avea nevoie de o tastatură care folosește fie un dongle de 2.4ghz, fie un cablu (ceea ce e oricum mult mai bine pentru latență!). Personal, ador [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalarea pentru alt proprietar

Dacă pregătești o mașină pentru altcineva (un membru al familiei, un angajat nou, un cumpărător), nu ar trebui să răspunzi în locul lui la întrebările personale. Apasă `Ctrl + C` chiar pe primul ecran al instalatorului (selectarea tastaturii), iar Omarchy îți va propune în schimb să pregătească mașina pentru alt proprietar.

Sistemul se instalează imediat, dar toată configurarea personală (aspectul tastaturii, numele de utilizator, parola) este amânată până când mașina pornește pentru prima dată. Discul rămâne criptat, iar parola pe care noul proprietar o alege la acea primă pornire devine și parola de criptare.

O mașină pe care ai folosit-o deja poate fi predată și fără reinstalare. Vezi [resetarea computerului](49-security.md).

### Instalări nesupravegheate

ISO-ul se poate instala și complet singur, fără tastatură și fără asistent, atunci când primește configurația pe un al doilea disc. Așa tratezi Omarchy ca imagine de bază pentru VM-uri și flote de mașini. Vezi [instalări nesupravegheate](06-unattended-installs.md).

### Criptare

Nu există opțiunea de a instala fără criptare. Este alegerea sigură și responsabilă pentru orice computer care poate fi pierdut sau furat. Nu vrei ca oricine are acces la hardware-ul tău să-ți poată accesa datele!

Pentru o mașină care trebuie să pornească fără nimeni acolo care să tasteze parola discului, cum ar fi o mașină la distanță sau una pe care ai predat-o unui agent, activează în schimb [Autentificarea fără parolă](49-security.md#passwordless-login).

### Ajutor dacă te blochezi

Dacă te blochezi, de obicei poți găsi pe cineva dispus să te ajute în canalul _#omarchy-help_ de pe [Discordul comunității](https://omarchy.org/discord).
