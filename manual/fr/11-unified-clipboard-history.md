# Presse-papiers

Omarchy vous offre un seul jeu de raccourcis clavier pour le presse-papiers qui fonctionne (presque) partout, y compris dans le terminal, ainsi qu'un historique du presse-papiers qui conserve à la fois le texte et les images.

| Hotkey | Function |
| ------- | ----------- |
| `Super + A` | Tout sélectionner |
| `Super + C` | Copier |
| `Super + X` | Couper |
| `Super + V` | Coller |
| `Super + Ctrl + V` | Historique du presse-papiers |

En général sous Linux, vous avez besoin de `Ctrl + Shift + C/V` pour copier-coller dans le terminal et de `Ctrl + C/V` pour le faire partout ailleurs. C'est difficile à assimiler pour quiconque n'est pas né et n'a pas grandi sous Linux ! Le passage de Super à Ctrl l'est tout autant, si vous venez du Mac. Les raccourcis unifiés s'attaquent à ces deux problèmes.

Utilisez `Super + A`, puis `Super + C` pour tout copier dans un champ de texte actif ou dans une autre application qui prend en charge `Ctrl + A`. Dans un terminal, `Ctrl + A` déplace le curseur au début de la ligne de commande au lieu d'en sélectionner le texte.

_Notez que la plupart des [agents de codage](32-ai.md) utiliseront `Ctrl + V` pour coller des images, mais `Super + V` pour coller du texte._

### Historique du presse-papiers

`Super + Ctrl + V` ouvre l'historique du presse-papiers, qui est fourni par le shell Omarchy et fonctionne à la fois pour le texte et les images.

| Key | Function |
| --- | --- |
| `Return` | Colle l'entrée directement dans l'application où vous étiez |
| `Shift + Return` | La copie uniquement dans le presse-papiers |
| `Alt + Return` | L'ouvre |
| `Delete` | La supprime de l'historique |
| `Shift + Delete` | Efface tout l'historique |

![L'historique du presse-papiers affichant les copies récentes avec un aperçu de celle sélectionnée](images/clipboard-history.webp)

Vous pouvez aussi rechercher dans l'historique simplement en commençant à taper :

![L'historique du presse-papiers réduit à une seule entrée en tapant "reminder"](images/clipboard-history-search.webp)
