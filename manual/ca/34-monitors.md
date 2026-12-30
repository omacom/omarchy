# Monitors

Gairebé tot el que fa referència a les teves pantalles es configura en un sol lloc: el panell de pantalla de la barra superior, que obres fent clic a la icona de pantalla o prement `Super + Ctrl + D`. Hi configures l'escala, la brillantor, la resolució, la freqüència d'actualització, la rotació i la posició de cada monitor, a més de la mida del text per a tot l'escriptori. Aquest capítol cobreix el panell, les tecles d'accés ràpid que l'acompanyen i el fitxer de configuració per a les poques coses a què el panell no arriba.

![El panell de pantalla amb un control lliscant de mida del text, botons d'escala d'1x a 4x i una disposició de dos monitors](images/monitors-display-panel.webp)

### Escalat

L'escala és la mida amb què es dibuixa tot. Omarchy deixa que Hyprland triï una escala per a cada monitor, de manera que una pantalla de densitat més baixa no es veu forçada a 2x. Si la tria no és del teu gust, per exemple en un 4K de 27" o 32", canvia-la:

- Tria una escala al panell de pantalla (`Super + Ctrl + D`), o
- Recorre les principals (1x, 1.25x, 1.5x, 2x, 3x, 4x) amb `Super + /` per pujar i `Super + Alt + /` per baixar.

Sigui com sigui, el canvi s'aplica només al monitor en què tens el focus, de manera que la pantalla d'un portàtil i una pantalla externa poden tenir cadascuna la seva pròpia escala.

Les tries que fas al panell es desen per monitor físic a `~/.local/state/omarchy/monitors/settings`, de manera que es mantenen després d'un reinici i segueixen el monitor al port o a la base d'acoblament on el connectis la propera vegada.

#### Quan algunes aplicacions surten sobredimensionades

Les aplicacions GTK i X11 comparteixen una escala per a totes les pantalles. Omarchy estableix `GDK_SCALE` a partir de l'escala més baixa dels monitors connectats, arrodonida a un nombre enter, fins i tot abans que obris el panell de pantalla. En dues pantalles diferents, aquestes aplicacions poden semblar una mica petites a la més densa.

Si l'escala automàtica no és l'adequada per a la teva pantalla, tria una escala al panell i reinicia les aplicacions que es vegin malament. Si les aplicacions obertes des del llançador encara fan servir l'escala anterior, tanca la sessió i torna a entrar-hi. També pots establir `GDK_SCALE` amb una línia com `hl.env("GDK_SCALE", "1")` a `~/.config/hypr/monitors.lua`. Una escala desada al panell per a un monitor connectat té prioritat.

### Fer el text més gran o més petit

L'escalat del monitor canvia la mida de tot. Si l'únic que vols és _text_ més gran o més petit, fes servir el control lliscant de mida del text del panell de pantalla, o l'ordre que hi ha al darrere:

```
omarchy display text size 14
```

Això accepta una mida en píxels entre 9 i 20, i mou la shell d'Omarchy, les aplicacions GTK i el teu terminal alhora, de manera que tot l'escriptori es manté en proporció. Executa-la sense cap argument per veure on ets, i `omarchy display text size reset` per tornar al valor per defecte. Foot és l'única que es queda enrere: no té cap manera de tornar a carregar la seva configuració, de manera que els terminals en execució mantenen la mida antiga fins que n'obris un de nou.

### Controlar la brillantor

