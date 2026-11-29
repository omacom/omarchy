# Primii pași

Omarchy se instalează folosind un ISO. Poți alege între o instalare pe întregul disc, care preia întregul disc, sau o instalare în spațiul liber, care pune Omarchy în spațiul nealocat de pe un disc — așa faci dual boot alături de Windows sau de alt sistem de operare (vezi [instalare dual boot](50-dual-boot-install.md) — reține că mai întâi va trebui să dezactivezi BitLocker în Windows). Oricum, instalarea folosește în mod implicit criptarea completă, iar opțiunea pentru întregul disc va șterge discul selectat, așa că asigură-te că faci o copie de rezervă înainte să folosești unul existent!

Pe un Mac cu Apple Silicon, instalezi din macOS, fără ISO sau stick USB. Vezi [Omarchy pentru Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Descarcă ISO-ul Omarchy](https://omarchy.org/) mai întâi, pune-l pe un stick USB (folosește [Rufus](https://rufus.ie/) pe Windows, [balenaEtcher](https://etcher.balena.io/) pe Mac sau [caligula](https://github.com/ifd3f/caligula) pe Linux) și pornește de pe stick.

_Trebuie să dezactivezi Secure Boot și/sau TPM în BIOS. Trebuie să le dezactivezi ca să poți instala Omarchy. Sunt scheme de securitate Microsoft gândite pentru Windows și pentru distribuțiile Linux afiliate Microsoft._

Apoi răspunde la întrebările de configurare și confirmă-le astfel:

 ![install-config](images/install-config.webp)

Apoi selectează un disc pentru instalarea ta și relaxează-te și urmărește spectacolul instalării. Se poate termina în mai puțin de un minut pe cele mai rapide mașini moderne, dar nu ar trebui să dureze mai mult de 5 minute nici pe un computer mai vechi.

 ![install-done](images/install-done.webp)

Acum ești gata pentru Omarchy!

### Folosește o tastatură cu fir sau de 2.4ghz!

Criptarea completă a discului nu îți va permite să introduci parola de la o tastatură Bluetooth la pornire. La fel cum nu poți folosi o tastatură Bluetooth ca să intri în BIOS pe un PC. Vei avea nevoie de o tastatură care fie folosește un dongle de 2.4ghz, fie un cablu (care oricum este mult mai plăcut pentru latență!). Personal, ador [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalare pentru alt proprietar

Dacă pregătești o mașină pentru altcineva — un membru al familiei, un angajat nou, un cumpărător — nu ar trebui să răspunzi în locul său la întrebările personale. Apasă `Ctrl + C` pe chiar primul ecran al programului de instalare (selectarea tastaturii), iar Omarchy se va oferi să pregătească mașina pentru alt proprietar. Sistemul se instalează imediat, dar toată configurarea personală — dispunerea tastaturii, numele de utilizator, parola — este amânată până când mașina pornește pentru prima dată. Discul este în continuare criptat în mod implicit, iar parola pe care noul proprietar o alege la acea primă pornire devine și parola de criptare. (O mașină pe care ai folosit-o deja poate fi predată și fără reinstalare — vezi [resetarea computerului](48-security.md).)

### Instalări nesupravegheate

ISO-ul poate instala și complet de unul singur — fără tastatură, fără asistent — atunci când îi este furnizată configurarea pe un al doilea disc. Acesta este modul în care tratezi Omarchy ca imagine de bază pentru VM-uri și mașini dintr-un parc de dispozitive. Vezi [instalări nesupravegheate](51-unattended-installs.md).

### Criptare

Omarchy se instalează întotdeauna cu criptare. Este alegerea sigură și responsabilă pentru orice computer care ar putea fi pierdut sau furat. Nu vrei ca oricine are acces la hardware-ul tău să poată ajunge la datele tale!

Pentru o mașină care trebuie să pornească fără nimeni acolo care să tasteze parola discului, cum ar fi o mașină la distanță sau una pe care ai încredințat-o unui agent, activează în schimb [Autentificare fără parolă](48-security.md#passwordless-login).

### Limbă

Omarchy vorbește 50 de limbi — același set ca omarchy.org — iar engleza este limba implicită. Pentru a o schimba, deschide meniul Omarchy și accesează _Setup > Region > Language_ sau rulează `omarchy language <code>` într-un terminal (`omarchy language list` afișează codurile). Meniul, desktopul și notificările proprii ale Omarchy își schimbă limba imediat, iar fiecare aplicație pe care o deschizi după aceea face la fel. Aplicațiile care erau deja deschise se schimbă după ce le repornești.

Pentru a păstra limba, dar a scrie datele, orele, numerele, banii, unitățile și dimensiunile hârtiei așa cum o face altă regiune (engleză cu date europene și ceas în format de 24 de ore, de exemplu), alege o regiune sub _Setup > Region > Formats_, unde fiecare alegere afișează un exemplu, sau rulează `omarchy region formats <code>` (`omarchy region formats list` afișează codurile). _Same as language_ revine la formatele proprii ale limbii. La fel ca o schimbare de limbă, aceasta afectează aplicațiile pe care le deschizi după aceea.

### Ajutor dacă te-ai blocat

Dacă te-ai blocat, de obicei poți găsi pe cineva dispus să te ajute în canalul _#omarchy-help_ de pe [Discordul comunității](https://omarchy.org/discord).
