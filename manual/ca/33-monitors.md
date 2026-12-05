# Monitors

Omarchy llueix millor en una pantalla de classe retina amb capacitat 2x. Això és el que necessites per obtenir aquells tipus de lletra de programador nítids i agradables. És allò per a què gairebé tots els portàtils premium nous amb pantalles d'alta resolució estan optimitzats. És el que voldries utilitzar en un [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) de 27" 5K o un [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) de 32" 6K.

Omarchy deixa que Hyprland triï una escala per a cada monitor, de manera que una pantalla de menor densitat no es veu forçada a 2x. Si la tria no és del teu gust, per exemple en un 4K de 27" o 32", tria una escala fraccionària des del panell de pantalla de la barra superior (`Super + Ctrl + D`), o defineix el valor per defecte per a tots els monitors obrint `~/.config/hypr/monitors.lua` i canviant a la recomanació per a aquella combinació:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

Les aplicacions GTK i X11 són l'excepció: comencen dibuixades per a una pantalla 2x fins que tries una escala al panell de pantalla. Si utilitzes una pantalla de 1080p o 1440p i surten sobredimensionades, tria 1x al panell, o defineix-ho tu mateix:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

Els canvis a `GDK_SCALE` s'apliquen a les aplicacions iniciades després del canvi (i GTK només accepta nombres enters, així que mantén-lo a l'enter més proper de l'escala del teu monitor). Així que assegura't de tancar les finestres sobredimensionades que tinguis després del canvi (o tanca totes les finestres amb `Ctrl + Alt + Del`!).

També pots recórrer ràpidament les principals proporcions d'escalat de monitor (1x, 1.25x, 1.6x, 2x, 3x, 4x) utilitzant `Super + /` per pujar i `Super + Alt + /` per baixar, o triar-ne una des del panell de pantalla de la barra superior. Aquestes només canvien el monitor on tens el focus, de manera que la pantalla d'un portàtil i una pantalla externa poden tenir cadascuna la seva pròpia escala. El panell també defineix la brillantor, la resolució, la freqüència d'actualització i la rotació de cada monitor, i té el control lliscant de mida del text descrit a continuació. Les teves tries es desen per a aquell monitor físic a `~/.local/state/omarchy/monitors/settings`, de manera que persisteixen després de reiniciar i segueixen el monitor a qualsevol port o base on es connecti després. Tenen precedència sobre qualsevol regla per al mateix monitor a `~/.config/hypr/monitors.lua`, que Omarchy mai no edita. Si prefereixes definir els teus monitors completament en aquell fitxer, afegeix-hi `omarchy_monitor_panel_settings = false`, i els canvis del panell només duraran fins que Hyprland es recarregui. Com que `GDK_SCALE` és un sol valor per a totes les pantalles, una escala triada el defineix a partir del monitor amb l'escala més baixa, de manera que les aplicacions X11 surten una mica petites a la pantalla més densa en lloc de sobredimensionades a l'altra.

### Fer el text més gran o més petit

L'escalat del monitor canvia la mida de tot. Si tot el que vols és _text_ més gran o més petit, hi ha un sol control per a això:

```
omarchy display text size 14
```

Això pren una mida en píxels entre 9 i 20, i mou junts la shell d'Omarchy, les aplicacions GTK i el teu terminal, de manera que tot l'escriptori es manté en proporció. Executa-ho sense cap argument per veure on ets, i `omarchy display text size reset` per tornar al valor per defecte. Foot és l'únic que es queda enrere: no té cap manera de recarregar la seva configuració, de manera que els terminals en execució mantenen la seva mida antiga fins que n'obres un de nou.

### Ampliar i duplicar les pantalles del portàtil

Quan connectes una pantalla externa al teu portàtil, la pantalla s'amplia automàticament. Però pots canviar-ho a duplicació amb _Amplia_ | _Duplica_ al panell de pantalla de la barra superior, _Trigger > Hardware_ al menú d'Omarchy, o `Super + Ctrl + Alt + Delete`. Això és especialment útil si aquella pantalla externa és un projector, i vols mostrar alguna cosa mentre treballes.

