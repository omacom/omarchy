# Authentification matérielle

Vous n'avez pas à saisir votre mot de passe à chaque fois. Omarchy peut vous authentifier avec le capteur d'empreinte digitale de votre ordinateur portable ou une clé de sécurité FIDO2. Les deux se configurent depuis le menu Omarchy (`Super + Space`).

| | Empreinte digitale | Clé FIDO2 |
| --- | --- | --- |
| Déverrouillage depuis l'écran de verrouillage | Oui | Non |
| `sudo` dans le terminal | Oui | Oui |
| Invites d'autorisation système | Oui | Oui |

### Authentification par empreinte digitale

Lancez _Configuration > Sécurité > Empreinte digitale_ dans le menu Omarchy. Cela ouvre une empreinte digitale en plein écran qui se remplit au fur et à mesure que vous touchez le capteur. En coulisses, Omarchy installe le paquet d'empreinte digitale, enregistre votre empreinte et la vérifie.

Dès lors, vous pouvez utiliser votre empreinte digitale pour déverrouiller depuis l'écran de verrouillage (que vous pouvez déclencher avec `Super + Ctrl + L`), passer en mode sudo et autoriser les invites système.

Quelques choses à savoir :

- Une fois que l'écran de verrouillage a éteint l'affichage, le capteur se met au repos pour économiser l'énergie, alors réveillez l'écran avec n'importe quelle touche ou le pavé tactile avant de le toucher.
- Quand le capot de votre ordinateur portable est fermé, l'invite d'empreinte digitale est automatiquement ignorée, vous passez donc directement à l'invite de mot de passe au lieu d'attendre un capteur auquel vous ne pouvez pas accéder.
- Si vous devez par ailleurs travailler sur un clavier externe dépourvu de capteur, appuyez sur `Ctrl + C` quand `sudo` vous demande votre empreinte digitale.

Supprimez l'authentification par empreinte digitale avec _Suppression > Sécurité > Empreinte digitale_.

### Authentification FIDO2

Si vous utilisez un appareil FIDO2, configurez-le avec _Configuration > Sécurité > Fido2_. Cela couvre `sudo` et les invites d'autorisation système, mais pas le déverrouillage de votre ordinateur.

Supprimez-la avec _Suppression > Sécurité > Fido2_.
