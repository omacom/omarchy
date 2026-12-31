# Sécurité

Omarchy prend la sécurité extrêmement au sérieux. C'est un système d'exploitation pensé pour faire du _Vrai Travail_ dans le _Monde Réel_, où la perte d'un ordinateur portable ne doit pas se transformer en urgence de sécurité. D'emblée, sans rien à configurer de votre côté :

- **L'ISO actuelle d'Omarchy chiffre votre système et vos fichiers.** Elle utilise LUKS, le chiffrement de disque standard de Linux. Le mot de passe de votre disque protège vos fichiers si votre ordinateur est perdu ou volé. Les installations plus anciennes ont pu être configurées sans chiffrement.
- **Le pare-feu est activé.** Tout le trafic entrant est bloqué, sauf le peu dont un réseau domestique a besoin. Voir [le pare-feu](#the-firewall).
- **Les correctifs de sécurité arrivent vite.** Arch, la distribution sur laquelle Omarchy est construit, est une distribution en publication continue, donc le correctif d'une vulnérabilité est disponible dès qu'il est empaqueté. Lancez `omarchy update` et vous l'avez.
- **Vos logiciels proviennent d'une courte liste de sources.** Voir [d'où viennent vos logiciels](#where-your-software-comes-from).

Le reste de ce chapitre concerne ce que vous pouvez modifier : vos mots de passe, les moments où la machine les demande, comment transmettre une machine, et Secure Boot. Pour l'authentification par empreinte digitale et FIDO2, voir [l'authentification matérielle](38-hardware-authentication.md).

## Changer vos mots de passe

Une installation chiffrée a deux mots de passe : l'un déverrouille le disque au démarrage, l'autre sert à la connexion et à `sudo`. L'installation les rend identiques, et _Mise à jour > Mot de passe_ dans le menu Omarchy (`Super + Space`) modifie les deux ensemble, pour qu'ils restent identiques. L'outil demande le mot de passe actuel du disque, puis le nouveau, modifie celui du disque, puis définit votre mot de passe de connexion pour qu'il corresponde.

- Sur une machine sans chiffrement de disque, il modifie uniquement votre mot de passe de connexion.
- Si une modification est interrompue, relancez _Mise à jour > Mot de passe_. L'outil demande le mot de passe qui déverrouille le disque à présent, termine la modification et définit votre mot de passe de connexion avec celui-ci.
- Pour changer le mot de passe d'un autre disque chiffré, lancez `omarchy drive password` dans un terminal.

## Sudo sans mot de passe

Parfois, vous voulez que `sudo` arrête de demander, le plus souvent lorsqu'un agent IA effectue une longue série de tâches système pour vous. _Configuration > Sécurité > Sudo sans mot de passe_ active cette option, et elle reste active, même après un redémarrage, jusqu'à ce que vous la désactiviez. Une icône d'avertissement, rouge dans la plupart des thèmes, reste en permanence à côté des autres indicateurs dans la barre supérieure. Cliquez dessus, ou relancez la commande, pour désactiver le sudo sans mot de passe. Depuis un terminal, c'est `omarchy security passwordless sudo`.

Si la commande signale une erreur d'autorisation ou de nettoyage, corrigez-la avant de réessayer : une erreur ne signifie pas que le sudo sans mot de passe est désactivé.

Soyez lucide sur ce point : tant que c'est activé, tout ce qui s'exécute sous votre utilisateur peut tout faire en tant que root sans qu'on le lui demande. C'est tout l'intérêt, et c'est aussi tout le risque.

## Verrouillage du disque

Sur un ordinateur équipé d'une puce de sécurité TPM 2.0, _Configuration > Sécurité > Verrouillage du disque_ lie votre disque chiffré à cet ordinateur. Vous saisissez toujours le même mot de passe de disque au démarrage, mais il ne fonctionne qu'avec la puce, donc quelqu'un qui retire le disque, ou le copie, ne peut pas l'ouvrir avec le seul mot de passe. Une nouvelle installation active normalement cette option d'elle-même lorsque l'ordinateur la prend en charge, mais la laisse désactivée sur un disque chiffré que vous avez préparé vous-même.

