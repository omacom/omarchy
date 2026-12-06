# Teclat, ratolí i panell tàctil

Les distribucions del teclat i els idiomes d'entrada es trien des del menú d'Omarchy (`Super + Space`), a _Setup > Keyboard_. Tot el que és més detallat, com ara la velocitat de repetició de les tecles, la sensibilitat del punter, el desplaçament natural i els gestos del panell tàctil, es configura a _Setup > Input_, que obre la configuració d'entrada amb l'editor. Qualsevol cosa que hi definiu substitueix els valors per defecte d'Omarchy.

## Distribucions del teclat

Trieu les distribucions amb les quals escriviu, com ara l'anglès i el francès, a _Setup > Keyboard > Keyboard Inputs_. Les opcions són les mateixes que us va oferir l'instal·lador. Si en teniu més d'una, premeu `Super + I` per anar passant d'una a l'altra i `Super + Shift + I` per tornar enrere, o feu servir l'indicador del teclat que apareix a la dreta de la barra superior.

## Ajust del teclat, el ratolí i el panell tàctil

Hyprland us permet configurar totes les entrades amb molt de detall. Podeu fer que la repetició del teclat sigui supersònicament ràpida o que el panell tàctil faci servir el desplaçament natural. Aquí teniu un exemple del que podeu posar a _Setup > Input_:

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

