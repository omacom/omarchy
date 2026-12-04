# Primii pași

Omarchy se instalează folosind un ISO. Poți alege între o instalare pe întreg discul, care preia întregul disc, sau o instalare în spațiul liber, care pune Omarchy în spațiul nealocat de pe un disc — așa pornești în dual boot alături de Windows sau de alt sistem de operare (vezi [instalarea dual-boot](50-dual-boot-install.md) — reține că mai întâi trebuie să dezactivezi BitLocker în Windows). Oricum, instalarea folosește în mod implicit criptarea completă, iar opțiunea pentru întreg discul va șterge discul selectat, așa că asigură-te că faci o copie de rezervă înainte să folosești unul existent!

Pe un Mac cu Apple Silicon, instalezi din macOS, fără ISO sau stick USB. Vezi [Omarchy pentru Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Descarcă imaginea ISO Omarchy](https://omarchy.org/) mai întâi, pune-o pe un stick USB (folosește [Rufus](https://rufus.ie/) pe Windows, [balenaEtcher](https://etcher.balena.io/) pe Mac sau [caligula](https://github.com/ifd3f/caligula) pe Linux) și pornește de pe stick.

Dezactivează **Secure Boot** în setările UEFI înainte să pornești de pe stickul USB, dar lasă **TPM 2.0** activat. Poți [configura Secure Boot](48-security.md#secure-boot) după ce Omarchy este instalat.

Apoi răspunde la întrebările de configurare și confirmă-le astfel:

 ![install-config](images/install-config.webp)

Apoi selectează un disc pentru instalare, așază-te confortabil și urmărește spectacolul instalării. Se poate termina în mai puțin de un minut pe cele mai rapide mașini moderne, dar nu ar trebui să dureze mai mult de 5 minute nici măcar pe un calculator mai vechi.

 ![install-done](images/install-done.webp)

Acum ești gata de Omarchy!

### Folosește o tastatură cu fir sau 2.4ghz!

Criptarea întregului disc nu îți va permite să introduci parola de la o tastatură Bluetooth la pornire. La fel cum nu poți folosi o tastatură Bluetooth ca să intri în BIOS pe un PC. Ai nevoie de o tastatură care folosește fie un dongle 2.4ghz, fie un cablu (ceea ce este oricum mult mai plăcut pentru latență!). Personal, ador [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalare pentru alt proprietar

Dacă pregătești o mașină pentru altcineva — un membru al familiei, un angajat nou, un cumpărător — nu ar trebui să răspunzi la întrebările personale în numele persoanei respective. Apasă `Ctrl + C` chiar pe primul ecran al programului de instalare (selectarea tastaturii), iar Omarchy îți va propune în schimb să pregătească mașina pentru alt proprietar. Sistemul se instalează imediat, dar întreaga configurare personală — dispunerea tastaturii, numele de utilizator, parola — este amânată până când mașina pornește pentru prima dată. Discul rămâne criptat, iar parola pe care noul proprietar o alege la acea primă pornire devine și parola de criptare. (O mașină pe care ai folosit-o deja poate fi predată și fără reinstalare — vezi [resetarea calculatorului](48-security.md).)

### Instalări nesupravegheate

ISO-ul poate instala și complet singur — fără tastatură, fără asistent — atunci când îi este furnizată configurația de pe un al doilea disc. Așa tratezi Omarchy ca imagine de bază pentru VM și mașini dintr-un întreg parc. Vezi [instalări nesupravegheate](51-unattended-installs.md).

### Criptare

Omarchy se instalează întotdeauna cu criptare. Este alegerea sigură și responsabilă pentru orice calculator care ar putea fi pierdut sau furat. Nu vrei ca oricine are acces la hardware-ul tău să îți poată accesa datele!

Pentru o mașină care trebuie să pornească fără nimeni acolo ca să tasteze parola discului, cum ar fi o mașină la distanță sau una pe care ai încredințat-o unui agent, activează în schimb [autentificarea fără parolă](48-security.md#passwordless-login).

### Limbă

Omarchy vorbește 50 de limbi — același set ca omarchy.org — iar engleza este limba implicită. Ca să o schimbi, deschide meniul Omarchy și mergi la _Configurare > Regiune > Limbă_ sau rulează `omarchy language <code>` într-un terminal (`omarchy language list` arată codurile). Meniul, desktopul și notificările proprii Omarchy își schimbă limba imediat, iar fiecare aplicație pe care o deschizi după aceea urmează și ea. Aplicațiile care erau deja deschise se schimbă după ce le repornești.

Ca să păstrezi limba, dar să scrii datele, orele, numerele, banii, unitățile și dimensiunile de hârtie așa cum face altă regiune (engleză cu date europene și ceas în format de 24 de ore, de exemplu), alege o regiune la _Configurare > Regiune > Formate_, unde fiecare alegere prezintă un exemplu, sau rulează `omarchy region formats <code>` (`omarchy region formats list` arată codurile). _La fel ca limba_ revine la formatele proprii ale limbii. Ca și la schimbarea limbii, se aplică aplicațiilor pe care le deschizi după aceea.

Omarchy este disponibil în două ediții. Ediția pentru China are mirror-urile Omarchy pentru China și aplicații care funcționează în China continentală în locul celor blocate, împreună cu tastele lor rapide; ediția globală este tot restul. Programul de instalare alege ediția pentru China pe baza unui fus orar din China continentală. Ca să o schimbi, alege _China_ sau _Global_ la _Configurare > Regiune > Ediție_ sau rulează `omarchy region set cn` ori `omarchy region set global`. Adaugă imediat aplicațiile și tastele rapide ale ediției și actualizează sistemul de pe mirror-urile acesteia; instrumentele pentru dezvoltatori, cum ar fi npm, pip și Go, urmează după următoarea ta repornire.

### Ajutor dacă te blochezi

Dacă te blochezi, de obicei poți găsi pe cineva dispus să te ajute pe canalul _#omarchy-help_ de pe [Discordul comunității](https://omarchy.org/discord).
