# Energia, suspensió i hibernació

Aquest capítol explica com la teva màquina estalvia energia: el perfil d'energia amb què funciona, la suspensió (repòs, amb la sessió conservada a la memòria) i la hibernació (la sessió desada al disc i la màquina apagada). La suspensió està activada per defecte. La hibernació es configura amb una sola ordre. Si alguna de les dues funciona malament al teu maquinari, la pots desactivar.

### Perfils d'energia

Un perfil d'energia equilibra el rendiment i la durada de la bateria. En un portàtil, Omarchy recorda el teu perfil per separat per a quan està connectat a la corrent i per a quan funciona amb bateria, i canvia entre l'un i l'altre quan el connectes i el desconnectes. De fàbrica, això vol dir rendiment amb CA i equilibrat amb bateria.

La manera més ràpida de canviar-lo és el panell d'energia de la barra superior (`Super + Ctrl + P`), que mostra els perfils que ofereix la teva màquina. Si el teu portàtil té una tecla de rendiment, els va recorrent cíclicament. Als portàtils compatibles també estableix un límit de càrrega, amb una càrrega completa fins al 100% per a quan viatges.

![El panell d'energia que mostra la càrrega de la bateria, la salut, un dia d'historial de la bateria i els tres perfils d'energia](images/power-panel.webp)

Des del terminal:

| Ordre | Què fa |
| --- | --- |
| `omarchy powerprofiles list` | Mostra els perfils que ofereix la teva màquina |
| `omarchy powerprofiles set autodetect power-saver` | Estableix el perfil per a l'estat en què et trobes actualment |
| `omarchy powerprofiles set battery power-saver` | Estableix el perfil per a un estat pel seu nom, sense desconnectar res |

Sigui el que sigui que triïs, és el que recuperaràs la propera vegada que estiguis en aquell estat.

En una màquina amb molt poca memòria, o en una que hagi de dedicar tot el que té a una sola tasca, pots executar Omarchy sense la barra superior, els panells i les animacions. Consulta [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Activar o desactivar la suspensió

La suspensió és al menú del sistema, a _System_ al menú d'Omarchy o amb `Super + Esc`. Tancar la tapa d'un portàtil amb bateria també el suspèn (consulta [monitors](34-monitors.md#extending-and-mirroring-laptop-displays) per saber què fa la tapa quan estàs connectat a la corrent).

Si la suspensió no funciona de manera fiable a la teva màquina, executa `omarchy toggle suspend` al terminal per amagar l'opció del menú del sistema. La mateixa ordre la torna a mostrar.

### Activar o desactivar la hibernació

La hibernació no es configura fins que no la demanes:

1. Assegura't que tens espai al disc. La hibernació crea un volum `/swap` a la unitat d'arrencada de la mida de la teva RAM, de manera que en una màquina de 32GB, sempre necessitaràs més de 32GB lliures per a això.
2. Executa `omarchy hibernation setup` al terminal.
3. Cerca l'opció d'hibernació al menú del sistema (_System_ o `Super + Esc`), i comprova si funciona de manera fiable al teu sistema.

Si no funciona, elimina-la de nou amb `omarchy hibernation remove`.

La hibernació funciona amb qualsevol dels dos carregadors d'arrencada (systemd-boot o Limine), però no mentre [Secure Boot](49-security.md#secure-boot) està activat, i no està disponible als Mac amb Apple Silicon.

### NVIDIA DGX Spark i altres màquines GB10

A les màquines NVIDIA GB10, com la DGX Spark i l'ASUS Ascent GX10, la suspensió i la hibernació estan desactivades, igual que a DGX OS de NVIDIA, perquè encara no s'ha demostrat que el repòs funcioni en aquell maquinari. El commutador de suspensió i la configuració de la hibernació no s'apliquen allà.

Per tornar a activar el repòs de totes maneres, elimina `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` amb `sudo rm`. Aleshores la suspensió torna al menú, i la hibernació es pot configurar com a les altres màquines. Si executes `sudo omarchy apply hardware --install-user "$USER"`, el fitxer es restaura.