La brillantor del monitor es controla amb les tecles de funció dedicades per pujar i baixar la brillantor. Mantén premuda `Shift` mentre les prems per anar a la brillantor màxima o mínima. Les tecles controlen la pantalla en què tens el focus, de manera que els monitors externs s'ajusten igual que la pantalla del portàtil, ja sigui a través d'una retroil·luminació del nucli que el monitor exposi o mitjançant DDC/CI (l'estàndard per controlar un monitor a través del seu cable).

### Estendre i duplicar pantalles de portàtil

Quan connectes una pantalla externa al portàtil, la pantalla s'estén automàticament. Pots canviar-ho a duplicació amb _Extend_ | _Mirror_ al panell de pantalla, _Trigger > Hardware_ al menú d'Omarchy, o `Super + Ctrl + Alt + Delete`. Això és especialment útil si aquesta pantalla externa és un projector i vols mostrar alguna cosa mentre treballes.

Quan estàs estenent, tancar la tapa del portàtil apaga automàticament la pantalla interna, i obrir la tapa la torna a engegar. També pots controlar-ho manualment amb _Trigger > Hardware_ al menú d'Omarchy o `Super + Ctrl + Delete`.

El que fa tancar la tapa depèn de l'alimentació i de les pantalles:

| Situació | Tancar la tapa |
| --- | --- |
| Connectat a la corrent, pantalla externa connectada | El portàtil es manté despert, encara que la pantalla externa es desconnecti breument |
| Connectat a la corrent, sense pantalla externa | El portàtil es bloqueja, però no entra en suspensió |
| Amb bateria | El portàtil entra en suspensió com de costum |

### Organitzar diverses pantalles

El panell de pantalla dibuixa les pantalles on són: arrossega'n una contra el costat d'una altra per moure-la-hi, i la disposició es desa amb la resta de configuració de cada monitor.

Per a qualsevol cosa que el panell no cobreixi, afegeix entrades `hl.monitor` a `~/.config/hypr/monitors.lua`. El fitxer inclou exemples comentats per mantenir un monitor apagat, modes que el panell no ofereix, color de 10 bits i freqüència d'actualització variable, i [la documentació de monitors de Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) té la resta. També pots fer una ullada a [Hyprmon](https://github.com/erans/hyprmon/), si vols una TUI que t'ajudi amb la col·locació de diverses pantalles.

Omarchy mai no edita `monitors.lua`, i les tries fetes al panell tenen prioritat sobre qualsevol regla per al mateix monitor que hi hagi. Si prefereixes configurar els monitors completament en aquest fitxer, afegeix-hi `omarchy_monitor_panel_settings = false`, i els canvis del panell duraran només fins que Hyprland es torni a carregar.

### Moure's entre pantalles

Les tecles de fletxa funcionen entre monitors que comparteixen una vora en la teva disposició. Les pantalles que només es toquen en una cantonada, o que tenen un buit entre elles, no són veïnes, de manera que fes servir `Ctrl + Alt + Tab` per moure't entre elles.

| Tecla d'accés ràpid | Entre monitors |
| --- | --- |
| `Super + Arrow` | Mou el focus al monitor d'aquell costat un cop ja no queda cap finestra en aquella direcció |
| `Super + Shift + Arrow` | Intercanvia amb una finestra del monitor d'aquell costat |
| `Super + Alt + Arrow` | Mou la finestra a un grup del monitor d'aquell costat |
| `Super + Shift + Ctrl + Arrow` | Mou la finestra al monitor d'aquell costat, a l'espai de treball que està mostrant |
| `Super + Shift + Alt + Arrow` | Mou l'espai de treball al monitor d'aquell costat, mantenint-ne el número si és lliure |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Mou el focus al monitor següent o anterior, sigui quina sigui la disposició |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Es queden al monitor en què ets |

### Espais de treball a cada monitor

Cada monitor té els seus propis espais de treball de l'1 al 10, de manera que `Super + 1` sempre significa el primer espai de treball del monitor en què ets.

Només necessites la resta d'això si escrius [regles d'espai de treball](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) de Hyprland o regles de finestra per a un monitor concret. Entre bastidors, Hyprland encara numera els espais de treball entre tots els monitors: la pantalla del portàtil (o el primer monitor) rep l'1–10, el monitor següent l'11–20, i així successivament, i cada monitor manté el seu bloc cada vegada que el connectes. Fes servir aquests números a les teves regles, de manera que l'espai de treball 12 és el segon espai de treball del teu segon monitor. `~/.local/state/omarchy/monitors/workspaces` enumera quin bloc té cada monitor.

### Pantalles Apple

Si fas servir una pantalla Apple, les tecles normals de brillantor del teclat també funcionen automàticament quan hi tens el focus. Això es fa a través de la retroil·luminació del nucli quan la pantalla n'exposa una, i a través de l'ordre `asdcontrol` en cas contrari.

A les màquines Intel, connecta't a pantalles Apple amb un cable Thunderbolt normal. En altres màquines sense Thunderbolt, normalment hauràs de fer servir un [cable DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) perquè funcioni. Aquest cable també és el que fa que els altaveus i la càmera web d'una Studio Display funcionin de manera fiable.

Si fas servir una pantalla Apple 6K XDR, potser veuràs una pantalla fantasma a la llista de `hyprctl monitors`. Pots desactivar-ho amb alguna cosa com `hl.monitor({ output = "DP-2", disabled = true })` a `~/.config/hypr/monitors.lua`.

### Quin monitor comprar

Omarchy està en el seu millor moment en una pantalla de classe retina amb capacitat 2x. Això és el que necessites per obtenir aquelles fonts de programador agradables i nítides, i és per a això que estan optimitzats gairebé tots els portàtils premium nous amb pantalles d'alta resolució. A l'escriptori, això vol dir un 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) o un 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
