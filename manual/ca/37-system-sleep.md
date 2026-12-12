# Energia, suspensió i hibernació

Aquest capítol explica com la teva màquina estalvia energia: el perfil d'energia amb què funciona, la suspensió (repòs, amb la sessió conservada a la memòria) i la hibernació (la sessió desada al disc i la màquina apagada). La suspensió està activada per defecte. La hibernació es configura amb una sola ordre. Si cap de les dues no funciona bé amb el teu maquinari, la pots desactivar.

### Perfils d'energia

Un perfil d'energia fa un compromís entre el rendiment i la durada de la bateria. En un portàtil, Omarchy recorda el teu perfil per separat quan estàs endollat i quan funciones amb bateria, i canvia entre l'un i l'altre quan endolles i desendolles. De fàbrica, això vol dir rendiment amb corrent altern i equilibrat amb bateria.

La manera més ràpida de canviar-lo és el tauler d'energia de la barra superior (`Super + Ctrl + P`), que enumera els perfils que ofereix la teva màquina. Als portàtils compatibles també estableix un límit de càrrega, amb una recàrrega fins al 100% per a quan viatges.

![El tauler d'energia que mostra la càrrega de la bateria, l'estat de salut, un dia d'historial de la bateria i els tres perfils d'energia](images/power-panel.webp)

Des del terminal:

| Command | What it does |
| --- | --- |
| `omarchy powerprofiles list` | Mostra els perfils que ofereix la teva màquina |
| `omarchy powerprofiles set autodetect power-saver` | Estableix el perfil per a l'estat en què et trobes actualment |
| `omarchy powerprofiles set battery power-saver` | Estableix el perfil per a un estat pel seu nom, sense desendollar res |

Trio el que triïs, és el que tindràs la propera vegada que estiguis en aquell estat.

En una màquina amb molt poca memòria, o una que ha de dedicar tot el que té a una sola tasca, pots executar Omarchy sense la barra superior, els taulers ni les animacions. Consulta [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Activar i desactivar la suspensió

La suspensió es troba al menú del sistema, a _System_ del menú d'Omarchy o amb `Super + Esc`. Tancar la tapa d'un portàtil amb bateria també el suspèn (consulta [monitors](34-monitors.md#extending-and-mirroring-laptop-displays) per saber què fa la tapa quan estàs endollat).

Si la suspensió no funciona de manera consistent a la teva màquina, executa `omarchy toggle suspend` al terminal per amagar l'opció del menú del sistema. La mateixa ordre la torna a mostrar.

### Activar i desactivar la hibernació

La hibernació no es configura fins que no la demanes:

1. Assegura't que tens espai lliure al disc. La hibernació crea un volum `/swap` a la unitat d'arrencada de la mida de la teva RAM, de manera que, en una màquina de 32GB, sempre necessitaràs 32GB+ lliures per a això.
2. Executa `omarchy hibernation setup` al terminal.
3. Cerca l'opció d'hibernació al menú del sistema (_System_ o `Super + Esc`) i comprova si funciona de manera consistent al teu sistema.

Si no funciona, torna-la a eliminar amb `omarchy hibernation remove`.

La hibernació funciona amb qualsevol dels dos carregadors d'arrencada (systemd-boot o Limine), però no mentre [Secure Boot](49-security.md#secure-boot) està activat, i no està disponible als Mac amb Apple Silicon.

### NVIDIA DGX Spark i altres màquines GB10

A les màquines NVIDIA GB10, com la DGX Spark i l'ASUS Ascent GX10, la suspensió i la hibernació estan desactivades, com al DGX OS de NVIDIA, perquè encara no s'ha demostrat que el mode de repòs funcioni en aquest maquinari. El commutador de suspensió i la configuració de la hibernació no s'hi apliquen.

Per tornar a activar el mode de repòs igualment, elimina `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` amb `sudo rm`. La suspensió tornarà llavors al menú, i la hibernació es podrà configurar com a les altres màquines. Executar `sudo omarchy apply hardware --install-user "$USER"` torna a posar el fitxer al seu lloc.
