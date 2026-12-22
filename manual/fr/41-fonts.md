# Polices

Omarchy utilise une seule police monospace pour tout : le terminal, la barre supérieure et tout le reste qui en demande une. Par défaut, c'est JetBrainsMono Nerd Font, sauf sur une installation en chinois simplifié, qui démarre avec Maple Mono CN (voir ci-dessous).

![Neovim affichant du code Ruby en JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Changez-la sous _Apparence > Police_ dans le menu Omarchy (`Super + Space`).

Installez d'autres polices de programmation populaires via _Installation > Style > Police_ : Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka et Maple Mono CN sont toutes à un clic. Elles sont fournies dans leurs versions Nerd Font, qui ajoutent les glyphes d'icônes dont dépendent la barre supérieure et le terminal. En installer une fait aussi basculer tout le système dessus, et vous pouvez revenir en arrière à tout moment sous _Apparence > Police_.

## Chinois, japonais et coréen

Le chinois, le japonais et le coréen partagent de nombreux caractères mais en dessinent certains différemment, si bien que le même caractère semble juste à un lecteur et étranger à un autre. Choisir l'une de ces langues sous _Configuration > Région > Langue_, ou sa méthode de saisie, définit pour vous les formes correspondantes.

Pour les choisir vous-même, exécutez `omarchy font cjk` dans un terminal avec l'un de ces arguments :

| Argument | Formes |
| --- | --- |
| `jp` | Japonais |
| `kr` | Coréen |
| `sc` | Chinois simplifié |
| `tc` | Chinois traditionnel (Taïwan) |
| `hk` | Chinois traditionnel (Hong Kong) |
| `default` | Le choix du système, qui correspond aux formes japonaises |

Deux choses conservent leurs propres formes quel que soit votre réglage : le texte qu'une page web ou un document marque avec sa propre langue, et l'ensemble du bureau tant que sa langue est l'une de ces trois.

Pour un terminal qui affiche du chinois, utilisez Maple Mono CN. Elle dessine elle-même les caractères Han, chacun occupant exactement deux cellules de large, dans le même style que ses lettres latines et ses icônes. Omarchy installé en chinois simplifié démarre avec elle, et changer de langue par la suite ne change pas la police.

Maple Mono CN dessine toujours les caractères Han selon les formes de la Chine continentale. Ainsi, partout où c'est votre police monospace, le texte Han en monospace s'affiche à sa façon, et ni le réglage des formes ci-dessus ni la balise de langue propre à une page ne changent cela. Ceux-ci n'atteignent que les autres polices.