L'activation vous fournit une clé de récupération, sauf si le disque en possède déjà une. Enregistrez-la dans votre gestionnaire de mots de passe : elle ouvre le disque si la puce est un jour réinitialisée ou remplacée. Sélectionnez à nouveau Verrouillage du disque pour le désactiver, ce que vous devriez faire avant de déplacer le disque vers un autre ordinateur ou de remplacer la carte mère. Dans un terminal, `omarchy security tpm` fait la même chose.

## Connexion sans mot de passe

Certaines machines doivent démarrer sans personne sur place pour saisir le mot de passe du disque : une machine distante, un serveur domestique, ou une machine que vous avez confiée à un agent. _Configuration > Sécurité > Connexion sans mot de passe_ place une clé qui déverrouille le disque dans l'image de démarrage, donc la machine démarre directement sur votre bureau. Le réveil depuis la veille arrête aussi de demander votre mot de passe. L'option reste active, avec une icône d'avertissement dans la barre supérieure, jusqu'à ce que vous cliquiez sur cette icône ou relanciez l'option pour la désactiver, ce qui retire la clé du disque.

Tant que c'est activé, le chiffrement ne protège plus la machine contre quelqu'un qui la prend : la clé voyage avec elle. Ne l'activez que le temps nécessaire. (Pour les installations sans intervention de ce type de machines, voir [les installations sans surveillance](06-unattended-installs.md).)

## Clés SSH

Tout ordinateur équipé d'un TPM, la puce de sécurité intégrée à la plupart des ordinateurs portables depuis 2016, peut avoir sa propre clé SSH, liée à cette puce. Aucun secret n'est jamais copié entre vos ordinateurs, et perdre un ordinateur portable signifie retirer une seule clé. Lancez `omarchy security ssh key` pour voir la clé publique de cet ordinateur. La première fois, elle en crée une.

La clé fonctionne sans phrase secrète ni invite, et son fichier est inutile sur toute autre machine, donc elle ne peut pas être copiée ailleurs et utilisée autre part. Un programme qui s'exécute sous votre utilisateur sur cet ordinateur peut toujours l'utiliser tant qu'il fonctionne. Les clés TPM sont en ECDSA, et non en Ed25519, ce que GitHub et OpenSSH acceptent tous deux.

Un ordinateur sans TPM, comme un Mac Apple Silicon, ne reçoit aucune clé d'Omarchy. Apportez la vôtre, avec une phrase secrète.

Pour utiliser la clé entre vos ordinateurs, connectez-vous avec `gh auth login` pour afficher Publier et Révoquer dans le menu SSH.

1. Sélectionnez _Configuration > Sécurité > SSH > Publier la clé sur GitHub_ sur chaque ordinateur, ou lancez `omarchy security ssh publish`. Cela crée la clé s'il n'en existe pas encore, la copie et ouvre la page GitHub permettant de l'ajouter. Nommez-la avec le nom de l'ordinateur, pour pouvoir les distinguer. C'est aussi ce qui vous permet de faire des `git push` via SSH.
2. Sur un ordinateur auquel vous voulez vous connecter, sélectionnez _Configuration > Sécurité > SSH > Autoriser les connexions_ et choisissez de récupérer vos clés depuis GitHub.
3. Lorsque vous ajoutez ou retirez un ordinateur, sélectionnez _Configuration > Sécurité > SSH > Synchroniser les clés depuis GitHub_ (ou lancez `omarchy security ssh sync`) sur ceux auxquels vous vous connectez. Cela ajoute les clés publiées depuis et retire celles que vous avez supprimées de GitHub. Les clés que vous avez ajoutées à la main sont laissées tranquilles. Chaque compte est associé à son identifiant de compte GitHub, donc si quelqu'un d'autre reprend un jour votre nom d'utilisateur, la synchronisation refuse plutôt que de laisser entrer ses clés. Après avoir renommé votre propre compte, synchronisez le nouveau nom.

