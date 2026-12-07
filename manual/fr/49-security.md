# Sécurité

Omarchy prend la sécurité extrêmement au sérieux. C'est un système d'exploitation pensé pour faire du _Vrai Travail_ dans le _Monde Réel_, où perdre un ordinateur portable ne peut pas tourner à l'urgence de sécurité. Dès l'installation, sans rien à configurer :

- **L'ISO actuelle d'Omarchy chiffre votre système et vos fichiers.** Elle utilise LUKS, le chiffrement de disque standard de Linux. Votre mot de passe de disque protège vos fichiers si votre ordinateur est perdu ou volé. Les installations plus anciennes ont pu être configurées sans chiffrement.
- **Le pare-feu est activé.** Tout le trafic entrant est bloqué, sauf le peu dont un réseau domestique a besoin. Voir [le pare-feu](#the-firewall).
- **Les correctifs de sécurité arrivent vite.** Arch, la distribution sur laquelle Omarchy est construit, est une distribution en publication continue, donc un correctif pour toute vulnérabilité est disponible dès qu'il est empaqueté. Lancez `omarchy update` et vous l'avez.
- **Vos logiciels proviennent d'une courte liste de sources.** Voir [d'où viennent vos logiciels](#where-your-software-comes-from).

Le reste de ce chapitre concerne ce que vous pouvez changer : vos mots de passe, quand la machine les demande, comment transmettre une machine, et Secure Boot. Pour l'authentification par empreinte digitale et FIDO2, voir [authentification matérielle](38-hardware-authentication.md).

## Changer vos mots de passe

Une installation chiffrée a deux mots de passe : l'un déverrouille le disque au démarrage, l'autre sert à la connexion et à `sudo`. L'installation les rend identiques, et _Update > Password_ dans le menu Omarchy (`Super + Space`) change les deux ensemble, pour qu'ils restent identiques. Il demande le mot de passe actuel du disque, puis le nouveau, change celui du disque, puis définit votre mot de passe de connexion pour qu'il corresponde.

- Sur une machine sans chiffrement de disque, il change uniquement votre mot de passe de connexion.
- Si un changement est interrompu, relancez _Update > Password_. Il demande le mot de passe qui déverrouille le disque actuellement, termine le changement et y aligne votre mot de passe de connexion.
- Pour changer le mot de passe d'un autre disque chiffré, lancez `omarchy drive password` dans un terminal.

## sudo sans mot de passe

Parfois, vous voulez que `sudo` arrête de demander, le plus souvent quand un agent IA fait pour vous une longue série de tâches système. _Setup > Security > Passwordless Sudo_ demande combien de temps autoriser l'accès : **15 minutes**, **1 Hour**, **1 Day**, ou **Permanently**. Une icône d'avertissement rouge apparaît à côté des autres indicateurs dans la barre supérieure tant que l'accès est actif. Cliquez dessus ou relancez la commande pour désactiver l'accès. Vous pouvez aussi passer votre propre nombre de minutes (de 1 à 1440) avec `omarchy security passwordless sudo 30`, ou utiliser `omarchy security passwordless sudo permanent`.

L'accès limité dans le temps expire automatiquement, y compris immédiatement après une reprise d'une mise en veille qui a franchi l'échéance. Redémarrer l'ordinateur y met fin plus tôt. L'accès permanent survit aux redémarrages et reste activé jusqu'à ce que vous le désactiviez.

Une mise à jour d'Omarchy peut mettre fin plus tôt à un accès limité dans le temps. Et si la commande signale une erreur d'autorisation ou de nettoyage, résolvez-la avant de réessayer : une erreur ne signifie pas que l'accès sans mot de passe est désactivé.

Soyez lucide sur ce point : tant qu'il est activé, tout ce qui s'exécute sous votre utilisateur peut tout faire en tant que root sans qu'on lui demande rien. C'est tout l'intérêt, et c'est aussi tout le risque.

## Connexion sans mot de passe

Certaines machines doivent démarrer sans personne pour taper le mot de passe du disque : une machine distante, un serveur domestique, ou une machine que vous avez confiée à un agent. _Setup > Security > Passwordless Login_ place une clé qui déverrouille le disque dans l'image de démarrage, pour que la machine démarre directement sur votre bureau, pour le **Next boot**, les **Next 3 boots**, ou **Always**. La sortie de veille cesse aussi de demander votre mot de passe. Relancez-le pour le désactiver, ce qui retire la clé du disque.

Tant qu'il est activé, le chiffrement ne protège plus la machine contre quelqu'un qui s'en empare : la clé voyage avec elle. Ne l'activez que le temps nécessaire. (Pour les installations sans surveillance de telles machines, voir [installations sans surveillance](06-unattended-installs.md).)

## Agent SSH

Si votre clé SSH a une phrase secrète, on vous la demande à chaque fois que vous faites `ssh` ou `git push`. Un agent SSH conserve la clé déverrouillée pour vous, pour que vous ne tapiez la phrase secrète qu'une fois. Omarchy n'en lance pas un par défaut, mais il suffit d'une étape pour l'activer :

1. Choisissez _Setup > Security > SSH Agent_ dans le menu Omarchy.
2. Déconnectez-vous puis reconnectez-vous, pour que toutes les applications en soient informées.

La première fois que vous utilisez une clé avec une phrase secrète, une boîte de dialogue vous la demande, avec l'option de la mémoriser dans votre trousseau pour qu'on ne vous la redemande plus.

Pour le désactiver, choisissez _Remove > Services > SSH Agent_, puis déconnectez-vous et reconnectez-vous.

Si vous utilisez 1Password pour vos clés SSH, vous n'en avez pas besoin. 1Password a son propre agent.

## Le pare-feu

Le pare-feu est activé par défaut et bloque tout le trafic entrant, avec quelques exceptions :

| Autorisé en entrée | Pourquoi |
| --- | --- |
| Port 53317 | Partage de fichiers [LocalSend](https://localsend.org/) |
| DNS multicast (port 5353) | Permet aux imprimantes et aux autres appareils de votre réseau de se trouver entre eux. Il y annonce aussi le nom de votre ordinateur. |
| Ping, DHCP et découverte UPnP | Autorisations standard d'UFW, notamment l'obtention d'une adresse auprès de votre routeur |
| Requêtes DNS provenant des conteneurs Docker | Acceptées uniquement à l'adresse du pont Docker (172.17.0.1), le résolveur propre de l'ordinateur, depuis les plages d'adresses privées que Docker attribue à ses conteneurs |

Deux autres choses sont verrouillées alors que vous pourriez vous attendre à ce qu'elles soient ouvertes :

- **SSH est désactivé** jusqu'à ce que vous l'activiez via _Setup > Security > SSHD_, qui autorise votre clé SSH, désactive les connexions par mot de passe, et seulement ensuite ouvre le port 22 (avec limitation de débit contre la force brute).
- **Docker ne peut pas ouvrir de ports sur le monde par accident.** Omarchy utilise la configuration [ufw-docker](https://github.com/chaifeng/ufw-docker) pour empêcher vos conteneurs d'être exposés.

## D'où viennent vos logiciels

Par défaut, Omarchy ne s'appuie que sur les paquets des dépôts core/extra/multilib propres à Arch (ceux d'Arch Linux ARM sur les machines ARM) et sur son propre Omarchy Package Repository. Vous pouvez installer des logiciels depuis l'AUR, mais l'installation de base ne le fait pas. Seules quelques installations optionnelles, comme les navigateurs tiers, passent par l'AUR.

L'infrastructure de distribution d'Omarchy (les ISO, les paquets Omarchy, le miroir Arch) est hébergée sur le CDN de Cloudflare, derrière sa protection contre les DDoS, ce qui la maintient disponible. Tout est signé, voir [clés de signature](#signing-keys).

## Transmettre une machine que vous avez déjà utilisée

Si vous transmettez votre machine à quelqu'un d'autre, vous n'avez pas à la réinstaller. Lancez _Remove > Factory Reset_ dans le menu Omarchy, tapez `reset` pour confirmer, entrez votre mot de passe de chiffrement du disque si on vous le demande, et redémarrez.

Cela efface tous les comptes utilisateurs et tout ce qui se trouve dans `/home`, jette tous les paquets et changements système que vous avez faits depuis l'installation, et efface l'identité de la machine : connexions réseau, clés d'hôte, et tout le reste. Ce qui redémarre, c'est l'assistant de configuration du premier démarrage, prêt pour que son nouveau propriétaire entre son propre nom et un mot de passe, qui déverrouille aussi le disque s'il est chiffré.

Trois choses à savoir avant :

- Il fonctionne en restaurant l'[instantané](48-system-snapshots.md) de référence que l'installeur prend, donc il n'est disponible que sur les machines installées depuis l'ISO d'Omarchy.
- La réinitialisation d'usine n'est pas un effacement sécurisé. Sur un disque non chiffré, elle supprime vos fichiers, et sur un disque chiffré, elle change le mot de passe sans rechiffrer ce qui s'y trouvait. Si les données étaient sensibles, utilisez la procédure d'effacement sécurisé du fabricant du disque avant de réinstaller et de transmettre la machine.
- Si vous avez activé Secure Boot, [désactivez-le](#turn-off-secure-boot) avant la réinitialisation. Une machine qui a été migrée vers systemd-boot pour Secure Boot revient à son chargeur de démarrage d'origine, donc son prochain propriétaire configure Secure Boot depuis le début.

## Clés de signature

Toutes les ISO et tous les paquets Omarchy sont signés, pour que vous puissiez vérifier que ce que vous avez téléchargé est bien ce qu'Omarchy a publié. La clé publique pour toutes les signatures d'ISO et les paquets du dépôt Omarchy est `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([vérifier sur openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Le paquet `omarchy/omarchy-keyring` la contient aussi, et c'est par lui que tout futur changement de clé parviendra à votre machine.

Vous pouvez trouver la signature de n'importe quelle version d'ISO en ajoutant `.sig` à son URL, comme `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, ou `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Les ISO de l'édition Chine commencent par `omarchy-cn` à la place, comme `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot fait vérifier par votre ordinateur que le chargeur de démarrage (le petit programme qui démarre Omarchy) et le noyau sont signés avant de les lancer, pour que rien d'altéré ne puisse se charger au démarrage. Vous n'en avez pas besoin pour un usage quotidien, mais certains jeux si, comme [Fortnite](23-gaming.md#fortnite).

Il fonctionne sur la plupart des PC Intel et AMD, et sur les machines ARM64 UEFI avec TPM 2.0, ARM SMMU et le noyau ARM64 signé (`linux-omarchy-efi-signed`, comme les ordinateurs portables Snapdragon pris en charge). Il n'est pas disponible sur les Mac, le Raspberry Pi, le Steam Deck, le HP ZBook Ultra G3a 16, ni sur les machines ARM sans TPM 2.0 ni gestion des clés UEFI Secure Boot. Le ZBook a besoin d'un contournement pour la veille qui entre en conflit avec Secure Boot.

Le moyen le plus simple de le configurer est _Setup > Security > Secure Boot_ dans le menu Omarchy (`Super + Space`), qui vous guide à travers tout ce qui suit et se rouvre après chaque redémarrage. Si cet élément de menu n'est pas là, Secure Boot n'est pas disponible sur cette installation. Les étapes ci-dessous sont la même chose faite à la main.

Plusieurs étapes se déroulent dans vos réglages UEFI, l'écran de configuration du micrologiciel qu'on appelait autrefois le BIOS. `systemctl reboot --firmware-setup` redémarre directement dedans.

### Avant de commencer

Sachez ce que vous abandonnez :

- L'hibernation ne fonctionne pas tant que Secure Boot est activé.
- Certains instantanés plus anciens ne peuvent pas être restaurés.

Vérifiez ensuite chacun de ces points :

- **Windows avec BitLocker ?** [Suspendez BitLocker](#windows-and-bitlocker) avant de changer quoi que ce soit dans vos réglages UEFI.
- **À jour ?** Lancez `omarchy update` et redémarrez s'il vous le demande.
- **TPM 2.0 et IOMMU activés ?** Dans vos réglages UEFI, activez **TPM 2.0**, la puce de sécurité de votre ordinateur (souvent appelée Intel PTT ou AMD fTPM), et **IOMMU**, qui délimite ce que les appareils peuvent atteindre en mémoire (Intel VT-d ou AMD-Vi).
- **Pouvez-vous effacer les clés Secure Boot ?** Vos réglages UEFI doivent vous le permettre. Certains ordinateurs portables, comme beaucoup de Razer Blades, ne le permettent pas et ne peuvent pas encore utiliser Secure Boot.
- **Toujours sur Limine avec un disque MBR ?** Avant qu'Omarchy puisse passer à systemd-boot pour Secure Boot, le disque qui contient votre partition système EFI doit utiliser GPT. Le basculement s'arrête avant d'apporter des changements s'il trouve MBR (`dos`).
- **Quel chargeur de démarrage ?** Lancez `omarchy boot backend`. S'il indique `limine`, vous devez utiliser le menu plutôt que les étapes ci-dessous, car il migre d'abord votre ordinateur vers systemd-boot, le chargeur de démarrage dont Secure Boot a besoin. Cela prend deux redémarrages et ne peut pas être annulé. La migration supprime vos instantanés plus anciens, et Windows peut disparaître du menu de démarrage, alors assurez-vous que le menu de démarrage propre à votre ordinateur peut lancer Windows avant de commencer.

### Activer Secure Boot

1. Vérifiez si votre ordinateur est prêt.

   ```bash
   sudo omarchy boot secure --check
   ```

   S'il n'affiche rien, vous êtes prêt. S'il signale un problème, corrigez-le (voir [Dépannage](#troubleshooting)) et relancez la vérification.

2. Si vous avez déjà configuré Omarchy Secure Boot et conservé ses clés, ou si vous gérez vos clés avec `sbctl`, passez à l'étape 3. Si vous comptez sur d'autres clés Secure Boot personnalisées, arrêtez-vous ici et vérifiez auprès de qui gère ces clés. Les effacer peut empêcher un autre système d'exploitation de démarrer. Sinon, redémarrez dans vos réglages UEFI avec `systemctl reboot --firmware-setup`, effacez toutes les clés Secure Boot comme indiqué dans le tableau ci-dessous, puis enregistrez et quittez.

3. De retour dans Omarchy, enrôlez les clés Secure Boot :

   ```bash
   sudo omarchy boot secure enable
   ```

   Sur le Snapdragon X2 HP OmniBook Ultra 14, redémarrez directement dans les réglages UEFI avec `systemctl reboot --firmware-setup` et réglez **Secure Boot** sur **Enabled** avant de démarrer Omarchy. Au premier démarrage immédiatement après **Clear All Secure Boot Keys**, le micrologiciel HP peut effacer une fois les clés nouvellement enrôlées (même en entrant directement dans l'UEFI) ; si l'UEFI affiche toujours **Platform Key: Not Enrolled**, quittez sans enregistrer, enrôlez une fois de plus, puis activez **Secure Boot** dans l'UEFI. Sur les autres modèles, redémarrez normalement.

4. La plupart des ordinateurs activent Secure Boot d'eux-mêmes après cela. Si le vôtre ne le fait pas, activez-le dans vos réglages UEFI. Sur les cartes ASUS, réglez aussi **OS Type** sur **Windows UEFI Mode**.

5. Vérifiez que cela fonctionne. Chaque ligne doit indiquer `PASS` :

   ```bash
   sudo omarchy boot secure status
   ```

6. Si vous avez suspendu BitLocker, démarrez sous Windows et [réactivez-le](#windows-and-bitlocker).

### Effacer les clés Secure Boot

Choisissez l'option qui efface **toutes** les clés. Ne choisissez pas **Restore Factory Keys**, **Reset All Keys**, ni **Reset BIOS Defaults**. Les noms des menus varient selon les modèles, alors consultez le manuel de votre ordinateur si vous ne la trouvez pas.

| Marque | Où la trouver |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_ : activez **Custom Mode**, puis **Delete All Keys**. Laissez Custom Mode activé. Si l'écran reste noir au démarrage ensuite sur un ordinateur de bureau avec une carte graphique, branchez l'écran sur la carte mère à la place. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_ : **Clear All Secure Boot Keys**. Sur certains modèles, **Reset to Setup Mode** ne les efface pas toutes. |
| **ASUS** | _Boot > Secure Boot_ : réglez **Secure Boot Mode** sur **Custom**, puis _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_ : réglez **Secure Boot Mode** sur **Custom**, désactivez **Provision Factory Default Keys**, puis _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_ : réglez **Secure Boot Mode** sur **Custom**, puis _Key Management > Reset to Setup Mode_. Répondez non s'il propose **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_ : réglez **Secure Boot Mode** sur **Custom**, puis _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ou _Boot Options_ sur OmniBook) : **Clear All Secure Boot Keys**, puis confirmez au redémarrage. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Laissez **Enforce Secure Boot** activé. |

### Windows et BitLocker

BitLocker est le chiffrement de disque de Windows, et il peut exiger sa clé de récupération quand la configuration de démarrage change. Donc si vous utilisez aussi Windows avec BitLocker, suspendez-le pendant que vous configurez Secure Boot. (Suspendre suffit ici. Installer Omarchy à côté de Windows est différent : pour cela, BitLocker doit être [complètement désactivé](04-dual-boot-install.md#bitlocker).)

D'abord, enregistrez votre clé de récupération à 48 chiffres ailleurs que sur cet ordinateur. Ensuite, avant de changer le moindre réglage UEFI, ouvrez un terminal en tant qu'administrateur sous Windows et lancez :

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quand vous êtes prêt à réactiver BitLocker, démarrez Windows depuis le menu de démarrage propre à votre ordinateur et lancez ceci dans un terminal administrateur.

```powershell
manage-bde -protectors -enable C:
```

### Désactiver Secure Boot

1. Si vous utilisez Windows avec BitLocker, [suspendez-le](#windows-and-bitlocker) d'abord.
2. Redémarrez dans vos réglages UEFI avec `systemctl reboot --firmware-setup` et réglez **Secure Boot** sur **Disabled**.
3. De retour dans Omarchy, lancez :

   ```bash
   sudo omarchy boot secure disable
   ```

4. Si vous avez suspendu BitLocker, démarrez sous Windows et [réactivez-le](#windows-and-bitlocker).

### Dépannage

| Problème | Correction |
|---|---|
| La vérification mentionne des modules DKMS | Les modules DKMS sont des pilotes que votre ordinateur a construits lui-même, et Secure Boot ne peut pas les charger. Supprimez le paquet `-dkms` qu'elle nomme et son dossier restant dans `/var/lib/dkms`, ou remplacez-le par la version signée d'Omarchy, comme `linux-omarchy-nvidia-open` pour `nvidia-open-dkms`. Pour les manettes Xbox, lancez `omarchy install gaming xbox-controllers`. Les pilotes signés exigent que `linux-omarchy` soit votre seul noyau, et qu'il ne soit pas exclu des mises à jour. |
| TPM 2.0 est manquant | Activez **TPM 2.0** (Intel PTT ou AMD fTPM) dans vos réglages UEFI. S'il y a un réglage de banque PCR, choisissez **SHA-256**. |
| IOMMU est indisponible | Activez **Intel VT-d** ou **AMD-Vi** dans vos réglages UEFI. |
| `iommu.passthrough=0 missing or overridden` | Lancez `sudo omarchy boot rebuild` et redémarrez. |
| Une erreur de clé `immutable` pendant l'enrôlement | Votre micrologiciel n'a peut-être effacé qu'une seule clé. Si vous configurez avec de nouvelles clés, utilisez l'option qui efface **toutes** les clés Secure Boot. |
| `SecureBoot=0` après le redémarrage | Activez **Secure Boot** dans vos réglages UEFI. Sur les cartes ASUS, réglez aussi **OS Type** sur **Windows UEFI Mode**. |
| Une erreur `extra signature` | Un autre outil, comme `sbctl sign`, a re-signé les fichiers de démarrage d'Omarchy. Lancez `sudo omarchy boot secure status` et utilisez `sudo sbctl remove-file <path>` pour chaque chemin listé sur la ligne `sbctl tracking`. Si l'erreur nomme le noyau, réinstallez-le avec `sudo pacman -S linux-omarchy`. Si elle nomme le chargeur, lancez `sudo pacman -S systemd-boot-omarchy-signed`. Puis lancez `sudo omarchy boot rebuild`. N'utilisez pas `sbctl sign` sur les fichiers d'Omarchy. |
| La réinitialisation d'usine ou la restauration d'un instantané refuse de se lancer | [Désactivez Secure Boot](#turn-off-secure-boot) d'abord. |
