# Tastiera, mouse, trackpad

I layout di tastiera e le lingue di input si scelgono dal menu di Omarchy (`Super + Space`), sotto _Setup > Keyboard_. Tutto il resto, come la velocità di ripetizione dei tasti, la sensibilità del puntatore, lo scorrimento naturale e le gesture del trackpad, si imposta sotto _Setup > Hardware > Input_, che apre le impostazioni di input nel tuo editor. Tutto ciò che imposti lì sostituisce i valori predefiniti di Omarchy.

## Layout di tastiera

Scegli i layout con cui scrivi, come English e French, sotto _Setup > Keyboard > Layouts_. Le scelte sono le stesse offerte dal programma di installazione. Se ne hai più di uno, premi `Super + I` per passarli in ciclo e `Super + Shift + I` per tornare indietro, oppure usa l'indicatore della tastiera che appare a destra della barra superiore.

## Regolazione di tastiera, mouse e trackpad

Hyprland ti permette di configurare tutti i tuoi input in grande dettaglio. Puoi rendere la ripetizione dei tasti supersonicamente veloce o far usare al trackpad lo scorrimento naturale. Ecco un esempio di cosa mettere sotto _Setup > Hardware > Input_:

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

Puoi [vedere tutte le opzioni di input](https://wiki.hypr.land/Configuring/Basics/Variables/#input) sul wiki di Hyprland.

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

La riga superiore di una tastiera per laptop invia per impostazione predefinita i tasti multimediali (volume, luminosità e così via), e tenendo premuto `Fn` ottieni F1-F12. `Fn + Esc` lo blocca nel modo opposto finché non lo premi di nuovo.

La maggior parte delle tastiere ricorda quel blocco da sola. I laptop ASUS e le tastiere in stile Apple lo lasciano a Linux, che a ogni avvio li imposta sui tasti multimediali. Per farli partire invece su F1-F12, esegui `omarchy device keyboard toprow fnkeys` (e `omarchy device keyboard toprow mediakeys` per tornare indietro). Su alcuni laptop la modifica ha effetto dopo un riavvio. I Mac Apple Silicon mantengono la loro impostazione.

## Gesture del trackpad

Scorri sul trackpad per muoverti sul desktop:

| Gesto | Azione |
| --- | --- |
| Tre dita a sinistra / destra | Workspace precedente / successivo, inclusi quelli vuoti |
| Tre dita in alto | Attiva/disattiva la console AI |
| Tre dita in basso | Apri il menu di Omarchy |
| Quattro dita a sinistra / destra | Sposta la finestra attiva sul workspace precedente / successivo |
| Quattro dita in basso | Attiva/disattiva lo schermo intero |

Per modificarne una, annullala sotto _Setup > Hardware > Input_ prima di aggiungere la tua [gesture del trackpad](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), perché Hyprland non accetta due gesture con le stesse dita e la stessa direzione:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Per disattivare tutte le gesture di Omarchy, imposta `omarchy_default_gestures = false` vicino all'inizio di `~/.config/hypr/hyprland.lua`, prima che vengano caricati i valori predefiniti di Omarchy.

Sui laptop Dell XPS con un touchpad aptico, puoi anche impostare la forza del clic su low, mid o high sotto _Trigger > Hardware > Touchpad Haptics_.

## Scrivere in cinese, giapponese e coreano

Queste lingue si scrivono tramite un metodo di input: digiti suoni o tratti su una tastiera normale, e il metodo di input li trasforma in caratteri. Omarchy ne configura uno per te e assegna a ogni lingua gli stessi tasti rapidi per cambiare.

### Configurazione

Durante l'installazione, seleziona Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin) o Hong Kong (Cangjie) quando il programma di installazione chiede la tua tastiera. Omarchy configura automaticamente la tastiera e il metodo di input corrispondente, anche durante la configurazione offline al primo avvio.

| Scelta nel programma di installazione | Metodo di input |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | Mozc con un layout di tastiera US |
| Korean | Hangul standard a due set |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, nella sua disposizione Zhuyin standard |
| Hong Kong (Cangjie) | Cangjie, con le forme dei caratteri di Hong Kong |

Dopo l'installazione, aggiungi o rimuovi i metodi di input sotto _Setup > Keyboard > Input Methods_. Come _Layouts_, il selettore si apre dentro il menu di Omarchy con le tue selezioni correnti spuntate. Fai clic o premi `Enter` per attivare o disattivare una scelta, e ogni modifica si applica immediatamente. Deselezionare un metodo di input lo rimuove dal ciclo senza disinstallarlo, e il layout di tastiera resta disponibile.

Selezionare una lingua di input non cambia la lingua del desktop. Al contrario, scegliere Japanese, Korean o Chinese sotto _Setup > Region > Language_ aggiunge il suo metodo di input quando non ne hai ancora nessuno.

### Cambiare mentre scrivi

La scrittura inizia in modalità Latin.

| Tasto | Cosa fa |
| --- | --- |
| `Super + I` | Passa al metodo di input o layout di tastiera successivo |
| `Super + Shift + I` | Torna indietro, così con tre configurati puoi muoverti tra due vicini |
| Tocca `Shift` da solo | Esce da un metodo di input come Pinyin e passa alle lettere latine, e torna indietro al tocco successivo, come funzionano Sogou, Microsoft Pinyin e macOS. `Shift` più una lettera continua a scrivere una maiuscola. |
| 全角/半角 (tastiere giapponesi) | Attiva/disattiva l'input giapponese |
| 変換 / 無変換 (tastiere giapponesi) | Attiva / disattiva l'input giapponese |
| 한/영 (coreano) | Attiva e disattiva Hangul |
| 한자 (coreano) | Converte in Hanja |

Con il coreano, 한/영 e 한자 funzionano sia che la tua tastiera abbia tasti dedicati sia che invii Right Alt e Right Ctrl per essi, come fanno molti laptop. Quindi Right Alt e Right Ctrl non sono semplici modificatori lì, e la dettatura si attiva/disattiva invece con `Alt + Space`.

L'indicatore della tastiera appare a destra della barra superiore quando hai più di un layout di tastiera o metodo di input. Fai clic su di esso per cambiare lingua di input; il giapponese mostra あ per hiragana. Se hai anche più layout di tastiera, fai clic con il tasto destro sull'indicatore per passarli in ciclo.

Per scegliere tra le opzioni per i caratteri giapponesi, passa al giapponese, digita una parola come `nihongo`, poi premi `Space` due volte. Premi `Enter` per accettare la tua scelta.

### Da sapere

- I tasti Hangul, Zhuyin e Cangjie restano nelle loro posizioni standard anche quando scrivi lettere latine con Dvorak, Colemak o AZERTY. Se i tuoi non lo fanno, perché hai aggiunto Hangul o Chewing su una versione precedente di Omarchy, deselezionalo e riselezionalo sotto _Setup > Keyboard > Input Methods_ per spostare lì i suoi tasti. Omarchy lascia stare un motore con cui scrivi già.
- `Ctrl + Space` resta disponibile per Tmux e Herdr, e `Shift + CapsLock` resta il tasto compose.
- `Super + I` funziona insieme a qualsiasi tasto di cambio di Fcitx che usi già, e i tuoi tasti di cambio personalizzati vengono preservati. Puoi sostituire il tasto rapido sotto _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy e Array sono nello stesso pacchetto di Cangjie e appaiono nel selettore _Input Methods_.
- I metodi di input e il tasto compose girano entrambi sul servizio [Fcitx5](https://fcitx-im.org/) già in esecuzione in ogni sessione. Per layout o tasti alternativi del motore, installa il suo strumento di impostazioni con `omarchy pkg add fcitx5-configtool` e avvialo da un terminale.

### Dal terminale

`omarchy setup keyboard` e `omarchy setup input` aprono gli stessi selettori del menu. Per aggiungere direttamente una lingua, usa `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` o `cangjie5`.
