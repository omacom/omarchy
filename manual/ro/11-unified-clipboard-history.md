# Clipboard

Omarchy îți oferă un singur set de taste rapide pentru clipboard care funcționează (aproape) peste tot, inclusiv în terminal, plus un istoric al clipboardului care păstrează atât text, cât și imagini.

| Tastă rapidă | Funcție |
| ------- | ----------- |
| `Super + A` | Selectează tot |
| `Super + C` | Copiază |
| `Super + X` | Taie |
| `Super + V` | Lipește |
| `Super + Ctrl + V` | Istoricul clipboardului |

De obicei, pe Linux, ai nevoie de `Ctrl + Shift + C/V` pentru a copia și lipi în terminal și de `Ctrl + C/V` pentru a face același lucru peste tot în rest. Este greu să te obișnuiești cu asta dacă nu te-ai născut și nu ai crescut pe Linux! La fel este și trecerea de la Super la Ctrl, dacă vii de pe Mac. Tastele rapide unificate rezolvă ambele probleme.

Folosește `Super + A`, apoi `Super + C` pentru a copia tot ce se află într-un câmp de text focalizat sau într-o altă aplicație care acceptă `Ctrl + A`. Într-un terminal, `Ctrl + A` mută cursorul la începutul liniei de comandă, în loc să îi selecteze textul.

_Reține că majoritatea [agenților de programare](32-ai.md) vor folosi `Ctrl + V` pentru lipirea imaginilor, dar `Super + V` pentru lipirea textului._

### Istoricul clipboardului

`Super + Ctrl + V` deschide istoricul clipboardului, care este oferit de shell-ul Omarchy și funcționează atât pentru text, cât și pentru imagini.

| Tastă | Funcție |
| --- | --- |
| `Return` | Lipește intrarea direct în aplicația în care erai |
| `Shift + Return` | Doar o copiază în clipboard |
| `Alt + Return` | O deschide |
| `Delete` | O elimină din istoric |
| `Shift + Delete` | Șterge întregul istoric |

![Istoricul clipboardului care afișează copiile recente, cu o previzualizare a celei selectate](images/clipboard-history.webp)

Poți căuta în istoric și pur și simplu începând să tastezi:

![Istoricul clipboardului restrâns la o singură intrare prin tastarea cuvântului "reminder"](images/clipboard-history-search.webp)
