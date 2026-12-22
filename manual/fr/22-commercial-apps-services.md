# Applications et services commerciaux

Omarchy se concentre principalement sur la fourniture de logiciels libres et open source, mais sans en faire une religion. Parfois, la meilleure solution est une offre commerciale, et c'est très bien ainsi. Voici quelques-unes des options pour lesquelles Omarchy propose une installation facile. La plupart se trouvent sous _Install > Service_ dans le menu Omarchy (`Super + Space`).

## 1Password

Conserver vos mots de passe dans un gestionnaire de mots de passe est une bonne pratique. D'autant plus si vous travaillez en équipe. Et [1Password](https://1password.com/) est une excellente solution, qui s'accompagne également d'un outil en ligne de commande pour intégrer la recherche de clés dans des scripts.

Vous lancez 1Password avec `Super + Shift + /`. S'il n'est pas encore installé, ce raccourci clavier lance d'abord l'installation (vous pouvez aussi utiliser _Install > Service > 1Password_ depuis le menu Omarchy). L'installeur apporte également l'outil en ligne de commande de 1Password et configure l'extension 1Password pour Chrome et Chromium ; redémarrez votre navigateur pour la charger.

## Bitwarden

[Bitwarden](https://bitwarden.com/) est l'alternative open source dans le domaine des gestionnaires de mots de passe, avec une offre gratuite qui couvre la plupart des usages personnels. Installez-le avec _Install > Service > Bitwarden_ depuis le menu Omarchy, ce qui apporte également l'outil en ligne de commande de Bitwarden.

## Spotify

[Spotify](https://spotify.com/) est le service de streaming musical le plus populaire au monde. Omarchy le fournit sous forme d'[application web](19-web-apps.md), qui vous donne le lecteur complet, les touches multimédias et Spotify Connect, mais pas les téléchargements hors ligne. Lancez-le avec `Super + Shift + M`.

## Slack

[Slack](https://slack.com/) est l'endroit où de nombreuses équipes discutent, aussi bien en interne qu'avec des collaborateurs externes. Installez-le avec _Install > Service > Slack_ depuis le menu Omarchy, et il s'ouvrira dès qu'il sera prêt.

## Notion

[Notion](https://www.notion.com/) est un espace de travail pour les notes, les documents et les projets. Installez son application de bureau avec _Install > Service > Notion_ depuis le menu Omarchy.

## WeChat

[WeChat](https://www.wechat.com/) est l'application de messagerie sur laquelle repose la majeure partie de la Chine, pour discuter, appeler et rester en contact avec toute personne qui y vit. Installez le client Linux officiel de Tencent avec _Install > Service > WeChat_ depuis le menu Omarchy, et il s'ouvrira dès qu'il sera prêt. Il n'est disponible que sur les ordinateurs x86.

## Dropbox

[Dropbox](https://www.dropbox.com/) est un excellent moyen de synchroniser des fichiers entre machines tout en conservant une sauvegarde dans le cloud. Pour le configurer, sélectionnez _Install > Service > Dropbox_ depuis le menu Omarchy. Cela ajoute une icône Dropbox à la barre supérieure : cliquez dessus pour vous connecter, puis utilisez le même panneau pour vérifier votre espace de stockage et ouvrir les fichiers récemment synchronisés.

## Tailscale

[Tailscale](https://tailscale.com/) est un VPN maillé : il relie tous vos ordinateurs et serveurs au sein d'un seul réseau privé, votre tailnet, afin qu'ils puissent se joindre en toute sécurité via Internet. Pour le configurer, sélectionnez _Install > Service > Tailscale_ depuis le menu Omarchy.

Il bénéficie d'un [panneau dans la barre supérieure](09-the-top-bar.md#tailscale-and-dropbox), d'une application web pour la console d'administration, et de Taildrop pour envoyer des fichiers entre vos machines. Voir [réseau](36-networking.md).

## ONCE

[ONCE](https://once.com/) est la gamme de logiciels de 37signals que vous achetez une fois et que vous exécutez sur votre propre serveur, comme le système de discussion Campfire. Sélectionnez _Install > Service > ONCE_ depuis le menu Omarchy pour l'installer, ce qui active son service en arrière-plan et vous place dans l'interface terminal ONCE pour prendre la suite à partir de là.

## NordVPN

[NordVPN](https://nordvpn.com/) est un service VPN standard qui permet à votre trafic Internet de sortir dans la plupart des régions du monde. Pour le configurer, sélectionnez _Install > Service > NordVPN_ depuis le menu Omarchy. Après le redémarrage qu'il demande, exécutez `nordvpn login` pour vous authentifier.
