# Alimentation, veille et hibernation

Ce chapitre explique comment votre machine économise l'énergie : le profil d'alimentation qu'elle utilise, la mise en veille (sommeil, avec votre session conservée en mémoire) et l'hibernation (votre session enregistrée sur le disque et la machine éteinte). La mise en veille est activée par défaut. L'hibernation s'installe en une seule commande. Si l'une ou l'autre se comporte mal sur votre matériel, vous pouvez la désactiver.

### Profils d'alimentation

Un profil d'alimentation arbitre entre performances et autonomie de la batterie. Sur un ordinateur portable, Omarchy mémorise votre profil séparément pour le fonctionnement sur secteur et sur batterie, et bascule entre les deux lorsque vous branchez et débranchez l'alimentation. Par défaut, cela signifie le profil performance sur secteur et le profil équilibré sur batterie.

Le moyen le plus rapide de le changer est le panneau d'alimentation dans la barre supérieure (`Super + Ctrl + P`), qui liste les profils proposés par votre machine. Si votre ordinateur portable dispose d'une touche de performance, elle permet de passer d'un profil à l'autre. Sur les ordinateurs portables pris en charge, il définit aussi une limite de charge, avec une recharge jusqu'à 100 % lorsque vous voyagez.

![Le panneau d'alimentation affichant la charge de la batterie, son état de santé, une journée d'historique de la batterie et les trois profils d'alimentation](images/power-panel.webp)

Depuis le terminal :

| Commande | Ce qu'elle fait |
| --- | --- |
| `omarchy powerprofiles list` | Affiche les profils proposés par votre machine |
| `omarchy powerprofiles set autodetect power-saver` | Définit le profil pour l'état dans lequel vous vous trouvez actuellement |
| `omarchy powerprofiles set battery power-saver` | Définit le profil pour un état désigné par son nom, sans rien débrancher |

Quel que soit votre choix, c'est celui que vous retrouverez la prochaine fois que vous serez dans cet état.

Sur une machine avec très peu de mémoire, ou une machine qui doit consacrer toutes ses ressources à une seule tâche, vous pouvez exécuter Omarchy sans la barre supérieure, les panneaux et les animations. Voir [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Activer/désactiver la mise en veille

La mise en veille se trouve dans le menu système, sous _System_ dans le menu Omarchy ou avec `Super + Esc`. Fermer le capot d'un ordinateur portable sur batterie le met aussi en veille (voir [écrans](34-monitors.md#extending-and-mirroring-laptop-displays) pour savoir ce que fait le capot lorsque vous êtes branché sur secteur).

Si la mise en veille ne fonctionne pas de manière fiable sur votre machine, exécutez `omarchy toggle suspend` dans le terminal pour masquer l'option dans le menu système. La même commande la fait réapparaître.

### Activer/désactiver l'hibernation

L'hibernation n'est pas configurée tant que vous ne le demandez pas :

1. Assurez-vous de disposer de l'espace disque nécessaire. L'hibernation crée un volume `/swap` sur votre disque de démarrage de la taille de votre RAM, donc sur une machine de 32GB, vous aurez toujours besoin de plus de 32GB libres pour cela.
2. Exécutez `omarchy hibernation setup` dans le terminal.
3. Cherchez l'option d'hibernation dans le menu système (_System_ ou `Super + Esc`), et vérifiez si elle fonctionne de manière fiable sur votre système.

Si ce n'est pas le cas, supprimez-la à nouveau avec `omarchy hibernation remove`.

L'hibernation fonctionne avec les deux chargeurs de démarrage (systemd-boot ou Limine), mais pas lorsque [Secure Boot](49-security.md#secure-boot) est activé, et elle n'est pas disponible sur les Mac Apple Silicon.

### NVIDIA DGX Spark et autres machines GB10

Sur les machines NVIDIA GB10, comme le DGX Spark et l'ASUS Ascent GX10, la mise en veille et l'hibernation sont désactivées, comme dans le DGX OS de NVIDIA, parce qu'il n'a pas encore été démontré que le sommeil fonctionne sur ce matériel. L'option d'activation/désactivation de la mise en veille et la configuration de l'hibernation ne s'y appliquent pas.

Pour réactiver le sommeil malgré tout, supprimez `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` avec `sudo rm`. La mise en veille réapparaît alors dans le menu, et l'hibernation peut être configurée comme sur les autres machines. Exécuter `sudo omarchy apply hardware --install-user "$USER"` remet le fichier en place.
