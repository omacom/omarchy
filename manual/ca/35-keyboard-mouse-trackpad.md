# Teclat, ratolí i panell tàctil

Les distribucions de teclat i els idiomes d'entrada es trien des del menú d'Omarchy (`Super + Space`), a _Configuració > Teclat_. Tot el que és més detallat, com la velocitat de repetició de les tecles, la sensibilitat del punter, el desplaçament natural i els gestos del panell tàctil, es configura a _Configuració > Maquinari > Entrada_, que obre la configuració d'entrada al teu editor. Tot el que hi configuris substitueix els valors per defecte d'Omarchy.

## Distribucions de teclat

Tria les distribucions amb què escrius, com l'anglès i el francès, a _Configuració > Teclat > Distribucions_. Les opcions són les mateixes que oferia l'instal·lador. Si en tens més d'una, prem `Super + I` per passar d'una a l'altra i `Super + Shift + I` per tornar enrere, o fes servir l'indicador de teclat que apareix a la dreta de la barra superior.

## Ajustar el teclat, el ratolí i el panell tàctil

Hyprland et permet configurar totes les entrades amb molt de detall. Pots fer que la repetició del teclat sigui supersònicament ràpida o fer que el panell tàctil faci servir el desplaçament natural. Aquí tens un exemple del que pots posar a _Configuració > Maquinari > Entrada_:

```lua
hl.config({
  input = {
    -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt
    kb_layout = "us,dk",
    kb_options = "omarchy:shift_caps_compose,grp:alts_toggle",

    -- Change speed of keyboard repeat
    repeat_rate = 40,
    repeat_delay = 600,

    -- Increase sensitivity for mouse/trackpad (default: 0)
    sensitivity = 0.35,

    touchpad = {
      -- Use natural (inverse) scrolling
      natural_scroll = true,

      -- Use two-finger clicks for right-click instead of lower-right corner
      clickfinger_behavior = true,

      -- Control the speed of your scrolling
      scroll_factor = 0.3,
    },
  },
})

-- Scroll faster in the terminal
o.window("(Alacritty|kitty|foot)", { scroll_touchpad = 1.5 })
```

