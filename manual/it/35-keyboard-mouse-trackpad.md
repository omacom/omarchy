# Tastiera, mouse, trackpad

I layout di tastiera e le lingue di input si scelgono dal menu Omarchy (`Super + Space`), in _Setup > Keyboard_. Tutto il resto, come la velocità di ripetizione dei tasti, la sensibilità del puntatore, lo scorrimento naturale e i gesti del trackpad, si imposta in _Setup > Input_, che apre le impostazioni di input nel tuo editor. Qualsiasi cosa imposti lì sostituisce le impostazioni predefinite di Omarchy.

## Layout di tastiera

Scegli i layout con cui scrivi, come English e French, in _Setup > Keyboard > Layouts_. Le opzioni sono le stesse offerte dal programma di installazione. Se ne hai più di uno, premi `Super + I` per passare al successivo e `Super + Shift + I` per tornare indietro, oppure usa l'indicatore della tastiera che compare a destra della barra superiore.

## Regolazione di tastiera, mouse e trackpad

Hyprland ti permette di configurare tutti i tuoi dispositivi di input in grande dettaglio. Puoi impostare la ripetizione della tastiera a una velocità supersonica o far usare al trackpad lo scorrimento naturale. Ecco un esempio di cosa mettere in _Setup > Input_:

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

