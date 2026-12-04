# Actualitzacions

Omarchy i els teus paquets es mantenen actualitzats mitjançant _Update > Omarchy_ al menú d'Omarchy (`Super + Space`).

El mateix Omarchy s'instal·la com a paquets normals de pacman des del [Repositori de paquets d'Omarchy](https://github.com/omacom-io/omarchy-pkgs), de manera que una actualització instal·la [l'última versió d'Omarchy](https://github.com/omacom/omarchy/releases), executa qualsevol migració pendent per deixar el teu sistema sincronitzat amb l'última versió i actualitza tots els paquets del sistema des de [l'Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) i l'[AUR](https://aur.archlinux.org/) (si has instal·lat cap paquet de l'AUR).

Quan es publiquin noves versions, apareixerà una icona de fletxa circular a la dreta del teu rellotge. Fes-hi clic i s'iniciarà el procés d'actualització.

![update-available](images/update-available.webp)

### Quatre canals

Omarchy s'actualitza mitjançant quatre canals: stable, RC, edge i dev. Les instal·lacions noves comencen al canal stable (edge a Apple Silicon, on pots triar stable a _Update > Channel_), que segueix les [versions oficials](https://github.com/omacom/omarchy/releases/), així com el [mirror stable d'Omarchy Arch](https://github.com/omacom-io/omarchy-mirror) que va un mes per darrere de l'última versió, perquè puguem detectar qualsevol incompatibilitat nova que requereixi canvis de configuració abans que causi problemes a la gent.

Però si vols ajudar a detectar aquests possibles problemes, pots fer servir el canal edge. Això farà que els teus paquets d'Omarchy segueixin les últimes compilacions de desenvolupament i et permetrà actualitzar als últims paquets d'Arch tan bon punt estiguin disponibles. Només ho hauries de fer si tens experiència amb Linux i saps com recuperar un sistema que té problemes.

Abans de qualsevol versió major nova, farem la validació final mitjançant el canal RC. Si t'interessa ajudar amb el poliment final, vine a passar l'estona a #omarchy-release-candidates al Discord.

Finalment, hi ha el canal dev, que enllaça Omarchy directament amb una còpia git del codi font a `~/omarchy`, combinada amb els paquets edge. Només hauries de fer servir aquest canal si ets un usuari experimentat de Linux, treballes directament a Omarchy i estàs disposat a tolerar que es trenquin coses.

Pots canviar entre canals mitjançant _Update > Channel_ des del menú d'Omarchy (o `omarchy channel set <stable|rc|edge|dev>` al terminal, amb `omarchy channel current` per veure on ets).

### Canviar de kernel

Omarchy arrenca amb el seu propi kernel `linux-omarchy`, però en pots mantenir d'altres instal·lats al costat, com el kernel `linux` estàndard d'Arch o una compilació experimental que estiguis provant. Quan n'hi ha més d'un, _Update > Kernel_ al menú d'Omarchy els enumera amb una marca al costat del que arrenca per defecte. Tria'n un altre, introdueix la teva contrasenya una vegada i arrencarà després del proper reinici. Els altres kernels es queden al menú d'arrencada, de manera que encara en pots triar un a mà si el nou per defecte et dona problemes. Al terminal, és `omarchy kernel` per veure el predeterminat actual, `omarchy kernel list` per veure què hi ha instal·lat i `omarchy kernel set <kernel>` per canviar-lo.

### Actualitzacions de firmware

Els teus paquets no són l'única cosa que queda obsoleta. Molts portàtils i perifèrics distribueixen firmware de BIOS, SSD i dock a través del Linux Vendor Firmware Service, i _Update > Firmware_ al menú d'Omarchy obtindrà i instal·larà tot el que el teu maquinari tingui pendent. Instal·la `fwupd` la primera vegada que l'executes. Bona part del firmware només es pot escriure durant un reinici, així que no t'estranyi que te'n demani un.

Quan hagis de canviar un ajust a la mateixa BIOS, mantén premut `Alt` al menú del sistema (`Super + Escape`) i _Reboot_ es convertirà en _Reboot to BIOS_, que reinicia directament a la configuració del firmware sense haver d'encertar la tecla correcta a l'arrencada. Des del terminal, és `omarchy system firmware`.

### Avís sobre les actualitzacions directes amb pacman/yay

Si ja coneixes Arch, potser tindràs la temptació d'executar simplement `pacman -Syu` o `yay -Syu` pel teu compte, però si ho fas, et saltaràs la snapshot, les migracions i les actualitzacions de configuració que Omarchy executa juntament amb els paquets nous. Per això Omarchy aturarà de fet una actualització directa del sistema i t'indicarà que facis servir `omarchy update` en lloc d'això. (Si realment saps què fas, la protecció et dirà com ometre-la per a una sola transacció.)

### Revertir actualitzacions problemàtiques

Si mai tens un problema després de fer una actualització, pots revertir el sistema a la snapshot presa abans de l'actualització. A les instal·lacions noves, tria _System > Snapshots_ al menú d'Omarchy, o mantén premut `Space` mentre la màquina s'inicia, i tria la snapshot d'abans de l'actualització. A les instal·lacions més antigues que arrenquen amb Limine, prem qualsevol tecla quan Limine s'iniciï i tria la snapshot allà. Consulta [snapshots del sistema](47-system-snapshots.md) per tornar a convertir una snapshot en el teu sistema.

![bootloader](images/bootloader.webp)

Si d'alguna manera els teus fitxers de configuració s'han corromput, també pots fer una reinstal·lació d'Omarchy mitjançant `omarchy reinstall` al terminal. Això reinstal·larà tots els paquets predeterminats d'Omarchy, et posarà a stable (edge a Apple Silicon) i baixarà de versió qualsevol paquet que sigui massa nou, i restablirà tots els fitxers de configuració. Tingues en compte que, en fer això, se sobreescriuran tots els canvis de configuració d'usuari que hagis fet als valors predeterminats d'Omarchy!
