# Instal·lar Omarchy

En un Mac amb Apple Silicon, s'instal·la des de macOS, sense ISO ni memòria USB. Vegeu [Omarchy per a Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

En altres màquines compatibles, Omarchy s'instal·la des d'una memòria USB en menys d'un minut en les màquines modernes més ràpides i en no més de 5 minuts fins i tot en un ordinador més antic. La instal·lació sempre està completament xifrada, i una instal·lació de disc complet esborra la unitat seleccionada, així que assegura't de fer una còpia de seguretat abans de fer servir una unitat existent!

1. [Descarrega la ISO d'Omarchy](https://omarchy.org/) per a la teva màquina (vegeu [quin ISO](#which-iso) més avall).
2. Posa-la en una memòria USB. Fes servir [Rufus](https://rufus.ie/) a Windows, [balenaEtcher](https://etcher.balena.io/) a Mac, o [caligula](https://github.com/ifd3f/caligula) a Linux.
3. Desactiva **Secure Boot** a la configuració UEFI (la pantalla de firmware que els PC més antics anomenen BIOS), però deixa **TPM 2.0** activat. Omarchy és compatible amb Secure Boot, però la memòria USB en si encara no pot arrencar amb això activat, així que [el configures](49-security.md#secure-boot) un cop Omarchy estigui instal·lat.
4. Arrenca des de la memòria.
5. Respon les preguntes de configuració i confirma-les així:

![La taula de revisió de l'instal·lador amb les teves respostes, amb Sí i "No, canvia-ho" a sota](images/install-config.webp)

6. Selecciona una unitat per a la instal·lació, relaxa't i mira com va l'espectacle de la instal·lació.

![L'instal·lador informa que Omarchy s'ha instal·lat en 2.51 segons, amb un botó Reinicia ara](images/install-done.webp)

Ara ja estàs a punt per a Omarchy!

No estàs a punt per instal·lar? Prem `Space` a la pantalla de benvinguda de l'instal·lador per provar l'escriptori complet d'Omarchy sense tocar els teus discs. El maquinari i els controladors de la teva màquina es configuren per a la sessió, així que pots provar Wi-Fi, so, temes i aplicacions de debò.

### Quin ISO

Hi ha tres ISO, així que tria la de la teva màquina:

- **x86** per a PC amb un processador Intel o AMD.
- **ARM** per a NVIDIA DGX Spark, portàtils RTX Spark d'ASUS i Dell, i Raspberry Pi 4.
- **Snapdragon** per a portàtils amb un processador Qualcomm Snapdragon.

A la Xina continental, descarrega les ISO de l'edició de la Xina des d'[omarchy.cn](https://omarchy.cn/) en lloc d'això.

### Disc complet o arrencada dual

L'instal·lador ofereix dos tipus d'instal·lació:

- Una **instal·lació de disc complet** s'apodera de tota la unitat i l'esborra.
- Una **instal·lació en espai lliure** posa Omarchy a l'espai no assignat d'una unitat. Així és com fas arrencada dual al costat de Windows o d'un altre OS. Primer hauràs de desactivar BitLocker a Windows. Vegeu [instal·lació amb arrencada dual](04-dual-boot-install.md).

### Fes servir un teclat amb cable o de 2.4ghz!

El xifratge de disc complet no et permetrà introduir la contrasenya des d'un teclat Bluetooth a l'arrencada, igual que no pots fer servir un teclat Bluetooth per entrar a la BIOS d'un PC. Necessitaràs un teclat que faci servir un dongle de 2.4ghz o un cable (que de totes maneres és molt millor per a la latència!). Personalment, m'encanta el [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instal·lar per a un altre propietari

Si estàs configurant una màquina per a algú altre (un familiar, un empleat nou, un comprador), no hauries de respondre les preguntes personals en nom seu. Prem `Ctrl + C` a la primera pantalla de l'instal·lador (la de selecció de teclat), i Omarchy s'oferirà a preparar la màquina per a un altre propietari.

El sistema s'instal·la de seguida, però tota la configuració personal (distribució de teclat, nom d'usuari, contrasenya) es posposa fins que la màquina arrenqui per primera vegada. La unitat continua xifrada, i la contrasenya que el nou propietari triï en aquesta primera arrencada esdevé també la contrasenya de xifratge.

Una màquina que ja has estat fent servir també es pot lliurar sense reinstal·lar. Vegeu [restablir l'ordinador](49-security.md).

### Instal·lacions desateses

La ISO també es pot instal·lar completament sola, sense teclat i sense assistent, quan rep la seva configuració en una segona unitat. Aquesta és la manera de tractar Omarchy com una imatge base per a VM i màquines d'una flota. Vegeu [instal·lacions desateses](06-unattended-installs.md).

### Xifratge

No hi ha cap opció per instal·lar sense xifratge. És l'elecció segura i responsable per a qualsevol ordinador que pugui perdre's o ser robat. No vols que ningú amb accés al teu maquinari pugui obtenir les teves dades!

Per a una màquina que ha d'arrencar sense ningú allà per escriure la contrasenya del disc, com una màquina remota o una que has lliurat a un agent, activa [Inici de sessió sense contrasenya](49-security.md#passwordless-login) en lloc d'això.

### Idioma

Omarchy parla 50 idiomes, el mateix conjunt que omarchy.org, i l'anglès és el predeterminat. Per canviar, obre el menú d'Omarchy i ves a _Configuració > Regió > Idioma_, o executa `omarchy language <code>` en un terminal (`omarchy language list` mostra els codis). El menú, l'escriptori i les notificacions pròpies d'Omarchy canvien d'idioma immediatament, i totes les aplicacions que obris després també ho segueixen. Les aplicacions que ja estaven obertes canvien un cop les reiniciïs.

![El menú d'Omarchy canviant entre anglès, català, grec, polonès i singalès](images/language-menu.webp)

Per mantenir l'idioma però escriure dates, hores, números, diners, unitats i mides de paper com ho fa una altra regió (anglès amb dates europees i un rellotge de 24 hores, per exemple), tria una regió a _Configuració > Regió > Formats_, on cada opció mostra un exemple, o executa `omarchy region formats <code>` (`omarchy region formats list` mostra els codis). _Igual que l'idioma_ torna als formats propis de l'idioma. Com amb un canvi d'idioma, arriba a les aplicacions que obris després.

Omarchy ve en dues edicions. L'edició de la Xina té els mirrors de la Xina d'Omarchy (els servidors des dels quals es descarreguen les actualitzacions), i aplicacions que funcionen a la Xina continental en lloc de les bloquejades, amb les seves dreceres de teclat. L'edició global és tota la resta. L'instal·lador tria l'edició de la Xina a partir d'un fus horari de la Xina continental.

Per canviar, tria _Xina_ o _Global_ a _Configuració > Regió > Edició_, o executa `omarchy region set cn` o `omarchy region set global`. Afegeix les aplicacions i dreceres de teclat de l'edició i actualitza el sistema des dels seus mirrors de seguida; les eines de desenvolupament com npm, pip i Go ho segueixen després del teu proper reinici.

### Ajuda si t'encalles

Si t'encalles, normalment pots trobar algú disposat a ajudar al canal _#omarchy-help_ del [Discord de la comunitat](https://omarchy.org/discord).
