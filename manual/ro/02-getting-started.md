# Primii pași

Omarchy se instalează folosind un ISO. Poți alege între o instalare pe întregul disc, care preia întregul drive, sau o instalare în spațiul liber, care pune Omarchy în spațiul nealocat de pe un drive — așa faci dual boot alături de Windows sau de alt OS (vezi [instalare dual-boot](50-dual-boot-install.md) — reține că mai întâi va trebui să dezactivezi BitLocker în Windows). Oricum, instalarea folosește implicit criptare completă, iar opțiunea pentru întregul disc va șterge drive-ul selectat, așa că asigură-te că faci un backup înainte să folosești unul existent!

Pe un Mac cu Apple Silicon, instalezi din macOS, fără ISO sau stick USB. Vezi [Omarchy pentru Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Descarcă ISO-ul Omarchy](https://omarchy.org/) mai întâi, pune-l pe un stick USB (folosește [Rufus](https://rufus.ie/) pe Windows, [balenaEtcher](https://etcher.balena.io/) pe Mac sau [caligula](https://github.com/ifd3f/caligula) pe Linux) și pornește de pe stick.

_Trebuie să dezactivezi Secure Boot și/sau TPM în BIOS. Trebuie să le dezactivezi ca să poți instala Omarchy. Sunt scheme de securitate Microsoft gândite pentru Windows și pentru distribuțiile Linux afiliate Microsoft._

Apoi răspunde la întrebările de configurare și confirmă-le așa:

 ![install-config](images/install-config.webp)

Apoi selectează un drive pentru instalare și relaxează-te și urmărește spectacolul instalării. Se poate termina în mai puțin de un minut pe cele mai rapide mașini moderne, dar nu ar trebui să dureze mai mult de 5 minute nici măcar pe un computer mai vechi.

 ![install-done](images/install-done.webp)

Acum ești gata pentru Omarchy!

### Folosește o tastatură cu fir sau de 2.4ghz!

Criptarea completă a discului nu îți va permite să introduci parola de la o tastatură Bluetooth la pornire. La fel cum nu poți folosi o tastatură Bluetooth ca să intri în BIOS pe un PC. Vei avea nevoie de o tastatură care fie folosește un dongle de 2.4ghz, fie un cablu (care oricum e mult mai bun pentru latență!). Personal, ador [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalare pentru alt proprietar

Dacă pregătești o mașină pentru altcineva — un membru al familiei, un angajat nou, un cumpărător — nu ar trebui să răspunzi la întrebările personale în numele lor. Apasă `Ctrl + C` pe chiar primul ecran al programului de instalare (selectarea tastaturii), iar Omarchy va oferi să pregătească mașina pentru alt proprietar. Sistemul se instalează imediat, dar toată configurarea personală — dispunerea tastaturii, numele de utilizator, parola — este amânată până când mașina pornește pentru prima dată. Drive-ul este în continuare criptat implicit, iar parola pe care noul proprietar o alege la acea primă pornire devine și parola de criptare. (O mașină pe care ai folosit-o deja poate fi predată și fără reinstalare — vezi [resetarea computerului](48-security.md).)

### Instalări nesupravegheate

ISO-ul se poate instala și complet singur — fără tastatură, fără asistent — atunci când primește configurația pe un al doilea drive. Așa tratezi Omarchy ca imagine de bază pentru VM-uri și mașini dintr-un parc întreg. Vezi [instalări nesupravegheate](51-unattended-installs.md).

### Criptare

Omarchy se instalează întotdeauna cu criptare. Este alegerea sigură și responsabilă pentru orice computer care poate fi pierdut sau furat. Nu vrei ca oricine are acces la hardware-ul tău să poată ajunge la datele tale!

Pentru o mașină care trebuie să pornească fără nimeni acolo să tasteze parola discului, ca o mașină la distanță sau una pe care ai predat-o unui agent, activează în schimb [Autentificare fără parolă](48-security.md#passwordless-login).

### Limbă

Omarchy vorbește 50 de limbi — același set ca omarchy.org — iar engleza este implicită. Pentru a schimba, deschide meniul Omarchy și mergi la _Setup > Region > Language_, sau rulează `omarchy language <code>` într-un terminal (`omarchy language list` afișează codurile). Meniul, desktopul și notificările proprii Omarchy își schimbă limba imediat, iar fiecare aplicație pe care o deschizi după aceea face la fel. Aplicațiile care erau deja deschise se schimbă după ce le repornești.

Pentru a păstra limba, dar a scrie datele, orele, numerele, banii, unitățile și dimensiunile hârtiei așa cum o face altă regiune (engleză cu date europene și ceas de 24 de ore, să zicem), alege o regiune la _Setup > Region > Formats_, unde fiecare alegere arată un exemplu, sau rulează `omarchy region formats <code>` (`omarchy region formats list` afișează codurile). _Same as language_ revine la formatele proprii ale limbii. La fel ca schimbarea limbii, ajunge la aplicațiile pe care le deschizi după aceea.

Omarchy vine în două ediții. Ediția China are mirror-urile Omarchy din China și aplicații care funcționează în China continentală în locul celor blocate, cu scurtăturile lor de tastatură; ediția globală este tot restul. Programul de instalare alege ediția China pe baza unui fus orar din China continentală. Pentru a schimba, alege _China_ sau _Global_ la _Setup > Region > Edition_, sau rulează `omarchy region set cn` sau `omarchy region set global`. Adaugă imediat aplicațiile și scurtăturile ediției și actualizează sistemul de pe mirror-urile ei; instrumentele pentru dezvoltatori, cum ar fi npm, pip și Go, urmează după următoarea repornire.

### Ajutor dacă te blochezi

Dacă te blochezi, de obicei poți găsi pe cineva dispus să ajute în canalul _#omarchy-help_ de pe [Discordul comunității](https://omarchy.org/discord).
