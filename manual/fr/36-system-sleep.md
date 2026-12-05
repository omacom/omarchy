# Veille du système

Omarchy active la suspension par défaut, et l’hibernation une fois qu’elle est configurée, mais si vous rencontrez des problèmes avec l’une ou l’autre sur votre machine, vous pouvez les désactiver.

Sur les machines NVIDIA GB10, comme le DGX Spark et l’ASUS Ascent GX10, la suspension et l’hibernation sont désactivées, comme dans le DGX OS de NVIDIA, car la mise en veille n’a pas encore fait ses preuves sur ce matériel. L’activation/désactivation de la suspension et la configuration de l’hibernation ne s’y appliquent pas. Pour réactiver la mise en veille, supprimez `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` avec `sudo rm` ; la suspension réapparaîtra alors dans le menu, et l’hibernation pourra être configurée comme sur les autres machines. L’exécution de `sudo omarchy apply hardware --install-user "$USER"` restaure le fichier.

### Profils d’alimentation

Sur un ordinateur portable, Omarchy mémorise votre profil d’alimentation séparément selon que vous êtes branché sur secteur ou sur batterie, et bascule entre les deux lorsque vous branchez et débranchez. Par défaut, cela signifie performance sur secteur et équilibré sur batterie.

Le moyen le plus rapide de le modifier est le panneau d’alimentation dans la barre supérieure (`Super + Ctrl + P`), qui liste les profils proposés par votre machine. Sur les ordinateurs portables pris en charge, il définit également une limite de charge, avec une recharge à 100 % pour vos déplacements.

Vous pouvez voir ce que votre machine propose avec `omarchy powerprofiles list`, et définir celui que vous voulez pour l’état dans lequel vous vous trouvez actuellement avec `omarchy powerprofiles set autodetect power-saver`. Pour définir l’autre état sans rien débrancher, nommez-le directement : `omarchy powerprofiles set battery power-saver`. Quel que soit votre choix, c’est ce que vous retrouverez la prochaine fois que vous serez dans cet état.

### Activer/désactiver la suspension

Vous activez/désactivez la suspension en exécutant `omarchy toggle suspend` depuis le terminal. Cela affiche/masque simplement l’option sous _Système_ (ou `Super + Esc`), et vous pouvez alors vérifier si elle fonctionne de manière fiable sur votre système. Si ce n’est pas le cas, vous pouvez la masquer à nouveau avec la même commande.

### Activer/désactiver l’hibernation

Vous configurez l’hibernation en exécutant `omarchy hibernation setup` depuis le terminal (elle n’est pas disponible sur les Mac Apple Silicon). L’hibernation crée un sous-volume /swap sur votre disque de démarrage de la taille de votre allocation de RAM physique, alors assurez-vous d’avoir largement assez d’espace libre. Sur une machine de 32GB, vous aurez toujours besoin de 32GB+ libres pour ce volume. L’hibernation fonctionne avec systemd-boot et Limine, mais pas lorsque [Secure Boot](48-security.md#secure-boot) est activé.

Une fois configurée, vous verrez l’option d’hibernation sous _Système_ (ou `Super + Esc`), et vous pourrez alors vérifier si elle fonctionne de manière fiable sur votre système. Si ce n’est pas le cas, vous pouvez la supprimer à nouveau en exécutant `omarchy hibernation remove`.
