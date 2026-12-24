# Appunti

Omarchy ti offre un unico set di scorciatoie per gli appunti che funzionano (quasi) ovunque, incluso il terminale, oltre a una cronologia degli appunti che conserva sia testo che immagini.

| Scorciatoia | Funzione |
| ------- | ----------- |
| `Super + A` | Seleziona tutto |
| `Super + C` | Copia |
| `Super + X` | Taglia |
| `Super + V` | Incolla |
| `Super + Ctrl + V` | Cronologia degli appunti |

Di solito su Linux ti serve `Ctrl + Shift + C/V` per copiare e incollare nel terminale e `Ctrl + C/V` per farlo ovunque altrove. È difficile abituarcisi per chiunque non sia nato e cresciuto su Linux! Lo è anche il passaggio da Super a Ctrl, se arrivi dal Mac. Le scorciatoie unificate risolvono entrambi i problemi.

Usa `Super + A`, poi `Super + C` per copiare tutto ciò che si trova in un campo di testo attivo o in un'altra app che supporta `Ctrl + A`. In un terminale, `Ctrl + A` sposta all'inizio della riga di comando invece di selezionarne il testo.

_Nota che la maggior parte degli [agenti di codifica](32-ai.md) userà `Ctrl + V` per incollare le immagini, ma `Super + V` per incollare il testo._

### Cronologia degli appunti

`Super + Ctrl + V` apre la cronologia degli appunti, fornita dalla shell di Omarchy e funzionante sia per il testo che per le immagini.

| Tasto | Funzione |
| --- | --- |
| `Invio` | Incolla la voce direttamente nell'app in cui ti trovavi |
| `Maiusc + Invio` | Copiala soltanto negli appunti |
| `Alt + Invio` | Aprila |
| `Canc` | Rimuovila dalla cronologia |
| `Maiusc + Canc` | Cancella l'intera cronologia |

![La cronologia degli appunti che elenca le copie recenti con un'anteprima di quella selezionata](images/clipboard-history.webp)

Puoi anche cercare nella cronologia semplicemente iniziando a digitare:

![La cronologia degli appunti ridotta a una sola voce digitando "reminder"](images/clipboard-history-search.webp)
