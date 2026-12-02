# Sécurité

Omarchy prend la sécurité extrêmement au sérieux. C'est censé être un système d'exploitation que vous pouvez utiliser pour faire du _vrai travail_ dans le _monde réel_. Où perdre un ordinateur portable ne peut pas mener à une urgence de sécurité. Voici donc ce que nous faisons :

1. *Le chiffrement complet du disque est toujours activé* : c'est l'étape la plus importante pour assurer la protection physique de vos données. Si votre ordinateur est perdu ou volé, les données sont entièrement chiffrées à l'aide du LUKS standard (Linux Unified Key Setup).
2. *Le pare-feu est activé par défaut* : tout le trafic entrant est bloqué par défaut, avec quelques exceptions : le port 53317 pour [LocalSend](https://localsend.org/) ; les requêtes DNS vers le résolveur propre de l'ordinateur à l'adresse du pont Docker (172.17.0.1), acceptées depuis les plages d'adresses privées que Docker attribue à ses conteneurs ; et le DNS multicast (port 5353), qui permet aux imprimantes et aux autres appareils de votre réseau de se trouver les uns les autres et annonce aussi le nom de votre ordinateur sur ce réseau. En plus de celles-ci, le pare-feu conserve les autorisations standard d'UFW pour le ping, l'obtention d'une adresse auprès de votre routeur (DHCP), et la découverte UPnP. Même ssh est désactivé jusqu'à ce que vous l'activiez via _Setup > Security > SSHD_, qui autorise votre clé SSH, désactive les connexions par mot de passe, et seulement ensuite ouvre le port 22 (avec une limitation de débit contre la force brute). Nous verrouillons même l'accès à Docker à l'aide de la configuration [ufw-docker](https://github.com/chaifeng/ufw-docker) pour empêcher vos conteneurs d'être accidentellement exposés au monde entier.
3. *Arch dispose toujours des dernières mises à jour* : Arch, la distribution sous-jacente sur laquelle Omarchy est construit, est une distribution rolling. Cela signifie que toute vulnérabilité de sécurité qui est découverte et corrigée dans un paquet est rapidement disponible à l'installation à l'aide de `omarchy-update`. De cette façon, vous utilisez toujours les dernières versions, les plus sûres, de tout.
4. *Omarchy maintient ses propres paquets et son propre miroir* : Omarchy ne s'appuie par défaut que sur les paquets des dépôts core/extra/multilib propres à Arch (ceux d'Arch Linux ARM sur les machines ARM) et sur son propre Omarchy Package Repository. Vous pouvez installer des logiciels directement depuis AUR, mais l'installation de base ne le fait pas — seuls quelques installations facultatives, comme les navigateurs tiers, récupèrent depuis AUR.
5. *Cloudflare nous protège des DDoS* : l'infrastructure de distribution d'Omarchy — les ISO, les paquets Omarchy, le miroir Arch — est protégée derrière le redoutable bouclier anti-DDoS de Cloudflare et hébergée sur leur CDN. Cela offre une superbe disponibilité.

## Changer vos mots de passe

Vous avez deux mots de passe sur une installation chiffrée : celui qui déverrouille le disque au démarrage, et celui avec lequel vous vous connectez et utilisez `sudo`. L'installation les rend identiques. _Update > Password_ dans le menu Omarchy change les deux à la fois, pour qu'ils restent identiques : il demande le mot de passe actuel du disque, puis le nouveau, change celui du disque puis définit votre mot de passe de connexion pour qu'il corresponde. Sans chiffrement du disque, il change uniquement votre mot de passe de connexion. Si un changement est interrompu, relancez _Update > Password_ : il demande le mot de passe qui déverrouille le disque maintenant, termine le changement, et définit votre mot de passe de connexion sur celui-ci. Pour changer le mot de passe d'un autre disque chiffré, lancez `omarchy-drive-password` dans un terminal.

## Transmettre une machine que vous avez déjà utilisée

Si vous transmettez votre machine à quelqu'un d'autre, vous n'avez pas à la réinstaller. Lancez _Remove > Factory Reset_ dans le menu Omarchy, tapez `reset` pour confirmer, entrez votre mot de passe de chiffrement du disque si on vous le demande, et redémarrez. Cela efface tous les comptes utilisateur et tout ce qui se trouve dans `/home`, supprime tous les paquets et changements système que vous avez faits depuis l'installation, et efface l'identité de la machine — connexions réseau, clés d'hôte, et tout le reste. Ce qui redémarre, c'est l'assistant de configuration du premier démarrage, prêt pour que son nouveau propriétaire entre son propre nom et un mot de passe, qui déverrouille aussi le disque s'il est chiffré.

Cela fonctionne en restaurant l'instantané de référence pris par l'installateur, donc ce n'est disponible que sur les machines installées depuis l'ISO Omarchy. Et sur un disque installé sans chiffrement, comme les anciens installateurs le permettaient, une réinitialisation est une suppression plutôt qu'un effacement sécurisé, donc si les données étaient sensibles, faites plutôt une installation fraîche.

