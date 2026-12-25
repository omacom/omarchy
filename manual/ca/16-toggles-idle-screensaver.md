# Commutadors, inactivitat i l'estalvi de pantalla

Una bona part del que canvies en el dia a dia no és ben bé un paràmetre. És un mode que actives durant una hora i després tornes a desactivar: la llum nocturna mentre treballes fins tard, el no molesteu mentre fas una presentació, mantenir-te despert mentre mires alguna cosa. Omarchy els anomena commutadors, i tots funcionen de la mateixa manera: una drecera de teclat, una entrada de menú i una ordre, tots accionant el mateix interruptor.

Aquest capítol també cobreix què passa quan t'allunyes: l'estalvi de pantalla, el bloqueig per inactivitat i la pantalla de bloqueig.

### El menú de commutadors

`Super + Ctrl + O` obre directament _Activador > Commutador_, o hi pots arribar des del menú d'Omarchy (`Super + Space`). Els interruptors per a l'aspecte de l'escriptori es troben al costat, a _Aparença_.

Des del terminal, els mateixos interruptors són `omarchy toggle <thing>`. Executa `omarchy toggle` tot sol per veure tot el grup.

| Commutador | Drecera de teclat | Ordre |
| ------ | ------ | ------- |
| Llum nocturna | — | `omarchy toggle nightlight` |
| Silenciar notificacions | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Mantenir-se despert (sense bloqueig per inactivitat) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Captura de fallades | — | `omarchy toggle crash-capture` |
| Estalvi de pantalla | — | `omarchy toggle screensaver` |
| Sincronització de tema de [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Barra superior | `Super + Shift + Space` | `omarchy toggle bar` |
| Escriptori a pantalla completa (sense barra, sense espais) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animacions, desenfocament i ombres | — | `omarchy toggle animations` |
| Tauler tàctil | tecla `Touchpad Toggle` | `omarchy device touchpad` |
| Pantalla tàctil | — | `omarchy device touchscreen` |
| Suspensió | — | `omarchy toggle suspend` |
| GPU híbrida | — | `omarchy device gpu hybrid` |

Els interruptors del tauler tàctil, de la pantalla tàctil i de la GPU híbrida es troben a _Activador > Maquinari_ (`Super + Ctrl + H`) i no a Commutador, ja que només apareixen quan realment tens aquest maquinari. Un tauler tàctil o una pantalla tàctil que desactivis romandrà desactivat després d'un reinici.

_Aparença_ conté la barra superior (a _Barra de menú_) i les animacions, a més d'algunes coses que no són ordres `omarchy toggle` però que es comporten igual: el percentatge de bateria a la barra superior, la disposició predeterminada de l'espai de treball i, a _Finestres_, els espais entre finestres (`Super + Shift + Backspace`) i l'aspecte quadrat d'1 finestra (`Super + Ctrl + Backspace`).

Quan l'escriptori no té cap GPU amb què dibuixar i ha de dibuixar amb la CPU, com passa als Mac la GPU dels quals encara no és compatible, a la majoria de màquines virtuals o quan un controlador gràfic no es carrega, Omarchy desactiva les animacions, el desenfocament i les ombres per a aquesta sessió i t'ho comunica una sola vegada amb una notificació. _Aparença > Animacions activades_ els torna a activar, i Omarchy també ho recorda per a sessions posteriors.

Per comprovar un commutador des d'un script, fes servir `omarchy toggle enabled`, que respon amb el seu codi de sortida:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

La majoria de commutadors són un fitxer de marca a `~/.local/state/omarchy/toggles/`. Les marques s'anomenen segons l'estat desactivat (`screensaver-off`, `suspend-off`, `bar-off`), de manera que la seva presència significa que la funció està desactivada.

### Indicadors a la barra superior

Quan un mode està activat, apareix un glif petit al mig de la barra superior, al costat del rellotge. Fes-hi clic per tornar a desactivar el mode. Consulta [indicadors](09-the-top-bar.md#indicators) per saber què significa cadascun i com fer que siguin sempre visibles.

### Llum nocturna

La llum nocturna escalfa la pantalla fins a 4000K, i si la tornes a commutar, la retorna a 6500K. Activa-la des del menú de commutadors (`Super + Ctrl + O`) o amb `omarchy toggle nightlight`. La gestiona un programa anomenat hyprsunset, que el commutador inicia per tu si encara no s'està executant.

Per defecte, la pantalla es manté intacta fins que demanes calidesa. Si prefereixes que canviï segons el rellotge, obre _Configuració > Config > Hyprsunset_ i substitueix el perfil per un perfil horari:

```
profile {
    time = 20:00
    temperature = 4000
}
```

A continuació, inicia hyprsunset en iniciar la sessió afegint `o.launch_on_start("hyprsunset")` a `~/.config/hypr/autostart.lua`. La parella 4000K/6500K que fa servir el commutador és fixa, de manera que _Configuració > Config > Hyprsunset_ també és on has d'anar si vols una temperatura diferent.

### No molesteu

`Super + Ctrl + Alt + ,` silencia les notificacions, i l'indicador de la campana ratllada es manté a la barra superior mentre està activat. No es perd res: les notificacions silenciades es retenen, i `Super + Shift + Alt + ,` torna a mostrar a la pantalla les últimes. Consulta [silenciar les notificacions](12-notices.md#silencing-notifications) per saber què continua passant.

### Inactivitat

Quan deixes de fer servir la màquina, l'estalvi de pantalla s'inicia al cap de dos minuts i mig i la pantalla es bloqueja al cap de cinc. Els temps són un bloc `idle` de nivell superior a `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Tots dos nombres són segons comptats des del moment en què has entrat en inactivitat, no l'un des de l'altre. Així, amb els valors predeterminats, la pantalla de bloqueig pren el relleu als cinc minuts, tant si l'estalvi de pantalla s'ha executat com si no. Desa el fitxer i la shell recull els nous temps immediatament.

Si tanques l'estalvi de pantalla abans del termini de bloqueig, això compta com a activitat i el bloqueig pendent es cancel·la. No et quedes bloquejat per haver fet una ullada a la màquina.

Per deixar de bloquejar per inactivitat completament, `Super + Ctrl + I` (o `omarchy toggle idle`) activa el mantenir-se despert, i l'indicador de la tassa de cafè apareix a la barra superior. És el que has de prémer abans d'una presentació llarga o d'una compilació que vulguis observar. Torna'l a prémer per tornar a la normalitat. `omarchy toggle idle status` imprimeix l'estat actual com a JSON si el necessites des d'un script.

Això va de bloqueig i de l'estalvi de pantalla, no d'energia. La suspensió i la hibernació tenen la seva pròpia configuració a [suspensió del sistema](37-system-sleep.md).

### L'estalvi de pantalla

L'estalvi de pantalla d'Omarchy és art ASCII que passa per efectes de text aleatoris, una instància per monitor. Qualsevol tecla, clic, desplaçament o moviment del ratolí el tanca.

El pots iniciar a demanda des de _Sistema > Estalvi de pantalla_ (`Super + Esc` obre el menú Sistema), cosa que el força a aparèixer fins i tot si has desactivat l'estalvi de pantalla per inactivitat. Per defecte, no té cap drecera de teclat pròpia.

`omarchy toggle screensaver` és el que desactiva el d'inactivitat, si prefereixes passar directament de treballar a bloquejat.

El logotip que dibuixa el pots canviar tu, a _Aparença > Imatge de marca > Estalvi de pantalla_. Puja un png o svg i Omarchy el converteix a ASCII. Consulta [imatge de marca](42-branding.md).

Aquest s'anomena Terminal Effects, i és el predeterminat, però no és l'únic. Tria _Medusa_ a _Aparença > Estalvi de pantalla_ per veure meduses translúcides nedant cap a la llum, amb els colors del teu tema. En triar-ne un, es mostra immediatament.

_Instal·la_ sota la llista n'afegeix un des d'un repositori git (`omarchy screensaver install <url>`), i _Actualitza_ i _Elimina_ apareixen un cop en tens algun de propi. O fes que el teu agent en creï un des de zero: demana-li torradores voladores, un camp d'estrelles o el que recordis amb estima, i l'habilitat omarchy-make-screensaver s'encarrega de la resta. Un estalvi de pantalla fet per algú altre és codi que s'executa a la teva màquina, com un [connector](46-shell-plugins.md), de manera que instal·la només de persones de confiança. En una màquina sense GPU amb què dibuixar, com la majoria de màquines virtuals, Omarchy mostra Terminal Effects triïs el que triïs.

### La pantalla de bloqueig

`Super + Ctrl + L` bloqueja la màquina. Això executa la pantalla de bloqueig de la shell d'Omarchy, apaga la pantalla, restableix la disposició del teclat a la primera perquè no escriguis la contrasenya en l'alfabet equivocat i, si el tens en execució, bloqueja 1Password en sortir.

La pantalla de bloqueig accepta una contrasenya, i també acceptarà una empremta digital un cop n'hagis configurat una. Això, i les altres maneres d'autenticar-te, es tracten a [autenticació per maquinari](38-hardware-authentication.md).
