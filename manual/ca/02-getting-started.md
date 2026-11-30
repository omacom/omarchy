# Per començar

Omarchy s'instal·la amb una ISO. Pots triar entre una instal·lació de disc complet, que ocupa tota la unitat, o una instal·lació en espai lliure, que col·loca Omarchy a l'espai no assignat d'una unitat — així és com fas arrencada dual al costat de Windows o d'un altre OS (vés [instal·lació d'arrencada dual](50-dual-boot-install.md) — tingues en compte que abans hauràs de desactivar BitLocker a Windows). Sigui com sigui, la instal·lació té el xifratge complet per defecte, i l'opció de disc complet esborrarà la unitat seleccionada, així que assegura't de fer una còpia de seguretat abans de fer servir una unitat existent!

En un Mac amb Apple Silicon, la instal·lació es fa des de macOS, sense ISO ni memòria USB. Vés [Omarchy per a Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Descarrega la ISO d'Omarchy](https://omarchy.org/) primer, posa-la en una memòria USB (fes servir [Rufus](https://rufus.ie/) a Windows, [balenaEtcher](https://etcher.balena.io/) a Mac, o [caligula](https://github.com/ifd3f/caligula) a Linux), i arrenca des de la memòria.

_Has de desactivar Secure Boot i/o TPM a la BIOS. Has de desactivar-los per poder instal·lar Omarchy. Són esquemes de seguretat de Microsoft pensats per a Windows i per a distribucions Linux afiliades a Microsoft._

Després respon les preguntes de configuració i confirma-les així:

 ![install-config](images/install-config.webp)

Després selecciona una unitat per a la instal·lació, seu i gaudeix de l'espectacle de la instal·lació. Es pot fer en menys d'un minut als ordinadors moderns més ràpids, però no hauria de trigar més de 5 minuts ni en un ordinador més antic.

 ![install-done](images/install-done.webp)

Ara ja estàs a punt per a Omarchy!

### Fes servir un teclat amb cable o de 2.4ghz!

El xifratge complet del disc no et permetrà introduir la contrasenya des d'un teclat Bluetooth a l'arrencada. Igual que no pots fer servir un teclat Bluetooth per entrar a la BIOS d'un PC. Et caldrà un teclat que utilitzi un dongle de 2.4ghz o un cable (que, de totes maneres, és molt millor per a la latència!). Personalment, m'encanta el [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instal·lació per a un altre propietari

Si estàs preparant un ordinador per a algú altre — un familiar, un empleat nou, un comprador — no hauries de respondre les preguntes personals en nom seu. Prem `Ctrl + C` a la primera pantalla de l'instal·lador (la selecció del teclat), i Omarchy t'oferirà preparar l'ordinador per a un altre propietari. El sistema s'instal·la immediatament, però tota la configuració personal — disposició del teclat, nom d'usuari, contrasenya — s'ajorna fins que l'ordinador arrenca per primera vegada. La unitat continua xifrada per defecte, i la contrasenya que triï el nou propietari en aquesta primera arrencada també esdevé la contrasenya de xifratge. (Un ordinador que ja has estat fent servir també es pot lliurar sense reinstal·lar-lo — vés [restablir l'ordinador](48-security.md).)

### Instal·lacions desateses

La ISO també es pot instal·lar completament sola — sense teclat, sense assistent — quan rep la configuració en una segona unitat. Aquesta és la manera de tractar Omarchy com a imatge base per a VM i flotes d'ordinadors. Vés [instal·lacions desateses](51-unattended-installs.md).

### Xifratge

Omarchy sempre s'instal·la amb xifratge. És l'opció segura i responsable per a qualsevol ordinador que es pugui perdre o que puguin robar. No vols que algú amb accés al teu maquinari pugui accedir a les teves dades!

Per a un ordinador que ha d'arrencar sense ningú allà per escriure la contrasenya del disc, com un ordinador remot o un que has lliurat a un agent, activa en canvi [Inici de sessió sense contrasenya](48-security.md#passwordless-login).

### Idioma

Omarchy parla 50 idiomes — el mateix conjunt que omarchy.org — i l'anglès és el predeterminat. Per canviar-lo, obre el menú d'Omarchy i vés a _Setup > Region > Language_, o executa `omarchy language <code>` en un terminal (`omarchy language list` mostra els codis). El menú, l'escriptori i les notificacions pròpies d'Omarchy canvien d'idioma immediatament, i totes les aplicacions que obris després també. Les aplicacions que ja estaven obertes canvien quan les reinicies.

Per mantenir l'idioma però escriure dates, hores, nombres, diners, unitats i mides de paper com ho fa una altra regió (anglès amb dates europees i un rellotge de 24 hores, per exemple), tria una regió a _Setup > Region > Formats_, on cada opció mostra un exemple, o executa `omarchy region formats <code>` (`omarchy region formats list` mostra els codis). _Same as language_ torna als formats propis de l'idioma. Com un canvi d'idioma, s'aplica a les aplicacions que obris després.

### Ajuda si t'encalles

Si t'encalles, normalment pots trobar algú disposat a ajudar al canal _#omarchy-help_ del [Discord de la comunitat](https://omarchy.org/discord).
