# Primers passos

Omarchy s'instal·la mitjançant una ISO. Pots triar entre una instal·lació de disc complet, que ocupa tot el disc, o una instal·lació en espai lliure, que col·loca Omarchy a l'espai no assignat d'un disc — així és com fas l'arrencada dual juntament amb Windows o un altre sistema operatiu (consulta [instal·lació amb arrencada dual](50-dual-boot-install.md) — tingues en compte que abans hauràs de desactivar BitLocker a Windows). En qualsevol cas, la instal·lació utilitza per defecte el xifratge complet, i l'opció de disc complet esborrarà el disc seleccionat, així que assegura't de fer una còpia de seguretat abans d'utilitzar-ne un d'existent!

En un Mac amb Apple Silicon, s'instal·la des de macOS, sense ISO ni memòria USB. Consulta [Omarchy per a Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Descarrega primer la ISO d'Omarchy](https://omarchy.org/), posa-la en una memòria USB (utilitza [Rufus](https://rufus.ie/) a Windows, [balenaEtcher](https://etcher.balena.io/) a Mac, o [caligula](https://github.com/ifd3f/caligula) a Linux), i arrenca des de la memòria.

_Has de desactivar Secure Boot i/o TPM a la BIOS. Has de desactivar-los per poder instal·lar Omarchy. Són esquemes de seguretat de Microsoft pensats per a Windows i per a distribucions de Linux afiliades a Microsoft._

Llavors respon les preguntes de configuració i confirma-les així:

 ![install-config](images/install-config.webp)

Després selecciona un disc per a la instal·lació, relaxa't i mira l'espectacle de la instal·lació. Pot acabar-se en menys d'un minut en les màquines modernes més ràpides, però no hauria de trigar més de 5 minuts ni tan sols en un ordinador més antic.

 ![install-done](images/install-done.webp)

Ara ja estàs a punt per a Omarchy!

### Utilitza un teclat amb cable o de 2.4ghz!

El xifratge de disc complet no et permetrà introduir la contrasenya des d'un teclat Bluetooth a l'inici. Igual que no pots utilitzar un teclat Bluetooth per entrar a la BIOS en un PC. Necessitaràs un teclat que utilitzi un adaptador de 2.4ghz o un cable (que de totes maneres és molt millor per a la latència!). Personalment, m'encanta el [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instal·lar per a un altre propietari

Si estàs preparant una màquina per a una altra persona — un familiar, un empleat nou, un comprador — no hauries de respondre les preguntes personals en nom seu. Prem `Ctrl + C` a la primera pantalla de l'instal·lador (la de selecció del teclat), i Omarchy s'oferirà a preparar la màquina per a un altre propietari. El sistema s'instal·la immediatament, però tota la configuració personal — la disposició del teclat, el nom d'usuari, la contrasenya — es posposa fins que la màquina arrenca per primera vegada. El disc continua xifrat per defecte, i la contrasenya que el nou propietari tria en aquesta primera arrencada també es converteix en la contrasenya de xifratge. (Una màquina que ja has estat utilitzant també es pot lliurar sense reinstal·lar-la — consulta [restablir l'ordinador](48-security.md).)

### Instal·lacions desateses

La ISO també es pot instal·lar completament sola — sense teclat, sense assistent — quan se li lliura la configuració en un segon disc. Aquesta és la manera de tractar Omarchy com una imatge base per a VM i parcs de màquines. Consulta [instal·lacions desateses](51-unattended-installs.md).

### Xifratge

Omarchy sempre s'instal·la amb xifratge. És l'opció segura i responsable per a qualsevol ordinador que es pugui perdre o robar. No vols que ningú amb accés al teu maquinari pugui obtenir les teves dades!

Per a una màquina que ha d'arrencar sense ningú allà per escriure la contrasenya del disc, com una màquina remota o una que has lliurat a un agent, activa en canvi l'[inici de sessió sense contrasenya](48-security.md#passwordless-login).

### Idioma

Omarchy parla 50 idiomes — el mateix conjunt que omarchy.org — i l'anglès és el predeterminat. Per canviar-lo, obre el menú d'Omarchy i ves a _Configuració > Regió > Idioma_, o executa `omarchy language <code>` en un terminal (`omarchy language list` mostra els codis). El menú, l'escriptori i les notificacions pròpies d'Omarchy canvien d'idioma immediatament, i totes les aplicacions que obris després també ho fan. Les aplicacions que ja estaven obertes canvien quan les reinicies.

Per mantenir l'idioma però escriure les dates, les hores, els números, els diners, les unitats i les mides de paper com ho fa una altra regió (anglès amb dates europees i un rellotge de 24 hores, per exemple), tria una regió a _Configuració > Regió > Formats_, on cada opció mostra un exemple, o executa `omarchy region formats <code>` (`omarchy region formats list` mostra els codis). _Mateix que l'idioma_ torna als formats propis de l'idioma. Com un canvi d'idioma, arriba a les aplicacions que obris després.

Omarchy té dues edicions. L'edició de la Xina té els miralls de la Xina d'Omarchy, i aplicacions que funcionen a la Xina continental en lloc de les bloquejades, amb les seves dreceres de teclat; l'edició global és tota la resta. L'instal·lador tria l'edició de la Xina a partir d'una zona horària de la Xina continental. Per canviar-la, tria _Xina_ o _Global_ a _Configuració > Regió > Edició_, o executa `omarchy region set cn` o `omarchy region set global`. Afegeix les aplicacions i les dreceres de teclat de l'edició i actualitza el sistema des dels seus miralls immediatament; les eines de desenvolupament com npm, pip i Go segueixen després del teu proper reinici.

### Ajuda si et quedes encallat

Si et quedes encallat, normalment pots trobar algú disposat a ajudar al canal _#omarchy-help_ del [Discord de la comunitat](https://omarchy.org/discord).
