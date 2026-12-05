# Commutadors, inactivitat i l'estalvi de pantalla

Moltes de les coses que canvies en el dia a dia no són realment un ajust. És un mode que actives durant una hora i després el tornes a desactivar: la llum nocturna mentre treballes fins tard, el no molestar mentre fas una presentació, mantenir-te despert mentre mires alguna cosa. Omarchy els anomena commutadors, i tots funcionen de la mateixa manera — una drecera de teclat, una entrada de menú i una ordre, que apunten tots al mateix interruptor.

### El menú de commutadors

`Super + Ctrl + O` obre _Trigger > Toggle_ directament, o hi pots arribar des del menú d'Omarchy (`Super + Space`). Tot el que hi ha en aquesta llista és un interruptor que pots commutar sense pensar on viu l'estat. Els interruptors de l'aspecte de l'escriptori són al costat, a _Appearance_.

Des del terminal, els mateixos interruptors són `omarchy toggle <thing>`. Executa `omarchy toggle` tot sol per veure tot el grup.

| Commutador | Drecera | Ordre |
| ------ | ------ | ------- |
| Llum nocturna | — | `omarchy toggle nightlight` |
| Silenciar les notificacions | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Mantenir-se despert (sense bloqueig per inactivitat) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Captura de fallades | — | `omarchy toggle crash-capture` |
| Estalvi de pantalla | — | `omarchy toggle screensaver` |
| Sincronització de tema de [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Barra de menú | `Super + Shift + Space` | `omarchy toggle bar` |
| Escriptori a pantalla completa (sense barra, sense buits) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animacions, desenfocament i ombres | — | `omarchy toggle animations` |
| Panell tàctil | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Pantalla tàctil | — | `omarchy device touchscreen` |
| Suspensió | — | `omarchy toggle suspend` |
| GPU híbrida | — | `omarchy device gpu hybrid` |

Els commutadors del panell tàctil, la pantalla tàctil i la GPU híbrida es troben a _Trigger > Hardware_ (`Super + Ctrl + H`) en lloc de a Toggle, ja que només apareixen quan realment tens aquest maquinari. Els del panell tàctil i la pantalla tàctil sobreviuen a una recàrrega de Hyprland — el nom del dispositiu desactivat es desa en un petit fitxer d'estat que Hyprland llegeix en iniciar-se per tornar-lo a desactivar.

_Appearance_ conté la barra de menú i les animacions, a més d'algunes coses que no són ordres `omarchy toggle` però que es comporten igual: el percentatge de bateria a la barra, la disposició per defecte de l'espai de treball i, a _Windows_, els buits entre finestres (`Super + Shift + Backspace`) i la proporció quadrada d'1 finestra (`Super + Ctrl + Backspace`).

Quan Hyprland no té cap GPU amb què dibuixar i renderitza amb la CPU (llvmpipe), com en els Mac la GPU dels quals encara no és compatible, en la majoria de màquines virtuals o quan un controlador gràfic no es carrega, Omarchy desactiva les animacions, el desenfocament i les ombres per a aquesta sessió i t'ho comunica una vegada amb una notificació. _Appearance > Animations On_ els torna a activar, i Omarchy també ho recorda per a sessions posteriors.

La majoria són simplement un fitxer de marca a `~/.local/state/omarchy/toggles/`. Si en vols comprovar un en un script, `omarchy-toggle-enabled` et dona un codi de sortida en lloc de fer-te anar a buscar-lo:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

Les marques reben el nom de l'estat desactivat — `screensaver-off`, `suspend-off`, `bar-off` —, de manera que la seva presència significa que la funció està desactivada.

### Indicadors a la barra

Quan un mode està activat, apareix un petit glif al centre de la barra superior, al costat del rellotge. És el giny d'indicadors, i mostra la gravació de pantalla, els recordatoris pendents, la llum nocturna, el no molestar i el mantenir-se despert, a més d'avisos mentre l'sudo sense contrasenya o l'inici de sessió sense contrasenya està activat, o quan algú està connectat a una sessió remota.

Els indicadors inactius estan ocults. Passa el cursor just al costat dels actius, on serien els ocults, i apareixen atenuats, de manera que pots fer clic en un per activar-lo sense saber-ne la drecera. Fer clic en un d'actiu el torna a desactivar. Si prefereixes veure'ls tots sempre, estableix `alwaysShow` a `true` a l'entrada `omarchy.indicators` de `~/.config/omarchy/shell.json` — consulta [la barra superior](05-the-top-bar.md) per saber com es configuren els ginys de la barra.

### Llum nocturna

La llum nocturna escalfa la pantalla a 4000K, i tornar-la a commutar la retorna a 6500K. Activa-la des del menú de commutadors (`Super + Ctrl + O`) o amb `omarchy toggle nightlight`. L'impulsa hyprsunset, que el commutador inicia per tu si encara no està en execució.

Per defecte, hyprsunset no fa absolutament res a la pantalla. `~/.config/hypr/hyprsunset.conf` inclou un perfil d'identitat precisament perquè la pantalla es mantingui intacta fins que demanis escalfor. Si prefereixes que canviï segons l'hora, substitueix-lo per un perfil horari:

```
profile {
    time = 20:00
    temperature = 4000
}
```

A continuació, inicia hyprsunset en iniciar la sessió afegint `o.launch_on_start("hyprsunset")` a `~/.config/hypr/autostart.lua`. La parella 4000K/6500K que utilitza el commutador és fixa, així que el fitxer de configuració és on has d'anar si vols una temperatura diferent.

### No molestar

`Super + Ctrl + Alt + ,` silencia les notificacions. Mentre està activat no apareix cap notificació emergent, i l'indicador de la campana ratllada es manté a la barra per recordar-te per què l'escriptori s'ha quedat en silenci.

Però no es perd res. Les notificacions silenciades queden retingudes: torna a posar les últimes a la pantalla amb `Super + Shift + Alt + ,`. Consulta [avisos](10-notices.md) per a la resta.

Tres tipus de missatge sí que passen: les notificacions emergents de confirmació del mateix Omarchy per alguna cosa que acabes de fer ("Theme changed", "Screenshot saved"), les alertes crítiques enviades des de la línia d'ordres i els codis de verificació. Les aplicacions de xat que ho marquen tot com a crític per posar-se davant teu per la força no compten.

### Inactivitat

La shell d'Omarchy és la propietària del comportament d'inactivitat, i els temps són un bloc `idle` de nivell superior a `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Tots dos números són segons comptats des del moment en què has quedat inactiu — no l'un des de l'altre. Així, amb els valors per defecte, l'estalvi de pantalla apareix al cap de dos minuts i mig i la pantalla de bloqueig pren el relleu als cinc minuts, tant si l'estalvi de pantalla s'ha executat com si no. Desa el fitxer i la shell recull els nous temps immediatament.

Si descartes l'estalvi de pantalla abans del termini de bloqueig, això compta com a activitat i el bloqueig pendent es cancel·la. No et quedes bloquejat per haver fet una ullada a la màquina.

Per deixar de bloquejar per inactivitat del tot, `Super + Ctrl + I` — o `omarchy toggle idle` — activa el mantenir-se despert, i l'indicador de la tassa de cafè apareix a la barra. És el que has de prémer abans d'una presentació llarga o d'una compilació que vols vigilar. Prem-lo de nou per tornar a la normalitat. `omarchy toggle idle status` imprimeix l'estat actual com a JSON si el necessites des d'un script.

Això va del bloqueig i l'estalvi de pantalla, no de l'energia. La suspensió i la hibernació tenen la seva pròpia configuració a [la suspensió del sistema](36-system-sleep.md).

### L'estalvi de pantalla

L'estalvi de pantalla d'Omarchy és art ASCII que passa per efectes de text aleatoris, amb una instància per monitor. Qualsevol tecla o moviment del ratolí en surt.

El pots iniciar a demanda des de _System > Screensaver_ (`Super + Esc`), que el força a aparèixer encara que hagis desactivat l'estalvi de pantalla per inactivitat. Per defecte no hi ha cap drecera assignada.

`omarchy toggle screensaver` és el que desactiva el d'inactivitat, si prefereixes passar directament de treballar a bloquejat. Qualsevol tecla, clic, desplaçament o moviment del ratolí el tanca.

El logotip que dibuixa el pots canviar tu, a _Appearance > Branding > Screensaver_. Puja un png o svg i Omarchy el converteix a ASCII. Consulta [la identitat de marca](41-branding.md).

### La pantalla de bloqueig

`Super + Ctrl + L` bloqueja la màquina. Això executa la pantalla de bloqueig des de la shell d'Omarchy, apaga la pantalla, restableix la disposició del teclat a la primera perquè no escriguis la contrasenya en l'alfabet equivocat i — si el tens en execució — bloqueja 1Password en sortir.

La pantalla de bloqueig accepta una contrasenya, i també acceptarà una empremta digital un cop n'hagis configurat una. Això, i les altres maneres d'autenticar-te, es tracten a [l'autenticació per maquinari](37-hardware-authentication.md).
