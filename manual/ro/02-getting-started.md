# Primii pași

Omarchy se instalează folosind o imagine ISO. Poți alege între o instalare pe întregul disc, care preia complet unitatea, sau o instalare în spațiul liber, care pune Omarchy în spațiul nealocat de pe o unitate — așa faci dual boot alături de Windows sau de alt sistem de operare (vezi [instalare dual-boot](50-dual-boot-install.md) — reține că mai întâi va trebui să dezactivezi BitLocker în Windows). În ambele cazuri, instalarea folosește implicit criptarea completă, iar opțiunea pentru întregul disc va șterge unitatea selectată, așa că asigură-te că faci o copie de rezervă înainte să folosești una existentă!

Pe un Mac cu Apple Silicon, instalarea se face în schimb din macOS, fără imagine ISO sau stick USB. Vezi [Omarchy pentru Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Mai întâi [descarcă imaginea ISO Omarchy](https://omarchy.org/), pune-o pe un stick USB (folosește [Rufus](https://rufus.ie/) pe Windows, [balenaEtcher](https://etcher.balena.io/) pe Mac sau [caligula](https://github.com/ifd3f/caligula) pe Linux) și pornește de pe stick.

_Trebuie să dezactivezi Secure Boot și/sau TPM în BIOS. Trebuie să le dezactivezi ca să poți instala Omarchy. Sunt scheme de securitate Microsoft gândite pentru Windows și pentru distribuțiile Linux afiliate Microsoft._

Apoi răspunde la întrebările de configurare și confirmă-le astfel:

 ![install-config](images/install-config.webp)

Apoi selectează o unitate pentru instalare și relaxează-te în timp ce urmărești spectacolul instalării. Pe cele mai rapide mașini moderne se poate termina în mai puțin de un minut, dar nici pe un computer mai vechi nu ar trebui să dureze mai mult de 5 minute.

 ![install-done](images/install-done.webp)

Acum ești gata de Omarchy!

### Folosește o tastatură cu fir sau de 2.4ghz!

Criptarea completă a discului nu îți va permite să introduci parola de la o tastatură Bluetooth la pornire. La fel cum nu poți folosi o tastatură Bluetooth ca să intri în BIOS pe un PC. Vei avea nevoie de o tastatură care folosește fie un dongle de 2.4ghz, fie un cablu (care oricum este mult mai bun pentru latență!). Personal, ador [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalarea pentru alt proprietar

Dacă pregătești o mașină pentru altcineva — un membru al familiei, un angajat nou, un cumpărător — nu ar trebui să răspunzi în locul lui la întrebările personale. Apasă `Ctrl + C` chiar pe primul ecran al programului de instalare (cel de selectare a tastaturii), iar Omarchy îți va propune în schimb să pregătească mașina pentru alt proprietar. Sistemul se instalează imediat, dar toată configurarea personală — dispunerea tastaturii, numele de utilizator, parola — este amânată până când mașina pornește pentru prima dată. Unitatea este în continuare criptată implicit, iar parola pe care noul proprietar o alege la acea primă pornire devine și parola de criptare. (O mașină pe care ai folosit-o deja poate fi predată și fără reinstalare — vezi [resetarea computerului](48-security.md).)

### Instalări nesupravegheate

Imaginea ISO se poate instala și complet singură — fără tastatură, fără asistent — atunci când primește configurația pe o a doua unitate. Așa tratezi Omarchy ca imagine de bază pentru VM-uri și pentru parcuri de mașini. Vezi [instalări nesupravegheate](51-unattended-installs.md).

### Criptare

Omarchy se instalează întotdeauna cu criptare. Este alegerea sigură și responsabilă pentru orice computer care poate fi pierdut sau furat. Nu vrei ca oricine are acces la hardware-ul tău să poată ajunge la datele tale!

Pentru o mașină care trebuie să pornească fără nimeni acolo care să tasteze parola discului, cum ar fi o mașină la distanță sau una pe care ai predat-o unui agent, activează în schimb [Autentificare fără parolă](48-security.md#passwordless-login).

### Limba

Omarchy vorbește 50 de limbi — același set ca omarchy.org — iar limba implicită este engleza. Ca să o schimbi, deschide meniul Omarchy și mergi la _Setup > Region > Language_ sau rulează `omarchy language <code>` într-un terminal (`omarchy language list` afișează codurile). Meniul, desktopul și notificările proprii Omarchy își schimbă limba imediat, iar fiecare aplicație pe care o deschizi după aceea face la fel. Aplicațiile care erau deja deschise se schimbă după ce le repornești.

Ca să păstrezi limba, dar să scrii datele, orele, numerele, banii, unitățile și dimensiunile hârtiei așa cum o face altă regiune (engleză cu date europene și ceas de 24 de ore, de exemplu), alege o regiune la _Setup > Region > Formats_, unde fiecare alegere arată un exemplu, sau rulează `omarchy region formats <code>` (`omarchy region formats list` afișează codurile). _Same as language_ revine la formatele proprii limbii. Ca și schimbarea limbii, se aplică aplicațiilor pe care le deschizi după aceea.

Omarchy vine în două ediții. Ediția China are oglinzile Omarchy din China și aplicații care funcționează în China continentală în locul celor blocate, cu scurtăturile lor; ediția globală este tot restul. Programul de instalare alege ediția China pe baza unui fus orar din China continentală. Ca să o schimbi, alege _China_ sau _Global_ la _Setup > Region > Edition_ sau rulează `omarchy region set cn` sau `omarchy region set global`. Adaugă imediat aplicațiile și scurtăturile ediției și actualizează sistemul din oglinzile ei; instrumentele pentru dezvoltatori, cum ar fi npm, pip și Go, urmează după următoarea repornire. Pe Apple Silicon, pachetele Asahi vin în continuare de pe GitHub, așa că actualizarea acolo necesită ca GitHub să fie accesibil.

### Ajutor dacă te blochezi

Dacă te blochezi, de obicei poți găsi pe cineva dispus să te ajute în canalul _#omarchy-help_ de pe [Discordul comunității](https://omarchy.org/discord).
