# Authentification matérielle

Vous n'avez pas à saisir votre mot de passe à chaque fois. Omarchy peut vous authentifier avec le capteur d'empreintes digitales de votre ordinateur portable ou une clé de sécurité FIDO2. Les deux se configurent depuis le menu Omarchy (`Super + Space`).

| | Empreinte digitale | Clé FIDO2 |
| --- | --- | --- |
| Déverrouillage depuis l'écran de verrouillage | Oui | Non |
| `sudo` dans le terminal | Oui | Oui |
| Invites d'autorisation du système | Oui | Oui |

### Authentification par empreinte digitale

Lancez _Setup > Security > Fingerprint_ dans le menu Omarchy. Cela ouvre une empreinte digitale en plein écran qui se remplit à mesure que vous touchez le capteur. En arrière-plan, Omarchy installe le paquet d'empreintes digitales, enregistre votre empreinte et la vérifie.

À partir de là, vous pouvez utiliser votre empreinte digitale pour déverrouiller depuis l'écran de verrouillage (que vous pouvez déclencher avec `Super + Ctrl + L`), passer en mode sudo et autoriser les invites du système.

Quelques choses à savoir :

- Une fois que l'écran de verrouillage a éteint l'écran, le capteur se met au repos pour économiser l'énergie, alors réveillez l'écran avec n'importe quelle touche ou le pavé tactile avant de le toucher.
- Lorsque le capot de votre ordinateur portable est fermé, l'invite d'empreinte digitale est automatiquement ignorée, vous passez donc directement à l'invite de mot de passe au lieu d'attendre un capteur que vous ne pouvez pas atteindre.
- Si vous devez sinon travailler sur un clavier externe qui n'a pas de capteur, appuyez sur `Ctrl + C` lorsque `sudo` vous demande votre empreinte digitale.

Supprimez l'authentification par empreinte digitale avec _Remove > Security > Fingerprint_.

### Authentification FIDO2

Si vous utilisez un appareil FIDO2, configurez-le avec _Setup > Security > Security Key_. Il couvre `sudo` et les invites d'autorisation du système, mais pas le déverrouillage de votre ordinateur.

Supprimez-le avec _Remove > Security > Security Key_.
