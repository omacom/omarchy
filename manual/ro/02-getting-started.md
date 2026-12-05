# Primii pași

Omarchy se instalează folosind un ISO. Poți alege între o instalare pe întregul disc, care preia întreaga unitate, sau o instalare în spațiul liber, care pune Omarchy în spațiul nealocat de pe o unitate — așa faci dual boot alături de Windows sau de alt sistem de operare (vezi [instalare dual-boot](50-dual-boot-install.md) — reține că mai întâi va trebui să dezactivezi BitLocker în Windows). În ambele cazuri, instalarea este întotdeauna complet criptată, iar opțiunea pentru întregul disc va șterge unitatea selectată, așa că asigură-te că faci o copie de rezervă înainte să folosești una existentă!

Pe un Mac cu Apple Silicon, instalezi din macOS, fără ISO sau stick USB. Vezi [Omarchy pentru Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Mai întâi [descarcă ISO-ul Omarchy](https://omarchy.org/), pune-l pe un stick USB (folosește [Rufus](https://rufus.ie/) pe Windows, [balenaEtcher](https://etcher.balena.io/) pe Mac sau [caligula](https://github.com/ifd3f/caligula) pe Linux) și pornește de pe stick.

Există trei ISO-uri, așa că alege-l pe cel pentru mașina ta:

- **x86** pentru PC-uri cu procesor Intel sau AMD.
- **ARM** pentru NVIDIA DGX Spark, laptopuri RTX Spark de la ASUS și Dell și Raspberry Pi 4.
- **Snapdragon** pentru laptopuri cu procesor Qualcomm Snapdragon.

În China continentală, descarcă în schimb ISO-urile ediției pentru China de pe [omarchy.cn](https://omarchy.cn/).

Omarchy acceptă Secure Boot și îl [configurezi](48-security.md#secure-boot) după ce Omarchy este instalat. Stickul USB în sine nu poate porni încă cu el activat, așa că dezactivează **Secure Boot** în setările UEFI înainte să pornești de pe stick, dar lasă **TPM 2.0** activat.

Nu ești gata să instalezi? Apasă `Space` pe ecranul de bun venit al programului de instalare ca să încerci întregul desktop Omarchy fără să te atingi de discuri. Hardware-ul și driverele mașinii tale sunt configurate pentru sesiune, așa că poți testa Wi-Fi, sunetul, temele și aplicațiile pe bune.

Apoi răspunde la întrebările de configurare și confirmă-le așa:

 ![install-config](images/install-config.webp)

Apoi selectează o unitate pentru instalare și relaxează-te și privește spectacolul instalării. Se poate termina în mai puțin de un minut pe cele mai rapide mașini moderne, dar nu ar trebui să dureze mai mult de 5 minute nici măcar pe un computer mai vechi.

 ![install-done](images/install-done.webp)

Acum ești gata de Omarchy!

### Folosește o tastatură cu fir sau 2.4ghz!

Criptarea întregului disc nu îți va permite să introduci parola de la o tastatură Bluetooth la pornire. La fel cum nu poți folosi o tastatură Bluetooth ca să intri în BIOS pe un PC. Vei avea nevoie de o tastatură care folosește fie un dongle 2.4ghz, fie un cablu (ceea ce este oricum mult mai plăcut pentru latență!). Personal, ador [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalare pentru alt proprietar

Dacă pregătești o mașină pentru altcineva — un membru al familiei, un angajat nou, un cumpărător — nu ar trebui să răspunzi în locul lui la întrebările personale. Apasă `Ctrl + C` pe chiar primul ecran al programului de instalare (selectarea tastaturii), iar Omarchy se va oferi să pregătească mașina pentru alt proprietar. Sistemul se instalează imediat, dar toată configurarea personală — aspectul tastaturii, numele de utilizator, parola — este amânată până când mașina pornește pentru prima dată. Unitatea rămâne criptată, iar parola pe care noul proprietar o alege la acea primă pornire devine și parola de criptare. (O mașină pe care ai folosit-o deja poate fi predată și fără reinstalare — vezi [resetarea computerului](48-security.md).)

### Instalări nesupravegheate

ISO-ul se poate instala și complet singur — fără tastatură, fără asistent — atunci când primește configurația pe o a doua unitate. Așa tratezi Omarchy ca imagine de bază pentru VM-uri și pentru un parc de mașini. Vezi [instalări nesupravegheate](51-unattended-installs.md).

### Criptare

Omarchy se instalează întotdeauna cu criptare. Este alegerea sigură și responsabilă pentru orice computer care poate fi pierdut sau furat. Nu vrei ca oricine are acces la hardware-ul tău să poată ajunge la datele tale!

Pentru o mașină care trebuie să pornească fără nimeni acolo care să tasteze parola discului, cum ar fi o mașină la distanță sau una pe care ai predat-o unui agent, activează în schimb [Autentificare fără parolă](48-security.md#passwordless-login).

### Limbă

Omarchy vorbește 50 de limbi — același set ca omarchy.org — iar limba implicită este engleza. Ca să schimbi, deschide meniul Omarchy și mergi la _Configurare > Regiune > Limbă_ sau rulează `omarchy language <code>` într-un terminal (`omarchy language list` arată codurile). Meniul, desktopul și notificările proprii Omarchy își schimbă limba imediat, iar fiecare aplicație pe care o deschizi după aceea face la fel. Aplicațiile deja deschise se schimbă după ce le repornești.

Ca să păstrezi limba, dar să scrii datele, orele, numerele, banii, unitățile și dimensiunile hârtiei așa cum face altă regiune (engleză cu date europene și ceas de 24 de ore, să zicem), alege o regiune la _Configurare > Regiune > Formate_, unde fiecare alegere arată un exemplu, sau rulează `omarchy region formats <code>` (`omarchy region formats list` arată codurile). _La fel ca limba_ revine la formatele proprii ale limbii. Ca o schimbare de limbă, ajunge la aplicațiile pe care le deschizi după aceea.

Omarchy vine în două ediții. Ediția pentru China are oglinzile Omarchy pentru China și aplicații care funcționează în China continentală în locul celor blocate, cu scurtăturile lor de taste; ediția globală este tot restul. Programul de instalare alege ediția pentru China pe baza unui fus orar din China continentală. Ca să schimbi, alege _China_ sau _Global_ la _Configurare > Regiune > Ediție_ sau rulează `omarchy region set cn` sau `omarchy region set global`. Adaugă imediat aplicațiile și scurtăturile de taste ale ediției și actualizează sistemul de pe oglinzile ei; instrumentele pentru dezvoltatori, cum ar fi npm, pip și Go, urmează după următoarea repornire.

### Ajutor dacă te blochezi

Dacă te blochezi, de obicei poți găsi pe cineva dispus să ajute în canalul _#omarchy-help_ de pe [Discordul comunității](https://omarchy.org/discord).
