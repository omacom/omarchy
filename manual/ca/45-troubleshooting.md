# Resolució de problemes

### He trencat el meu sistema amb una actualització!

Primer, prova de [revertir el sistema](47-system-snapshots.md) a la versió anterior a la teva actualització recent. Si això no funciona, fes servir `omarchy-debug` per compartir el teu problema a #omarchy-help del Discord. I si tot això falla, pots reinstal·lar les configuracions i els paquets per defecte amb `omarchy-reinstall`.

### Per què algunes aplicacions es veuen tan grans a la meva pantalla?

Omarchy assumeix una pantalla d'alta resolució 2x per a les aplicacions GTK i X11, així que estableix `GDK_SCALE` a 2 fins que triïs una escala al panell de pantalla (`Super + Ctrl + D`). Si ets en una pantalla 1x i les aplicacions GTK o X11 surten sobredimensionades, tria 1x per a ella al panell de pantalla, o afegeix `hl.env("GDK_SCALE", "1")` a `~/.config/hypr/monitors.lua` (i després reinicia qualsevol aplicació que sigui sobredimensionada). Consulta [el manual sobre monitors](33-monitors.md).

Per a Spotify, pots fer servir `Ctrl + Minus` per reduir la interfície (i `Ctrl + Plus` per fer-la més gran).

### Per què han deixat de funcionar totes les meves dreceres amb la tecla Super?

En alguns portàtils ASUS ROG i TUF, `Fn + Super` és una combinació fàcil de passar per alt que activa un bloqueig de la tecla Windows per microprogramari (pensat per a jocs, perquè no surtis d'un joc per accident). Res a la pantalla t'indica que ha passat. Mentre el bloqueig és actiu, Super no emet res de res — així que totes les dreceres d'Omarchy que fan servir Super simplement s'aturen, i sembla que Hyprland s'hagi trencat.

Prem `Fn + Super` una vegada abans d'endinsar-te a `~/.config/hypr/`, i si això no fa que Super torni, prem-la una altra vegada per no deixar el bloqueig activat. Això no és el bloqueig Fn, que només canvia el que fa la fila de tecles F.

### El meu Wi-Fi, Bluetooth, àudio o ratolí tàctil acaba de deixar de funcionar

Abans de reiniciar, prova de reiniciar només el subsistema problemàtic. _Update > Hardware_ al menú d'Omarchy té Wi-Fi, Bluetooth, Audio i Trackpad, i recarregar-ne un aclareix la majoria de situacions de «funcionava fa cinc minuts» — uns auriculars Bluetooth que no es volen reconnectar, un ratolí tàctil que ha deixat de funcionar després d'una suspensió, un so que ha desaparegut quan has desconnectat un monitor.

### Per què els meus altaveus externs no sonen?

Probablement perquè no estan establerts com a sortida principal. Fes clic a la icona de l'altaveu a la part dreta de la barra, i s'obrirà la finestra emergent de volum on podràs triar el dispositiu de sortida (i també barrejar els volums per aplicació).

### Els altaveus del meu portàtil sonen malament

En alguns portàtils, Omarchy aplica automàticament un ajust d'altaveus que corregeix la resposta en freqüència dels altaveus integrats. `omarchy audio tuning status` t'indica si n'hi ha un d'actiu a la teva màquina, i `omarchy audio tuning off` el desactiva si prefereixes sentir els altaveus sense processar.

### Per què no puc iniciar sessió ni fer servir sudo amb la meva contrasenya?

Probablement l'has escrit malament deu vegades i t'han bloquejat l'accés. El bloqueig s'esborra sol després de dos minuts. Si no pots esperar, i això passa a la pantalla de bloqueig, pots prémer `CTRL + ALT + F2` per iniciar un nou TTY on podràs iniciar sessió com a root, i després executar `faillock --reset --user [your-username]`. Això restablirà el bloqueig, i llestos.

### La meva contrasenya s'accepta, però torno a la pantalla d'inici de sessió

Un fitxer d'entorn de sessió trencat pot impedir que l'escriptori s'iniciï encara que la contrasenya sigui correcta. Això val especialment la pena comprovar-ho després d'editar `~/.config/uwsm/env.d/`.

Prem `Ctrl + Alt + F2`, inicia sessió amb el teu nom d'usuari i contrasenya habituals, i inspecciona el diari d'usuari de l'arrencada actual:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Cerca un error que anomeni un dels teus fitxers d'entorn, com ara `bad substitution`, just abans d'un missatge que indiqui que no s'ha trobat la marca de sortida d'entorn. Treu aquest fitxer d'`env.d` abans de provar d'iniciar sessió de nou. Per exemple, si l'error anomena `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM omet un fitxer amb un error de sintaxi, però un error fatal que només apareix mentre el fitxer s'executa, com ara `bad substitution`, encara pot impedir que l'escriptori s'iniciï. Una reversió a una instantània del sistema no repara aquests fitxers, perquè `/home` no es reverteix.

Un cop puguis iniciar sessió, arregla la còpia desada abans de tornar-la a posar. `sh -n` detecta errors de sintaxi sense executar el fitxer, però no pot detectar tots els errors que es produeixen quan se'n fa source. Mantén obert un terminal que funcioni mentre proves els canvis.

### Per què no apareixen les sol·licituds d'autorització de 1Password per a 1Password SSH Agent / CLI?

Això pot passar per 2 motius:

Perquè aparegui la sol·licitud d'aprovació completa, Settings > Advanced > Use Hardware Acceleration ha d'estar activat. _Nota: Això requereix un reinici per començar a funcionar._

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

O si no has obert 1Password des que has arrencat, la sol·licitud no apareixerà.
