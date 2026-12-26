# Actualitzacions

Una única entrada del menú manté tot actualitzat: _Actualitza > Omarchy_ al menú d'Omarchy (`Super + Space`), o `omarchy update` al terminal. Actualitza el mateix Omarchy i tots els paquets del sistema, i primer fa una [instantània](48-system-snapshots.md), de manera que una mala actualització mai no queda a més d'un reinici de distància de desfer-se.

Quan hi ha una nova versió disponible, apareix una icona d'una fletxa circular a la dreta del rellotge. Fes-hi clic i s'iniciarà el procés d'actualització.

![La icona d'actualització al costat del rellotge a la barra superior](images/update-available.webp)

### Què fa una actualització

El mateix Omarchy s'instal·la com a paquets normals de pacman (pacman és el gestor de paquets d'Arch) des del [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs). Una actualització:

1. Fa una instantània del sistema tal com és.
2. Instal·la [l'última versió d'Omarchy](https://github.com/omacom/omarchy/releases) i actualitza tots els paquets del sistema des de l'[Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror).
3. Executa les migracions pendents, els petits scripts que posen la teva configuració existent en línia amb la nova versió.
4. Actualitza els paquets de l'[AUR](https://aur.archlinux.org/), si n'has instal·lat cap.

### No actualitzis directament amb pacman o yay

Si ja coneixes Arch, potser tindràs la temptació d'executar simplement `pacman -Syu` o `yay -Syu` pel teu compte. Però llavors et perdries la instantània, les migracions i les actualitzacions de configuració que Omarchy executa juntament amb els nous paquets. Per això Omarchy atura una actualització directa del sistema i et dirigeix a `omarchy update`. (Si realment saps què fas, la protecció et dirà com ometre-la per a una única transacció.)

### Com revertir males actualitzacions

Si tens un problema després d'una actualització, restaura el sistema a la instantània feta just abans. Tria _Sistema > Instantànies_ al menú d'Omarchy, o mantén premuda `Space` mentre la màquina s'inicia, i tria la instantània anterior a l'actualització. En instal·lacions més antigues que arrenquen amb Limine, prem qualsevol tecla quan Limine s'inicia i tria-hi la instantània. Consulta les [instantànies del sistema](48-system-snapshots.md) per veure el procediment complet, inclòs què cal fer quan la màquina no s'inicia en absolut.

Si el que està trencat són els teus fitxers de configuració en lloc de l'actualització, consulta [restablir els valors per defecte](44-dotfiles.md#resetting-to-the-defaults).

### Actualitzacions de firmware

Els paquets no són l'única cosa que queda obsoleta. Molts portàtils i perifèrics distribueixen firmware de BIOS, SSD i dock a través del Linux Vendor Firmware Service, i _Actualitza > Firmware_ al menú d'Omarchy descarregarà i instal·larà tot el que el teu maquinari tingui pendent. Instal·la `fwupd` la primera vegada que l'executes. Bona part del firmware només es pot escriure durant un reinici, així que no t'estranyi que te'n demani un.

Quan hagis de canviar un ajustament a la mateixa BIOS, mantén premuda `Alt` al menú del sistema (`Super + Escape`) i _Reinicia_ es converteix en _Reinicia a la BIOS_, que reinicia directament a la configuració del firmware sense haver d'encertar la tecla adequada en arrencar. Des del terminal, és `omarchy system firmware`.

### Quatre canals

Un canal decideix com de fresques són les teves actualitzacions. La majoria de la gent hauria de quedar-se a stable.

| Canal | Què reps | Per a qui és |
| --- | --- | --- |
| stable | Les [versions oficials](https://github.com/omacom/omarchy/releases/), a més de l'[Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) stable, que va un mes per darrere dels últims paquets d'Arch perquè les noves incompatibilitats es detectin abans que et causin problemes | Per a tothom. Les noves instal·lacions comencen aquí (edge a Apple Silicon, on pots triar stable a _Actualitza > Canal_). |
| RC | La candidata a versió de la pròxima versió major, per a la validació final | Qualsevol que vulgui ajudar amb el poliment final. Vine a passar l'estona a #omarchy-release-candidates al Discord. |
| edge | Les últimes compilacions de desenvolupament d'Omarchy, i els últims paquets d'Arch tan bon punt estan disponibles | Gent amb experiència en Linux que sap com recuperar un sistema que té problemes i vol ajudar a detectar problemes aviat. |
| dev | Omarchy enllaçat directament a una còpia de treball git del codi font a `~/omarchy`, combinat amb els paquets edge | Usuaris experimentats de Linux que treballen directament en Omarchy i estan disposats a tolerar trencaments. |

Canvia de canal amb _Actualitza > Canal_ des del menú d'Omarchy, o `omarchy channel set <stable|rc|edge|dev>` al terminal, amb `omarchy channel current` per veure on ets.

### Canviar de nucli

El nucli és el cor de Linux, la part que parla amb el teu maquinari. Omarchy arrenca amb el seu propi nucli `linux-omarchy`, però en pots mantenir d'altres instal·lats al costat, com el nucli `linux` d'Arch de sèrie o una compilació experimental que estiguis provant.

Quan n'hi ha més d'un, _Actualitza > Kernel_ al menú d'Omarchy els llista amb una marca al costat del que arrenca per defecte. Tria'n un altre, introdueix la contrasenya una vegada, i arrencarà després del pròxim reinici. Els altres nuclis es queden al menú d'arrencada, així que encara en pots triar un a mà si el nou valor per defecte et dona problemes.

Al terminal:

- `omarchy kernel` mostra el valor per defecte actual.
- `omarchy kernel list` mostra què hi ha instal·lat.
- `omarchy kernel set <kernel>` fa el canvi.