Pour retirer un ordinateur, ou couper l'accès à un ordinateur perdu, sélectionnez _Configuration > Sécurité > SSH > Révoquer la clé sur GitHub_ (ou lancez `omarchy security ssh revoke`). Cela ouvre la page GitHub de vos clés et affiche l'empreinte de cet ordinateur, pour que vous puissiez supprimer la bonne, puis synchronisez comme à l'étape 3. Si vous supprimez la dernière clé de votre compte GitHub, la synchronisation refuse plutôt que de vous enfermer dehors, donc retirez à la main sa ligne `github:` de `~/.ssh/authorized_keys`.

Si chaque clé d'un compte synchronisé a déjà des restrictions SSH locales, la synchronisation enregistre son identifiant de compte GitHub dans un commentaire `# omarchy-ssh-sync` dans `~/.ssh/authorized_keys`. Retirez ce commentaire pour arrêter la synchronisation tout en conservant vos clés restreintes.

GitHub supprime les clés qui n'ont pas été utilisées avec lui depuis un an. Un ordinateur qui se connecte uniquement à vos autres ordinateurs disparaîtra de cette façon, et la synchronisation suivante retirera son accès.

## Agent SSH

Sur un ordinateur équipé d'un TPM, Omarchy fait fonctionner un agent SSH d'emblée : l'agent TPM, qui détient la clé de cet ordinateur. Les autres clés que vous ajoutez avec `ssh-add` vont ensuite vers l'agent propre à OpenSSH derrière lui, donc un seul agent sert les deux, et vous saisissez la phrase secrète d'une clé une fois par connexion.

Si vous aviez configuré l'ancien agent gcr auparavant, Omarchy l'a laissé tranquille. Sélectionnez _Configuration > Sécurité > SSH > Passer au TPM_ pour basculer, puis déconnectez-vous et reconnectez-vous. Cela crée la clé de cet ordinateur et, si `~/.ssh/config` envoie ssh vers gcr, cela pointe cette ligne vers l'agent TPM et conserve l'ancien fichier sous le nom `~/.ssh/config.bak`. Lancez `ssh-add path/to/private-key` après chaque connexion pour déverrouiller une clé que gcr déverrouillait depuis votre trousseau de clés.

Si vous utilisez 1Password pour SSH, sa ligne `IdentityAgent` dans `~/.ssh/config` envoie ssh au-delà de la clé de cet ordinateur, et `omarchy security ssh key` le signale. Retirez cette ligne pour utiliser la clé TPM, ou conservez les deux : `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` montre comment permettre à l'agent TPM d'atteindre aussi les clés de 1Password.

## Le pare-feu

Le pare-feu est activé par défaut et bloque tout le trafic entrant, avec quelques exceptions :

