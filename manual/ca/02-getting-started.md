# Primers passos

Omarchy s'instal·la amb una ISO. Pots triar entre una instal·lació de disc complet, que ocupa tot el disc, o una instal·lació en espai lliure, que posa Omarchy a l'espai no assignat d'un disc — així és com fas dual boot juntament amb Windows o un altre sistema operatiu (consulta [instal·lació amb dual boot](50-dual-boot-install.md) — tingues en compte que abans hauràs de desactivar BitLocker a Windows). Sigui com sigui, la instal·lació sempre està xifrada completament, i l'opció de disc complet esborrarà el disc seleccionat, així que assegura't de fer una còpia de seguretat abans d'utilitzar-ne un d'existent!

En un Mac amb Apple Silicon, la instal·lació es fa des de macOS, sense ISO ni memòria USB. Consulta [Omarchy per a Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Descarrega la ISO d'Omarchy](https://omarchy.org/) primer, posa-la en una memòria USB (utilitza [Rufus](https://rufus.ie/) a Windows, [balenaEtcher](https://etcher.balena.io/) a Mac, o [caligula](https://github.com/ifd3f/caligula) a Linux), i arrenca des de la memòria.

Hi ha tres ISO, així que tria la del teu equip:

- **x86** per a PC amb un processador Intel o AMD.
- **ARM** per a NVIDIA DGX Spark, portàtils RTX Spark d'ASUS i Dell, i Raspberry Pi 4.
- **Snapdragon** per a portàtils amb un processador Qualcomm Snapdragon.

A la Xina continental, descarrega les ISO de l'edició de la Xina des de [omarchy.cn](https://omarchy.cn/) en lloc d'això.

Omarchy és compatible amb Secure Boot, i el [configures](48-security.md#secure-boot) un cop Omarchy estigui instal·lat. La memòria USB en si encara no pot arrencar amb això activat, així que desactiva **Secure Boot** a la configuració UEFI abans d'arrencar la memòria, però deixa **TPM 2.0** activat.

No estàs a punt per instal·lar? Prem `Space` a la pantalla de benvinguda de l'instal·lador per provar l'escriptori complet d'Omarchy sense tocar els teus discs. El maquinari i els controladors del teu equip es configuren per a la sessió, així que pots provar Wi-Fi, so, temes i aplicacions de veritat.

Després respon les preguntes de configuració i confirma-les així:

 ![install-config](images/install-config.webp)

Després selecciona un disc per a la instal·lació, i relaxa't i mira l'espectacle de la instal·lació. Es pot fer en menys d'un minut als equips moderns més ràpids, però no hauria de trigar més de 5 minuts ni tan sols en un ordinador més antic.

 ![install-done](images/install-done.webp)

Ara ja estàs a punt per a Omarchy!

### Fes servir un teclat amb cable o de 2.4ghz!

El xifratge de disc complet no et permetrà introduir la contrasenya des d'un teclat Bluetooth a l'inici. Igual que no pots fer servir un teclat Bluetooth per entrar a la BIOS d'un PC. Necessitaràs un teclat que utilitzi un dongle de 2.4ghz o un cable (que de tota manera és molt millor per a la latència!). Personalment, m'encanta el [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instal·lació per a un altre propietari

Si estàs configurant un equip per a una altra persona — un familiar, un nou empleat, un comprador — no hauries de respondre les preguntes personals en nom seu. Prem `Ctrl + C` a la primera pantalla de l'instal·lador (la selecció de teclat), i Omarchy t'oferirà preparar l'equip per a un altre propietari. El sistema s'instal·la immediatament, però tota la configuració personal — disposició del teclat, nom d'usuari, contrasenya — es posposa fins que l'equip arrenca per primera vegada. El disc continua xifrat, i la contrasenya que el nou propietari tria en aquella primera arrencada es converteix també en la contrasenya de xifratge. (Un equip que ja has estat utilitzant també es pot lliurar sense reinstal·lar-lo — consulta [restablir l'ordinador](48-security.md).)

### Instal·lacions desateses

La ISO també es pot instal·lar completament sola — sense teclat, sense assistent — quan rep la seva configuració en un segon disc. Aquesta és la manera de tractar Omarchy com una imatge base per a VM i equips de flota. Consulta [instal·lacions desateses](51-unattended-installs.md).

### Xifratge

Omarchy sempre s'instal·la amb xifratge. És l'opció segura i responsable per a qualsevol ordinador que es pugui perdre o robar. No vols que ningú amb accés al teu maquinari pugui obtenir les teves dades!

Per a un equip que ha d'arrencar sense ningú allà per escriure la contrasenya del disc, com un equip remot o un que has lliurat a un agent, activa en lloc d'això [Inici de sessió sense contrasenya](48-security.md#passwordless-login).

### Idioma

Omarchy parla 50 idiomes — el mateix conjunt que omarchy.org — i l'anglès és el predeterminat. Per canviar, obre el menú d'Omarchy i ves a _Configuració > Regió > Idioma_, o executa `omarchy language <code>` en un terminal (`omarchy language list` mostra els codis). El menú, l'escriptori i les notificacions pròpies d'Omarchy canvien d'idioma immediatament, i totes les aplicacions que obris després també ho segueixen. Les aplicacions que ja estaven obertes canvien un cop les reinicies.

Per mantenir l'idioma però escriure dates, hores, números, diners, unitats i mides de paper com ho fa una altra regió (anglès amb dates europees i un rellotge de 24 hores, per exemple), tria una regió a _Configuració > Regió > Formats_, on cada opció mostra un exemple, o executa `omarchy region formats <code>` (`omarchy region formats list` mostra els codis). _Igual que l'idioma_ torna als formats propis de l'idioma. Com un canvi d'idioma, arriba a les aplicacions que obres després.

Omarchy ve en dues edicions. L'edició de la Xina té els miralls de la Xina d'Omarchy, i aplicacions que funcionen a la Xina continental en lloc de les bloquejades, amb les seves dreceres de teclat; l'edició global és tota la resta. L'instal·lador tria l'edició de la Xina a partir d'una zona horària de la Xina continental. Per canviar, tria _Xina_ o _Global_ a _Configuració > Regió > Edició_, o executa `omarchy region set cn` o `omarchy region set global`. Afegeix les aplicacions i les dreceres de teclat de l'edició i actualitza el sistema des dels seus miralls immediatament; les eines de desenvolupament com npm, pip i Go segueixen després del proper reinici.

### Ajuda si et quedes encallat

Si et quedes encallat, normalment pots trobar algú disposat a ajudar al canal _#omarchy-help_ del [Discord de la comunitat](https://omarchy.org/discord).
