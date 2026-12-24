# Teclat, ratolí i trackpad

Les disposicions de teclat i els idiomes d'entrada es trien des del menú d'Omarchy (`Super + Space`), a _Configuració > Teclat_. Tot el que és més detallat, com ara la velocitat de repetició de les tecles, la sensibilitat del punter, el desplaçament natural i els gestos del trackpad, es defineix a _Configuració > Entrada_, que obre la configuració d'entrada al teu editor. Tot el que hi defineixis substitueix els valors per defecte d'Omarchy.

## Disposicions de teclat

Tria les disposicions amb què escrius, com ara l'anglès i el francès, a _Configuració > Teclat > Disposicions_. Les opcions són les mateixes que va oferir l'instal·lador. Si en tens més d'una, prem `Super + I` per anar passant d'una a l'altra i `Super + Shift + I` per anar enrere, o fes servir l'indicador de teclat que apareix a la dreta de la barra superior.

## Ajustament del teclat, el ratolí i el trackpad

Hyprland et permet configurar totes les entrades amb molt de detall. Pots fer que la repetició del teclat sigui supersònicament ràpida o fer que el trackpad utilitzi el desplaçament natural. Aquí tens un exemple del que cal posar a _Configuració > Entrada_:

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

Pots [veure totes les opcions d'entrada](https://wiki.hypr.land/Configuring/Basics/Variables/#input) al wiki de Hyprland.

### La tecla de composició

CapsLock funciona com un bloqueig de majúscules normal, i `Shift + CapsLock` és la tecla de composició, la tecla que inicia els [emojis ràpids](10-hotkeys.md#quick-emojis) i [altres complecions](10-hotkeys.md#quick-completions). Si prefereixes tenir la tecla de composició en un altre lloc, substitueix `omarchy:shift_caps_compose` a `kb_options`. Per exemple, això mou la tecla de composició a Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Ús d'Alt com a Super

En alguns teclats, no és còmode fer servir la tecla Windows o Cmd com a Super. Pots intercanviar-la amb Alt amb aquest canvi:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Tecles de funció

La fila superior d'un teclat de portàtil envia les tecles multimèdia (volum, brillantor, etc.) per defecte, i si mantens premuda `Fn` obtens F1-F12. `Fn + Esc` ho bloqueja en l'altre sentit fins que ho tornis a prémer.

La majoria de teclats recorden aquest bloqueig per si mateixos. Els portàtils ASUS i els teclats d'estil Apple ho deixen a Linux, que els inicia amb les tecles multimèdia a cada arrencada. Perquè comencin amb F1-F12, executa `omarchy device keyboard toprow fnkeys` (i `omarchy device keyboard toprow mediakeys` per tornar enrere). En alguns portàtils pren efecte després de reiniciar. Els Mac amb Apple Silicon mantenen la seva pròpia configuració.

## Gestos del trackpad

Llisca sobre el trackpad per moure't per l'escriptori:

| Gest | Acció |
| --- | --- |
| Tres dits a l'esquerra / dreta | Espai de treball anterior / següent, inclosos els buits |
| Tres dits amunt | Activa o desactiva la consola d'IA |
| Tres dits avall | Obre el menú d'Omarchy |
| Quatre dits a l'esquerra / dreta | Mou la finestra activa a l'espai de treball anterior / següent |
| Quatre dits avall | Activa o desactiva la pantalla completa |

Per canviar-ne un, desactiva'l a _Configuració > Entrada_ abans d'afegir el teu propi [gest del trackpad](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), perquè Hyprland no acceptarà dos gestos amb els mateixos dits i en la mateixa direcció:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Per desactivar tots els gestos d'Omarchy, defineix `omarchy_default_gestures = false` a prop de la part superior de `~/.config/hypr/hyprland.lua`, abans que es carreguin els valors per defecte d'Omarchy.

Als portàtils Dell XPS amb un trackpad hàptic, també pots definir la força del clic en baixa, mitjana o alta a _Activador > Maquinari > Hàptica del trackpad_.

## Escrivint en xinès, japonès i coreà

Aquestes llengües s'escriuen mitjançant un mètode d'entrada: escrius sons o traços en un teclat normal, i el mètode d'entrada els converteix en caràcters. Omarchy te'n configura un i proporciona a totes les llengües les mateixes tecles d'accés ràpid per canviar.

### Configuració

A la instal·lació, selecciona japonès, coreà, xinès (simplificat, Pinyin), Taiwan (Zhuyin) o Hong Kong (Cangjie) quan l'instal·lador et demani el teclat. Omarchy configura el teclat i el mètode d'entrada corresponent automàticament, també durant la configuració fora de línia del primer arrencament.

| Opció de l'instal·lador | Mètode d'entrada |
| --- | --- |
| Japonès | Mozc |
| Japonès (teclat dels EUA) | Mozc amb una disposició de teclat dels EUA |
| Coreà | Hangul estàndard de dos conjunts |
| Xinès (simplificat, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, en la seva disposició Zhuyin estàndard |
| Hong Kong (Cangjie) | Cangjie, amb formes de caràcters de Hong Kong |

Després de la instal·lació, afegeix o elimina mètodes d'entrada a _Configuració > Teclat > Mètodes d'entrada_. Com _Disposicions_, el selector s'obre dins del menú d'Omarchy amb les teves seleccions actuals marcades. Fes clic o prem `Enter` per activar o desactivar una opció, i cada canvi s'aplica immediatament. Desseleccionar un mètode d'entrada l'elimina del cicle sense desinstal·lar-lo, i la disposició de teclat continua disponible.

Seleccionar un idioma d'entrada no canvia l'idioma de l'escriptori. A la inversa, triar japonès, coreà o xinès a _Configuració > Regió > Idioma_ afegeix el seu mètode d'entrada quan encara no en tens cap.

### Canvi mentre escrius

L'escriptura comença en mode llatí.

| Tecla | Què fa |
| --- | --- |
| `Super + I` | Passa al següent mètode d'entrada o disposició de teclat |
| `Super + Shift + I` | Torna enrere, de manera que amb tres configurats pots moure't entre dos veïns |
| Prem `Shift` tot sol | Surt d'un mètode d'entrada com Pinyin i passa a lletres llatines, i torna amb el següent toc, de la manera com funcionen Sogou, Microsoft Pinyin i macOS. `Shift` més una lletra continua escrivint una majúscula. |
| 全角/半角 (teclats japonesos) | Activa o desactiva l'entrada japonesa |
| 変換 / 無変換 (teclats japonesos) | Activa / desactiva l'entrada japonesa |
| 한/영 (coreà) | Activa i desactiva el Hangul |
| 한자 (coreà) | Converteix a Hanja |

Amb el coreà, 한/영 i 한자 funcionen tant si el teu teclat té tecles dedicades com si envia Right Alt i Right Ctrl per a elles, com fan molts portàtils. Per tant, Right Alt i Right Ctrl no hi són modificadors simples, i el dictat s'activa o desactiva amb `Alt + Space`.

L'indicador de teclat apareix a la dreta de la barra superior quan tens més d'una disposició de teclat o mètode d'entrada. Fes-hi clic per canviar els idiomes d'entrada; el japonès mostra あ per a l'hiragana. Si també tens diverses disposicions de teclat, fes clic amb el botó dret a l'indicador per anar passant d'una a l'altra.

Per triar entre les opcions de caràcters japonesos, canvia al japonès, escriu una paraula com ara `nihongo` i prem `Space` dues vegades. Prem `Enter` per acceptar la teva elecció.

### És bo saber-ho

- Les tecles de Hangul, Zhuyin i Cangjie es mantenen en les seves posicions estàndard encara que escriguis lletres llatines amb Dvorak, Colemak o AZERTY. Si les teves no ho fan, perquè vas afegir Hangul o Chewing en una versió anterior d'Omarchy, desselecciona i torna a seleccionar a _Configuració > Teclat > Mètodes d'entrada_ per moure-hi les tecles. Omarchy deixa en pau un motor amb què ja escrius.
- `Ctrl + Space` continua disponible per a Tmux i Herdr, i `Shift + CapsLock` continua sent la tecla de composició.
- `Super + I` funciona juntament amb qualsevol tecla de canvi de Fcitx que ja utilitzis, i les teves tecles de canvi personalitzades es conserven. Pots substituir la tecla d'accés ràpid a _Configuració > Teclat > Dreceres de teclat_.
- Quick, Boshiamy i Array venen en el mateix paquet que Cangjie i apareixen al selector de _Mètodes d'entrada_.
- Els mètodes d'entrada i la tecla de composició funcionen tots dos sobre el servei [Fcitx5](https://fcitx-im.org/) que ja s'executa en cada sessió. Per a disposicions o tecles de motor alternatives, instal·la la seva eina de configuració amb `omarchy pkg add fcitx5-configtool` i inicia-la des d'un terminal.

### Des del terminal

`omarchy setup keyboard` i `omarchy setup input` obren els mateixos selectors que el menú. Per afegir un idioma directament, fes servir `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` o `cangjie5`.
