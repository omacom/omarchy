# Repòs del sistema

Omarchy activa la suspensió per defecte, i la hibernació un cop està configurada, però si tens problemes amb alguna de les dues a la teva màquina, les pots desactivar.

A les màquines NVIDIA GB10, com la DGX Spark i l'ASUS Ascent GX10, la suspensió i la hibernació estan desactivades, com també ho estan al DGX OS de NVIDIA, perquè encara no s'ha demostrat que el repòs funcioni en aquest maquinari. L'opció per activar/desactivar la suspensió i la configuració de la hibernació no s'hi apliquen. Per tornar a activar el repòs, elimina `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` amb `sudo rm`; llavors la suspensió tornarà al menú, i la hibernació es podrà configurar com a les altres màquines. Si executes `sudo omarchy apply hardware --install-user "$USER"` es tornarà a crear el fitxer.

### Perfils d'energia

En un portàtil, Omarchy recorda el teu perfil d'energia per separat per a quan està endollat i per a quan funciona amb bateria, i canvia entre els dos a mesura que l'endolles i el desendolles. De fàbrica, això vol dir rendiment amb AC i equilibrat amb bateria.

La manera més ràpida de canviar-lo és el panell d'energia de la barra superior (`Super + Ctrl + P`), que llista els perfils que ofereix la teva màquina. En portàtils compatibles també estableix un límit de càrrega, amb una càrrega fins al 100% per a quan viatges.

Pots veure què ofereix la teva màquina amb `omarchy powerprofiles list`, i establir el que vols per a l'estat en què et trobes actualment amb `omarchy powerprofiles set autodetect power-saver`. Per establir l'altre estat sense desendollar res, anomena'l directament: `omarchy powerprofiles set battery power-saver`. Sigui quin sigui el que triïs, serà el que recuperaràs la pròxima vegada que estiguis en aquest estat.

### Activar/desactivar la suspensió

Actives o desactives la suspensió executant `omarchy toggle suspend` des del terminal. Això només mostra/amaga l'opció a _Sistema_ (o `Super + Esc`), i així pots veure si funciona de manera consistent al teu sistema. Si no, la pots tornar a amagar amb la mateixa ordre.

### Activar/desactivar la hibernació

Configures la hibernació executant `omarchy hibernation setup` des del terminal (no està disponible als Mac amb Apple Silicon). La hibernació crea un subvolum /swap a la teva unitat d'arrencada de la mida de la teva assignació de RAM física, així que assegura't de tenir molt d'espai de sobres. En una màquina de 32GB, sempre necessitaràs 32GB+ lliures per a aquest volum. La hibernació funciona tant amb systemd-boot com amb Limine, però no mentre [Secure Boot](48-security.md#secure-boot) estigui activat.

Un cop configurada, veuràs l'opció d'hibernar a _Sistema_ (o `Super + Esc`), i així pots veure si funciona de manera consistent al teu sistema. Si no, la pots tornar a eliminar executant `omarchy hibernation remove`.
