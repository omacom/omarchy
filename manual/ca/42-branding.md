# Imatge de marca

Tant el protector de pantalla com la pantalla Quant a mostren el logotip d'Omarchy, dibuixat amb caràcters de text. El pots substituir pel logotip de la teva empresa, per una creació teva o per unes quantes paraules. Tots dos es canvien a _Aparença > Imatge de marca_ al menú d'Omarchy (`Super + Space`).

### Protector de pantalla

Canvia el logotip del protector de pantalla a _Aparença > Imatge de marca > Protector de pantalla_. És un logotip ASCII, així que pots editar el text directament, però també li pots donar una imatge png o svg, i Omarchy la converteix a ASCII. Queda molt bé.

![El protector de pantalla animant el logotip d'Omarchy amb caràcters de text](images/branding-screensaver.webp)

En aquest menú hi ha tres entrades:

- **Edita el text** obre `~/.config/omarchy/branding/screensaver.txt` al teu editor. Escriu o enganxa el que vulguis: art ASCII, el teu nom, una paraulota. Desa i surt, i el protector de pantalla s'engega immediatament perquè el puguis veure.
- **Estableix des d'una imatge** obre un selector de fitxers per a un png o svg, el converteix a ASCII i te'n mostra el resultat. Els logotips amb una silueta clara funcionen molt millor que les fotos.
- **Restaura el valor per defecte** torna a posar el logotip d'Omarchy.

### Pantalla Quant a

Les mateixes tres opcions són a _Aparença > Imatge de marca > Quant a_ per a la pantalla _Quant a_ que obtens des del menú d'Omarchy, i funcionen de la mateixa manera. El fitxer és `~/.config/omarchy/branding/about.txt`, i la finestra Quant a apareix després de cada canvi. La il·lustració del Quant a es converteix a una mida més petita que la del protector de pantalla, ja que ha d'encabir-se en una finestra en lloc d'omplir la teva pantalla.

Mentre la finestra és oberta, una franja de llum blanca brillant recorre la il·lustració cada pocs segons. La teva també la rep, sempre que cada caràcter que la forma ocupi una sola columna, com passa amb tot el que produeix _Estableix des d'una imatge_. Les il·lustracions fetes amb emoji o caràcters d'amplada doble es queden quietes, i també es queda quieta la pantalla si mantens una configuració de fastfetch pròpia. És intencionat, no és un error.

![La pantalla Quant a amb el logotip d'Omarchy al costat dels detalls de maquinari i programari](images/branding-about.webp)

### Convertir imatges tu mateix

Totes dues opcions d'_Estableix des d'una imatge_ només criden `omarchy transcode ascii`, que pots executar directament si vols tenir control sobre la conversió:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

Accepta `--width` i `--height` en columnes i files del terminal, un `--mode` que pot ser `braille` (el valor per defecte, i molt més fi) o `block`, un percentatge `--threshold` per decidir quins píxels compten com a part del logotip, i `--invert` per quan el teu logotip és clar sobre un fons fosc. Si una conversió surt com una taca, el llindar sol ser el paràmetre que cal ajustar.

### Paraules en lloc d'un logotip

`omarchy ascii` dibuixa text amb Delta Corps Priest 1, la font FIGlet amb què està dibuixada la marca denominativa d'Omarchy, de manera que un protector de pantalla pot dir alguna cosa en lloc de mostrar una imatge:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Accepta el text com a arguments, o el llegeix d'una canonada quan no se'n dona cap. La font només té lletres i espais, sense dígits ni puntuació, així que qualsevol altra cosa s'omet, i l'ordre t'indica quins caràcters ha descartat.
