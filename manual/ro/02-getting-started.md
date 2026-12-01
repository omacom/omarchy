# Primii pași

Omarchy se instalează folosind o imagine ISO. Poți alege între o instalare pe întregul disc, care preia întregul disc, sau o instalare în spațiul liber, care pune Omarchy în spațiul nealocat de pe un disc — așa faci dual boot alături de Windows sau de alt sistem de operare (vezi [instalarea dual-boot](50-dual-boot-install.md) — reține că mai întâi va trebui să dezactivezi BitLocker în Windows). Oricum, instalarea folosește implicit criptarea completă, iar opțiunea pentru întregul disc va șterge discul selectat, așa că asigură-te că faci o copie de rezervă înainte să folosești un disc existent!

Pe un Mac cu Apple Silicon, instalezi din macOS, fără imagine ISO sau stick USB. Vezi [Omarchy pentru Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Descarcă imaginea ISO Omarchy](https://omarchy.org/) mai întâi, pune-o pe un stick USB (folosește [Rufus](https://rufus.ie/) pe Windows, [balenaEtcher](https://etcher.balena.io/) pe Mac sau [caligula](https://github.com/ifd3f/caligula) pe Linux) și pornește de pe stick.

_Trebuie să dezactivezi Secure Boot și/sau TPM în BIOS. Trebuie să le dezactivezi ca să poți instala Omarchy. Sunt scheme de securitate Microsoft gândite pentru Windows și pentru distribuțiile Linux afiliate Microsoft._

Apoi răspunde la întrebările de configurare și confirmă-le astfel:

 ![install-config](images/install-config.webp)

Apoi selectează un disc pentru instalare, stai relaxat și urmărește spectacolul instalării. Se poate termina în mai puțin de un minut pe cele mai rapide mașini moderne, dar nu ar trebui să dureze mai mult de 5 minute nici pe un computer mai vechi.

 ![install-done](images/install-done.webp)

Acum ești gata pentru Omarchy!

### Folosește o tastatură cu fir sau 2.4ghz!

Criptarea completă a discului nu îți va permite să introduci parola de la o tastatură Bluetooth la pornire. La fel cum nu poți folosi o tastatură Bluetooth ca să intri în BIOS pe un PC. Vei avea nevoie de o tastatură care folosește fie un dongle 2.4ghz, fie un cablu (ceea ce oricum e mult mai bine pentru latență!). Personal, ador [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalarea pentru alt proprietar

Dacă pregătești o mașină pentru altcineva — un membru al familiei, un angajat nou, un cumpărător — nu ar trebui să răspunzi în locul lor la întrebările personale. Apasă `Ctrl + C` pe chiar primul ecran al programului de instalare (selectarea tastaturii), iar Omarchy îți va oferi să pregătească mașina pentru alt proprietar. Sistemul se instalează imediat, dar toată configurarea personală — dispunerea tastaturii, numele de utilizator, parola — este amânată până când mașina pornește pentru prima dată. Discul este în continuare criptat, iar parola pe care noul proprietar o alege la acea primă pornire devine și parola de criptare. (O mașină pe care ai folosit-o deja poate fi predată și fără reinstalare — vezi [resetarea computerului](48-security.md).)

### Instalări nesupravegheate

Imaginea ISO poate instala și complet singură — fără tastatură, fără asistent — atunci când primește configurația de pe un al doilea disc. Așa tratezi Omarchy ca imagine de bază pentru VM-uri și flote de mașini. Vezi [instalări nesupravegheate](51-unattended-installs.md).

### Criptare

Omarchy se instalează întotdeauna cu criptare. Este alegerea sigură și responsabilă pentru orice computer care poate fi pierdut sau furat. Nu vrei ca oricine are acces la hardware-ul tău să poată ajunge la datele tale!

Pentru o mașină care trebuie să pornească fără nimeni acolo care să tasteze parola discului, cum ar fi o mașină la distanță sau una pe care ai predat-o unui agent, activează în schimb [Autentificare fără parolă](48-security.md#passwordless-login).

### Limbă

Omarchy vorbește 50 de limbi — același set ca omarchy.org — iar engleza este limba implicită. Ca să schimbi, deschide meniul Omarchy și mergi la _Configurare > Regiune > Limbă_ sau rulează `omarchy language <code>` într-un terminal (`omarchy language list` arată codurile). Meniul, desktopul și notificările proprii Omarchy își schimbă limba imediat, iar fiecare aplicație pe care o deschizi după aceea face la fel. Aplicațiile care erau deja deschise se schimbă după ce le repornești.

Ca să păstrezi limba, dar să scrii datele, orele, numerele, banii, unitățile și dimensiunile hârtiei așa cum o face altă regiune (engleză cu date europene și ceas de 24 de ore, de exemplu), alege o regiune la _Configurare > Regiune > Formate_, unde fiecare alegere arată un exemplu, sau rulează `omarchy region formats <code>` (`omarchy region formats list` arată codurile). _Aceeași ca limba_ revine la formatele proprii limbii. La fel ca o schimbare de limbă, ajunge la aplicațiile pe care le deschizi după aceea.

Omarchy vine în două ediții. Ediția China are mirror-urile Omarchy pentru China și aplicații care funcționează în China continentală în locul celor blocate, cu scurtăturile lor de tastatură; ediția globală este tot restul. Programul de instalare alege ediția China după un fus orar din China continentală. Ca să schimbi, alege _China_ sau _Global_ la _Configurare > Regiune > Ediție_ sau rulează `omarchy region set cn` sau `omarchy region set global`. Adaugă imediat aplicațiile și scurtăturile de tastatură ale ediției și actualizează sistemul din mirror-urile ei; instrumentele pentru dezvoltatori, cum ar fi npm, pip și Go, urmează după următoarea repornire.

### Ajutor dacă te blochezi

Dacă te blochezi, de obicei poți găsi pe cineva dispus să ajute în canalul _#omarchy-help_ de pe [Discordul comunității](https://omarchy.org/discord).
