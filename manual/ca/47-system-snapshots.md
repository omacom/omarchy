# Instantànies del sistema

Creem instantànies automàticament a cada actualització d'Omarchy, però si vols crear-ne una de pròpia, pots utilitzar `omarchy-snapshot create`.

Com arrenques i restaures una instantània depèn del carregador d'arrencada amb què s'inicia la teva màquina. Les instal·lacions UEFI noves utilitzen systemd-boot; les instal·lacions més antigues, les màquines BIOS i els Macs amb Intel utilitzen Limine. `omarchy-boot-backend` et diu quin tens. Una instal·lació més antiga passa a systemd-boot quan executes _Setup > Security > Secure Boot_ (vegeu [Secure Boot](48-security.md#secure-boot)). Aquest pas no es pot desfer i elimina les instantànies fetes abans, així que assegura't primer que no en necessites cap.

## Amb systemd-boot

Tria _System > Snapshots_ al menú d'Omarchy i selecciona la instantània en què vols arrencar. La màquina hi reinicia una vegada. O mantén premut Space mentre la màquina s'inicia per veure el menú d'arrencada, on cada instantània apareix ordenada de la més nova a la més antiga amb la seva versió d'Omarchy i la data.

Una instantània arrenca amb una capa temporal a sobre, de manera que la pots utilitzar com de costum, però qualsevol canvi que hi facis desapareixerà al següent reinici. Per conservar-la, fes-ne el teu sistema: fes clic a la notificació que apareix quan inicies la sessió, tria _System > Snapshots > Restore This Snapshot_ o executa `omarchy-snapshot restore`. La restauració es duu a terme mentre la màquina es reinicia. El sistema tal com era abans roman al menú d'arrencada com a _Before restore_, i `omarchy-snapshot restore backup` el torna a posar.

Des del terminal:

- `omarchy-snapshot list` enumera les instantànies que pots arrencar;
- `omarchy-snapshot boot 12` reinicia a la instantània 12 una vegada;
- `omarchy-snapshot restore 12` fa de la instantània 12 el sistema al proper reinici, i `omarchy-snapshot restore --cancel` et fa canviar d'idea abans d'aquest reinici.

## Amb Limine

Per arrencar i restaurar una instantània, la selecciones des del carregador d'arrencada Limine. El menú d'arrencada roman ocult per defecte, així que prem qualsevol tecla tan bon punt Limine s'iniciï per mostrar-lo.

Des d'aquesta pantalla, tria la instantània en què vols arrencar segons la data i la versió. La versió d'Omarchy en el moment de la instantània es pot veure a la cantonada inferior esquerra.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Quan hi entris, apareixerà una notificació que t'avisarà que ets en una instantània arrencable i, si hi fas clic, iniciarà el procés de restauració. Alternativament, pots utilitzar `omarchy-snapshot restore`.

 ![snapshots-restore](images/snapshots-restore.webp)

## Què cobreix una restauració

Una restauració recupera el teu sistema de fitxers arrel, però no el teu `/home`. Així doncs, serveix per revertir una actualització del sistema espatllada, però no per recuperar fitxers personals perduts.

Això també significa que el teu directori `~/.config` es manté tal com és. Així que si tornes a una versió anterior d'una biblioteca o aplicació que emmagatzema fitxers de configuració en un format nou, hauràs de resoldre-ho manualment.

El mateix passa amb el registre propi d'Omarchy de quines migracions ja s'han executat: viu al teu directori personal, de manera que sobreviu a la restauració. Les migracions que es van executar després que es fes la instantània romanen marcades com a fetes, encara que els canvis que van fer al sistema de fitxers arrel s'hagin revertit, i la propera `omarchy update` no les tornarà a executar. Així que si actualitzes de nou després d'una restauració i encara falta alguna cosa que una actualització anterior havia configurat, aquest n'és el motiu probable.
