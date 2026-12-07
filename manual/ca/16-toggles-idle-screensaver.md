# Commutadors, inactivitat i l'estalvis de pantalla

Gran part del que canvieu en el dia a dia no és ben bé un ajust. És un mode que activeu durant una hora i torneu a desactivar: la llum nocturna quan treballeu fins tard, el mode No molesteu quan feu una presentació, mantenir-se despert quan esteu mirant alguna cosa. Omarchy els anomena commutadors, i tots funcionen de la mateixa manera: una drecera de teclat, una entrada de menú i una ordre, tots accionant el mateix interruptor.

Aquest capítol també cobreix què passa quan us allunyeu: l'estalvis de pantalla, el bloqueig per inactivitat i la pantalla de bloqueig.

### El menú de commutadors

`Super + Ctrl + O` obre _Trigger > Toggle_ directament, o hi podeu arribar des del menú d'Omarchy (`Super + Space`). Els commutadors de l'aspecte de l'escriptori es troben al costat, a _Appearance_.

Des del terminal, els mateixos commutadors són `omarchy toggle <thing>`. Executeu `omarchy toggle` sol per veure tot el grup.

| Commutador | Drecera de teclat | Ordre |
| ------ | ------ | ------- |
| Llum nocturna | — | `omarchy toggle nightlight` |
| Silencia les notificacions | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Mantenir-se despert (sense bloqueig per inactivitat) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Captura de fallades | — | `omarchy toggle crash-capture` |
| Estalvis de pantalla | — | `omarchy toggle screensaver` |
| Sincronització del tema de [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Barra superior | `Super + Shift + Space` | `omarchy toggle bar` |
| Escriptori a pantalla completa (sense barra, sense espais) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animacions, desenfocament i ombres | — | `omarchy toggle animations` |
| Panell tàctil | `Touchpad Toggle` key | `omarchy device touchpad` |
| Pantalla tàctil | — | `omarchy device touchscreen` |
| Suspensió | — | `omarchy toggle suspend` |
| GPU híbrida | — | `omarchy device gpu hybrid` |

Els commutadors del panell tàctil, la pantalla tàctil i la GPU híbrida es troben a _Trigger > Hardware_ (`Super + Ctrl + H`) en lloc de a Toggle, ja que només apareixen quan realment teniu aquest maquinari. Un panell tàctil o una pantalla tàctil que desactiveu roman desactivat després d'un reinici.

_Appearance_ conté la barra superior (a _Menu Bar_) i les animacions, a més d'algunes coses que no són ordres `omarchy toggle` però es comporten igual: el percentatge de bateria a la barra superior, la disposició predeterminada dels espais de treball i, a _Windows_, els espais entre finestres (`Super + Shift + Backspace`) i la proporció quadrada d'1 finestra (`Super + Ctrl + Backspace`).

Quan l'escriptori no té cap GPU amb què dibuixar i ha de dibuixar amb la CPU, com passa als Mac la GPU dels quals encara no és compatible, a la majoria de màquines virtuals o quan un controlador gràfic no es carrega, Omarchy desactiva les animacions, el desenfocament i les ombres durant aquella sessió i us ho comunica una sola vegada amb una notificació. _Appearance > Animations On_ els torna a activar, i Omarchy també ho recorda per a sessions posteriors.

Per comprovar un commutador des d'un script, utilitzeu `omarchy toggle enabled`, que respon amb el seu codi de sortida:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

La majoria de commutadors són un fitxer de marca a `~/.local/state/omarchy/toggles/`. Les marques s'anomenen segons l'estat desactivat (`screensaver-off`, `suspend-off`, `bar-off`), de manera que la seva presència significa que la funció està desactivada.

### Indicadors a la barra superior

Quan un mode està activat, apareix un glif petit al mig de la barra superior, al costat del rellotge. Feu-hi clic per tornar a desactivar el mode. Consulteu [indicadors](09-the-top-bar.md#indicators) per saber què significa cadascun i com fer que siguin sempre visibles.

### Llum nocturna

La llum nocturna escalfa la pantalla a 4000K, i en tornar-la a commutar torna a 6500K. Accioneu-la des del menú de commutadors (`Super + Ctrl + O`) o amb `omarchy toggle nightlight`. La impulsa un programa anomenat hyprsunset, que el commutador inicia per vosaltres si encara no s'està executant.

Per defecte, la pantalla no es toca fins que demaneu calidesa. Si preferiu que canviï segons el rellotge, obriu _Setup > Config > Hyprsunset_ i substituïu el perfil per un perfil horari:

```
profile {
    time = 20:00
    temperature = 4000
}
```

A continuació, inicieu hyprsunset en iniciar la sessió afegint `o.launch_on_start("hyprsunset")` a `~/.config/hypr/autostart.lua`. La parella 4000K/6500K que utilitza el commutador és fixa, de manera que _Setup > Config > Hyprsunset_ també és on heu d'anar si voleu una temperatura diferent.

### No molesteu

`Super + Ctrl + Alt + ,` silencia les notificacions, i l'indicador de la campana ratllada roman a la barra superior mentre està activat. No es perd res: les notificacions silenciades es retenen, i `Super + Shift + Alt + ,` torna a mostrar les últimes a la pantalla. Consulteu [silenciar les notificacions](12-notices.md#silencing-notifications) per saber què continua passant.

### Inactivitat

Quan deixeu d'utilitzar la màquina, l'estalvis de pantalla s'inicia al cap de dos minuts i mig i la pantalla es bloqueja al cap de cinc. Els temps són un bloc `idle` de nivell superior a `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Tots dos números són segons comptats des del moment en què vau entrar en inactivitat, no l'un des de l'altre. Així, amb els valors predeterminats, la pantalla de bloqueig pren el relleu als cinc minuts, tant si l'estalvis de pantalla s'ha executat com si no. Deseu el fitxer i la shell adopta els nous temps a l'instant.

Si descarteu l'estalvis de pantalla abans del termini de bloqueig, això compta com a activitat i el bloqueig pendent es cancel·la. No us quedareu bloquejats per fer una ullada a la vostra màquina.

Per deixar de bloquejar per inactivitat del tot, `Super + Ctrl + I` (o `omarchy toggle idle`) activa el mode mantenir-se despert, i apareix l'indicador de la tassa de cafè a la barra superior. És el que heu d'accionar abans d'una presentació llarga o d'una compilació que voleu vigilar. Torneu-lo a accionar per tornar a la normalitat. `omarchy toggle idle status` imprimeix l'estat actual com a JSON si el necessiteu des d'un script.

Això tracta del bloqueig i de l'estalvis de pantalla, no de l'energia. La suspensió i la hibernació tenen la seva pròpia configuració a [suspensió del sistema](37-system-sleep.md).

### L'estalvis de pantalla

L'estalvis de pantalla d'Omarchy és art ASCII que passa per efectes de text aleatoris, una instància per monitor. Qualsevol tecla, clic, desplaçament o moviment del ratolí el tanca.

Podeu iniciar-lo a demanda des de _System > Screensaver_ (`Super + Esc` obre el menú System), cosa que el força a aparèixer fins i tot si heu desactivat l'estalvis de pantalla per inactivitat. Per defecte no té cap drecera de teclat pròpia.

`omarchy toggle screensaver` és el que desactiva el d'inactivitat, si preferiu passar directament de treballar a bloquejat.

El logotip que dibuixa el podeu canviar vosaltres, a _Appearance > Branding > Screensaver_. Pugeu un png o un svg i Omarchy el converteix a ASCII. Consulteu [imatge de marca](42-branding.md).

### La pantalla de bloqueig

`Super + Ctrl + L` bloqueja la màquina. Això executa la pantalla de bloqueig de la shell d'Omarchy, apaga la pantalla, restableix la disposició del teclat a la primera perquè no escriviu la contrasenya en l'alfabet equivocat i, si el teniu en execució, bloqueja 1Password en sortir.

La pantalla de bloqueig accepta una contrasenya, i també acceptarà una empremta digital un cop n'hàgiu configurat una. Això, i les altres maneres d'autenticar-se, es tracten a [autenticació per maquinari](38-hardware-authentication.md).
