# Installations sans surveillance

L’ISO Omarchy peut s’installer sans personne au clavier. Si le programme d’installation trouve un second lecteur étiqueté `cidata` contenant ses fichiers de configuration, il les copie, saute complètement l’assistant de configuration et redémarre tout seul dans le système terminé. Pas de build d’ISO spécial, pas d’entrée supplémentaire dans le menu de démarrage — sans un tel lecteur connecté, rien ne change et vous obtenez l’assistant normal.

Cela fait d’Omarchy une excellente image de base pour les environnements de développement jetables : créez une VM dans Proxmox ou avec Packer, démarrez-la, tapez le mot de passe du disque une fois qu’elle redémarre, connectez-vous en SSH. `cidata` est l’étiquette `NoCloud` de cloud-init, donc tous les outils de virtualisation courants savent déjà comment attacher un tel lecteur.

## Les fichiers de configuration

Les fichiers sont exactement ceux qu’écrit l’assistant du programme d’installation lui-même, donc le moyen le plus simple d’obtenir un jeu de départ est d’exécuter une installation interactive (dans une VM, par exemple) et de copier ce qu’il a écrit dans `/root` :

| File | Required | Purpose |
|------|----------|---------|
| `user_configuration.json` | Yes | Disk, hostname, timezone, keyboard |
| `user_credentials.json` | Yes | Username and password hash, and the LUKS passphrase |
| `authorized_keys` | No | SSH public keys, one per line |
| `tailscale_authkey` | No | Tailscale auth key for joining your tailnet on first boot |

Générez le hachage du mot de passe pour `user_credentials.json` avec `openssl passwd -6 "yourpassword"`.

Le nom et l’adresse e-mail pour les commits git ne font pas partie de l’installation. Définissez-les une fois la machine en service, via SSH par exemple, avec `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Vous pouvez aussi déposer un fichier vide nommé `defer-provisioning` à la place de `user_credentials.json`. Cela exécute la même installation [préparer pour un autre propriétaire](02-getting-started.md) que vous pouvez déclencher de manière interactive : la machine s’installe sans aucune information personnelle, et la première personne qui la démarre choisit son clavier et crée son utilisateur. C’est le mode pour les stations d’imagerie, où le lecteur ne doit contenir les identifiants de personne.

## Accès SSH

Quand `authorized_keys` est présent, l’installation configure les clés comme `~/.ssh/authorized_keys` de l’utilisateur, active `sshd` et ouvre le pare-feu pour lui. (Une installation Omarchy standard est livrée avec openssh dont le service est désactivé et le port fermé, donc une machine sans surveillance serait sinon inaccessible.) L’installation ajoute uniquement vos clés — elle n’assouplit aucun des autres paramètres d’authentification du démon SSH.

Quand `tailscale_authkey` est présent, la machine rejoint votre tailnet au premier démarrage à la place : Tailscale est installé à partir des paquets fournis avec l’ISO, le pare-feu autorise l’interface du tailnet, et une tâche en arrière-plan exécute la jonction dès que la machine a réellement du réseau, en réessayant jusqu’à ce qu’elle réussisse. Utilisez une clé réutilisable et préautorisée pour qu’une seule image de lecteur puisse servir de nombreuses machines.

## Création du lecteur cidata

Tout système de fichiers avec la bonne étiquette fonctionne. Une minuscule ISO est la solution facile :

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Ensuite, attachez-la à la VM à côté de l’ISO Omarchy. Voici un exemple Proxmox complet :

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

L’ordre de démarrage liste le disque en premier exprès : le disque vide passe la main à l’ISO au premier démarrage, et le système installé démarre depuis le disque à partir de là pour toujours.

## Deux réserves

Chaque installation est chiffrée, donc les installations sans surveillance ne sont pas entièrement sans surveillance — quelqu’un doit encore taper la phrase secrète LUKS à chaque démarrage. Une machine qui doit démarrer sans personne peut activer la [connexion sans mot de passe](48-security.md#passwordless-login) après son premier démarrage. Avec `defer-provisioning`, le premier démarrage se déverrouille tout seul pour la configuration, et le mot de passe choisi à ce moment-là déverrouille le lecteur à partir de là.

La phrase secrète va au niveau supérieur de `user_credentials.json` sous `encryption_password` — archinstall la lit là, pas dans le bloc `disk_encryption` de `user_configuration.json` — donc traitez le lecteur cidata comme le secret qu’il est. Sans la phrase secrète, sauf si le provisionnement est différé, l’installation s’arrête avant de toucher un disque.