Pots [veure totes les opcions d'entrada](https://wiki.hypr.land/Configuring/Basics/Variables/#input) a la wiki de Hyprland.

### La tecla de composició

CapsLock funciona com una tecla de bloqueig de majúscules normal, i `Shift + CapsLock` és la tecla de composició, la tecla que inicia els [emojis ràpids](10-hotkeys.md#quick-emojis) i [altres complecions](10-hotkeys.md#quick-completions). Si prefereixes tenir la tecla de composició en un altre lloc, substitueix `omarchy:shift_caps_compose` a `kb_options`. Per exemple, això mou la tecla de composició a Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Fer servir Alt com a Super

En alguns teclats, no és pràctic fer servir la tecla Windows o Cmd com a Super. Pots intercanviar-la amb Alt amb aquest canvi:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Tecles de funció

La fila superior d'un teclat de portàtil envia les tecles multimèdia (volum, brillantor, etc.) per defecte, i si mantens premuda `Fn` obtens F1-F12. `Fn + Esc` ho bloqueja en el sentit contrari fins que ho tornis a prémer.

La majoria de teclats recorden aquest bloqueig per si mateixos. Els portàtils ASUS i els teclats d'estil Apple ho deixen en mans de Linux, que els inicia amb les tecles multimèdia a cada arrencada. Perquè comencin amb F1-F12, executa `omarchy device keyboard toprow fnkeys` (i `omarchy device keyboard toprow mediakeys` per tornar enrere). En alguns portàtils, el canvi s'aplica després de reiniciar. Els Mac amb Apple Silicon mantenen la seva pròpia configuració.

## Gestos del panell tàctil

Fes lliscar els dits pel panell tàctil per moure't per l'escriptori:

| Gest | Acció |
| --- | --- |
| Tres dits a l'esquerra / a la dreta | Espai de treball anterior / següent, inclosos els buits |
| Tres dits amunt | Activa o desactiva la consola d'IA |
| Tres dits avall | Obre el menú d'Omarchy |
| Quatre dits a l'esquerra / a la dreta | Mou la finestra activa a l'espai de treball anterior / següent |
| Quatre dits avall | Activa o desactiva la pantalla completa |

Per canviar-ne un, desactiva'l a _Configuració > Maquinari > Entrada_ abans d'afegir el teu propi [gest del panell tàctil](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), perquè Hyprland no acceptarà dos gestos amb els mateixos dits i la mateixa direcció:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Per desactivar tots els gestos d'Omarchy, estableix `omarchy_default_gestures = false` a prop de la part superior de `~/.config/hypr/hyprland.lua`, abans que es carreguin els valors per defecte d'Omarchy.

En portàtils Dell XPS amb un panell tàctil hàptic, també pots establir la força del clic en baixa, mitjana o alta a _Activador > Maquinari > Hàptica del panell tàctil_.

## Escriure en xinès, japonès i coreà

Aquests idiomes s'escriuen mitjançant un mètode d'entrada: escrius sons o traços en un teclat normal, i el mètode d'entrada els converteix en caràcters. Omarchy te'n configura un i dona a tots els idiomes les mateixes tecles ràpides de canvi.

### Configurar-ho

Durant la instal·lació, selecciona japonès, coreà, xinès (simplificat, Pinyin), Taiwan (Zhuyin) o Hong Kong (Cangjie) quan l'instal·lador et demani el teclat. Omarchy configura el teclat i el mètode d'entrada corresponent automàticament, també durant la configuració inicial sense connexió en la primera arrencada.

| Opció de l'instal·lador | Mètode d'entrada |
| --- | --- |
| Japonès | Mozc |
| Japonès (teclat dels EUA) | Mozc amb una distribució de teclat dels EUA |
| Coreà | Hangul estàndard de dos conjunts |
| Xinès (simplificat, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, en la seva disposició estàndard de Zhuyin |
| Hong Kong (Cangjie) | Cangjie, amb les formes de caràcters de Hong Kong |

Després de la instal·lació, afegeix o elimina mètodes d'entrada a _Configuració > Teclat > Mètodes d'entrada_. Com _Distribucions_, el selector s'obre dins del menú d'Omarchy amb les teves seleccions actuals marcades. Fes clic o prem `Enter` per activar o desactivar una opció, i cada canvi s'aplica immediatament. Desseleccionar un mètode d'entrada l'elimina del cicle sense desinstal·lar-lo, i la distribució de teclat continua disponible.

Seleccionar un idioma d'entrada no canvia l'idioma de l'escriptori. A la inversa, triar japonès, coreà o xinès a _Configuració > Regió > Idioma_ hi afegeix el seu mètode d'entrada quan encara no en tens cap.

### Canviar mentre escrius

L'escriptura comença en mode llatí.

| Tecla | Què fa |
| --- | --- |
| `Super + I` | Passa al mètode d'entrada o a la distribució de teclat següent |
| `Super + Shift + I` | Torna enrere, de manera que amb tres de configurats pots moure't entre dos de veïns |
| Tocar `Shift` tot sol | Surt d'un mètode d'entrada com Pinyin i passa a les lletres llatines, i hi torna amb el toc següent, tal com funcionen Sogou, Microsoft Pinyin i macOS. `Shift` més una lletra continua escrivint una majúscula. |
| 全角/半角 (teclats japonesos) | Activa o desactiva l'entrada japonesa |
| 変換 / 無変換 (teclats japonesos) | Activa / desactiva l'entrada japonesa |
| 한/영 (coreà) | Activa i desactiva Hangul |
| 한자 (coreà) | Converteix a Hanja |

Amb el coreà, 한/영 i 한자 funcionen tant si el teu teclat té tecles dedicades com si els envia amb Right Alt i Right Ctrl, com fan molts portàtils. Per tant, Right Alt i Right Ctrl no hi són modificadors normals, i el dictat s'activa i es desactiva amb `Alt + Space`.

L'indicador de teclat apareix a la dreta de la barra superior quan tens més d'una distribució de teclat o més d'un mètode d'entrada. Fes-hi clic per canviar d'idioma d'entrada; el japonès mostra あ per a l'hiragana. Si també tens diverses distribucions de teclat, fes clic amb el botó dret a l'indicador per passar d'una a l'altra.

Per triar entre les opcions de caràcters japonesos, canvia al japonès, escriu una paraula com `nihongo` i prem `Space` dues vegades. Prem `Enter` per acceptar la teva elecció.

### Coses que convé saber

- Les tecles de Hangul, Zhuyin i Cangjie es mantenen en les seves posicions estàndard fins i tot quan escrius lletres llatines amb Dvorak, Colemak o AZERTY. Si les teves no ho fan, perquè vas afegir Hangul o Chewing en una versió anterior d'Omarchy, desselecciona'l i torna'l a seleccionar a _Configuració > Teclat > Mètodes d'entrada_ per moure'n les tecles allà. Omarchy no toca un motor amb el qual ja escrius.
- `Ctrl + Space` continua disponible per a Tmux i Herdr, i `Shift + CapsLock` continua sent la tecla de composició.
- `Super + I` funciona juntament amb qualsevol tecla de canvi de Fcitx que ja facis servir, i les teves tecles de canvi personalitzades es conserven. Pots substituir la tecla ràpida a _Configuració > Teclat > Combinacions de tecles_.
- Quick, Boshiamy i Array venen en el mateix paquet que Cangjie i apareixen al selector de _Mètodes d'entrada_.
- Els mètodes d'entrada i la tecla de composició funcionen tots dos sobre el servei [Fcitx5](https://fcitx-im.org/) que ja s'executa en cada sessió. Per a distribucions o tecles de motor alternatives, instal·la la seva eina de configuració amb `omarchy pkg add fcitx5-configtool` i inicia-la des d'un terminal.

### Des del terminal

`omarchy setup keyboard` i `omarchy setup input` obren els mateixos selectors que el menú. Per afegir un idioma directament, fes servir `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` o `cangjie5`.
