# Sécurité

Omarchy prend la sécurité extrêmement au sérieux. C'est un système d'exploitation censé vous permettre de faire du _Vrai Travail_ dans le _Monde Réel_. Où perdre un ordinateur portable ne peut pas entraîner une urgence de sécurité. Voici donc ce que nous faisons :

1. *Le chiffrement complet du disque est toujours activé* : c'est l'étape la plus importante pour assurer la protection physique de vos données. Si votre ordinateur est perdu ou volé, les données sont entièrement chiffrées à l'aide du standard LUKS (Linux Unified Key Setup).
2. *Le pare-feu est activé par défaut* : tout le trafic entrant est bloqué par défaut, avec quelques exceptions : le port 53317 pour [LocalSend](https://localsend.org/) ; les requêtes DNS adressées au résolveur de l'ordinateur lui-même à l'adresse du pont Docker (172.17.0.1), acceptées depuis les plages d'adresses privées que Docker attribue à ses conteneurs ; et le DNS multicast (port 5353), qui permet aux imprimantes et aux autres appareils de votre réseau de se trouver les uns les autres et y annonce également le nom de votre ordinateur. En plus de cela, le pare-feu conserve les autorisations standard d'UFW pour le ping, l'obtention d'une adresse auprès de votre routeur (DHCP) et la découverte UPnP. Même ssh est désactivé jusqu'à ce que vous l'activiez via _Setup > Security > SSHD_, ce qui autorise votre clé SSH, désactive les connexions par mot de passe, et seulement ensuite ouvre le port 22 (avec limitation de débit contre les attaques par force brute). Nous verrouillons même l'accès à Docker à l'aide de la configuration [ufw-docker](https://github.com/chaifeng/ufw-docker) pour empêcher que vos conteneurs ne soient accidentellement exposés au monde entier.
3. *Arch dispose toujours des dernières mises à jour* : Arch, la distribution sous-jacente sur laquelle Omarchy est construit, est une distribution en publication continue. Cela signifie que toute vulnérabilité de sécurité découverte et corrigée dans un paquet quelconque est rapidement disponible à l'installation à l'aide de `omarchy-update`. De cette façon, vous exécutez toujours les versions les plus récentes et les plus sûres de tout.
4. *Omarchy maintient ses propres paquets et son propre miroir* : par défaut, Omarchy ne s'appuie que sur les paquets des dépôts core/extra/multilib d'Arch (ceux d'Arch Linux ARM sur les machines ARM) et sur son propre Omarchy Package Repository. Vous pouvez installer des logiciels directement depuis AUR, mais l'installation de base ne le fait pas — seuls quelques installations facultatives, comme les navigateurs tiers, font appel à AUR.
5. *Cloudflare nous protège des DDoS* : l'infrastructure de distribution d'Omarchy — les ISO, les paquets Omarchy, le miroir Arch — est protégée derrière le formidable bouclier anti-DDoS de Cloudflare et hébergée sur leur CDN. Cela offre une superbe disponibilité.

## Changer vos mots de passe

Sur une installation chiffrée, vous avez deux mots de passe : celui qui déverrouille le disque au démarrage, et celui avec lequel vous vous connectez et utilisez `sudo`. L'assistant d'installation les rend identiques. _Update > Password_ dans le menu Omarchy les change tous les deux en même temps, de sorte qu'ils restent identiques : il demande le mot de passe actuel du disque, puis le nouveau, change celui du disque, puis définit votre mot de passe de connexion pour qu'il corresponde. Sans chiffrement du disque, il ne change que votre mot de passe de connexion. Si un changement est interrompu, relancez _Update > Password_ : il demande le mot de passe qui déverrouille le disque maintenant, termine le changement, et y définit votre mot de passe de connexion. Pour changer le mot de passe d'un autre disque chiffré, exécutez `omarchy-drive-password` dans un terminal.

## Transmettre une machine que vous avez déjà utilisée

Si vous transmettez votre machine à quelqu'un d'autre, vous n'avez pas à la réinstaller. Lancez _Remove > Factory Reset_ dans le menu Omarchy, tapez `reset` pour confirmer, entrez votre mot de passe de chiffrement du disque si on vous le demande, et redémarrez. Cela efface tous les comptes utilisateur et tout ce qui se trouve dans `/home`, supprime tous les paquets et toutes les modifications du système que vous avez apportés depuis l'installation, et efface l'identité de la machine — connexions réseau, clés d'hôte, et tout le reste. Ce qui redémarre, c'est l'assistant d'installation du premier démarrage, prêt à permettre à son nouveau propriétaire de saisir son propre nom et un mot de passe, qui déverrouille également le disque s'il est chiffré.

Cela fonctionne en restaurant l'instantané de référence pris par l'installateur, donc ce n'est disponible que sur les machines installées depuis l'ISO Omarchy. Et sur un disque installé sans chiffrement, comme les anciens installateurs le permettaient, une réinitialisation est une suppression plutôt qu'un effacement sécurisé, donc si les données étaient sensibles, faites plutôt une installation fraîche.

## sudo sans mot de passe

Parfois, vous voulez que `sudo` cesse de demander un mot de passe, le plus souvent lorsqu'un agent d'IA effectue une longue série de travaux système pour vous. _Setup > Security > Passwordless Sudo_ demande combien de temps autoriser l'accès : **15 minutes**, **1 Hour**, **1 Day**, ou **Permanently**. Une icône d'avertissement rouge apparaît à côté des autres indicateurs de la barre de menus tant que l'accès est actif. Cliquez dessus ou relancez la commande pour désactiver l'accès. Vous pouvez également passer votre propre nombre de minutes (de 1 à 1440) avec `omarchy-sudo-passwordless 30`, ou utiliser `omarchy-sudo-passwordless permanent`.

L'accès à durée limitée expire automatiquement, y compris immédiatement après une reprise de veille qui a franchi l'échéance. Le redémarrage de l'ordinateur y met fin prématurément. L'accès permanent survit aux redémarrages et reste activé jusqu'à ce que vous le désactiviez.

La mise à jour ou la suppression du paquet de paramètres d'Omarchy met fin à toute autorisation temporaire avant que sa prise en charge de l'expiration ne change. Si la commande signale une erreur d'autorisation ou de nettoyage, résolvez-la avant d'essayer d'activer une autre autorisation ; une erreur ne signifie pas que l'accès sans mot de passe est inactif.

Soyez lucide sur ce point : tant qu'il est activé, tout ce qui s'exécute sous votre utilisateur peut tout faire en tant que root sans qu'on le lui demande. C'est tout l'intérêt, et c'est aussi tout le risque.

## Connexion sans mot de passe

Certaines machines doivent démarrer sans personne sur place pour taper le mot de passe du disque : une machine distante, un serveur domestique, ou une machine que vous avez confiée à un agent. _Setup > Security > Passwordless Login_ place une clé qui déverrouille le disque dans l'image de démarrage, de sorte que la machine démarre directement sur votre bureau, pour le **Next boot**, les **Next 3 boots**, ou **Always**. La sortie de veille cesse également de demander votre mot de passe. Relancez-le pour le désactiver, ce qui supprime la clé du disque.

Tant qu'il est activé, le chiffrement ne protège plus la machine contre quelqu'un qui s'en empare : la clé voyage avec elle. Ne l'activez que le temps qu'il vous faut.

## Secure Boot

Secure Boot fait vérifier par votre ordinateur que le chargeur d'amorçage et le noyau sont signés avant de les démarrer. Certains jeux en ont besoin, comme [Fortnite](26-gaming.md#fortnite). Il fonctionne sur la plupart des PC Intel et AMD. Les Mac, le Steam Deck et le HP ZBook Ultra G3a 16 sont exclus. Le ZBook a besoin d'un contournement pour la veille qui entre en conflit avec Secure Boot.

### Avant de commencer

- Si vous utilisez également Windows avec BitLocker, [suspendez BitLocker](#windows-and-bitlocker) avant de changer quoi que ce soit dans vos paramètres UEFI.
- Exécutez `omarchy update` et redémarrez s'il vous le demande.
- Dans vos paramètres UEFI, activez **TPM 2.0** (souvent appelé Intel PTT ou AMD fTPM) et **IOMMU** (Intel VT-d ou AMD-Vi).
- Exécutez `omarchy-boot-backend`. S'il indique `limine`, passez d'abord à systemd-boot avec _Update > Secure Bootloader_ dans le menu Omarchy (`Super + Space`), et redémarrez deux fois lorsqu'on vous le demande. Le changement supprime vos anciens instantanés, et Windows peut disparaître du menu de démarrage (vous pouvez toujours le lancer depuis le menu de démarrage propre à votre ordinateur). Si cet élément de menu n'est pas là, Secure Boot n'est pas disponible sur cette installation.
- Vos paramètres UEFI doivent vous permettre d'effacer les clés Secure Boot. Certains ordinateurs portables, comme de nombreux Razer Blades, ne le permettent pas et ne peuvent pas encore utiliser Secure Boot.
- L'hibernation ne fonctionne pas tant que Secure Boot est activé, et certains instantanés plus anciens ne peuvent pas être restaurés.

### Activer Secure Boot

1. Vérifiez si votre ordinateur est prêt.

   ```bash
   sudo omarchy boot secure --check
   ```

   S'il n'affiche rien, vous êtes prêt. S'il signale un problème, corrigez-le (voir [Dépannage](#troubleshooting)) et relancez la vérification.

2. Si vous avez déjà configuré Omarchy Secure Boot et conservé ses clés, ou si vous gérez vos clés avec `sbctl`, passez à l'étape 3. Si vous comptez sur d'autres clés Secure Boot personnalisées, arrêtez-vous ici et vérifiez auprès de la personne qui gère ces clés. Les effacer peut empêcher un autre système d'exploitation de démarrer. Sinon, redémarrez dans vos paramètres UEFI avec `systemctl reboot --firmware-setup`, effacez toutes les clés Secure Boot comme indiqué dans le tableau ci-dessous, puis enregistrez et quittez.

3. De retour dans Omarchy, activez Secure Boot et redémarrez :

   ```bash
   sudo omarchy boot secure enable
   ```

4. La plupart des ordinateurs activent Secure Boot d'eux-mêmes après cela. Si le vôtre ne le fait pas, activez-le dans vos paramètres UEFI. Sur les cartes ASUS, définissez également **OS Type** sur **Windows UEFI Mode**.

5. Vérifiez que cela fonctionne. Chaque ligne doit indiquer `PASS` :

   ```bash
   sudo omarchy boot secure status
   ```

6. Si vous avez suspendu BitLocker, démarrez sous Windows et [réactivez-le](#windows-and-bitlocker).

### Effacer les clés Secure Boot

Choisissez l'option qui efface **toutes** les clés. Ne choisissez pas **Restore Factory Keys**, **Reset All Keys**, ni **Reset BIOS Defaults**. Les noms des menus varient selon les modèles, donc consultez le manuel de votre ordinateur si vous ne le trouvez pas.

| Brand | Where to find it |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_ : activez **Custom Mode**, puis **Delete All Keys**. Laissez Custom Mode activé. Si l'écran reste noir au démarrage ensuite sur un ordinateur de bureau avec une carte graphique, branchez le moniteur sur la carte mère à la place. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_ : **Clear All Secure Boot Keys**. Sur certains modèles, **Reset to Setup Mode** ne les efface pas toutes. |
| **ASUS** | _Boot > Secure Boot_ : définissez **Secure Boot Mode** sur **Custom**, puis _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_ : définissez **Secure Boot Mode** sur **Custom**, désactivez **Provision Factory Default Keys**, puis _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_ : définissez **Secure Boot Mode** sur **Custom**, puis _Key Management > Reset to Setup Mode_. Répondez non s'il propose **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_ : définissez **Secure Boot Mode** sur **Custom**, puis _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ : **Clear All Secure Boot Keys**, puis confirmez lorsque vous redémarrez. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Laissez **Enforce Secure Boot** activé. |

### Windows et BitLocker

Si vous utilisez également Windows avec BitLocker, enregistrez votre clé de récupération à 48 chiffres ailleurs que sur cet ordinateur. Avant de changer tout paramètre UEFI, ouvrez un terminal en tant qu'administrateur dans Windows et exécutez :

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Lorsque vous êtes prêt à réactiver BitLocker, démarrez Windows depuis le menu de démarrage propre à votre ordinateur et exécutez ceci dans un terminal administrateur.

```powershell
manage-bde -protectors -enable C:
```

### Désactiver Secure Boot

1. Si vous utilisez Windows avec BitLocker, [suspendez-le](#windows-and-bitlocker) d'abord.
2. Redémarrez dans vos paramètres UEFI avec `systemctl reboot --firmware-setup` et définissez **Secure Boot** sur **Disabled**.
3. De retour dans Omarchy, exécutez :

   ```bash
   sudo omarchy boot secure disable
   ```

4. Si vous avez suspendu BitLocker, démarrez sous Windows et [réactivez-le](#windows-and-bitlocker).

### Dépannage

| Problème | Solution |
|---|---|
| La vérification mentionne des modules DKMS | Secure Boot ne peut pas charger les pilotes que votre ordinateur a construits lui-même. Supprimez le paquet `-dkms` qu'il nomme et son dossier restant dans `/var/lib/dkms`, ou remplacez-le par la version signée d'Omarchy, telle que `linux-omarchy-nvidia-open` pour `nvidia-open-dkms`. Pour les manettes Xbox, exécutez `omarchy install gaming xbox-controllers`. Les pilotes signés exigent que `linux-omarchy` soit votre seul noyau, et qu'il ne soit pas bloqué hors des mises à jour. |
| TPM 2.0 est manquant | Activez **TPM 2.0** (Intel PTT ou AMD fTPM) dans vos paramètres UEFI. S'il y a un paramètre de banque PCR, choisissez **SHA-256**. |
| IOMMU est indisponible | Activez **Intel VT-d** ou **AMD-Vi** dans vos paramètres UEFI. |
| `iommu.passthrough=0 missing or overridden` | Exécutez `sudo omarchy-boot-rebuild` et redémarrez. |
| Une erreur de clé `immutable` pendant l'inscription | Votre micrologiciel n'a peut-être effacé qu'une seule clé. Si vous effectuez la configuration avec de nouvelles clés, utilisez l'option qui efface **toutes** les clés Secure Boot. |
| `SecureBoot=0` après le redémarrage | Activez **Secure Boot** dans vos paramètres UEFI. Sur les cartes ASUS, définissez également **OS Type** sur **Windows UEFI Mode**. |
| Une erreur `extra signature` | Un autre outil, tel que `sbctl sign`, a re-signé les fichiers de démarrage d'Omarchy. Exécutez `sudo omarchy boot secure status` et utilisez `sudo sbctl remove-file <path>` pour chaque chemin indiqué sur la ligne `sbctl tracking`. Si l'erreur nomme le noyau, réinstallez-le avec `sudo pacman -S linux-omarchy`. Si elle nomme le chargeur, exécutez `sudo pacman -S systemd-boot-omarchy-signed`. Exécutez ensuite `sudo omarchy-boot-rebuild`. N'utilisez pas `sbctl sign` sur les fichiers d'Omarchy. |
| La réinitialisation d'usine ou la restauration d'un instantané refuse de s'exécuter | [Désactivez Secure Boot](#turn-off-secure-boot) d'abord. |

## Clés de signature

La clé publique pour toutes les signatures d'ISO et pour le paquet du dépôt Omarchy est `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([vérifier sur openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Le paquet `omarchy/omarchy-keyring` la contient également et sera utilisé pour déployer sans accroc toute mise à jour éventuelle.

Vous pouvez trouver la signature de n'importe quelle version ISO en ajoutant `.sig` à son URL, comme `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
