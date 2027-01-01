# Instal·lar Omarchy

En un Mac amb Apple Silicon, la instal·lació es fa des de macOS, sense ISO ni memòria USB. Vés a [Omarchy per a Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

En altres màquines compatibles, Omarchy s'instal·la des d'una memòria USB en tan sols uns segons en les màquines modernes més ràpides i en no més de 30 segons fins i tot en un ordinador més antic. La instal·lació sempre està totalment xifrada, i una instal·lació de disc complet esborra la unitat seleccionada, així que assegura't de fer una còpia de seguretat abans de fer servir una unitat existent!

1. [Baixa la ISO d'Omarchy](https://omarchy.org/) per a la teva màquina (vés a [quina ISO](#which-iso) més avall).
2. Posa-la en una memòria USB. Fes servir [Rufus](https://rufus.ie/) a Windows, [balenaEtcher](https://etcher.balena.io/) a Mac, o [caligula](https://github.com/ifd3f/caligula) a Linux.
3. Desactiva **Secure Boot** a la configuració UEFI (la pantalla de firmware que els PC més antics anomenen BIOS), però deixa **TPM 2.0** activat. Omarchy és compatible amb Secure Boot, però la memòria USB en si encara no pot arrencar amb aquesta opció activada, així que [configura'l](49-security.md#secure-boot) un cop Omarchy estigui instal·lat.
4. Arrenca des de la memòria.
5. Respon les preguntes de configuració i confirma-les així:

   ![La taula de revisió de l'instal·lador amb les teves respostes, amb Yes i "No, change it" a sota](images/install-config.webp)

6. Selecciona una unitat per a la instal·lació, relaxa't i gaudeix de l'espectacle de la instal·lació.

   ![L'instal·lador informa que Omarchy s'ha instal·lat en 2.51 segons, amb un botó Reboot Now](images/install-done.webp)

Ara ja estàs a punt per a Omarchy!

Encara no estàs a punt per instal·lar-lo? Prem `Space` a la pantalla de benvinguda de l'instal·lador per provar l'escriptori complet d'Omarchy sense tocar els discos. El maquinari i els controladors de la teva màquina es configuren per a la sessió, així que pots provar el Wi-Fi, el so, els temes i les aplicacions de veritat.

### Quina ISO

Hi ha tres ISO, així que tria la que correspon a la teva màquina:

- **x86** per a PC amb un processador Intel o AMD.
- **ARM** per a NVIDIA DGX Spark, portàtils RTX Spark d'ASUS i Dell, i Raspberry Pi 4.
- **Snapdragon** per a portàtils amb un processador Qualcomm Snapdragon.

A la Xina continental, baixa les ISO de l'edició de la Xina des d'[omarchy.cn](https://omarchy.cn/) en comptes d'això.

### Disc complet o arrencada dual

L'instal·lador ofereix dos tipus d'instal·lació:

- Una **instal·lació de disc complet** ocupa tota la unitat i l'esborra.
- Una **instal·lació en espai lliure** posa Omarchy a l'espai no assignat d'una unitat. Així és com pots fer arrencada dual juntament amb Windows o un altre OS. Primer hauràs de desactivar BitLocker a Windows. Vés a [instal·lació amb arrencada dual](04-dual-boot-install.md).

### Fes servir un teclat amb cable o de 2.4ghz!

El xifratge de disc complet no et permetrà introduir la contrasenya des d'un teclat Bluetooth a l'arrencada, igual que no pots fer servir un teclat Bluetooth per entrar a la BIOS d'un PC. Necessitaràs un teclat que faci servir un dongle de 2.4ghz o un cable (que de totes maneres és molt millor per a la latència!). Personalment, m'encanta el [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instal·lació per a un altre propietari

Si estàs preparant una màquina per a una altra persona (un familiar, un empleat nou, un comprador), no hauries de respondre les preguntes personals en nom seu. Prem `Ctrl + C` a la primera pantalla de l'instal·lador (la de selecció de teclat), i Omarchy t'oferirà preparar la màquina per a un altre propietari.

El sistema s'instal·la de seguida, però tota la configuració personal (distribució del teclat, nom d'usuari, contrasenya) es posposa fins que la màquina arrenqui per primera vegada. La unitat continua xifrada, i la contrasenya que el nou propietari triï en aquesta primera arrencada també esdevindrà la contrasenya de xifratge.

Una màquina que ja has estat fent servir també es pot lliurar sense reinstal·lar-la. Vés a [restablir l'ordinador](49-security.md).

### Instal·lacions desateses

La ISO també es pot instal·lar completament sola, sense teclat i sense assistent, quan rep la seva configuració en una segona unitat. Aquesta és la manera de tractar Omarchy com una imatge base per a VM i flotes de màquines. Vés a [instal·lacions desateses](06-unattended-installs.md).

### Xifratge

No hi ha cap opció per instal·lar sense xifratge. És l'elecció segura i responsable per a qualsevol ordinador que es pugui perdre o robar. No vols que ningú amb accés al teu maquinari pugui accedir a les teves dades!

Per a una màquina que hagi d'arrencar sense ningú allà per escriure la contrasenya del disc, com una màquina remota o una que hagis lliurat a un agent, activa en canvi [Inici de sessió sense contrasenya](49-security.md#passwordless-login).

### Ajuda si t'encalles

Si t'encalles, normalment trobaràs algú disposat a ajudar-te al canal _#omarchy-help_ del [Discord de la comunitat](https://omarchy.org/discord).
