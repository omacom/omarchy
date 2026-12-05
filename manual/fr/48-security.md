# Sécurité

Omarchy prend la sécurité extrêmement au sérieux. C’est censé être un système d’exploitation que vous pouvez utiliser pour faire du _Vrai Travail_ dans le _Monde Réel_. Où perdre un portable ne peut pas mener à une urgence de sécurité. Voici donc ce que nous faisons :

1. *Le chiffrement complet du disque est toujours activé* : C’est l’étape la plus importante pour sécuriser la protection physique de vos données. Si votre ordinateur est perdu ou volé, les données sont entièrement chiffrées à l’aide du standard LUKS (Linux Unified Key Setup).
2. *Le pare-feu est activé par défaut* : Tout le trafic entrant est bloqué par défaut, avec quelques exceptions : le port 53317 pour [LocalSend](https://localsend.org/) ; les requêtes DNS vers le résolveur propre de l’ordinateur à l’adresse du pont Docker (172.17.0.1), acceptées depuis les plages d’adresses privées que Docker attribue à ses conteneurs ; et le DNS multicast (port 5353), qui permet aux imprimantes et aux autres appareils de votre réseau de se trouver mutuellement et annonce aussi le nom de votre ordinateur à cet endroit. En plus de celles-ci, le pare-feu conserve les autorisations standard d’UFW pour le ping, l’obtention d’une adresse auprès de votre routeur (DHCP) et la découverte UPnP. Même ssh est désactivé jusqu’à ce que vous l’activiez via _Setup > Security > SSHD_, qui autorise votre clé SSH, désactive les connexions par mot de passe, et ouvre seulement alors le port 22 (avec limitation du débit contre les attaques par force brute). Nous verrouillons même l’accès à Docker à l’aide de la configuration [ufw-docker](https://github.com/chaifeng/ufw-docker) pour empêcher vos conteneurs d’être exposés accidentellement au monde.
3. *Arch dispose toujours des dernières mises à jour* : Arch, la distribution sous-jacente sur laquelle Omarchy est construit, est une distribution à publication continue. Cela signifie que toute vulnérabilité de sécurité découverte et corrigée dans un paquet quelconque est rapidement disponible à l’installation à l’aide de `omarchy-update`. De cette façon, vous exécutez toujours les versions les plus récentes et les plus sûres de tout.
4. *Omarchy maintient ses propres paquets et son propre miroir* : Omarchy ne s’appuie par défaut que sur les paquets des dépôts core/extra/multilib d’Arch (ceux d’Arch Linux ARM sur les machines ARM) et sur son propre Omarchy Package Repository. Vous pouvez installer des logiciels directement depuis l’AUR, mais l’installation de base ne le fait pas — seuls quelques installations facultatives, comme les navigateurs tiers, récupèrent depuis l’AUR.
5. *Cloudflare nous protège des DDoS* : L’infrastructure de distribution d’Omarchy — les ISO, les paquets Omarchy, le miroir Arch — est protégée derrière le formidable bouclier anti-DDoS de Cloudflare et hébergée sur leur CDN. Cela offre une superbe disponibilité.

## Changer vos mots de passe

Vous avez deux mots de passe sur une installation chiffrée : celui qui déverrouille le disque au démarrage, et celui avec lequel vous vous connectez et utilisez `sudo`. La configuration les rend identiques. _Update > Password_ dans le menu Omarchy modifie les deux à la fois, pour qu’ils restent identiques : il demande le mot de passe actuel du disque, puis le nouveau, modifie celui du disque, puis définit votre mot de passe de connexion pour qu’il corresponde. Sans chiffrement du disque, il modifie uniquement votre mot de passe de connexion. Si un changement est interrompu, exécutez à nouveau _Update > Password_ : il demande le mot de passe qui déverrouille le disque maintenant, termine le changement et définit votre mot de passe de connexion sur celui-ci. Pour changer le mot de passe d’un autre disque chiffré, exécutez `omarchy-drive-password` dans un terminal.

## Transmettre une machine que vous avez déjà utilisée

Si vous transmettez votre machine à quelqu’un d’autre, vous n’avez pas à la réinstaller. Exécutez _Remove > Factory Reset_ dans le menu Omarchy, tapez `reset` pour confirmer, entrez votre mot de passe de chiffrement du disque si on vous le demande, et redémarrez. Cela efface tous les comptes utilisateurs et tout ce qui se trouve dans `/home`, supprime tous les paquets et tous les changements système que vous avez effectués depuis l’installation, et efface l’identité de la machine — connexions réseau, clés d’hôte, et tout le reste. Ce qui redémarre, c’est l’assistant de configuration du premier démarrage, prêt pour que son nouveau propriétaire saisisse son propre nom et un mot de passe, qui déverrouille également le disque s’il est chiffré.

Cela fonctionne en restaurant l’instantané de référence que le programme d’installation prend, donc ce n’est disponible que sur les machines installées depuis l’ISO Omarchy. Et sur un disque installé sans chiffrement, comme les anciens programmes d’installation le permettaient, une réinitialisation est une suppression plutôt qu’un effacement sécurisé, donc si les données étaient sensibles, faites plutôt une installation propre. Si vous avez activé Secure Boot, [désactivez-le](#turn-off-secure-boot) avant la réinitialisation. Une machine qui a été déplacée vers systemd-boot pour Secure Boot revient à son chargeur de démarrage d’origine, donc son prochain propriétaire configure Secure Boot depuis le début.

## Sudo sans mot de passe

Parfois, vous voulez que `sudo` arrête de demander, le plus souvent quand un agent IA effectue un long travail système pour vous. _Setup > Security > Passwordless Sudo_ demande pendant combien de temps autoriser l’accès : **15 minutes**, **1 Hour**, **1 Day**, ou **Permanently**. Une icône d’avertissement rouge apparaît à côté des autres indicateurs de la barre de menu tant que l’accès est actif. Cliquez dessus ou exécutez à nouveau la commande pour désactiver l’accès. Vous pouvez aussi passer votre propre nombre de minutes (de 1 à 1440) avec `omarchy-sudo-passwordless 30`, ou utiliser `omarchy-sudo-passwordless permanent`.

L’accès à durée limitée expire automatiquement, y compris immédiatement après une reprise suite à une mise en veille qui a franchi l’échéance. Redémarrer l’ordinateur y met fin prématurément. L’accès permanent survit aux redémarrages et reste activé jusqu’à ce que vous le désactiviez.

La mise à jour ou la suppression du paquet de réglages d’Omarchy met fin à toute autorisation temporaire avant que sa prise en charge de l’expiration ne change. Si la commande signale une erreur d’autorisation ou de nettoyage, résolvez-la avant d’essayer d’activer une autre autorisation ; une erreur ne signifie pas que l’accès sans mot de passe est inactif.

Soyez lucide sur ce point : tant qu’il est activé, tout ce qui s’exécute sous votre utilisateur peut tout faire en tant que root sans qu’on le lui demande. C’est tout l’intérêt, et c’est aussi tout le risque.

## Connexion sans mot de passe

Certaines machines doivent démarrer sans personne sur place pour taper le mot de passe du disque : une machine distante, un serveur domestique, ou une machine que vous avez confiée à un agent. _Setup > Security > Passwordless Login_ place une clé qui déverrouille le disque dans l’image de démarrage, pour que la machine démarre directement sur votre bureau, pour le **Next boot**, les **Next 3 boots**, ou **Always**. Le réveil après mise en veille arrête aussi de demander votre mot de passe. Exécutez-le à nouveau pour le désactiver, ce qui supprime la clé du disque.

Tant qu’il est activé, le chiffrement ne protège plus la machine contre quelqu’un qui s’en empare : la clé voyage avec elle. Ne l’activez que pour la durée dont vous en avez besoin.

## Secure Boot

Secure Boot fait vérifier par votre ordinateur que le chargeur de démarrage et le noyau sont signés avant de les démarrer. Certains jeux en ont besoin, comme [Fortnite](26-gaming.md#fortnite). Il fonctionne sur la plupart des PC Intel et AMD. Il n’est pas disponible sur les machines ARM (portables RTX Spark, le DGX Spark, les portables Snapdragon, le Raspberry Pi), les Mac, le Steam Deck, ni le HP ZBook Ultra G3a 16. Le ZBook nécessite une solution de contournement pour la veille qui entre en conflit avec Secure Boot.

### Avant de commencer

- Si vous utilisez aussi Windows avec BitLocker, [suspendez BitLocker](#windows-and-bitlocker) avant de changer quoi que ce soit dans vos réglages UEFI.
- Exécutez `omarchy update` et redémarrez s’il vous le demande.
- Dans vos réglages UEFI, activez **TPM 2.0** (souvent appelé Intel PTT ou AMD fTPM) et **IOMMU** (Intel VT-d ou AMD-Vi).
- Vos réglages UEFI doivent vous permettre d’effacer les clés Secure Boot. Certains portables, comme de nombreux Razer Blades, ne le permettent pas et ne peuvent pas encore utiliser Secure Boot.
- Le moyen le plus simple est _Setup > Security > Secure Boot_ dans le menu Omarchy (`Super + Space`), qui vous guide à travers tout ce qui suit et se rouvre après chaque redémarrage. Si cet élément de menu n’est pas là, Secure Boot n’est pas disponible sur cette installation.
- Exécutez d’abord `omarchy-boot-backend`. S’il indique `limine`, vous devez utiliser le menu, car il déplace d’abord votre ordinateur vers systemd-boot, le chargeur de démarrage dont Secure Boot a besoin. Cela nécessite deux redémarrages et ne peut pas être annulé. Ce déplacement supprime vos instantanés plus anciens, et Windows peut disparaître du menu de démarrage, assurez-vous donc que le menu de démarrage propre à votre ordinateur peut démarrer Windows avant de commencer.
- L’hibernation ne fonctionne pas tant que Secure Boot est activé, et certains instantanés plus anciens ne peuvent pas être restaurés.

### Activer Secure Boot

1. Vérifiez si votre ordinateur est prêt.

   ```bash
   sudo omarchy boot secure --check
   ```

   S’il n’affiche rien, vous êtes prêt. S’il signale un problème, corrigez-le (voir [Dépannage](#troubleshooting)) et relancez la vérification.

2. Si vous avez déjà configuré Omarchy Secure Boot et conservé ses clés, ou si vous gérez vos clés avec `sbctl`, passez à l’étape 3. Si vous comptez sur d’autres clés Secure Boot personnalisées, arrêtez-vous ici et vérifiez auprès de la personne qui gère ces clés. Les effacer peut empêcher un autre système d’exploitation de démarrer. Sinon, redémarrez dans vos réglages UEFI avec `systemctl reboot --firmware-setup`, effacez toutes les clés Secure Boot comme indiqué dans le tableau ci-dessous, puis enregistrez et quittez.

3. De retour dans Omarchy, activez Secure Boot et redémarrez :

   ```bash
   sudo omarchy boot secure enable
   ```

4. La plupart des ordinateurs activent Secure Boot d’eux-mêmes après cela. Si le vôtre ne le fait pas, activez-le dans vos réglages UEFI. Sur les cartes ASUS, réglez aussi **OS Type** sur **Windows UEFI Mode**.

5. Vérifiez qu’il fonctionne. Chaque ligne doit indiquer `PASS` :

   ```bash
   sudo omarchy boot secure status
   ```

6. Si vous avez suspendu BitLocker, démarrez sous Windows et [réactivez-le](#windows-and-bitlocker).

### Effacer les clés Secure Boot

Choisissez l’option qui efface **toutes** les clés. Ne choisissez pas **Restore Factory Keys**, **Reset All Keys**, ni **Reset BIOS Defaults**. Les noms des menus varient selon les modèles, consultez donc le manuel de votre ordinateur si vous ne le trouvez pas.

| Marque | Où le trouver |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_ : activez **Custom Mode**, puis **Delete All Keys**. Laissez Custom Mode activé. Si l’écran reste noir au démarrage ensuite sur un ordinateur de bureau avec une carte graphique, branchez le moniteur sur la carte mère à la place. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_ : **Clear All Secure Boot Keys**. Sur certains modèles, **Reset to Setup Mode** ne les efface pas toutes. |
| **ASUS** | _Boot > Secure Boot_ : réglez **Secure Boot Mode** sur **Custom**, puis _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_ : réglez **Secure Boot Mode** sur **Custom**, désactivez **Provision Factory Default Keys**, puis _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_ : réglez **Secure Boot Mode** sur **Custom**, puis _Key Management > Reset to Setup Mode_. Répondez non s’il propose **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_ : réglez **Secure Boot Mode** sur **Custom**, puis _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ : **Clear All Secure Boot Keys**, puis confirmez au redémarrage. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Laissez **Enforce Secure Boot** activé. |

### Windows et BitLocker

Si vous utilisez aussi Windows avec BitLocker, enregistrez votre clé de récupération à 48 chiffres quelque part ailleurs que sur cet ordinateur. Avant de changer le moindre réglage UEFI, ouvrez un terminal en tant qu’administrateur sous Windows et exécutez :

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quand vous êtes prêt à réactiver BitLocker, démarrez Windows depuis le menu de démarrage propre à votre ordinateur et exécutez ceci dans un terminal administrateur.

```powershell
manage-bde -protectors -enable C:
```

### Désactiver Secure Boot

1. Si vous utilisez Windows avec BitLocker, [suspendez-le](#windows-and-bitlocker) d’abord.
2. Redémarrez dans vos réglages UEFI avec `systemctl reboot --firmware-setup` et réglez **Secure Boot** sur **Disabled**.
3. De retour dans Omarchy, exécutez :

   ```bash
   sudo omarchy boot secure disable
   ```

4. Si vous avez suspendu BitLocker, démarrez sous Windows et [réactivez-le](#windows-and-bitlocker).

### Dépannage

| Problème | Solution |
|---|---|
| La vérification mentionne des modules DKMS | Secure Boot ne peut pas charger les pilotes que votre ordinateur a construits lui-même. Supprimez le paquet `-dkms` qu’il nomme et son dossier restant dans `/var/lib/dkms`, ou remplacez-le par la version signée d’Omarchy, comme `linux-omarchy-nvidia-open` pour `nvidia-open-dkms`. Pour les manettes Xbox, exécutez `omarchy install gaming xbox-controllers`. Les pilotes signés nécessitent que `linux-omarchy` soit votre seul noyau, et qu’il ne soit pas empêché de se mettre à jour. |
| TPM 2.0 est manquant | Activez **TPM 2.0** (Intel PTT ou AMD fTPM) dans vos réglages UEFI. S’il y a un réglage de banque PCR, choisissez **SHA-256**. |
| IOMMU est indisponible | Activez **Intel VT-d** ou **AMD-Vi** dans vos réglages UEFI. |
| `iommu.passthrough=0 missing or overridden` | Exécutez `sudo omarchy-boot-rebuild` et redémarrez. |
| Une erreur de clé `immutable` pendant l’inscription | Votre micrologiciel n’a peut-être effacé qu’une seule clé. Si vous configurez avec de nouvelles clés, utilisez l’option qui efface **toutes** les clés Secure Boot. |
| `SecureBoot=0` après le redémarrage | Activez **Secure Boot** dans vos réglages UEFI. Sur les cartes ASUS, réglez aussi **OS Type** sur **Windows UEFI Mode**. |
| Une erreur `extra signature` | Un autre outil, comme `sbctl sign`, a re-signé les fichiers de démarrage d’Omarchy. Exécutez `sudo omarchy boot secure status` et utilisez `sudo sbctl remove-file <path>` pour chaque chemin indiqué sur la ligne `sbctl tracking`. Si l’erreur nomme le noyau, réinstallez-le avec `sudo pacman -S linux-omarchy`. Si elle nomme le chargeur, exécutez `sudo pacman -S systemd-boot-omarchy-signed`. Exécutez ensuite `sudo omarchy-boot-rebuild`. N’utilisez pas `sbctl sign` sur les fichiers d’Omarchy. |
| La réinitialisation d’usine ou la restauration d’instantané refuse de s’exécuter | [Désactivez Secure Boot](#turn-off-secure-boot) d’abord. |

## Clés de signature

La clé publique pour toutes les signatures d’ISO et les paquets du dépôt Omarchy est `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([vérifier sur openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Le paquet `omarchy/omarchy-keyring` la contient également et servira à déployer en toute transparence toute mise à jour éventuelle.

Vous pouvez trouver la signature de n’importe quelle version ISO en ajoutant `.sig` à son URL, comme `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, ou `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Les ISO de l’édition Chine commencent plutôt par `omarchy-cn`, comme `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
