# Installations sans intervention

Ce chapitre s'adresse aux personnes qui installent Omarchy sur de nombreuses machines ou machines virtuelles (VMs) et ne veulent pas répondre aux questions du programme d'installation à chaque fois. Si vous installez votre propre ordinateur, vous pouvez le passer.

L'ISO d'Omarchy peut s'installer sans personne au clavier. Vous lui fournissez ses réponses sous la forme de quelques fichiers sur un petit second lecteur. Si le programme d'installation trouve un second lecteur étiqueté `cidata` contenant ces fichiers, il les copie, saute complètement l'assistant de configuration et redémarre tout seul dans le système terminé. Il n'y a ni version spéciale de l'ISO ni entrée supplémentaire dans le menu de démarrage : sans un tel lecteur branché, rien ne change et vous obtenez l'assistant normal.

Cela fait d'Omarchy une excellente image de base pour des environnements de développement jetables : créez une VM dans Proxmox ou avec Packer, démarrez-la, saisissez le mot de passe du disque une fois qu'elle a redémarré, connectez-vous en SSH. L'étiquette `cidata` n'est pas une invention d'Omarchy. C'est celle que cloud-init, l'outil standard de configuration des machines cloud, utilise pour ses lecteurs `NoCloud`, donc tous les outils de virtualisation courants savent déjà comment attacher un tel lecteur.

## Les fichiers de configuration

Les fichiers sont exactement ceux qu'écrit l'assistant du programme d'installation lui-même, donc le moyen le plus simple d'obtenir un jeu de départ est d'exécuter une installation interactive (dans une VM, par exemple) et de copier ce qu'il a écrit dans `/root` :

| Fichier | Obligatoire | Objectif |
|------|----------|---------|
| `user_configuration.json` | Oui | Disque, nom d'hôte, fuseau horaire, clavier |
| `user_credentials.json` | Oui | Nom d'utilisateur et hachage du mot de passe, et mot de passe de chiffrement du disque |
| `authorized_keys` | Non | Clés publiques SSH, une par ligne |
| `tailscale_authkey` | Non | Clé d'authentification Tailscale pour rejoindre votre tailnet (votre réseau privé Tailscale) dès le premier démarrage |

Quelques précisions pour les remplir :

- Générez le hachage du mot de passe pour `user_credentials.json` avec `openssl passwd -6 "yourpassword"`.
- Le mot de passe de chiffrement du disque se place au niveau supérieur de `user_credentials.json` sous `encryption_password`. C'est là que le programme d'installation le lit, et non dans le bloc `disk_encryption` de `user_configuration.json`. Sans lui, à moins que le provisionnement ne soit différé, l'installation s'arrête avant de toucher au moindre disque.
- Le nom et l'adresse e-mail pour les commits git ne font pas partie de l'installation. Définissez-les une fois la machine en service, via SSH par exemple, avec `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Comme il contient le mot de passe du disque, traitez le lecteur cidata comme le secret qu'il est.

### Installation sans propriétaire pour l'instant

Vous pouvez aussi déposer un fichier vide nommé `defer-provisioning` à la place de `user_credentials.json`. Cela exécute la même [installation en préparation pour un autre propriétaire](02-getting-started.md) que vous pouvez déclencher de manière interactive : la machine s'installe sans aucune donnée personnelle, et la première personne qui la démarre choisit son clavier et crée son utilisateur. C'est le mode destiné aux plateformes d'imagerie, où le lecteur ne doit contenir les identifiants de personne.

## Accès SSH

Quand `authorized_keys` est présent, l'installation configure les clés comme `~/.ssh/authorized_keys` de l'utilisateur, active `sshd` (le service qui accepte les connexions SSH) et ouvre le pare-feu pour lui. Une installation Omarchy standard est livrée avec ce service désactivé et le port fermé, donc une machine installée sans intervention serait sinon inaccessible. L'installation ajoute uniquement vos clés. Elle ne relâche aucun des autres paramètres d'authentification du démon SSH.

Quand `tailscale_authkey` est présent, la machine rejoint à la place votre tailnet dès le premier démarrage : Tailscale est installé depuis les paquets intégrés à l'ISO, le pare-feu autorise l'interface du tailnet, et une tâche en arrière-plan exécute la jonction dès que la machine dispose réellement d'un réseau, en réessayant jusqu'à réussir. Utilisez une clé réutilisable et préautorisée pour qu'une seule image de lecteur puisse servir à de nombreuses machines.

## Création du lecteur cidata

N'importe quel système de fichiers portant la bonne étiquette convient. Une minuscule ISO est la solution la plus simple :

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Attachez-la ensuite à la VM en plus de l'ISO d'Omarchy. Voici un exemple complet avec Proxmox :

```bash
qm create 101 --name my-omarchy \
  --bios ovmf --machine q35 --cpu host --cores 4 --memory 8192 \
  --ostype l26 --scsihw virtio-scsi-single \
  --efidisk0 local-lvm:0,efitype=4m,pre-enrolled-keys=0 \
  --scsi0 local-lvm:40,discard=on,iothread=1 \
  --net0 virtio,bridge=vmbr0 --vga virtio --serial0 socket \
  --ide2 local:iso/omarchy.iso,media=cdrom \
  --ide3 local:iso/cidata.iso,media=cdrom \
  --boot order='scsi0;ide2'

qm start 101
```

L'ordre de démarrage place volontairement le disque en premier : le disque vide laisse la main à l'ISO au premier démarrage, et le système installé démarre ensuite depuis le disque pour toujours.

## Le mot de passe du disque au démarrage

Chaque installation est chiffrée, donc les installations sans intervention ne le sont pas totalement : quelqu'un doit toujours saisir le mot de passe du disque à chaque démarrage.

- Une machine qui doit démarrer sans personne sur place peut activer la [Connexion sans mot de passe](49-security.md#passwordless-login) après son premier démarrage.
- Avec `defer-provisioning`, le premier démarrage se déverrouille tout seul pour la configuration, et le mot de passe choisi à ce moment-là déverrouille le lecteur par la suite.
