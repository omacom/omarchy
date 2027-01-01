# Instantànies del sistema

Una instantània és una còpia desada del teu sistema a la qual pots tornar a arrencar quan alguna cosa es trenca. Omarchy en fa una automàticament abans de cada actualització, de manera que una mala actualització mai no és a més d'un reinici de poder-se desfer. Pots fer-ne una de teva en qualsevol moment amb `omarchy snapshot create`.

Una instantània cobreix el sistema, no els teus fitxers. Recupera el sistema de fitxers arrel, que és on viuen el sistema operatiu i els seus paquets, però no `/home`. Així que és la solució per a una actualització del sistema trencada, i no una manera de recuperar fitxers personals perduts. Per a aquests necessites una còpia de seguretat teva: vegeu [les instantànies no són còpies de seguretat](#snapshots-are-not-backups).

## Quin gestor d'arrencada tens?

El gestor d'arrencada és el petit programa que inicia Omarchy quan la màquina s'engega, i també és on es llisten les instantànies en arrencar. Omarchy en fa servir un de dos, i els passos difereixen. Executa `omarchy boot backend` per veure quin tens:

| El que imprimeix | El que tens | Es troba a |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Noves instal·lacions UEFI |
| `limine` | Limine | Instal·lacions més antigues, màquines BIOS i Macs amb Intel |

## Amb systemd-boot

1. **Arrenca la instantània.** Tria _System > Snapshots_ al menú d'Omarchy (`Super + Space`) i tria la instantània a la qual vols arrencar. La màquina hi reinicia una vegada. Si el sistema no arrenca prou per fer-ho, mantén premut `Space` mentre la màquina s'inicia per veure el menú d'arrencada, on cada instantània es llista de més nova a més antiga amb la seva versió d'Omarchy i la data.
2. **Prova-la.** Una instantània arrenca amb una capa temporal a sobre, així que la pots fer servir com de costum, però tot el que canviïs desapareixerà al proper reinici.
3. **Fes que sigui el teu sistema.** Fes clic a la notificació que apareix quan inicies sessió, tria _System > Snapshots > Restore This Snapshot_, o executa `omarchy snapshot restore`. La restauració es fa mentre la màquina es reinicia.

El sistema tal com era abans de la restauració es queda al menú d'arrencada com a _Before restore_, i `omarchy snapshot restore backup` el torna a posar.

Des del terminal:

| Ordre | Què fa |
| --- | --- |
| `omarchy snapshot list` | Llista les instantànies que pots arrencar |
| `omarchy snapshot boot 12` | Reinicia a la instantània 12 una vegada |
| `omarchy snapshot restore 12` | Fa que la instantània 12 sigui el sistema al proper reinici |
| `omarchy snapshot restore --cancel` | Canvia d'idea abans d'aquest reinici |

## Amb Limine

1. **Obre el menú d'arrencada.** Es manté ocult per defecte, així que prem qualsevol tecla tan bon punt s'iniciï Limine per fer-lo aparèixer.
2. **Arrenca la instantània.** Tria la instantània a la qual vols arrencar segons la data i la versió. La versió d'Omarchy en el moment de la instantània es mostra a l'extrem inferior esquerre.

   ![El menú d'arrencada de Limine amb una llista d'instantànies datades sota Omarchy](images/snapshots-bootloader.webp)

3. **Fes que sigui el teu sistema.** Un cop hagis iniciat sessió, apareix una notificació que et diu que ets en una instantània arrencable. Fes-hi clic per iniciar la restauració, o executa `omarchy snapshot restore`.

   ![Una notificació que diu que ets en una instantània i que l'has de restaurar abans de reiniciar](images/snapshots-restore.webp)

Una instal·lació amb Limine passa a systemd-boot quan executes _Setup > Security > Secure Boot_ (vegeu [Secure Boot](49-security.md#secure-boot)). Aquest pas no es pot desfer i elimina les instantànies fetes abans, així que assegura't abans que no en necessites cap.

## Què no toca una restauració

Com que `/home` no es reverteix, dues coses et poden sorprendre després d'una restauració:

- **El teu directori `~/.config` es manté tal com està.** Si tornes a una versió anterior d'una biblioteca o aplicació que desa els seus fitxers de configuració en un format més nou, ho hauràs de resoldre manualment.
- **El registre d'Omarchy de quines migracions s'han executat també es manté.** Viu al teu directori personal, així que les migracions que es van executar després que es fes la instantània continuen marcades com a fetes, encara que els canvis que van fer al sistema de fitxers arrel s'hagin revertit, i el proper `omarchy update` no les tornarà a executar. Així que si tornes a actualitzar després d'una restauració i encara falta alguna cosa que una actualització anterior havia configurat, aquest és probablement el motiu.

## Les instantànies no són còpies de seguretat

Les instantànies protegeixen el sistema, no la teva feina. No inclouen el teu directori personal, i viuen a la mateixa unitat que tota la resta, així que no poden recuperar un fitxer que hagis eliminat, i desapareixen si la unitat es fa malbé o et roben el portàtil. Omarchy no fa còpies de seguretat dels teus fitxers per tu. Has de triar una manera i configurar-la.

Les coses que val la pena conservar són totes al teu directori personal: els teus documents, imatges i projectes, la teva configuració a `~/.config`, i les teves claus a `~/.ssh`. Tres maneres fàcils de guardar-ne una segona còpia:

- **Sincronitza amb el núvol.** Instal·la Dropbox amb _Install > Service > Dropbox_ i guarda els teus documents a la seva carpeta. Vegeu [aplicacions i serveis comercials](22-commercial-apps-services.md).
- **Copia a una unitat externa.** Connecta-la i comprova on apareix a Files. Si es munta a `/run/media/$USER/Backup`, executa `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Les execucions posteriors copien els fitxers canviats i conserven els fitxers que hagis eliminat del portàtil. Fes servir una unitat xifrada si copies fitxers sensibles com ara claus SSH.
- **Copia a una altra màquina.** El mateix `rsync` funciona per SSH: `rsync -a ~/Work/ nas:Work/`. Per a una carpeta que vols que es repliqui contínuament mentre treballes, vegeu `rsw` a [funcions de l'intèrpret d'ordres](28-shell-functions.md).

El codi és més segur quan s'envia a un remot de git. Per saber quins fitxers de configuració són teus per conservar, vegeu [dotfiles](44-dotfiles.md).

Triïs la que triïs, una còpia de seguretat que va a la mateixa bossa que el portàtil només cobreix la meitat del que pot anar malament.
