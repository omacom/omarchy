# Sécurité

Omarchy prend la sécurité extrêmement au sérieux. C'est un système d'exploitation pensé pour vous permettre de faire du _Vrai Travail_ dans le _Monde Réel_. Où la perte d'un ordinateur portable ne peut pas se transformer en urgence de sécurité. Voici donc ce que nous faisons :

1. *Le chiffrement complet du disque est toujours activé* : C'est l'étape la plus importante pour assurer la protection physique de vos données. Si votre ordinateur est perdu ou volé, les données sont entièrement chiffrées à l'aide de LUKS (Linux Unified Key Setup), la solution standard.
2. *Le pare-feu est activé par défaut* : Tout le trafic entrant est bloqué par défaut, avec quelques exceptions : le port 53317 pour [LocalSend](https://localsend.org/) ; les requêtes DNS vers le résolveur propre à l'ordinateur à l'adresse du pont Docker (172.17.0.1), acceptées depuis les plages d'adresses privées que Docker attribue à ses conteneurs ; et le DNS multicast (port 5353), qui permet aux imprimantes et aux autres appareils de votre réseau de se trouver les uns les autres et annonce aussi le nom de votre ordinateur sur ce réseau. En plus de cela, le pare-feu conserve les autorisations standard d'UFW pour le ping, l'obtention d'une adresse auprès de votre routeur (DHCP) et la découverte UPnP. Même ssh est désactivé jusqu'à ce que vous l'activiez via _Setup > Security > SSHD_, ce qui autorise votre clé SSH, désactive les connexions par mot de passe et ouvre seulement ensuite le port 22 (avec une limitation du débit contre les attaques par force brute). Nous verrouillons même l'accès à Docker à l'aide de la configuration [ufw-docker](https://github.com/chaifeng/ufw-docker) pour empêcher vos conteneurs d'être accidentellement exposés au monde entier.
3. *Arch dispose toujours des dernières mises à jour* : Arch, la distribution sous-jacente sur laquelle Omarchy est construit, est une distribution en publication continue. Cela signifie que toute vulnérabilité de sécurité découverte et corrigée dans un paquet devient rapidement disponible à l'installation à l'aide de `omarchy-update`. De cette façon, vous utilisez toujours les versions les plus récentes et les plus sûres de tout.
4. *Omarchy maintient ses propres paquets et son propre miroir* : Par défaut, Omarchy ne s'appuie que sur les paquets des dépôts core/extra/multilib d'Arch (ceux d'Arch Linux ARM sur les machines ARM) et sur son propre dépôt de paquets Omarchy. Vous pouvez installer des logiciels directement depuis AUR, mais l'installation de base ne le fait pas — seuls quelques installations facultatives, comme les navigateurs tiers, passent par AUR.
5. *Cloudflare nous protège contre les DDoS* : L'infrastructure de distribution d'Omarchy — les ISO, les paquets Omarchy, le miroir Arch — est protégée derrière le redoutable bouclier anti-DDoS de Cloudflare et hébergée sur leur CDN. Cela offre une disponibilité exceptionnelle.

## Changer vos mots de passe

Sur une installation chiffrée, vous avez deux mots de passe : celui qui déverrouille le disque au démarrage, et celui que vous utilisez pour vous connecter et pour `sudo`. L'assistant d'installation les rend identiques. _Update > Password_ dans le menu Omarchy les change tous les deux en même temps, pour qu'ils restent identiques : il demande le mot de passe actuel du disque, puis le nouveau, modifie celui du disque, puis définit votre mot de passe de connexion pour qu'il corresponde. Sans chiffrement du disque, il ne change que votre mot de passe de connexion. Si un changement est interrompu, relancez _Update > Password_ : il demande le mot de passe qui déverrouille le disque à présent, termine le changement et définit votre mot de passe de connexion sur celui-ci. Pour changer le mot de passe d'un autre disque chiffré, exécutez `omarchy-drive-password` dans un terminal.

## Transmettre une machine que vous avez déjà utilisée

Si vous transmettez votre machine à quelqu'un d'autre, vous n'avez pas besoin de la réinstaller. Lancez _Remove > Factory Reset_ dans le menu Omarchy, tapez `reset` pour confirmer, saisissez le mot de passe de chiffrement de votre disque si on vous le demande, puis redémarrez. Cela efface tous les comptes utilisateurs et tout ce qui se trouve dans `/home`, supprime tous les paquets et toutes les modifications système que vous avez apportés depuis l'installation, et efface l'identité de la machine — connexions réseau, clés d'hôte, tout. Au redémarrage, vous retrouvez l'assistant de configuration du premier démarrage, prêt pour que son nouveau propriétaire saisisse son propre nom et un mot de passe, qui déverrouille aussi le disque s'il est chiffré.

Cela fonctionne en restaurant l'instantané de référence pris par le programme d'installation, donc ce n'est disponible que sur les machines installées à partir de l'ISO d'Omarchy. Et sur un disque installé sans chiffrement, comme le permettaient les anciens programmes d'installation, une réinitialisation est une suppression plutôt qu'un effacement sécurisé, donc si les données étaient sensibles, faites plutôt une installation fraîche.

## sudo sans mot de passe

Parfois, vous voulez que `sudo` cesse de demander, le plus souvent quand un agent d'IA effectue une longue série de tâches système pour vous. _Setup > Security > Passwordless Sudo_ demande pendant combien de temps autoriser l'accès : **15 minutes**, **1 Hour**, **1 Day**, ou **Permanently**. Une icône d'avertissement rouge apparaît à côté des autres indicateurs de la barre de menu tant que l'accès est actif. Cliquez dessus ou relancez la commande pour désactiver l'accès. Vous pouvez aussi passer votre propre nombre de minutes (de 1 à 1440) avec `omarchy-sudo-passwordless 30`, ou utiliser `omarchy-sudo-passwordless permanent`.

L'accès à durée limitée expire automatiquement, y compris immédiatement après la reprise d'une mise en veille qui a franchi l'échéance. Le redémarrage de l'ordinateur y met fin prématurément. L'accès permanent survit aux redémarrages et reste activé jusqu'à ce que vous le désactiviez.

La mise à jour ou la suppression du paquet de paramètres d'Omarchy met fin à toute autorisation temporaire avant que sa prise en charge de l'expiration ne change. Si la commande signale une erreur d'autorisation ou de nettoyage, corrigez-la avant d'essayer d'activer une autre autorisation ; une erreur ne signifie pas que l'accès sans mot de passe est inactif.

Soyez lucide sur ce point : tant que c'est activé, tout ce qui s'exécute sous votre utilisateur peut tout faire en tant que root sans qu'on lui demande quoi que ce soit. C'est tout l'intérêt, et c'est aussi tout le risque.

## Connexion sans mot de passe

Certaines machines doivent démarrer sans personne sur place pour taper le mot de passe du disque : une machine distante, un serveur domestique, ou une machine que vous avez confiée à un agent. _Setup > Security > Passwordless Login_ place une clé qui déverrouille le disque dans l'image de démarrage, pour que la machine démarre directement sur votre bureau, pour le **Next boot**, les **Next 3 boots**, ou **Always**. Au réveil de la mise en veille, votre mot de passe ne vous sera plus demandé non plus. Relancez-la pour la désactiver, ce qui supprime la clé du disque.

Tant que c'est activé, le chiffrement ne protège plus la machine contre quelqu'un qui s'en empare : la clé voyage avec elle. Ne l'activez que pour la durée dont vous avez besoin.

## Secure Boot

Secure Boot fait vérifier par votre ordinateur que le chargeur de démarrage et le noyau sont signés avant de les lancer. Certains jeux en ont besoin, comme [Fortnite](26-gaming.md#fortnite). Cela fonctionne sur la plupart des PC Intel et AMD. Les Mac, le Steam Deck et le HP ZBook Ultra G3a 16 sont exclus. Le ZBook a besoin d'une solution de contournement pour la mise en veille qui entre en conflit avec Secure Boot.

### Avant de commencer

- Si vous utilisez aussi Windows avec BitLocker, [suspendez BitLocker](#windows-and-bitlocker) avant de modifier quoi que ce soit dans vos paramètres UEFI.
- Exécutez `omarchy update` et redémarrez s'il vous le demande.
- Dans vos paramètres UEFI, activez **TPM 2.0** (souvent appelé Intel PTT ou AMD fTPM) et **IOMMU** (Intel VT-d ou AMD-Vi).
- Vos paramètres UEFI doivent vous permettre d'effacer les clés Secure Boot. Certains ordinateurs portables, comme de nombreux Razer Blades, ne le permettent pas et ne peuvent pas encore utiliser Secure Boot.
- Exécutez `omarchy-boot-backend`. S'il indique `limine`, utilisez _Setup > Security > Secure Boot_ dans le menu Omarchy (`Super + Space`) au lieu des étapes ci-dessous. Il fait d'abord passer votre ordinateur à systemd-boot, le chargeur de démarrage dont Secure Boot a besoin, ce qui nécessite deux redémarrages et ne peut pas être annulé, puis vous guide pour activer Secure Boot. Ce changement supprime vos anciens instantanés, et Windows peut disparaître du menu de démarrage, alors assurez-vous que le menu de démarrage propre à votre ordinateur peut lancer Windows avant de commencer. Si cet élément de menu n'est pas présent, Secure Boot n'est pas disponible sur cette installation.
- L'hibernation ne fonctionne pas quand Secure Boot est activé, et certains anciens instantanés ne peuvent pas être restaurés.

### Activer Secure Boot

1. Vérifiez si votre ordinateur est prêt.

   ```bash
   sudo omarchy boot secure --check
   ```

   S'il n'affiche rien, vous êtes prêt. S'il signale un problème, corrigez-le (voir [Dépannage](#troubleshooting)) et relancez la vérification.

2. Si vous avez déjà configuré Omarchy Secure Boot et conservé ses clés, ou si vous gérez vos clés avec `sbctl`, passez à l'étape 3. Si vous dépendez d'autres clés Secure Boot personnalisées, arrêtez-vous ici et vérifiez auprès de la personne qui gère ces clés. Les effacer peut empêcher un autre système d'exploitation de démarrer. Sinon, redémarrez dans vos paramètres UEFI avec `systemctl reboot --firmware-setup`, effacez toutes les clés Secure Boot comme indiqué dans le tableau ci-dessous, puis enregistrez et quittez.

3. De retour dans Omarchy, activez Secure Boot et redémarrez :

   ```bash
   sudo omarchy boot secure enable
   ```

4. La plupart des ordinateurs activent Secure Boot d'eux-mêmes après cela. Si ce n'est pas le cas du vôtre, activez-le dans vos paramètres UEFI. Sur les cartes ASUS, réglez aussi **OS Type** sur **Windows UEFI Mode**.

5. Vérifiez que cela fonctionne. Chaque ligne doit indiquer `PASS` :

   ```bash
   sudo omarchy boot secure status
   ```

6. Si vous avez suspendu BitLocker, démarrez sous Windows et [réactivez-le](#windows-and-bitlocker).

### Effacer les clés Secure Boot

Choisissez l'option qui efface **toutes** les clés. Ne choisissez pas **Restore Factory Keys**, **Reset All Keys**, ni **Reset BIOS Defaults**. Les noms des menus varient selon les modèles, alors consultez le manuel de votre ordinateur si vous ne la trouvez pas.

| Marque | Où le trouver |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_ : activez **Custom Mode**, puis **Delete All Keys**. Laissez Custom Mode activé. Si l'écran reste noir au démarrage ensuite sur un ordinateur de bureau avec une carte graphique, branchez plutôt l'écran sur la carte mère. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_ : **Clear All Secure Boot Keys**. Sur certains modèles, **Reset to Setup Mode** ne les efface pas toutes. |
| **ASUS** | _Boot > Secure Boot_ : réglez **Secure Boot Mode** sur **Custom**, puis _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_ : réglez **Secure Boot Mode** sur **Custom**, désactivez **Provision Factory Default Keys**, puis _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_ : réglez **Secure Boot Mode** sur **Custom**, puis _Key Management > Reset to Setup Mode_. Répondez non s'il propose de **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_ : réglez **Secure Boot Mode** sur **Custom**, puis _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ : **Clear All Secure Boot Keys**, puis confirmez au redémarrage. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Laissez **Enforce Secure Boot** activé. |

### Windows et BitLocker

Si vous utilisez aussi Windows avec BitLocker, enregistrez votre clé de récupération à 48 chiffres ailleurs que sur cet ordinateur. Avant de modifier le moindre paramètre UEFI, ouvrez un terminal en tant qu'administrateur dans Windows et exécutez :

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quand vous êtes prêt à réactiver BitLocker, démarrez Windows depuis le menu de démarrage propre à votre ordinateur et exécutez ceci dans un terminal administrateur.

```powershell
manage-bde -protectors -enable C:
```

### Désactiver Secure Boot

1. Si vous utilisez Windows avec BitLocker, [suspendez-le](#windows-and-bitlocker) d'abord.
2. Redémarrez dans vos paramètres UEFI avec `systemctl reboot --firmware-setup` et réglez **Secure Boot** sur **Disabled**.
3. De retour dans Omarchy, exécutez :

   ```bash
   sudo omarchy boot secure disable
   ```

4. Si vous avez suspendu BitLocker, démarrez sous Windows et [réactivez-le](#windows-and-bitlocker).

### Dépannage

| Problème | Solution |
|---|---|
| La vérification mentionne des modules DKMS | Secure Boot ne peut pas charger les pilotes que votre ordinateur a construits lui-même. Supprimez le paquet `-dkms` qu'elle nomme et son dossier restant dans `/var/lib/dkms`, ou remplacez-le par la version signée d'Omarchy, comme `linux-omarchy-nvidia-open` pour `nvidia-open-dkms`. Pour les manettes Xbox, exécutez `omarchy install gaming xbox-controllers`. Les pilotes signés exigent que `linux-omarchy` soit votre seul noyau, et qu'il ne soit pas empêché de se mettre à jour. |
| TPM 2.0 est manquant | Activez **TPM 2.0** (Intel PTT ou AMD fTPM) dans vos paramètres UEFI. S'il existe un paramètre de banque PCR, choisissez **SHA-256**. |
| IOMMU est indisponible | Activez **Intel VT-d** ou **AMD-Vi** dans vos paramètres UEFI. |
| `iommu.passthrough=0 missing or overridden` | Exécutez `sudo omarchy-boot-rebuild` et redémarrez. |
| Une erreur de clé `immutable` pendant l'inscription | Votre micrologiciel n'a peut-être effacé qu'une seule clé. Si vous configurez avec de nouvelles clés, utilisez l'option qui efface **toutes** les clés Secure Boot. |
| `SecureBoot=0` après le redémarrage | Activez **Secure Boot** dans vos paramètres UEFI. Sur les cartes ASUS, réglez aussi **OS Type** sur **Windows UEFI Mode**. |
| Une erreur `extra signature` | Un autre outil, comme `sbctl sign`, a re-signé les fichiers de démarrage d'Omarchy. Exécutez `sudo omarchy boot secure status` et utilisez `sudo sbctl remove-file <path>` pour chaque chemin indiqué sur la ligne `sbctl tracking`. Si l'erreur nomme le noyau, réinstallez-le avec `sudo pacman -S linux-omarchy`. Si elle nomme le chargeur de démarrage, exécutez `sudo pacman -S systemd-boot-omarchy-signed`. Puis exécutez `sudo omarchy-boot-rebuild`. N'utilisez pas `sbctl sign` sur les fichiers d'Omarchy. |
| La réinitialisation d'usine ou la restauration d'un instantané refuse de s'exécuter | [Désactivez Secure Boot](#turn-off-secure-boot) d'abord. |

## Clés de signature

La clé publique pour toutes les signatures d'ISO et pour le paquet du dépôt Omarchy est `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([vérifier sur openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Le paquet `omarchy/omarchy-keyring` la contient également et sera utilisé pour déployer sans accroc toute éventuelle mise à jour.

Vous pouvez trouver la signature de n'importe quelle version d'ISO en ajoutant `.sig` à son URL, comme `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