| Entrées autorisées | Pourquoi |
| --- | --- |
| Port 53317 | Partage de fichiers [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Permet aux imprimantes et autres appareils de votre réseau de se trouver entre eux. Il annonce aussi le nom de votre ordinateur à cet endroit. |
| Ping, DHCP et découverte UPnP | Les autorisations standard d'UFW, y compris l'obtention d'une adresse auprès de votre routeur |
| Requêtes DNS provenant de conteneurs Docker | Acceptées uniquement à l'adresse du pont Docker (172.17.0.1), le résolveur propre à l'ordinateur, depuis les plages d'adresses privées que Docker attribue à ses conteneurs |

Deux autres choses sont verrouillées alors que vous pourriez vous attendre à ce qu'elles soient ouvertes :

- **SSH est désactivé** jusqu'à ce que vous l'activiez via _Configuration > Sécurité > SSH > Autoriser les connexions_, ce qui autorise votre clé SSH, désactive les connexions par mot de passe, et ouvre seulement ensuite le port 22 (avec une limitation de débit contre la force brute). _Arrêter les connexions_ dans le même menu le désactive à nouveau.
- **Docker ne peut pas ouvrir de ports sur le monde par accident.** Omarchy utilise la configuration [ufw-docker](https://github.com/chaifeng/ufw-docker) pour empêcher vos conteneurs d'être exposés.

## D'où viennent vos logiciels

Par défaut, Omarchy s'appuie uniquement sur les paquets des dépôts core/extra/multilib propres à Arch (ceux d'Arch Linux ARM sur les machines ARM) et sur son propre dépôt de paquets Omarchy. Les installateurs intégrés du navigateur et de l'éditeur utilisent aussi ces dépôts. Vous pouvez toujours installer des logiciels depuis l'AUR avec _Installer > AUR_.

L'infrastructure de distribution d'Omarchy (les ISO, les paquets Omarchy, le miroir Arch) est hébergée sur le CDN de Cloudflare, derrière sa protection contre les DDoS, ce qui la maintient disponible. Tout est signé, voir [les clés de signature](#signing-keys).

## Transmettre une machine que vous avez déjà utilisée

Si vous transmettez votre machine à quelqu'un d'autre, vous n'avez pas à la réinstaller. Lancez _Supprimer > Réinitialisation d'usine_ dans le menu Omarchy, saisissez `reset` pour confirmer, entrez votre mot de passe de chiffrement de disque si on vous le demande, et redémarrez.

Cela efface tous les comptes utilisateur et tout ce qui se trouve dans `/home`, élimine tous les paquets et toutes les modifications système que vous avez faits depuis l'installation, et efface l'identité de la machine : connexions réseau, clés d'hôte, et tout le reste. Ce qui redémarre, c'est l'assistant de configuration du premier démarrage, prêt pour que son nouveau propriétaire saisisse son propre nom et un mot de passe, qui déverrouille aussi le disque s'il est chiffré.

Trois choses à savoir d'abord :

- Cela fonctionne en restaurant [l'instantané](48-system-snapshots.md) de référence que l'installateur prend, donc ce n'est disponible que sur les machines installées depuis l'ISO Omarchy.
- La réinitialisation d'usine n'est pas un effacement sécurisé. Sur un disque non chiffré, elle supprime vos fichiers, et sur un disque chiffré, elle change le mot de passe sans rechiffrer ce qui s'y trouvait. Si les données étaient sensibles, utilisez la procédure d'effacement sécurisé du fabricant du disque avant de réinstaller et de transmettre la machine.
- Si vous avez activé Secure Boot, [désactivez-le](#turn-off-secure-boot) avant la réinitialisation. Une machine qui a été basculée vers systemd-boot pour Secure Boot revient à son chargeur de démarrage d'origine, donc son prochain propriétaire configure Secure Boot depuis le début.

## Clés de signature

Chaque ISO et chaque paquet Omarchy est signé, donc vous pouvez vérifier que ce que vous avez téléchargé est bien ce qu'Omarchy a publié. La clé publique pour toutes les signatures d'ISO et les paquets du dépôt Omarchy est `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([vérifier sur openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Le paquet `omarchy/omarchy-keyring` la contient également, et c'est ainsi que tout futur changement de clé parvient à votre machine.

Vous pouvez trouver la signature de n'importe quelle version d'ISO en ajoutant `.sig` à son URL, comme `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, ou `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Les ISO de l'édition Chine commencent par `omarchy-cn` à la place, comme `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot fait vérifier par votre ordinateur que le chargeur de démarrage (le petit programme qui démarre Omarchy) et le noyau sont signés avant de les lancer, donc rien de falsifié ne peut se charger au démarrage. Vous n'en avez pas besoin pour un usage quotidien, mais certains jeux en ont besoin, comme [Fortnite](23-gaming.md#fortnite).

Il fonctionne sur la plupart des PC Intel et AMD, et sur les machines ARM64 UEFI dotées d'un TPM 2.0, d'un ARM SMMU et du noyau ARM64 signé (`linux-omarchy-efi-signed`, comme les ordinateurs portables Snapdragon pris en charge). Il n'est pas disponible sur les Mac, le Raspberry Pi, le Steam Deck, ni sur les machines ARM sans TPM 2.0 ni gestion des clés UEFI Secure Boot.

La façon la plus simple de le configurer est _Configuration > Sécurité > Secure Boot_ dans le menu Omarchy (`Super + Space`), qui vous guide dans la configuration et se rouvre après chaque redémarrage. Si cet élément de menu n'est pas là, Secure Boot n'est pas disponible sur cette installation. Les étapes ci-dessous font la même chose à la main. Sur les cartes MSI, vérifiez aussi le préréglage du micrologiciel à l'étape 4 de [Activer Secure Boot](#turn-on-secure-boot).

Plusieurs étapes se déroulent dans vos paramètres UEFI, l'écran de configuration du micrologiciel qu'on appelait autrefois le BIOS. `systemctl reboot --firmware-setup` redémarre directement dedans.

### Avant de commencer

Sachez ce à quoi vous renoncez :

- L'hibernation ne fonctionne pas tant que Secure Boot est activé.
- Certains instantanés plus anciens ne peuvent pas être restaurés.

Vérifiez ensuite chacun de ces points :

- **Windows avec BitLocker ?** [Suspendez BitLocker](#windows-and-bitlocker) avant de changer quoi que ce soit dans vos paramètres UEFI.
- **À jour ?** Lancez `omarchy update` et redémarrez s'il vous le demande.
- **TPM 2.0 et IOMMU activés ?** Dans vos paramètres UEFI, activez **TPM 2.0**, la puce de sécurité de votre ordinateur (souvent appelée Intel PTT ou AMD fTPM), et **IOMMU**, qui délimite ce que les appareils peuvent atteindre en mémoire (Intel VT-d ou AMD-Vi).
- **Pouvez-vous effacer les clés Secure Boot ?** Vos paramètres UEFI doivent vous le permettre. Certains ordinateurs portables, comme de nombreux Razer Blade, ne le permettent pas et ne peuvent pas encore utiliser Secure Boot.
- **Toujours sous Limine avec un disque MBR ?** Avant qu'Omarchy puisse basculer vers systemd-boot pour Secure Boot, le disque qui contient votre partition système EFI doit utiliser GPT. La bascule s'arrête avant d'apporter des modifications si elle trouve un MBR (`dos`).
- **Quel chargeur de démarrage ?** Lancez `omarchy boot backend`. S'il indique `limine`, vous devez utiliser le menu plutôt que les étapes ci-dessous, car il déplace d'abord votre ordinateur vers systemd-boot, le chargeur de démarrage dont Secure Boot a besoin. Cela prend deux redémarrages et ne peut pas être annulé. Le déplacement supprime vos instantanés plus anciens, et Windows peut disparaître du menu de démarrage, donc assurez-vous que le menu de démarrage propre à votre ordinateur peut lancer Windows avant de commencer.

### Activer Secure Boot

1. Vérifiez si votre ordinateur est prêt.

   ```bash
   sudo omarchy boot secure --check
   ```

   S'il n'affiche rien, vous êtes prêt. S'il signale un problème, corrigez-le (voir [Dépannage](#troubleshooting)) et relancez la vérification.

2. Si vous avez déjà configuré Omarchy Secure Boot et conservé ses clés, ou si vous gérez vos clés avec `sbctl`, passez à l'étape 3. Si vous comptez sur d'autres clés Secure Boot personnalisées, arrêtez-vous ici et vérifiez auprès de la personne qui gère ces clés. Les modifier peut empêcher un autre système d'exploitation de démarrer. Sinon, redémarrez dans vos paramètres UEFI avec `systemctl reboot --firmware-setup` et suivez les étapes correspondant à votre micrologiciel ci-dessous pour entrer en Setup Mode. Enregistrez vos modifications finales et démarrez Omarchy.

3. De retour dans Omarchy, inscrivez les clés Secure Boot :

   ```bash
   sudo omarchy boot secure enable
   ```

   Sur le Snapdragon X2 HP OmniBook Ultra 14, redémarrez directement dans les paramètres UEFI avec `systemctl reboot --firmware-setup` et définissez **Secure Boot** sur **Enabled** avant de démarrer Omarchy. Au premier démarrage immédiatement après **Clear All Secure Boot Keys**, le micrologiciel HP peut effacer une fois les clés nouvellement inscrites (même en entrant directement dans l'UEFI) ; si l'UEFI affiche toujours **Platform Key: Not Enrolled**, quittez sans enregistrer, réinscrivez une fois de plus, puis activez **Secure Boot** dans l'UEFI. Sur les autres modèles, redémarrez normalement.

4. La plupart des ordinateurs activent Secure Boot d'eux-mêmes après cela. Si le vôtre ne le fait pas, activez-le dans vos paramètres UEFI. Sur les cartes ASUS, définissez aussi **OS Type** sur **Windows UEFI Mode**.

   Sur les cartes MSI, si vos paramètres UEFI comportent une option **Secure Boot Preset**, assurez-vous qu'elle est définie sur **Maximum Security**, même si Secure Boot s'est activé automatiquement. Faites-le avant de réactiver BitLocker si vous l'avez suspendu. Le préréglage **Hardware/OS Compatibility** peut autoriser des composants de démarrage qui échouent aux vérifications de signature.

5. Vérifiez que cela fonctionne. Chaque ligne doit indiquer `PASS` :

   ```bash
   sudo omarchy boot secure status
   ```

6. Si vous avez suspendu BitLocker, démarrez sous Windows et [réactivez-le](#windows-and-bitlocker).

### Effacer les clés Secure Boot

Utilisez les étapes correspondant à votre micrologiciel pour entrer en Setup Mode. Sur les autres marques, choisissez l'option qui efface **toutes** les clés Secure Boot. Choisissez **Restore Factory Keys** uniquement lorsque ces étapes le demandent. Évitez **Reset All Keys** et **Reset BIOS Defaults**. Les noms des menus varient selon les modèles, donc consultez le manuel de votre ordinateur si vous ne trouvez pas l'option.

| Marque | Où le trouver |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_ : activez **Custom Mode**, puis **Delete All Keys**. Laissez Custom Mode activé. Sur les modèles dotés d'un menu _Security_ InsydeH2O (comme le XPS 13 DX13260), définissez **Secure Boot** sur **Enabled**, **Select Secure Mode** sur **Audit Mode**, puis sous _Expert Key Management_ activez **Custom Mode** et définissez **Delete all Keys** sur **YES** ; acceptez tout code de confirmation affiché au redémarrage. Voir [Dépannage](#troubleshooting). Si l'écran reste noir au démarrage ensuite sur un ordinateur de bureau doté d'une carte graphique, branchez le moniteur sur la carte mère à la place. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_ : **Clear All Secure Boot Keys**. Sur certains modèles, **Reset to Setup Mode** ne les efface pas toutes. |
| **ASUS** | _Boot > Secure Boot_ : définissez **Secure Boot Mode** sur **Custom**, puis _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_ : définissez **Secure Boot Mode** sur **Custom**, désactivez **Provision Factory Default Keys**, puis _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_ : définissez **Secure Boot Mode** sur **Custom**, puis _Key Management > Reset to Setup Mode_. Répondez non s'il propose **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_ : définissez **Secure Boot Mode** sur **Custom**, puis _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ou _Boot Options_ sur OmniBook) : **Clear All Secure Boot Keys**, puis confirmez au redémarrage. |
| **Framework** | _Security > Secure Boot > PK Options_ : supprimez uniquement la **Platform Key (PK)**. Laissez **Enforce Secure Boot** tel quel pendant la suppression de la PK. Évitez **Erase all Secure Boot Settings**, qui peut masquer l'état de Secure Boot pour Linux sur les micrologiciels concernés. Si vous avez déjà effacé les clés, désactivez **Enforce Secure Boot**, choisissez **Restore Secure Boot to Factory Settings**, puis enregistrez et démarrez Omarchy une fois. Revenez au micrologiciel pour supprimer la PK et laissez **Enforce Secure Boot** désactivé jusqu'à ce qu'Omarchy inscrive ses clés. Après l'inscription et le redémarrage, réactivez **Enforce Secure Boot** dans l'UEFI si Secure Boot reste désactivé. |

### Windows et BitLocker

BitLocker est le chiffrement de disque de Windows, et il peut exiger sa clé de récupération lorsque la configuration de démarrage change. Donc si vous utilisez aussi Windows avec BitLocker, suspendez-le pendant que vous configurez Secure Boot. (Suspendre suffit ici. Installer Omarchy à côté de Windows est différent : pour cela, BitLocker doit être [complètement désactivé](04-dual-boot-install.md#bitlocker).)

D'abord, enregistrez votre clé de récupération à 48 chiffres ailleurs que sur cet ordinateur. Ensuite, avant de modifier tout paramètre UEFI, ouvrez un terminal en tant qu'administrateur sous Windows et lancez :

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Lorsque vous êtes prêt à réactiver BitLocker, démarrez Windows depuis le menu de démarrage propre à votre ordinateur et lancez ceci dans un terminal administrateur.

```powershell
manage-bde -protectors -enable C:
```

### Désactiver Secure Boot

1. Si vous utilisez Windows avec BitLocker, [suspendez-le](#windows-and-bitlocker) d'abord.
2. Redémarrez dans vos paramètres UEFI avec `systemctl reboot --firmware-setup` et définissez **Secure Boot** sur **Disabled**.
3. De retour dans Omarchy, lancez :

   ```bash
   sudo omarchy boot secure disable
   ```

4. Si vous avez suspendu BitLocker, démarrez sous Windows et [réactivez-le](#windows-and-bitlocker).

### Dépannage

| Problème | Correctif |
|---|---|
| La vérification mentionne des modules DKMS | Les modules DKMS sont des pilotes que votre ordinateur a construits lui-même, et Secure Boot ne peut pas les charger. Supprimez le paquet `-dkms` qu'elle nomme et son dossier restant dans `/var/lib/dkms`, ou remplacez-le par la version signée d'Omarchy, comme `linux-omarchy-nvidia-open` pour `nvidia-open-dkms`. Pour les manettes Xbox, lancez `omarchy install gaming xbox-controllers`. Les pilotes signés nécessitent que `linux-omarchy` soit votre seul noyau, et qu'il ne soit pas empêché de se mettre à jour. |
| TPM 2.0 est manquant | Activez **TPM 2.0** (Intel PTT ou AMD fTPM) dans vos paramètres UEFI. S'il y a un paramètre de banque PCR, choisissez **SHA-256**. |
| IOMMU est indisponible | Activez **Intel VT-d** ou **AMD-Vi** dans vos paramètres UEFI. |
| `iommu.passthrough=0 missing or overridden` | Lancez `sudo omarchy boot rebuild` et redémarrez. |
| Une erreur de clé `immutable` pendant l'inscription | Une clé de micrologiciel existante peut bloquer l'inscription. Si vous configurez avec de nouvelles clés, suivez les [instructions pour votre micrologiciel](#clearing-secure-boot-keys) pour entrer en Setup Mode. |
| La configuration continue de vous demander d'effacer les clés, ou l'UEFI ne propose que **Audit Mode** | Sur les micrologiciels Dell concernés, effacez toutes les clés Secure Boot et sélectionnez **Audit Mode** dans l'UEFI. Sur le micrologiciel InsydeH2O du XPS 13 DX13260 (onglet _Security_), définissez **Secure Boot** sur **Enabled**, **Select Secure Mode** sur **Audit Mode**, puis sous _Expert Key Management_ définissez **Custom Mode** sur **Enabled** et **Delete all Keys** sur **YES**, et acceptez le code de confirmation affiché au redémarrage. L'application de Secure Boot reste désactivée tant que le micrologiciel est en Audit Mode. Démarrez Omarchy et ouvrez _Configuration > Sécurité > Secure Boot_. Choisissez **Re-enroll Secure Boot keys** si c'est proposé, puis confirmez **Enable Secure Boot now?** et suivez les instructions de redémarrage de l'assistant. |
| `SecureBoot=0` après le redémarrage | Activez **Secure Boot** dans vos paramètres UEFI. Sur les cartes ASUS, définissez aussi **OS Type** sur **Windows UEFI Mode**. |
| Une erreur `extra signature` | Un autre outil, comme `sbctl sign`, a re-signé les fichiers de démarrage d'Omarchy. Lancez `sudo omarchy boot secure status` et utilisez `sudo sbctl remove-file <path>` pour chaque chemin indiqué sur la ligne `sbctl tracking`. Si l'erreur nomme le noyau, réinstallez-le avec `sudo pacman -S linux-omarchy`. Si elle nomme le chargeur, lancez `sudo pacman -S systemd-boot-omarchy-signed`. Lancez ensuite `sudo omarchy boot rebuild`. N'utilisez pas `sbctl sign` sur les fichiers d'Omarchy. |
| La réinitialisation d'usine ou la restauration d'instantané refuse de s'exécuter | [Désactivez Secure Boot](#turn-off-secure-boot) d'abord. |