## sudo sans mot de passe

Parfois, vous voulez que `sudo` arrête de demander, le plus souvent quand un agent IA effectue un long travail système pour vous. _Setup > Security > Passwordless Sudo_ demande pendant combien de temps autoriser l'accès : **15 minutes**, **1 Heure**, **1 Jour**, ou **Définitivement**. Une icône d'avertissement rouge apparaît à côté des autres indicateurs de la barre de menus tant que l'accès est actif. Cliquez dessus ou relancez la commande pour désactiver l'accès. Vous pouvez aussi passer votre propre nombre de minutes (de 1 à 1440) avec `omarchy-sudo-passwordless 30`, ou utiliser `omarchy-sudo-passwordless permanent`.

L'accès limité dans le temps expire automatiquement, y compris immédiatement après la reprise d'une mise en veille qui a franchi l'échéance. Redémarrer l'ordinateur y met fin plus tôt. L'accès permanent survit aux redémarrages et reste activé jusqu'à ce que vous le désactiviez.

La mise à jour ou la suppression du paquet de paramètres d'Omarchy met fin à toute autorisation temporaire avant que son support d'expiration ne change. Si la commande signale une erreur d'autorisation ou de nettoyage, résolvez-la avant d'essayer d'activer une autre autorisation ; une erreur ne signifie pas que l'accès sans mot de passe est inactif.

Soyez lucide sur ce point : tant que c'est activé, tout ce qui s'exécute en tant que votre utilisateur peut tout faire en tant que root sans qu'on lui demande quoi que ce soit. C'est tout l'intérêt, et c'est aussi tout le risque.

## Connexion sans mot de passe

Certaines machines doivent démarrer sans personne pour taper le mot de passe du disque : une machine distante, un serveur domestique, ou une machine que vous avez confiée à un agent. _Setup > Security > Passwordless Login_ place une clé qui déverrouille le disque dans l'image de démarrage, pour que la machine démarre directement sur votre bureau, pour le **Prochain démarrage**, les **3 prochains démarrages**, ou **Toujours**. Le réveil après mise en veille arrête aussi de demander votre mot de passe. Relancez-le pour le désactiver, ce qui supprime la clé du disque.

Tant que c'est activé, le chiffrement ne protège plus la machine contre quelqu'un qui s'en empare : la clé voyage avec elle. Ne l'activez que le temps dont vous en avez besoin.

## Secure Boot

Omarchy propose en option UEFI Secure Boot sur x86_64 avec des chargeurs de démarrage et des noyaux signés par Omarchy. Vous ne générez, ne stockez ni ne faites tourner de clés de signature de noyau sur votre machine : Omarchy signe le chargeur de démarrage et le noyau de façon centralisée, et `omarchy-boot-secure` inscrit la Root CA publique d'Omarchy aux côtés des clés de Microsoft.

Avant d'activer Secure Boot, confirmez que votre machine remplit ces conditions :

- **Microprogramme UEFI x86_64** avec **TPM 2.0** et **IOMMU matériel** (Intel VT-d ou AMD-Vi) activés dans les paramètres UEFI. Le démarrage BIOS/legacy, les Mac Intel et T2, le Steam Deck, le HP ZBook Ultra G3a 16, et ARM (`aarch64`) ne sont pas pris en charge aujourd'hui.
- **`systemd-boot` actif :** vérifiez avec `omarchy-boot-backend`. Si votre machine utilise Limine, basculez d'abord avec _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`), qui nécessite deux démarrages réussis pour se terminer, et confirmez `Switch: active` avec `omarchy-boot-switch status`. La bascule supprime les instantanés Limine et peut retirer d'autres entrées d'OS du menu de démarrage.
- **Aucun module DKMS actif :** sous kernel lockdown, les modules DKMS non signés construits localement ne peuvent pas se charger. Supprimez tout paquet `*-dkms` et les arborescences restantes sous `/var/lib/dkms`, ou basculez vers les paquets de pilotes préconstruits d'Omarchy (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (ou clés `sbctl` existantes) :** votre microprogramme doit vous permettre d'effacer les clés Secure Boot pour passer en Setup Mode afin que `omarchy-boot-secure` puisse inscrire la Root CA d'Omarchy. Les ordinateurs portables dont le microprogramme masque la gestion des clés Secure Boot (comme de nombreux modèles Razer Blade) ne peuvent pas inscrire de CA personnalisées tant qu'Omarchy ne fournira pas un shim signé par Microsoft.
- **Compromis sur l'hibernation :** le kernel lockdown empêche la reprise d'images d'hibernation non vérifiées, donc l'hibernation est indisponible tant que Secure Boot est activé.

### Activer Secure Boot

1. Lancez `omarchy update` et redémarrez si un nouveau noyau a été installé.

