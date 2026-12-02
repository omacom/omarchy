# Primers passos

Omarchy s'instal·la amb una ISO. Pots triar entre una instal·lació en disc complet, que ocupa tot el disc, o una instal·lació en espai lliure, que col·loca Omarchy en l'espai no assignat d'un disc — així és com fas una arrencada dual al costat de Windows o d'un altre sistema operatiu (consulta [instal·lació amb arrencada dual](50-dual-boot-install.md) — tingues en compte que abans hauràs de desactivar BitLocker a Windows). Sigui com sigui, la instal·lació activa per defecte el xifratge complet, i l'opció de disc complet esborrarà el disc seleccionat, així que assegura't de fer una còpia de seguretat abans d'utilitzar-ne un d'existent!

En un Mac amb Apple Silicon, fas la instal·lació des de macOS, sense ISO ni memòria USB. Consulta [Omarchy per a Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Descarrega la ISO d'Omarchy](https://omarchy.org/) primer, posa-la en una memòria USB (utilitza [Rufus](https://rufus.ie/) a Windows, [balenaEtcher](https://etcher.balena.io/) a Mac, o [caligula](https://github.com/ifd3f/caligula) a Linux), i arrenca des de la memòria.

_Has de desactivar Secure Boot i/o TPM a la BIOS. Has de desactivar-los per poder instal·lar Omarchy. Són esquemes de seguretat de Microsoft pensats per a Windows i per a distribucions de Linux afiliades a Microsoft._

Després respon a les preguntes de configuració i confirma-les així:

 ![install-config](images/install-config.webp)

Després selecciona un disc per a la instal·lació, relaxa't i mira com va el xou de la instal·lació. Es pot fer en menys d'un minut en les màquines modernes més ràpides, però no hauria de trigar més de 5 minuts ni tan sols en un ordinador més antic.

 ![install-done](images/install-done.webp)

Ara ja estàs a punt per a Omarchy!

### Fes servir un teclat amb cable o de 2.4ghz!

El xifratge de disc complet no et permetrà introduir la contrasenya amb un teclat Bluetooth a l'arrencada. Igual que no pots fer servir un teclat Bluetooth per entrar a la BIOS en un PC. Necessitaràs un teclat que utilitzi un dongle de 2.4ghz o un cable (que de totes maneres va molt millor per a la latència!). Personalment, m'encanta el [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instal·lació per a un altre propietari

Si estàs preparant una màquina per a una altra persona — un familiar, un empleat nou, un comprador — no hauries de respondre les preguntes personals en nom seu. Prem `Ctrl + C` a la primera pantalla de l'instal·lador (la selecció del teclat), i Omarchy s'oferirà a preparar la màquina per a un altre propietari. El sistema s'instal·la immediatament, però tota la configuració personal — disposició del teclat, nom d'usuari, contrasenya — es posposa fins que la màquina arrenqui per primera vegada. El disc continua xifrat, i la contrasenya que triï el nou propietari en aquesta primera arrencada també esdevé la contrasenya de xifratge. (Una màquina que ja has estat utilitzant també es pot lliurar sense reinstal·lar-la — consulta [restablir l'ordinador](48-security.md).)

### Instal·lacions desateses

La ISO també es pot instal·lar completament sola — sense teclat, sense assistent — quan rep la seva configuració en un segon disc. Aquesta és la manera de tractar Omarchy com una imatge base per a VMs i màquines de flota. Consulta [instal·lacions desateses](51-unattended-installs.md).

### Xifratge

Omarchy sempre s'instal·la amb xifratge. És l'opció segura i responsable per a qualsevol ordinador que es pugui perdre o robar. No vols que ningú que tingui accés al teu maquinari pugui obtenir les teves dades!

Per a una màquina que ha d'arrencar sense ningú allà per escriure la contrasenya del disc, com una màquina remota o una que has lliurat a un agent, activa en comptes [l'inici de sessió sense contrasenya](48-security.md#passwordless-login).

### Llengua

Omarchy parla 50 llengües — el mateix conjunt que omarchy.org — i l'anglès és la llengua per defecte. Per canviar-la, obre el menú d'Omarchy i ves a _Setup > Region > Language_, o executa `omarchy language <code>` en un terminal (`omarchy language list` mostra els codis). El menú, l'escriptori i les notificacions pròpies d'Omarchy canvien de llengua immediatament, i totes les aplicacions que obris després també ho fan. Les aplicacions que ja estaven obertes canvien quan les reinicies.

Per mantenir la llengua però escriure dates, hores, números, diners, unitats i mides de paper com ho fa una altra regió (anglès amb dates europees i un rellotge de 24 hores, per exemple), tria una regió a _Setup > Region > Formats_, on cada opció mostra un exemple, o executa `omarchy region formats <code>` (`omarchy region formats list` mostra els codis). _Same as language_ torna als formats propis de la llengua. Igual que un canvi de llengua, arriba a les aplicacions que obris després.

Omarchy té dues edicions. L'edició de la Xina té els miralls de la Xina d'Omarchy, i aplicacions que funcionen a la Xina continental en lloc de les bloquejades, amb les seves dreceres de teclat; l'edició global és tota la resta. L'instal·lador tria l'edició de la Xina a partir d'un fus horari de la Xina continental. Per canviar-la, tria _China_ o _Global_ a _Setup > Region > Edition_, o executa `omarchy region set cn` o `omarchy region set global`. Afegeix les aplicacions i les dreceres de teclat de l'edició i actualitza el sistema des dels seus miralls immediatament; les eines de desenvolupament com npm, pip i Go s'hi adapten després del següent reinici.

### Ajuda si et quedes encallat

Si et quedes encallat, normalment pots trobar algú disposat a ajudar en el canal _#omarchy-help_ de [el Discord de la comunitat](https://omarchy.org/discord).
