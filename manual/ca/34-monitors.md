# Monitors

Gairebé tot el que fa referència a les teves pantalles es configura en un sol lloc: el panell de pantalla de la barra superior, que obres fent clic a la icona de pantalla o prement `Super + Ctrl + D`. Configura l'escala, la brillantor, la resolució, la freqüència de refresc, la rotació i la posició de cada monitor, a més de la mida del text per a tot l'escriptori. Aquest capítol cobreix el panell, les tecles de drecera que l'acompanyen i el fitxer de configuració per a les poques coses a què el panell no arriba.

![El panell de pantalla amb un control lliscant de la mida del text, botons d'escala d'1x a 4x i una disposició de dos monitors](images/monitors-display-panel.webp)

### Escala

L'escala és la mida amb què es dibuixa tot. Omarchy deixa que Hyprland triï una escala per a cada monitor, de manera que una pantalla de menor densitat no es veu forçada a 2x. Si l'elecció no és del teu gust, per exemple en un 4K de 27" o 32", canvia-la:

- Tria una escala al panell de pantalla (`Super + Ctrl + D`), o
- Recorre les principals (1x, 1.25x, 1.6x, 2x, 3x, 4x) amb `Super + /` per pujar i `Super + Alt + /` per baixar.

Sigui com sigui, el canvi s'aplica només al monitor en què tens el focus, de manera que la pantalla d'un portàtil i una pantalla externa poden tenir cadascuna la seva pròpia escala.

Les teves eleccions al panell es desen per a cada monitor físic a `~/.local/state/omarchy/monitors/settings`, de manera que es mantenen després d'un reinici i segueixen el monitor fins a qualsevol port o base d'acoblament on el connectis la propera vegada.

#### Quan algunes aplicacions surten sobredimensionades

Les aplicacions GTK i X11 són l'excepció a l'escala per monitor. Comparteixen una sola escala per a totes les pantalles, definida per una variable d'entorn anomenada `GDK_SCALE`, i comencen dibuixades per a una pantalla 2x fins que tries una escala al panell de pantalla. Per tant, en una pantalla de 1080p o 1440p poden sortir sobredimensionades.

La solució és triar 1x per a aquest monitor al panell i després sortir de les aplicacions sobredimensionades i tornar-les a obrir, perquè el canvi només arriba a les aplicacions que s'inicien després. (Pots tancar totes les finestres de cop amb `Ctrl + Alt + Del`!)

Un cop has triat una escala, `GDK_SCALE` segueix el monitor amb l'escala més baixa, de manera que, amb dues pantalles diferents, aquestes aplicacions surten una mica petites a la més densa en lloc de sobredimensionades a l'altra.

### Fer el text més gran o més petit

L'escala del monitor canvia la mida de tot. Si tot el que vols és un _text_ més gran o més petit, utilitza el control lliscant de la mida del text al panell de pantalla, o l'ordre que hi ha darrere:

```
omarchy display text size 14
```

Això accepta una mida en píxels d'entre 9 i 20 i mou conjuntament la shell d'Omarchy, les aplicacions GTK i el teu terminal, de manera que tot l'escriptori manté la proporció. Executa-la sense cap argument per veure on ets, i `omarchy display text size reset` per tornar al valor per defecte. Foot és l'únic que es queda enrere: no té cap manera de tornar a carregar la seva configuració, de manera que els terminals en execució mantenen la mida antiga fins que n'obres un de nou.

### Controlar la brillantor

