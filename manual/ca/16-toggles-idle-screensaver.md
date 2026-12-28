# Commutadors, inactivitat i el protector de pantalla

Bona part del que canvies en el dia a dia no és ben bé un ajust. És un mode que actives durant una hora i després tornes a desactivar: la llum nocturna mentre treballes fins tard, el mode no molestar mentre fas una presentació, mantenir-te despert mentre mires alguna cosa. Omarchy els anomena commutadors, i tots funcionen de la mateixa manera: una drecera de teclat, una entrada de menú i una ordre, tots sobre el mateix interruptor.

Aquest capítol també cobreix què passa quan t'allunyes: el protector de pantalla, el bloqueig per inactivitat i la pantalla de bloqueig.

### El menú de commutadors

`Super + Ctrl + O` obre _Trigger > Toggle_ directament, o hi pots arribar des del menú d'Omarchy (`Super + Space`). Els commutadors de l'aspecte de l'escriptori són al costat, a _Appearance_.

Des del terminal, els mateixos commutadors són `omarchy toggle <thing>`. Executa `omarchy toggle` sol per veure tot el grup.

| Commutador | Drecera de teclat | Ordre |
| ------ | ------ | ------- |
| Llum nocturna | — | `omarchy toggle nightlight` |
| Silencia les notificacions | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Mantén-te despert (sense bloqueig per inactivitat) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Captura de fallades | — | `omarchy toggle crash-capture` |
| Protector de pantalla | — | `omarchy toggle screensaver` |
| Sincronització de tema de [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Barra superior | `Super + Shift + Space` | `omarchy toggle bar` |
| Escriptori a pantalla completa (sense barra, sense buits) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animacions, desenfocament i ombres | — | `omarchy toggle animations` |
| Tauler tàctil | tecla `Touchpad Toggle` | `omarchy device touchpad` |
| Pantalla tàctil | — | `omarchy device touchscreen` |
| Suspensió | — | `omarchy toggle suspend` |
| GPU híbrida | — | `omarchy device gpu hybrid` |

Els commutadors del tauler tàctil, la pantalla tàctil i la GPU híbrida es troben a _Trigger > Hardware_ (`Super + Ctrl + H`) en comptes de a Toggle, perquè només apareixen quan realment tens aquest maquinari. Un tauler tàctil o una pantalla tàctil que desactivis continuaran desactivats després d'un reinici.

_Appearance_ conté la barra superior (a _Menu Bar_) i les animacions, a més d'algunes coses que no són ordres `omarchy toggle` però que es comporten igual: el percentatge de bateria a la barra superior, la disposició predeterminada de l'espai de treball i, a _Windows_, els buits entre finestres (`Super + Shift + Backspace`) i la proporció quadrada d'1 finestra (`Super + Ctrl + Backspace`).

Quan l'escriptori no té cap GPU amb què dibuixar i ha de dibuixar amb la CPU, com passa als Mac la GPU dels quals encara no és compatible, a la majoria de màquines virtuals o quan un controlador gràfic no es carrega, Omarchy desactiva les animacions, el desenfocament i les ombres durant aquesta sessió i t'ho comunica una sola vegada amb una notificació. _Appearance > Animations On_ els torna a activar, i Omarchy també ho recorda per a sessions posteriors.

Per comprovar un commutador des d'un script, fes servir `omarchy toggle enabled`, que respon amb el seu codi de sortida:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

La majoria dels commutadors són un fitxer de marca a `~/.local/state/omarchy/toggles/`. Les marques s'anomenen segons l'estat desactivat (`screensaver-off`, `suspend-off`, `bar-off`), de manera que la seva presència significa que la funció està desactivada.

### Indicadors a la barra superior

Quan un mode està activat, apareix un petit glif al centre de la barra superior, al costat del rellotge. Fes-hi clic per tornar a desactivar el mode. Consulta [indicadors](09-the-top-bar.md#indicators) per saber què significa cadascun i com fer que siguin sempre visibles.

### Llum nocturna

La llum nocturna escalfa la pantalla fins a 4000K, i si la tornes a commutar, torna a 6500K. Activa-la des del menú de commutadors (`Super + Ctrl + O`) o amb `omarchy toggle nightlight`. La impulsa un programa anomenat hyprsunset, que el commutador inicia per tu si encara no s'està executant.

Per defecte, la pantalla no es toca fins que demanes calidesa. Si prefereixes que canviï segons el rellotge, obre _Setup > Config > Hyprsunset_ i substitueix el perfil per un perfil horari:

```
profile {
    time = 20:00
    temperature = 4000
}
```

A continuació, inicia hyprsunset en iniciar la sessió afegint `o.launch_on_start("hyprsunset")` a `~/.config/hypr/autostart.lua`. La parella 4000K/6500K que fa servir el commutador és fixa, de manera que _Setup > Config > Hyprsunset_ també és on has d'anar si vols una temperatura diferent.

### No molestar

`Super + Ctrl + Alt + ,` silencia les notificacions, i l'indicador de la campana ratllada es manté a la barra superior mentre està activat. No es perd res: les notificacions silenciades es retenen, i `Super + Shift + Alt + ,` torna a mostrar a la pantalla les últimes. Consulta [silenciar les notificacions](12-notices.md#silencing-notifications) per saber què continua passant.

### Inactivitat

Quan deixes de fer servir la màquina, el protector de pantalla s'inicia al cap de dos minuts i mig i la pantalla es bloqueja al cap de cinc. Els temps són un bloc `idle` de nivell superior a `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Tots dos nombres són segons comptats des del moment en què has entrat en inactivitat, no l'un des de l'altre. Així, amb els valors predeterminats, la pantalla de bloqueig pren el relleu als cinc minuts, tant si el protector de pantalla s'ha executat com si no. Desa el fitxer i la shell recull els nous temps immediatament.

Si descartes el protector de pantalla abans del termini de bloqueig, això compta com a activitat i el bloqueig pendent es cancel·la. No et quedes bloquejat per haver fet una ullada a la màquina.

Per deixar de bloquejar per inactivitat del tot, `Super + Ctrl + I` (o `omarchy toggle idle`) activa el mode mantenir-se despert, i l'indicador de la tassa de cafè apareix a la barra superior. És el que has de prémer abans d'una presentació llarga o d'una compilació que vols observar. Prem-lo una altra vegada per tornar a la normalitat. `omarchy toggle idle status` imprimeix l'estat actual com a JSON si el necessites des d'un script.

Això tracta del bloqueig i del protector de pantalla, no de l'energia. La suspensió i la hibernació tenen la seva pròpia configuració a [suspensió del sistema](37-system-sleep.md).

### El protector de pantalla

El protector de pantalla d'Omarchy és art ASCII que passa per efectes de text aleatoris, una instància per monitor. Qualsevol tecla, clic, desplaçament o moviment del ratolí el tanca.

El pots iniciar a demanda des de _System > Screensaver_ (`Super + Esc` obre el menú System), que el força a aparèixer encara que hagis desactivat el protector de pantalla per inactivitat. Per defecte no té cap drecera de teclat pròpia.

`omarchy toggle screensaver` és el que desactiva el d'inactivitat, si prefereixes passar directament de treballar a bloquejat.

El logotip que dibuixa el pots canviar tu, a _Appearance > Branding > Screensaver_. Puja un png o un svg i Omarchy el converteix a ASCII. Consulta [imatge de marca](42-branding.md).

Aquell s'anomena Terminal Effects, i és el predeterminat, però no és l'únic. Tria _Medusa_ a _Appearance > Screensaver_ per veure meduses translúcides nedant cap a la llum, amb els colors del teu tema. En triar-ne un, es mostra immediatament.

_Install_, a sota de la llista, n'afegeix un des d'un repositori git (`omarchy screensaver install <url>`), i _Update_ i _Remove_ apareixen un cop en tens algun de teu. O fes que el teu agent en creï un des de zero: demana-li torradores voladores, un camp d'estrelles o el que recordis amb estima, i l'habilitat omarchy-make-screensaver s'encarrega de la resta. Un protector de pantalla fet per una altra persona és codi que s'executa a la teva màquina, com un [connector](46-shell-plugins.md), així que instal·la només el de persones en qui confies. En una màquina sense cap GPU amb què dibuixar, com la majoria de màquines virtuals, Omarchy mostra Terminal Effects triïs el que triïs.

### La pantalla de bloqueig

`Super + Ctrl + L` bloqueja la màquina. Això executa la pantalla de bloqueig de la shell d'Omarchy, apaga la pantalla, restableix la disposició del teclat a la primera perquè no escriguis la contrasenya en l'alfabet equivocat i, si el tens en execució, bloqueja 1Password en sortir.

La pantalla de bloqueig accepta una contrasenya, i també acceptarà una empremta digital un cop n'hagis configurat una. Això, i les altres maneres d'autenticar-se, es tracten a [autenticació per maquinari](38-hardware-authentication.md).

`omarchy lock screen layout` tria el seu aspecte: `field` per al camp de contrasenya sol, `clock` per a un rellotge gran a sobre, `corner` per a un rellotge petit a la cantonada, o `splash` per a la mateixa pantalla que desbloqueja la unitat. `omarchy lock screen blur off` deixa el fons de pantalla nítid, i `omarchy-shell lock preview` mostra el resultat sense bloquejar. Alguns temes porten una pantalla de bloqueig pròpia, i la teva torna quan passes al tema següent.
