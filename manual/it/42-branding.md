# Branding

Sia lo screensaver sia la schermata About mostrano il logo di Omarchy, disegnato con caratteri di testo. Puoi sostituirlo con il logo della tua azienda, con una tua creazione o con qualche parola. Entrambi si cambiano in _Aspetto > Branding_ nel menu di Omarchy (`Super + Space`).

### Screensaver

Cambia il logo dello screensaver in _Aspetto > Branding > Screensaver_. È un logo ASCII, quindi puoi modificare il testo direttamente, ma puoi anche fornirgli un'immagine png o svg e Omarchy la converte in ASCII. Ha un aspetto davvero fico.

![Lo screensaver che anima il logo di Omarchy con caratteri di testo](images/branding-screensaver.webp)

In quel menu ci sono tre voci:

- **Modifica testo** apre `~/.config/omarchy/branding/screensaver.txt` nel tuo editor. Digita o incolla quello che vuoi: arte ASCII, il tuo nome, una parolaccia. Salva ed esci e lo screensaver si avvia immediatamente, così puoi vederlo.
- **Imposta da immagine** apre un selettore di file per un png o svg, lo converte in ASCII e te ne mostra il risultato. I loghi con una silhouette netta funzionano molto meglio delle foto.
- **Ripristina predefinito** rimette il logo di Omarchy.

### Schermata About

Le stesse tre opzioni si trovano in _Aspetto > Branding > About_ per la schermata _About_ che apri dal menu di Omarchy e funzionano in modo identico. Il file è `~/.config/omarchy/branding/about.txt` e la finestra About si apre dopo ogni modifica. L'immagine About viene convertita in una dimensione più piccola rispetto a quella dello screensaver, perché deve stare in una finestra invece di riempire lo schermo.

Mentre la finestra è aperta, una banda di luce bianca brillante attraversa l'immagine ogni pochi secondi. Succede anche con la tua creazione, purché ogni carattere in essa occupi una sola colonna, come avviene per qualsiasi cosa prodotta da _Imposta da immagine_. Le creazioni realizzate con emoji o caratteri a doppia larghezza restano ferme, e lo stesso vale per la schermata se mantieni una configurazione fastfetch tua. È voluto, non è un bug.

![La schermata About con il logo di Omarchy accanto ai dettagli hardware e software](images/branding-about.webp)

### Convertire le immagini da soli

Entrambe le opzioni _Imposta da immagine_ non fanno altro che chiamare `omarchy transcode ascii`, che puoi eseguire direttamente se vuoi avere il controllo sulla conversione:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

Accetta `--width` e `--height` in colonne e righe del terminale, un `--mode` con valore `braille` (quello predefinito, e molto più dettagliato) o `block`, una percentuale `--threshold` per decidere quali pixel appartengano al logo e `--invert` per quando il tuo logo è chiaro su sfondo scuro. Se una conversione risulta una macchia informe, la soglia è di solito il parametro da regolare.

### Parole invece di un logo

`omarchy ascii` disegna il testo in Delta Corps Priest 1, il font FIGlet in cui è disegnato lo stesso marchio denominativo di Omarchy, così uno screensaver può dire qualcosa invece di mostrare un'immagine:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Accetta il testo come argomenti, oppure lo legge da una pipe quando non gliene viene fornito nessuno. Il font contiene solo lettere e spazi, niente cifre o punteggiatura, quindi tutto il resto viene escluso e il comando ti dice quali caratteri ha scartato.
