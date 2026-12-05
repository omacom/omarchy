# Polices

Omarchy utilise JetBrainsMono Nerd Font comme police du terminal et du système par défaut, sauf sur une installation en chinois simplifié, qui démarre avec Maple Mono CN (voir ci-dessous).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Vous pouvez changer cela via le menu _Apparence > Police_ dans le menu Omarchy (`Super + Space`). Cela définit la police monospace partout : le terminal, la barre, et tout le reste qui la demande.

Vous pouvez installer d'autres polices de programmation populaires via _Installation > Style > Police_ dans le menu Omarchy : Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka et Maple Mono CN sont toutes à un clic, dans leurs versions Nerd Font pour que les glyphes de la barre et du terminal continuent de fonctionner. En installer une bascule aussi tout le système dessus, et vous pouvez revenir en arrière à tout moment sous _Apparence > Police_.

## Chinois, japonais et coréen

Le chinois, le japonais et le coréen partagent de nombreux caractères mais en dessinent certains différemment, si bien que le même caractère semble juste à un lecteur et étranger à un autre. Choisir l'une de ces langues sous _Configuration > Région > Langue_, ou sa méthode de saisie, définit les formes correspondantes. Pour les choisir vous-même, lancez `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan), ou `hk` (Hong Kong) dans un terminal ; `omarchy font cjk default` revient au choix du système, qui correspond aux formes japonaises. Le texte qu'une page web ou un document marque avec sa propre langue, et l'ensemble du bureau tant qu'il est dans l'une de ces langues, conserve les formes de cette langue.

Pour un terminal qui affiche du chinois, Maple Mono CN dessine elle-même les caractères Han, chacun large d'exactement deux cellules, dans le même style que ses lettres latines et ses icônes. Omarchy installé en chinois simplifié démarre avec elle ; changer de langue plus tard ne change pas la police. Parce qu'elle dessine elle-même les caractères Han, dans les formes de la Chine continentale, le réglage des formes ci-dessus, et la langue avec laquelle une page ou un document étiquette son texte, n'atteignent que les polices de secours : partout où Maple Mono est la police monospace, les caractères Han dans le texte monospace sont dessinés à sa façon.