2. Installez l'outil de configuration et vérifiez votre machine avant de toucher aux paramètres UEFI :

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Si vous êtes en dual-boot Windows avec **BitLocker**, suspendez BitLocker dans un PowerShell Windows élevé **avant** de changer les clés ou paramètres Secure Boot (y compris les mises à jour de clés en User Mode), et gardez votre clé de récupération BitLocker à 48 chiffres à portée de main :

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Entrez dans UEFI Setup Mode (étape BIOS unique).** Sautez cette étape si vous gérez déjà les clés avec `sbctl` en User Mode ou si la Root CA d'Omarchy est déjà inscrite. Sauvegardez toutes les clés personnalisées que vous voulez conserver, redémarrez dans les paramètres UEFI avec `systemctl reboot --firmware-setup`, et effacez **toutes** les clés Secure Boot (ne choisissez pas _Restore Factory Keys_, le _Reset All Keys_ de Dell, ou _Reset BIOS Defaults_) :

   | Microprogramme / Fabricant | Où entrer en Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (gardez _Enforce Secure Boot_ activé). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Laissez _Custom Mode_ activé et évitez _Reset All Keys_. Sur les ordinateurs de bureau Dell XPS avec GPU discrets (comme les XPS 8950/8960), basculez le moniteur sur la sortie d'affichage intégrée si le POST devient vide après la suppression des clés. |
   | **ThinkPad / Lenovo** | Utilisez l'option spécifique au modèle sous _Security > Secure Boot_ qui efface **toutes** les clés Secure Boot. Effacer uniquement `PK` peut laisser `KEK` et `db` immuables. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, ordinateurs de bureau)** | _Security_ ou _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (ou _Delete all Secure Boot variables_). |

5. Redémarrez sous Omarchy et activez Secure Boot :

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Redémarrez. De nombreuses cartes activent Secure Boot automatiquement après l'inscription ; si la vôtre le laisse désactivé, ouvrez les paramètres UEFI et réglez **Secure Boot** sur **Enabled**. Après avoir redémarré sous Omarchy, vérifiez que les 14 contrôles réussissent tous :

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Si vous êtes en dual-boot Windows, démarrez Windows via le menu de démarrage de votre microprogramme pour confirmer qu'il démarre proprement. Si BitLocker a été suspendu à l'étape 3, vérifiez que `Confirm-SecureBootUEFI` renvoie `True` dans un PowerShell élevé et reprenez BitLocker pour qu'il se rescellle par rapport à la base de données Secure Boot mise à jour :

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Ne lancez jamais `sbctl sign` sur le noyau d'Omarchy ou `systemd-boot` — les deux arrivent pré-signés par Omarchy, et `omarchy-boot-secure` rejette les copies re-signées localement.

### Désactiver Secure Boot

1. Si vous êtes en dual-boot Windows avec BitLocker, suspendez BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) avant de changer les paramètres UEFI Secure Boot ou de restaurer les clés d'usine.
2. Redémarrez dans les paramètres du microprogramme UEFI et réglez **Secure Boot** sur **Disabled**.
3. Redémarrez sous Omarchy et lancez :

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` refuse tant que le microprogramme signale encore Secure Boot comme activé, pour que vous ne puissiez pas accidentellement laisser votre machine impossible à démarrer. Une fois désactivé, vous pouvez éventuellement restaurer les clés d'usine dans le BIOS puis démarrer Windows pour reprendre BitLocker.

### Dépannage

- **`Active DKMS modules (...) cannot load under lockdown=integrity` :** supprimez le paquet `*-dkms` indiqué et le répertoire restant sous `/var/lib/dkms`, ou basculez vers un paquet signé préconstruit comme `linux-omarchy-nvidia-open` ou `linux-omarchy-nvidia-580xx`, puis relancez `sudo omarchy-boot-secure --check`.
- **`File is immutable: .../KEK-...` ou `db-...` :** seul `PK` a été effacé. Utilisez l'option du microprogramme qui efface **toutes** les clés Secure Boot, redémarrez, et réessayez `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` ou `Signed systemd-boot loader has an extra signature` :** cessez de suivre le chemin indiqué avec `sudo sbctl remove-file <path>`, réinstallez `linux-omarchy` ou `systemd-boot-omarchy-signed`, lancez `sudo omarchy-boot-rebuild`, et réessayez.
- **`Omarchy Secure Boot is enabled` pendant une réinitialisation d'usine ou la restauration d'un ancien instantané :** désactivez d'abord Secure Boot dans le microprogramme et lancez `sudo omarchy-boot-secure disable`.

## Clés de signature

La clé publique pour toutes les signatures d'ISO et le paquet du dépôt Omarchy est `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([vérifier sur openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Le paquet `omarchy/omarchy-keyring` la contient également et sera utilisé pour déployer sans accroc toute mise à jour potentielle.

Vous pouvez trouver la signature de n'importe quelle version ISO en ajoutant `.sig` à son URL, comme `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
