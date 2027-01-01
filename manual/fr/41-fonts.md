# Polices

Omarchy utilise une seule police monospace pour tout : le terminal, la barre supérieure et tout le reste qui en demande une. Par défaut, c'est JetBrainsMono Nerd Font, sauf sur une installation en chinois simplifié, qui commence avec Maple Mono CN (voir ci-dessous).

![Neovim affichant du code Ruby en JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Changez-la dans _Apparence > Police_ du menu Omarchy (`Super + Space`).

La liste propose aussi d'autres polices de programmation populaires : Cascadia Mono (sous le nom CaskaydiaMono), Meslo LG Mono, Fira Code, Victor Mono, Bitstream Vera Mono (sous le nom BitstromWera), Iosevka et Maple Mono CN. Choisissez-en une que vous n'avez pas encore, et Omarchy la télécharge avant de l'activer. Elles sont fournies dans leurs versions Nerd Font, qui ajoutent les glyphes d'icônes dont la barre supérieure et le terminal dépendent.

## Chinois, japonais et coréen

Le chinois, le japonais et le coréen partagent de nombreux caractères, mais en dessinent certains différemment, si bien que le même caractère semble correct à un lecteur et étranger à un autre. Choisir l'une de ces langues dans _Configuration > Région > Langue_, ou sa méthode de saisie, définit pour vous les formes correspondantes.

Pour les choisir vous-même, exécutez `omarchy font cjk` dans un terminal avec l'un de ces arguments :

| Argument | Formes |
| --- | --- |
| `jp` | Japonais |
| `kr` | Coréen |
| `sc` | Chinois simplifié |
| `tc` | Chinois traditionnel (Taïwan) |
| `hk` | Chinois traditionnel (Hong Kong) |
| `default` | Le choix du système, qui correspond aux formes japonaises |

Deux choses conservent leurs propres formes, quel que soit votre réglage : le texte qu'une page web ou un document marque avec sa propre langue, et l'ensemble du bureau tant que sa langue est l'une de ces trois langues.

Pour un terminal qui affiche du chinois, utilisez Maple Mono CN. Elle dessine elle-même les caractères han, chacun occupant exactement deux cellules de large, dans le même style que ses lettres latines et ses icônes. Omarchy installé en chinois simplifié commence avec elle, et changer de langue plus tard ne change pas la police.

Maple Mono CN dessine toujours les caractères han selon les formes de la Chine continentale. Donc, partout où c'est votre police monospace, le texte han en monospace s'affiche à sa façon, et ni le réglage des formes ci-dessus ni la balise de langue propre à une page ne changent cela. Ils ne s'appliquent qu'aux autres polices.
