# VM Windows

Quand il y a un programme Windows dont vous avez absolument besoin, comme Microsoft Office, vous pouvez exécuter Windows 11 dans une machine virtuelle (VM) directement sur votre bureau Omarchy. C'est conçu pour les applications ordinaires : il n'y a pas de passthrough GPU, donc ce n'est pas adapté aux jeux ni au montage vidéo. C'est disponible sur les machines x86_64 et aarch64 (installation de Windows 11 on Arm sur aarch64, y compris les Mac Apple Silicon sous Omarchy).

## Installation

Avant de commencer, vérifiez deux choses :

- **Virtualisation.** Votre machine a besoin de KVM, la virtualisation intégrée à Linux, que la plupart des machines prennent en charge. Sur x86_64, elle est parfois désactivée dans le BIOS ; sur aarch64, Linux doit démarrer avec l'accès au mode hyperviseur (EL2). Le programme d'installation vous le dira si KVM n'est pas disponible.
- **Espace disque.** Vous avez besoin de la quantité que vous attribuez à Windows, plus environ 10GB pour l'image elle-même.

Ensuite :

1. Choisissez _Install > Windows_ dans le menu Omarchy (`Super + Space`).
2. Indiquez la quantité de RAM, le nombre de cœurs de CPU et l'espace disque à lui attribuer (64GB ou plus, c'est le minimum raisonnable).
3. Choisissez un nom d'utilisateur et un mot de passe Windows. Laissez-les vides et vous obtiendrez `docker` / `admin`.
4. Attendez la fin du téléchargement. 10-15 minutes, c'est normal, et vous pouvez suivre la progression dans le navigateur à l'adresse `http://127.0.0.1:8006`. Le navigateur demande le même nom d'utilisateur et le même mot de passe avant d'ouvrir la console.

![Un bureau Windows avec Outlook ouvert, exécuté dans une fenêtre sur Omarchy](images/windows-vm.webp)

## Utilisation

Une fois installée, lancez _Windows_ depuis le menu Omarchy (`Super + Space`). Cela démarre la VM si elle n'est pas déjà en cours d'exécution et vous y connecte en plein écran via RDP, le protocole de bureau à distance propre à Windows. Comptez 15-30 secondes lors d'un démarrage à froid.

La session prend en charge le son, votre microphone et un presse-papiers partagé, donc copier du texte entre Linux et Windows fonctionne tout simplement. La résolution suit votre fenêtre, et Omarchy transmet la mise à l'échelle de votre affichage, donc ce n'est pas un flou illisible sur un écran HiDPI.

Quand vous fermez la fenêtre, la VM s'arrête automatiquement. Si vous préférez la laisser tourner, disons que vous avez quelque chose qui travaille dedans, lancez-la plutôt avec `omarchy windows vm launch --keep-alive`.

Le reste des commandes se trouve sur la même commande :

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Partage de fichiers

Le répertoire `~/Windows` de votre dossier personnel est automatiquement partagé avec la VM. Mettez-y des fichiers si vous voulez qu'ils soient accessibles depuis Windows. Le disque virtuel propre à la VM se trouve dans `~/.windows`.

Windows ne peut rien atteindre d'autre sur votre système de fichiers, donc vous êtes à l'abri de tout ce que le côté Windows pourrait contenir de malveillant. Rien sur votre réseau ne peut atteindre Windows non plus : ses ports ne répondent que sur localhost, et la console web sur le port 8006 demande le nom d'utilisateur et le mot de passe Windows, donc un autre compte local ne peut pas piloter la VM.

Les deux dossiers peuvent être des liens symboliques vers des répertoires qui vous appartiennent, ce qui est pratique quand vous voulez mettre le disque virtuel sur un disque plus grand. Le programme d'installation mesure l'espace libre sur le système de fichiers qui contient réellement `~/.windows`. Gardez les deux comme des répertoires séparés, et n'en mettez pas un à l'intérieur de l'autre : la suppression vide le répertoire du disque et conserve celui qui est partagé, et Omarchy refuse de supprimer quoi que ce soit s'il ne peut pas distinguer les deux.

## Licence

La version installée est Windows 11 Pro, non activée. Vous aurez besoin de votre propre clé de licence pour utiliser les fonctionnalités verrouillées.

Si cet ordinateur a été livré avec Windows, la clé OEM est toujours dans le firmware, même après l'installation d'Omarchy. Affichez-la avec `omarchy windows key`. Cette clé est liée à cette machine. Elle activera Windows réinstallé sur ce matériel, mais elle n'activera généralement pas la VM.

## Modification ou suppression

Pour modifier l'allocation des ressources plus tard, exécutez `omarchy windows vm install` dans un terminal, ce qui réécrit la configuration de la VM à partir de vos réponses.

Le fichier Docker Compose de la VM se trouve à l'adresse `/var/lib/omarchy/windows/docker-compose.yml` et appartient à root, donc un processus exécuté sous votre compte ne peut pas le réécrire. Si vous avez besoin de le modifier à la main (par exemple pour monter un périphérique USB), modifiez-le avec `sudo` et consultez toutes les options sur [le projet Dockur Windows](https://github.com/dockur/windows).

Pour vous débarrasser de tout ça, utilisez _Remove > Windows_ depuis le menu Omarchy. Cela supprime le disque de la VM dans `~/.windows` et tout ce qui est installé à l'intérieur de Windows, donc copiez d'abord tout ce qu'il vous faut hors de la VM. Votre dossier partagé `~/Windows` est laissé tranquille.
