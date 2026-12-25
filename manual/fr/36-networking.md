# Réseau

Pour vous connecter au Wi-Fi, cliquez sur l'icône réseau dans la [barre supérieure](09-the-top-bar.md) ou appuyez sur `Super + Ctrl + N`. Ce panneau recherche les réseaux Wi-Fi, affiche la puissance du signal et vous connecte. L'Ethernet n'a besoin de rien du tout : branchez-le et ça marche.

Si vous préférez rester dans le terminal, `nmtui` vous donne les mêmes commandes, et il existe aussi un groupe de commandes `omarchy network`, décrit [ci-dessous](#networking-from-the-terminal). Derrière tout ça se trouve NetworkManager, le service réseau standard de Linux.

## Se connecter au Wi-Fi des hôtels et des aéroports

Les hôtels, les aéroports et les cafés vous laissent souvent rejoindre leur Wi-Fi, mais bloquent l'accès à internet jusqu'à ce que vous vous soyez connecté ou que vous ayez accepté leurs conditions sur une page web. Omarchy remarque quand un réseau fait ça.

1. Connectez-vous au réseau comme d'habitude depuis le panneau réseau (`Super + Ctrl + N`).
2. Le réseau est marqué _Connexion requise_, et le panneau affiche un bouton _Se connecter au réseau_. Cliquez dessus.
3. La page de connexion du réseau s'ouvre dans une petite fenêtre flottante. Connectez-vous ou acceptez les conditions.
4. La fenêtre se ferme toute seule une fois que vous êtes en ligne.

Si vous utilisez un nœud de sortie [Tailscale](#tailscale), Omarchy le met en pause pendant que vous vous connectez, parce que la page de connexion ne peut pas être atteinte à travers le tunnel, et il réactive le même nœud de sortie une fois que vous êtes en ligne. Une notification vous prévient dans les deux cas.

Si le panneau indique plutôt _Accès internet limité_, le réseau n'a aucune page de connexion à proposer. Il est connecté, mais l'internet derrière ne répond pas.

## Partager votre Wi-Fi

Plutôt que de lire un long mot de passe à voix haute, lancez _Configuration > Réseau > Code QR_ dans le menu Omarchy (`Super + Space`) pendant que vous êtes en Wi-Fi. Ça affiche à l'écran un code QR que n'importe quel appareil photo de téléphone peut scanner pour se connecter. C'est l'une de ces choses que vous utiliserez plus que vous ne l'imaginez une fois que vous saurez qu'elle est là.

Si vous avez vraiment besoin du mot de passe lui-même, `omarchy network password <interface>` l'affiche.

## Wi-Fi professionnel et universitaire

Pour eduroam ou un Wi-Fi professionnel, suivez les instructions d'installation pour Linux de votre institution. Utilisez le profil de connexion qu'elle fournit, ou configurez dans NetworkManager la méthode d'authentification, le certificat de confiance et le nom de serveur qu'elle indique.

Le panneau réseau d'Omarchy et sa commande Wi-Fi peuvent créer un profil PEAP/MSCHAPv2 à partir d'un nom d'utilisateur et d'une phrase secrète. Les deux laissent les paramètres du certificat du serveur vides, donc votre ordinateur ne peut pas vérifier que le réseau appartient bien à votre institution.

## Réseaux masqués

Un réseau qui ne diffuse pas son nom n'apparaîtra pas dans la liste, donc vous le rejoignez par son nom depuis le terminal :

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Si on vous le demande, saisissez le mot de passe Wi-Fi. NetworkManager enregistre la connexion pour la prochaine fois.

## Une IP statique sur Ethernet

Ethernet obtient son adresse automatiquement. Si vous en avez besoin d'une fixe, par exemple pour un serveur ou un réseau sans DHCP, définissez-la depuis le terminal :

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` rétablit l'adressage automatique, et `omarchy network ethernet status` affiche la vitesse de liaison et l'adresse actuelle. Si vous définissez un DNS avec `--dns`, le profil filaire conserve ce réglage. Pour rétablir le DNS automatique sur tout le système, choisissez _Configuration > Réseau > DNS > DHCP_.

## Le réseau depuis le terminal

Tout ce que fait le panneau réseau a une commande, et c'est aussi ce qu'utilise votre agent :

| Commande | Ce qu'elle fait |
| --- | --- |
| `omarchy network wifi status` | Radio, connexion, signal, bande et IP |
| `omarchy network wifi list --rescan` | Réseaux à proximité (`--known` pour ceux enregistrés) |
| `omarchy network wifi connect <ssid>` | Rejoindre un réseau |
| `omarchy network wifi disconnect` | Quitter le réseau actuel |
| `omarchy network wifi forget <ssid>` | Supprimer un réseau enregistré |
| `omarchy network wifi on`, `off`, `toggle` | La radio Wi-Fi |
| `omarchy network ethernet status` | Interfaces filaires, vitesse de liaison et IP |
| `omarchy network ethernet static`, `dhcp` | Adresse fixe ou automatique |

Ajoutez `--json` à la plupart d'entre elles pour obtenir une sortie qu'un script peut lire.

## DNS

Omarchy utilise le DNS que votre réseau lui transmet via DHCP. Vous pouvez le remplacer pour toute la machine sous _Configuration > Réseau > DNS_, où Cloudflare et Google sont à un clic. Choisissez _Personnalisé_ pour saisir vos propres serveurs.

Depuis le terminal, `omarchy dns` affiche le fournisseur actuel et `omarchy dns Cloudflare` en définit un.

## Fixer la bande Wi-Fi

Si votre routeur met le 2.4GHz, le 5GHz et le 6GHz sous le même nom de réseau, votre portable s'accrochera parfois à la bande lente. `omarchy network band` indique sur quelle bande vous êtes, et `omarchy network band 5` la fixe. Utilisez `auto` pour le laisser choisir à nouveau.

Ça fixe la bande plutôt qu'un point d'accès précis, donc vous continuez à passer d'un AP à l'autre normalement.

## À quelle vitesse ?

_Déclencheur > Test de vitesse > Réseau_ mesure vos débits réels montant et descendant à l'aide de deux cadrans. Depuis le terminal, c'est `omarchy network speedtest down` ou `up`. La mesure se fait face au propre service d'Omarchy et ne compte que ses propres transferts de test, donc les autres téléchargements en cours en même temps peuvent ralentir le résultat, mais ils ne s'y ajoutent pas. (Il y a un test de vitesse de disque juste à côté dans ce menu, si vous voulez mesurer l'autre goulot d'étranglement.)

## Renommer votre ordinateur

Le nom de votre ordinateur est ce que les autres machines voient sur le réseau et dans Tailscale. Vous l'avez choisi pendant la configuration, et vous le changez avec _Configuration > Réseau > Nom d'hôte_ dans le menu Omarchy, ou `omarchy setup hostname workshop` dans un terminal.

Un nom peut utiliser des lettres, des chiffres et des traits d'union, jusqu'à 63 caractères, et ne peut ni commencer ni se terminer par un trait d'union.

## Le pare-feu

Le pare-feu est activé par défaut et bloque tout le trafic entrant, avec une seule exception : le port 53317, pour que le partage de fichiers LocalSend (voir [interfaces graphiques](20-guis.md)) fonctionne dès le départ.

SSH, pour se connecter à distance à cette machine, est désactivé jusqu'à ce que vous l'activiez avec _Configuration > Sécurité > SSH > Autoriser les connexions_, ce qui démarre le service, ouvre le port 22 avec une limitation de débit contre la force brute et autorise une clé. Docker est verrouillé aussi, pour que les conteneurs ne puissent pas s'exposer accidentellement au monde entier. Voir [sécurité](49-security.md#the-firewall) pour toute l'histoire.

## Tailscale

[Tailscale](https://tailscale.com/) est un VPN maillé qui rend simple et sûr l'accès à tous vos ordinateurs et serveurs par internet. Installez-le avec _Installation > Service > Tailscale_.

Ça vous donne un panneau Tailscale dans la barre supérieure, qui connecte et déconnecte votre tailnet (le nom que Tailscale donne à votre réseau privé de machines), change de compte et choisit un nœud de sortie. Vos propres machines et les régions Mullvad apparaissent toutes les deux dans cette liste.

Le panneau parcourt aussi vos machines, et c'est là que vit Taildrop, l'envoi de fichiers de Tailscale :

| Touche | Sur la machine sélectionnée |
| --- | --- |
| `s` | Lui envoyer des fichiers |
| `c` | Copier son IP |
| `n` | Copier son nom |
| `d` | Copier son nom DNS complet |

L'équivalent depuis le terminal est `omarchy tailscale send <machine> [file...]`. Les fichiers qu'on vous envoie arrivent automatiquement dans `~/Downloads`, et la notification qui annonce une arrivée reste jusqu'à ce que vous cliquiez dessus pour l'ouvrir ou que vous la fermiez, donc un fichier qui arrive pendant votre absence est toujours là quand vous revenez.

L'installation ajoute aussi une application web pour la console d'administration Tailscale.

### Atteindre un autre tailnet

Tailscale n'est que sur un seul tailnet à la fois, donc atteindre des machines professionnelles depuis votre tailnet personnel implique d'aller et venir entre les deux. Un pont vous évite ça. Choisissez l'autre connexion dans le panneau Tailscale et appuyez sur `b` (ou son bouton de pont), connectez-vous-y dans le navigateur, et ses machines répondent via ssh à l'adresse `<machine>.<tailnet>.local` pendant que Tailscale reste là où il est :

```
ssh server.example.com.local
```

Ça couvre tout ce qui passe par ssh, comme git, rsync, scp et les terminaux distants. Les dépôts distants Git comme `https://server.example.com/app.git` fonctionnent aussi, sur le port standard. Ses sites web s'ouvrent dans Chromium, Chrome et Brave sous leur propre nom, comme `https://server.example.com` ou le nom `ts.net` de la machine, une fois que le navigateur a redémarré après la création du pont, ce qu'Omarchy propose de faire pour vous. Quand le pont est hors service, ces sites se connectent directement, donc ils s'ouvrent toujours quand Tailscale lui-même est sur ce tailnet. Le pont apparaît dans l'autre tailnet comme une machine à part entière, nommée d'après celle-ci avec `-bridge` à la fin, et il redémarre à chaque connexion jusqu'à ce que vous appuyiez à nouveau sur `b`. Ça le déconnecte, ce qui le laisse dans la liste des machines de l'autre tailnet comme hors ligne jusqu'à ce que quelqu'un le supprime dans la console d'administration. Ses machines apparaissent aussi sous Machines dans le panneau, sous le nom auquel ssh les atteint, et Taildrop fonctionne avec vos propres appareils là-bas dans les deux sens : envoyez-leur des fichiers depuis le panneau, et ce qu'ils envoient au pont arrive dans `~/Downloads` comme n'importe quel autre fichier. L'équivalent depuis le terminal est `omarchy tailscale bridge add|remove|list`.

## Autres VPN

Tailscale et NordVPN ont des programmes d'installation sous _Installation > Service_ (voir [applications et services commerciaux](22-commercial-apps-services.md)). Pour un VPN que votre employeur ou votre fournisseur vous remet sous forme de fichier de configuration, vous utilisez NetworkManager directement depuis le terminal. Le panneau réseau ne liste pas les connexions VPN, donc les activer et les désactiver se fait là aussi.

**WireGuard** n'a besoin de rien installer. Avec le fichier `.conf` qu'on vous a donné :

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

La connexion porte le nom du fichier. NetworkManager active la connexion automatique pour le tunnel importé. Pour une connexion que vous voulez démarrer à la main, lancez `nmcli connection modify work connection.autoconnect no`. Gardez le fichier de configuration d'origine privé, parce qu'il contient votre clé privée.

**OpenVPN** a d'abord besoin du plugin NetworkManager, qui n'est pas préinstallé :

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` demande le nom d'utilisateur et le mot de passe si le VPN les exige. `nmtui` peut aussi activer et désactiver l'un ou l'autre type, sous _Activer une connexion_.

## Quand ça ne marche plus

Avant de redémarrer, essayez de redémarrer le morceau fautif tout seul : _Mise à jour > Matériel > Wi-Fi_ dans le menu Omarchy. Voir [dépannage](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Pour vérifier si le matériel Wi-Fi et Bluetooth fonctionne tout court, lancez `omarchy rollcall`. Voir [tout mon matériel fonctionne-t-il ?](50-troubleshooting.md#is-all-my-hardware-working).