Puoi [vedere tutte le opzioni di input](https://wiki.hypr.land/Configuring/Basics/Variables/#input) sulla wiki di Hyprland.

### Il tasto compose

CapsLock funziona come un normale Caps Lock, e `Shift + CapsLock` è il tasto compose, il tasto che avvia le [emoji rapide](10-hotkeys.md#quick-emojis) e gli [altri completamenti](10-hotkeys.md#quick-completions). Se preferisci mettere il tasto compose altrove, sostituisci `omarchy:shift_caps_compose` in `kb_options`. Ad esempio, questo sposta il tasto compose su Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Usare Alt come Super

Su alcune tastiere, non è comodo usare il tasto Windows o Cmd come Super. Puoi scambiarlo con Alt con questa modifica:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Tasti funzione

La riga superiore di una tastiera per laptop invia per impostazione predefinita i tasti multimediali (volume, luminosità e così via), e tenendo premuto `Fn` ottieni F1-F12. `Fn + Esc` blocca il comportamento nell'altro modo finché non lo premi di nuovo.

La maggior parte delle tastiere ricorda quel blocco da sola. I laptop ASUS e le tastiere in stile Apple lo lasciano a Linux, che a ogni avvio le imposta sui tasti multimediali. Per farle partire invece su F1-F12, esegui `omarchy device keyboard toprow fnkeys` (e `omarchy device keyboard toprow mediakeys` per tornare indietro). Su alcuni laptop la modifica ha effetto dopo un riavvio. I Mac Apple Silicon mantengono la propria impostazione.

## Gesti del trackpad

Scorri sul trackpad per muoverti sul desktop:

| Gesto | Azione |
| --- | --- |
| Tre dita a sinistra / destra | Workspace precedente / successivo, inclusi quelli vuoti |
| Tre dita in alto | Attiva/disattiva la console AI |
| Tre dita in basso | Apri il menu Omarchy |
| Quattro dita a sinistra / destra | Sposta la finestra attiva sul workspace precedente / successivo |
| Quattro dita in basso | Attiva/disattiva lo schermo intero |

Per modificarne uno, annullalo in _Setup > Input_ prima di aggiungere il tuo [gesto del touchpad](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), perché Hyprland non accetta due gesti con le stesse dita e la stessa direzione:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Per disattivare tutti i gesti di Omarchy, imposta `omarchy_default_gestures = false` vicino all'inizio di `~/.config/hypr/hyprland.lua`, prima che vengano caricate le impostazioni predefinite di Omarchy.

Sui laptop Dell XPS con touchpad aptico, puoi anche impostare la forza del clic su low, mid o high in _Trigger > Hardware > Touchpad Haptics_.

## Scrivere in cinese, giapponese e coreano

Queste lingue si scrivono tramite un metodo di input: digiti suoni o tratti su una tastiera normale, e il metodo di input li trasforma in caratteri. Omarchy ne configura uno per te e assegna a ogni lingua gli stessi tasti di scelta rapida per cambiare.

### Configurazione

Durante l'installazione, seleziona Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin) o Hong Kong (Cangjie) quando il programma di installazione ti chiede la tastiera. Omarchy configura automaticamente la tastiera e il metodo di input corrispondente, anche durante la configurazione offline al primo avvio.

| Opzione del programma di installazione | Metodo di input |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | Mozc con un layout di tastiera US |
| Korean | Hangul standard a due set |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, nella sua disposizione Zhuyin standard |
| Hong Kong (Cangjie) | Cangjie, con le forme dei caratteri di Hong Kong |

Dopo l'installazione, aggiungi o rimuovi metodi di input in _Setup > Keyboard > Input Methods_. Come _Layouts_, il selettore si apre all'interno del menu Omarchy con le selezioni correnti già spuntate. Fai clic o premi `Enter` per attivare o disattivare un'opzione, e ogni modifica si applica subito. Deselezionare un metodo di input lo rimuove dal ciclo senza disinstallarlo, e il layout di tastiera resta disponibile.

Selezionare una lingua di input non cambia la lingua del desktop. Al contrario, scegliere Japanese, Korean o Chinese in _Setup > Region > Language_ aggiunge il suo metodo di input quando non ne hai ancora uno.

### Cambiare mentre scrivi

La digitazione inizia in modalità Latin.

| Tasto | Cosa fa |
| --- | --- |
| `Super + I` | Passa al metodo di input o layout di tastiera successivo |
| `Super + Shift + I` | Torna indietro, così con tre configurati puoi muoverti tra due vicini |
| Tocca `Shift` da solo | Esce da un metodo di input come Pinyin e passa alle lettere Latin, e torna indietro al tocco successivo, come funzionano Sogou, Microsoft Pinyin e macOS. `Shift` più una lettera continua a scrivere una maiuscola. |
| 全角/半角 (Japanese keyboards) | Attiva/disattiva l'input Japanese |
| 変換 / 無変換 (Japanese keyboards) | Attiva / disattiva l'input Japanese |
| 한/영 (Korean) | Attiva e disattiva Hangul |
| 한자 (Korean) | Converte in Hanja |

Con Korean, 한/영 e 한자 funzionano sia che la tua tastiera abbia tasti dedicati, sia che invii Right Alt e Right Ctrl per essi, come fanno molti laptop. Quindi Right Alt e Right Ctrl non sono semplici modificatori in quel caso, e la dettatura si attiva/disattiva invece con `Alt + Space`.

L'indicatore della tastiera compare a destra della barra superiore quando hai più di un layout di tastiera o metodo di input. Fai clic su di esso per cambiare lingua di input; Japanese mostra あ per hiragana. Se hai anche più layout di tastiera, fai clic con il pulsante destro sull'indicatore per scorrere tra essi.

Per scegliere tra le opzioni per i caratteri Japanese, passa a Japanese, digita una parola come `nihongo`, poi premi `Space` due volte. Premi `Enter` per confermare la scelta.

### Da sapere

- I tasti Hangul, Zhuyin e Cangjie restano nelle loro posizioni standard anche quando digiti lettere Latin con Dvorak, Colemak o AZERTY. Se i tuoi non lo fanno, perché hai aggiunto Hangul o Chewing su una versione precedente di Omarchy, deselezionalo e riselezionalo in _Setup > Keyboard > Input Methods_ per spostare lì i suoi tasti. Omarchy lascia stare un motore con cui scrivi già.
- `Ctrl + Space` resta disponibile per Tmux e Herdr, e `Shift + CapsLock` resta il tasto compose.
- `Super + I` funziona insieme a qualsiasi tasto di cambio di Fcitx che usi già, e i tuoi tasti di cambio personalizzati vengono conservati. Puoi sostituire il tasto di scelta rapida in _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy e Array sono inclusi nello stesso pacchetto di Cangjie e compaiono nel selettore _Input Methods_.
- I metodi di input e il tasto compose funzionano entrambi sul servizio [Fcitx5](https://fcitx-im.org/) già in esecuzione in ogni sessione. Per layout o tasti alternativi del motore, installa il suo strumento di impostazioni con `omarchy pkg add fcitx5-configtool` e avvialo da un terminale.

### Dal terminale

`omarchy setup keyboard` e `omarchy setup input` aprono gli stessi selettori del menu. Per aggiungere direttamente una lingua, usa `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` o `cangjie5`.
