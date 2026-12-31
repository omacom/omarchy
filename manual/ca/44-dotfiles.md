# Fitxers de configuració (Dotfiles)

Gairebé tot a Omarchy s'estableix en fitxers de text pla, i canviar la teva configuració vol dir editar-ne un. A Linux s'anomenen dotfiles, perquè viuen en carpetes ocultes els noms de les quals comencen amb un punt. Hi ha dos llocs que has de conèixer:

- `~/.config` conté els teus fitxers, per als teus canvis. Les actualitzacions els deixen tranquils, excepte en la rara ocasió en què una actualització ha de restaurar una configuració al seu original, i aleshores la teva versió es conserva al costat com a fitxer `.bak.<timestamp>`.
- `/usr/share/omarchy` conté els valors per defecte propis d'Omarchy. No els editis: pertanyen al paquet d'Omarchy, de manera que els teus canvis simplement se sobreescriuran en la següent actualització. Per canviar un valor per defecte, substitueix-ne el valor a `~/.config`.

La manera més fàcil d'entrar-hi és el menú d'Omarchy (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Hardware > Input_ i _Setup > Config > [file]_ obren les configuracions clau al teu editor (Plain en les instal·lacions noves, Neovim en les màquines instal·lades abans de la 4.6; canvia-ho a _Setup > Defaults > Editor_). Quan edites un fitxer d'aquesta manera, tot el que cal reiniciar es reinicia per tu quan tanques l'editor.

### Els fitxers clau

| Fitxer                  | Finalitat              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | La configuració principal de Hyprland. Carrega els valors per defecte d'Omarchy més els teus fitxers de substitució de sota. [Més informació sobre les configuracions de Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Les teves pròpies dreceres de teclat i substitucions dels valors per defecte. |
| `~/.config/hypr/monitors.lua` | Configuracions de monitor que el panell de monitors no cobreix, com ara la rotació, modes addicionals o mantenir un monitor apagat. |
| `~/.config/hypr/input.lua` | Controla la disposició del teu teclat i les configuracions del ratolí i del trackpad. |
| `~/.config/hypr/looknfeel.lua` | Controla els buits, les vores, les animacions i la resta de l'aspecte. |
| `~/.config/hypr/autostart.lua` | Controla els processos addicionals que s'inicien amb la sessió. |
| `~/.config/omarchy/shell.json` | Controla el shell d'Omarchy: la posició de la barra, la disposició i els widgets, a més dels temps de l'estalvi de pantalla, el bloqueig i la inactivitat. |
| `~/.config/foot/foot.ini` | Controla el teu terminal (foot és el predeterminat). |
| `~/.XCompose` | Defineix els teus emoji d'accés ràpid i l'autocompletat de nom/correu electrònic. Assegura't d'executar `omarchy restart xcompose` després de fer canvis. |

Si acabes fent molts canvis per ajustar la teva pròpia configuració, és una bona idea fer una còpia de seguretat de tots aquests dotfiles. [Stow és una manera fantàstica de fer-ho](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Restablir els valors per defecte

Si fas un embolic amb la teva configuració, hi ha tres nivells per desfer-lo, de suau a dràstic:

| Què | Com | Què fa |
| --- | --- | --- |
| Una configuració | _Update > Config_ al menú d'Omarchy | Restableix la configuració que triïs al valor per defecte d'Omarchy |
| Totes les configuracions | `omarchy reinstall configs` | Restableix cada configuració al valor per defecte |
| Configuracions i paquets | `omarchy reinstall` | Reinstal·la tots els paquets per defecte d'Omarchy, et posa al canal stable (edge a Apple Silicon), rebaixa qualsevol paquet que sigui massa nou i restableix tots els fitxers de configuració |

Tots tres sobreescriuen els teus propis canvis a les configuracions que restableixen, així que copia primer tot el que vulguis conservar.

Si el problema va venir d'una actualització i no de les teves pròpies edicions, [torna a una instantània](48-system-snapshots.md).

### Canviar una drecera de teclat

Pots canviar gairebé tots els valors per defecte des de `~/.config`, com ara les dreceres de teclat per defecte. Edita `~/.config/hypr/bindings.lua` per, per exemple, substituir [Obsidian](https://obsidian.md/) per [Joplin](https://joplinapp.org/) (instal·la'l amb `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` elimina la vinculació existent abans d'afegir-ne la substituta. Accepta els mateixos arguments que `o.bind`, inclosos els auxiliars d'inici i les opcions de vinculació. Utilitza `o.bind` per afegir una vinculació, o `hl.unbind` per eliminar-ne una sense substituir-la.

### Iniciar les teves pròpies aplicacions amb la sessió

Si vols que alguna cosa s'executi cada vegada que inicies sessió, com ara un dimoni de sincronització, una aplicació de xat o el teu propi script, posa-ho a `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Això inicia l'ordre com a part de la sessió, de manera que es neteja correctament quan tornes a tancar sessió.

### Afegir les teves pròpies exportacions, funcions i àlies del shell

Omarchy inclou un munt d'àlies ergonòmics i funcions útils, però és molt habitual voler afegir-hi els teus propis. Afegeix àlies, funcions i exportacions a `~/.bashrc`. Aquest fitxer no se sobreescriurà amb les actualitzacions. Si vols canviar qualsevol dels valors per defecte d'Omarchy, també ho pots fer aquí amb seguretat.

### Establir variables d'entorn per a l'escriptori

Les variables que hauria de veure tot l'escriptori, incloses les aplicacions gràfiques, pertanyen als fitxers de `~/.config/uwsm/env.d/`. L'auxiliar de sessió d'Omarchy llegeix aquests fitxers de Bash abans d'iniciar Hyprland. Mantén obert un terminal que funcioni mentre els edites. Per desactivar una substitució, treu-la d'`env.d`. Consulta [recuperació de l'inici de sessió](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) si un canvi impedeix iniciar sessió.

### Afegir les teves pròpies entrades de menú

El menú d'Omarchy (`Super + Space`) es pot ampliar amb les teves pròpies files editant `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Les entrades s'identifiquen amb un id amb punts, i l'id és el que les col·loca a l'arbre, de manera que `personal` apareix al menú arrel i `personal.notes` apareix dins seu:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Reutilitza un id existent i substituiràs aquella fila en lloc d'afegir-ne una de nova. El fitxer inclou tots els camps disponibles documentats com a comentaris.

### Executar scripts en esdeveniments del sistema

Omarchy dispara hooks en un grapat de moments, i hi pots penjar els teus propis scripts. Viuen a `~/.config/omarchy/hooks/<event>.d/`, un directori per esdeveniment, i cada fitxer que hi ha allà que no acabi en `.sample` s'executa amb bash, com el teu usuari, quan es produeix l'esdeveniment:

| Esdeveniment | Quan s'executa |
| ----- | ------------ |
| `post-boot` | Just després que l'escriptori s'hagi iniciat |
| `post-update` | Prop del final d'`omarchy update`, després dels paquets, les migracions i els reinicis de serveis, abans que s'actualitzin les eines de mise |
| `pre-refresh-pacman` | Després que `omarchy refresh pacman` torni a sincronitzar la configuració de paquets, abans que actualitzi els paquets; un canvi de canal l'executa durant aquest mateix pas de refresc |
| `theme-set` | Després d'un canvi de tema (nom del tema a `$1`) |
| `font-set` | Després d'un canvi de font (nom de la font a `$1`) |
| `battery-low` | Quan la bateria és baixa (percentatge a `$1`) |

Cadascun d'aquests directoris ja conté un fitxer `.sample` que mostra la forma d'un hook. Treu el `.sample` del nom per posar-lo a treballar. Per instal·lar un script que has escrit en un altre lloc, utilitza `omarchy hook install post-boot ~/my-hook`, que el copia a dins i el fa executable.

Dues notes per als hooks de paquets:

- `pre-refresh-pacman` és on pertanyen els repositoris personalitzats o les línies `IgnorePkg`, ja que s'executa abans de la transacció de paquets.
- Un hook que utilitzi `sudo` no et tornarà a demanar la contrasenya: `post-update` s'executa mentre l'autorització sudo d'`omarchy update` encara és fresca, i `pre-refresh-pacman` s'executa just després que `omarchy refresh pacman` hagi utilitzat sudo ell mateix.

### Modificar el mateix Omarchy

Mira, aquest és el teu ordinador. Pots fer-hi el que vulguis. Però si insisteixes a canviar els fitxers interns d'Omarchy, no editis `/usr/share/omarchy`. Canvia en lloc d'això al canal dev mitjançant _Update > Channel > Dev_. Això enllaça Omarchy amb una còpia git del codi font a `~/omarchy`, que pots canviar tant com vulguis. Aquí no hi ha ningú per dir-te què has de fer!