Quan estàs ampliant, tancar la tapa del portàtil apagarà automàticament la pantalla interna. Obrir la tapa la tornarà a engegar. També pots controlar això manualment utilitzant _Trigger > Hardware_ al menú d'Omarchy o `Super + Ctrl + Delete`.

Mentre el portàtil està connectat, tancar la tapa mai no el posa en suspensió, de manera que un portàtil connectat a una base es manté despert encara que la pantalla externa es desconnecti breument. Sense cap pantalla externa connectada, tancar la tapa amb alimentació només el bloqueja. Amb bateria, tancar la tapa el suspèn com de costum.

### Organitzar diverses pantalles

Hyprland funciona molt bé amb diverses pantalles. El panell de pantalla de la barra superior les dibuixa on són: arrossega'n una contra el costat d'una altra per moure-la allà, i la disposició es desa amb la resta de paràmetres de cada monitor. Per a qualsevol cosa que el panell no cobreixi, llegeix més sobre com disposar-les a [la documentació de monitors de Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/). A Omarchy, aquestes van a `~/.config/hypr/monitors.lua` com a entrades `hl.monitor` — el fitxer inclou exemples comentats per mantenir un monitor apagat, modes que el panell no ofereix, color de 10 bits i freqüència d'actualització variable.

Cada monitor té els seus propis espais de treball de l'1 al 10, de manera que `Super + 1` sempre significa el primer espai de treball del monitor on ets. Entre bastidors, Hyprland continua numerant els espais de treball entre tots els monitors: la pantalla del teu portàtil (o primer monitor) rep 1–10, el monitor següent 11–20, i així successivament, i cada monitor manté el seu bloc cada vegada que el connectes. Utilitza aquells números si escrius [regles d'espais de treball](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) o regles de finestra per a un monitor específic, de manera que l'espai de treball 12 és el segon espai de treball del teu segon monitor. `~/.local/state/omarchy/monitors/workspaces` llista quin bloc té cada monitor.

Les tecles de fletxa funcionen entre monitors que comparteixen una vora en la teva disposició. Les pantalles que només es toquen en una cantonada, o que tenen un espai entre elles, no són veïnes, així que utilitza `Ctrl + Alt + Tab` per anar entre elles.

| Drecera de teclat | Entre monitors |
| --- | --- |
| `Super + Arrow` | Mou el focus al monitor d'aquell costat un cop no queda cap finestra en aquella direcció |
| `Super + Shift + Arrow` | Intercanvia amb una finestra del monitor d'aquell costat |
| `Super + Alt + Arrow` | Mou la finestra a un grup del monitor d'aquell costat |
| `Super + Shift + Ctrl + Arrow` | Mou la finestra al monitor d'aquell costat, a l'espai de treball que està mostrant |
| `Super + Shift + Alt + Arrow` | Mou l'espai de treball al monitor d'aquell costat, conservant el seu número si és lliure |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Mou el focus al monitor següent o anterior, sigui quina sigui la disposició |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Es queden al monitor on ets |

També pots consultar [Hyprmon](https://github.com/erans/hyprmon/), si vols un TUI que t'ajudi amb la col·locació de diverses pantalles.

### Controlar la brillantor

La brillantor del monitor es controla amb les tecles de funció dedicades per pujar/baixar la brillantor. Si mantens premuda shift mentre prems aquestes, aniràs a la brillantor màxima o mínima. Les tecles controlen la pantalla on tens el focus, de manera que els monitors externs que parlen DDC/CI s'ajusten de la mateixa manera que la pantalla del portàtil.

### Pantalles d'Apple

Si utilitzes una pantalla d'Apple, les tecles normals de brillantor del teclat també funcionaran automàticament, si tens el focus a la pantalla d'Apple. Això es fa mitjançant l'ordre `asdcontrol`.

Tingues en compte que si utilitzes una pantalla Apple 6K XDR, potser veuràs una pantalla fantasma a la teva llista de `hyprctl monitors`. Pots desactivar-ho amb alguna cosa com `hl.monitor({ output = "DP-2", disabled = true })` a `~/.config/hypr/monitors.lua`.

En màquines Intel, hauries de connectar-te a les pantalles d'Apple utilitzant un cable Thunderbolt normal. En altres màquines sense Thunderbolt, normalment hauràs d'utilitzar un [cable DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) per fer-ho funcionar.