Podeu [veure totes les opcions d'entrada](https://wiki.hypr.land/Configuring/Basics/Variables/#input) a la wiki de Hyprland.

### La tecla de composició

CapsLock funciona com un bloqueig de majúscules normal, i `Shift + CapsLock` és la tecla de composició, la tecla que inicia [els emojis ràpids](10-hotkeys.md#quick-emojis) i [altres complecions](10-hotkeys.md#quick-completions). Si preferiu tenir la tecla de composició en un altre lloc, substituïu `omarchy:shift_caps_compose` a `kb_options`. Per exemple, això mou la tecla de composició a Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Ús d'Alt com a Super

En alguns teclats, no és còmode fer servir la tecla Windows o Cmd com a Super. La podeu intercanviar amb Alt amb aquest canvi:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Tecles de funció

La fila superior d'un teclat de portàtil envia per defecte les tecles multimèdia (volum, brillantor, etc.), i si manteniu premuda `Fn` obtindreu F1-F12. `Fn + Esc` ho bloqueja en l'ordre invers fins que ho torneu a prémer.

La majoria de teclats recorden aquest bloqueig per si mateixos. Els portàtils ASUS i els teclats d'estil Apple ho deixen a Linux, que els inicia amb les tecles multimèdia a cada arrencada. Perquè comencin amb F1-F12, executeu `omarchy device keyboard toprow fnkeys` (i `omarchy device keyboard toprow mediakeys` per tornar enrere). En alguns portàtils fa efecte després de reiniciar. Els Mac amb Apple Silicon conserven la seva pròpia configuració.

## Gestos del panell tàctil

Feu lliscar el dit pel panell tàctil per moure-us per l'escriptori:

| Gest | Acció |
| --- | --- |
| Tres dits cap a l'esquerra / dreta | Espai de treball anterior / següent, inclosos els buits |
| Tres dits cap amunt | Commuta la consola d'IA |
| Tres dits cap avall | Obre el menú d'Omarchy |
| Quatre dits cap a l'esquerra / dreta | Mou la finestra activa a l'espai de treball anterior / següent |
| Quatre dits cap avall | Commuta la pantalla completa |

Per canviar-ne un, desactiveu-lo a _Setup > Input_ abans d'afegir el vostre [gest del panell tàctil](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), ja que Hyprland no acceptarà dos gestos amb els mateixos dits i la mateixa direcció:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Per desactivar tots els gestos d'Omarchy, definiu `omarchy_default_gestures = false` a prop de l'inici de `~/.config/hypr/hyprland.lua`, abans que es carreguin els valors per defecte d'Omarchy.

En els portàtils Dell XPS amb panell tàctil hàptic, també podeu definir la intensitat del clic com a baixa, mitjana o alta a _Trigger > Hardware > Touchpad Haptics_.

## Escriure en xinès, japonès i coreà

Aquestes llengües s'escriuen mitjançant un mètode d'entrada: escriviu sons o traços en un teclat normal, i el mètode d'entrada els converteix en caràcters. Omarchy us en configura un i ofereix a totes les llengües les mateixes tecles ràpides de canvi.

### Configurar-ho

En instal·lar, seleccioneu japonès, coreà, xinès (simplificat, Pinyin), Taiwan (Zhuyin) o Hong Kong (Cangjie) quan l'instal·lador us demani el teclat. Omarchy configura el teclat i el mètode d'entrada corresponent automàticament, també durant la configuració de la primera arrencada sense connexió.

| Opció de l'instal·lador | Mètode d'entrada |
| --- | --- |
| Japonès | Mozc |
| Japonès (teclat dels EUA) | Mozc amb una distribució de teclat dels EUA |
| Coreà | Hangul estàndard de dos conjunts |
| Xinès (simplificat, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, en la seva disposició Zhuyin estàndard |
| Hong Kong (Cangjie) | Cangjie, amb formes de caràcters de Hong Kong |

Després de la instal·lació, afegiu o elimineu mètodes d'entrada a _Setup > Keyboard > Input Methods_. Igual que _Keyboard Inputs_, el selector s'obre dins del menú d'Omarchy amb les vostres seleccions actuals marcades. Feu clic o premeu `Enter` per commutar una opció, i cada canvi s'aplica immediatament. Desseleccionar un mètode d'entrada l'elimina del cicle sense desinstal·lar-lo, i la distribució del teclat continua disponible.

Seleccionar un idioma d'entrada no canvia l'idioma de l'escriptori. A l'inrevés, triar japonès, coreà o xinès a _Setup > Region > Language_ hi afegeix el seu mètode d'entrada quan encara no en teniu cap.

### Canviar mentre escriviu

En començar a escriure, sou en mode llatí.

| Tecla | Què fa |
| --- | --- |
| `Super + I` | Passa al següent mètode d'entrada o distribució de teclat |
| `Super + Shift + I` | Torna enrere en el cicle, de manera que amb tres de configurats podeu moure-us entre dos veïns |
| Prémer `Shift` sol | Surt d'un mètode d'entrada com Pinyin cap a les lletres llatines, i hi torna amb el següent toc, tal com funcionen Sogou, Microsoft Pinyin i macOS. `Shift` més una lletra continua escrivint una majúscula. |
| 全角/半角 (teclats japonesos) | Commuta l'entrada japonesa |
| 変換 / 無変換 (teclats japonesos) | Activa / desactiva l'entrada japonesa |
| 한/영 (coreà) | Activa i desactiva Hangul |
| 한자 (coreà) | Converteix a Hanja |

Amb el coreà, 한/영 i 한자 funcionen tant si el teclat té tecles dedicades com si envia Right Alt i Right Ctrl per a aquestes funcions, com fan molts portàtils. Així doncs, Right Alt i Right Ctrl no hi són modificadors normals, i el dictat es commuta amb `Alt + Space`.

L'indicador del teclat apareix a la dreta de la barra superior un cop teniu més d'una distribució de teclat o mètode d'entrada. Feu-hi clic per canviar d'idioma d'entrada; el japonès mostra あ per a hiragana. Si també teniu diverses distribucions de teclat, feu clic amb el botó dret a l'indicador per anar passant d'una a l'altra.

Per triar entre les opcions de caràcters japonesos, canvieu a japonès, escriviu una paraula com ara `nihongo` i premeu `Space` dues vegades. Premeu `Enter` per acceptar la vostra elecció.

### És bo saber-ho

- Les tecles de Hangul, Zhuyin i Cangjie es mantenen en les seves posicions estàndard encara que escriviu lletres llatines amb Dvorak, Colemak o AZERTY. Si les vostres no ho fan, perquè vau afegir Hangul o Chewing en una versió antiga d'Omarchy, desseleccioneu-lo i torneu-lo a seleccionar a _Setup > Keyboard > Input Methods_ per moure-hi les seves tecles. Omarchy no toca un motor amb el qual ja escriviu.
- `Ctrl + Space` continua disponible per a Tmux i Herdr, i `Shift + CapsLock` continua sent la tecla de composició.
- `Super + I` funciona juntament amb qualsevol tecla de canvi de Fcitx que ja feu servir, i les vostres tecles de canvi personalitzades es conserven. Podeu substituir la tecla ràpida a _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy i Array venen en el mateix paquet que Cangjie i apareixen al selector _Input Methods_.
- Els mètodes d'entrada i la tecla de composició s'executen tots dos sobre el servei [Fcitx5](https://fcitx-im.org/) que ja està en funcionament en cada sessió. Per a distribucions o tecles alternatives del motor, instal·leu la seva eina de configuració amb `omarchy pkg add fcitx5-configtool` i inicieu-la des d'un terminal.

### Des del terminal

`omarchy setup keyboard` i `omarchy setup input` obren els mateixos selectors que el menú. Per afegir un idioma directament, feu servir `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` o `cangjie5`.