La brillantor del monitor es controla amb les tecles de funció dedicades per pujar-la i baixar-la. Mantén premuda `Shift` mentre les prems per anar a la brillantor màxima o mínima. Les tecles controlen la pantalla en què tens el focus, de manera que els monitors externs que parlen DDC/CI (l'estàndard per controlar un monitor a través del seu cable) s'ajusten de la mateixa manera que la pantalla del portàtil.

### Ampliar i duplicar les pantalles del portàtil

Quan connectes una pantalla externa al portàtil, la pantalla s'amplia automàticament. Pots canviar-ho per duplicar-la, en canvi, amb _Extend_ | _Mirror_ al panell de pantalla, _Trigger > Hardware_ al menú d'Omarchy, o `Super + Ctrl + Alt + Delete`. Això és especialment útil si aquesta pantalla externa és un projector i vols mostrar alguna cosa mentre treballes.

Quan estàs ampliant, tancar la tapa del portàtil apaga automàticament la pantalla interna, i obrir la tapa la torna a engegar. També pots controlar-ho manualment amb _Trigger > Hardware_ al menú d'Omarchy o `Super + Ctrl + Delete`.

El que fa tancar la tapa depèn de l'alimentació i de les pantalles:

| Situació | En tancar la tapa |
| --- | --- |
| Connectat a la corrent, amb pantalla externa connectada | El portàtil es manté despert, encara que la pantalla externa es desconnecti breument |
| Connectat a la corrent, sense pantalla externa | El portàtil es bloqueja, però no entra en suspensió |
| Amb bateria | El portàtil entra en suspensió com de costum |

### Organitzar diverses pantalles

El panell de pantalla dibuixa les teves pantalles on són: arrossega'n una contra el costat d'una altra per moure-la allà, i la disposició es desa amb la resta de configuració de cada monitor.

Per a qualsevol cosa que el panell no cobreixi, afegeix entrades `hl.monitor` a `~/.config/hypr/monitors.lua`. El fitxer inclou exemples comentats per mantenir un monitor apagat, modes que el panell no ofereix, color de 10 bits i freqüència de refresc variable, i [la documentació de monitors de Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) té la resta. També pots fer una ullada a [Hyprmon](https://github.com/erans/hyprmon/), si vols una TUI que t'ajudi amb la posició de diverses pantalles.

Omarchy no edita mai `monitors.lua`, i les eleccions fetes al panell tenen precedència sobre qualsevol regla per al mateix monitor que hi hagi. Si prefereixes configurar els monitors completament en aquest fitxer, afegeix-hi `omarchy_monitor_panel_settings = false`, i els canvis del panell duraran només fins que Hyprland es torni a carregar.

### Desplaçar-se entre pantalles

Les tecles de fletxa funcionen entre monitors que comparteixen una vora en la teva disposició. Les pantalles que només es toquen en una cantonada, o que tenen un buit entre elles, no són veïnes, de manera que utilitza `Ctrl + Alt + Tab` per anar d'una a l'altra.

| Tecla de drecera | Entre monitors |
| --- | --- |
| `Super + Arrow` | Mou el focus al monitor d'aquell costat un cop ja no queda cap finestra en aquella direcció |
| `Super + Shift + Arrow` | Intercanvia amb una finestra al monitor d'aquell costat |
| `Super + Alt + Arrow` | Mou la finestra a un grup al monitor d'aquell costat |
| `Super + Shift + Ctrl + Arrow` | Mou la finestra al monitor d'aquell costat, a l'espai de treball que està mostrant |
| `Super + Shift + Alt + Arrow` | Mou l'espai de treball al monitor d'aquell costat, mantenint-ne el número si és lliure |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Mou el focus al monitor següent o anterior, sigui quina sigui la disposició |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Es queden al monitor on ets |

### Espais de treball a cada monitor

Cada monitor té els seus propis espais de treball de l'1 al 10, de manera que `Super + 1` sempre significa el primer espai de treball del monitor on ets.

Només necessites la resta d'això si escrius [regles d'espais de treball](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) de Hyprland o regles de finestres per a un monitor concret. Entre bastidors, Hyprland continua numerant els espais de treball entre tots els monitors: la pantalla del teu portàtil (o el primer monitor) rep l'1–10, el monitor següent l'11–20, i així successivament, i cada monitor manté el seu bloc cada vegada que el connectes. Utilitza aquests números a les teves regles, de manera que l'espai de treball 12 és el segon espai de treball del teu segon monitor. `~/.local/state/omarchy/monitors/workspaces` enumera quin bloc té cada monitor.

### Pantalles Apple

Si utilitzes una pantalla Apple, les tecles de brillantor habituals del teclat també funcionen automàticament quan tens el focus en ella. Això es fa mitjançant l'ordre `asdcontrol`.

En màquines Intel, connecta't a les pantalles Apple amb un cable Thunderbolt normal. En altres màquines sense Thunderbolt, normalment hauràs d'utilitzar un [cable DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) perquè funcioni. Aquest cable també és el que fa que els altaveus i la càmera web d'una Studio Display funcionin de manera fiable.

Si utilitzes una pantalla Apple 6K XDR, potser veuràs una pantalla fantasma a la llista de `hyprctl monitors`. Pots desactivar-ho amb alguna cosa com `hl.monitor({ output = "DP-2", disabled = true })` a `~/.config/hypr/monitors.lua`.

### Quin monitor comprar

Omarchy va millor amb una pantalla de classe retina amb capacitat 2x. Això és el que necessites per obtenir aquells tipus de lletra de programador bonics i nítids, i és per al que estan optimitzades gairebé totes les pantalles d'alta resolució dels portàtils premium nous. A l'escriptori, això significa un 5K de 27" [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) o un 6K de 32" [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
