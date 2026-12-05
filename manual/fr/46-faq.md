# FAQ

### Comment passer d'une disposition de clavier à une autre ?

Choisis les dispositions que tu veux sous _Setup > Keyboard > Keyboard Inputs_ dans le menu Omarchy, puis appuie sur `Super + I` pour passer de l'une à l'autre, et sur `Super + Shift + I` pour revenir en arrière. La barre affiche ta disposition actuelle dès que tu en as plus d'une, et tu peux aussi cliquer dessus pour changer. Voir [Clavier, souris, trackpad](34-keyboard-mouse-trackpad.md) pour en savoir plus.

### Comment passer l'horloge au format 12 heures ?

Clique avec le bouton droit sur l'horloge dans la barre pour faire défiler les formats courants, y compris ceux en 12 heures. Tu peux aussi définir le format directement :

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Cela affichera Dimanche 10:55 AM.

### Comment changer mon fuseau horaire ?

Lance _Setup > Region > Timezone_ dans le menu Omarchy et choisis dans la liste. Si le fuseau horaire est correct mais que l'horloge elle-même a dérivé, _Update > Time_ redémarre la synchronisation de l'heure pour toi.

### Comment changer mon DNS, partager mon Wi-Fi ou vérifier la vitesse de ma connexion ?

Tout cela se trouve dans [le réseau](35-networking.md).

### Comment vérifier la vitesse de mon disque ?

_Trigger > Speed Test > Disk Speed Test_ mesure en direct la vitesse de lecture et d'écriture de ton disque, ou `omarchy disk speedtest` depuis le terminal.

### Comment ajouter une imprimante ?

L'impression est configurée et fonctionne dès l'installation, et tu ajoutes chaque imprimante toi-même depuis _Print Settings_ dans le lanceur d'applications (`Super + Alt + Space`).

Choisis _Add_, et laisse-lui un moment pour chercher : une imprimante branchée en USB, et la plupart des imprimantes réseau, sont détectées pour toi. Si la tienne n'est pas dans la liste, choisis _Network Printer > Internet Printing Protocol (ipp)_ et saisis son adresse — l'écran de l'imprimante elle-même ou sa page web te dira ce que c'est, généralement quelque chose comme `192.168.1.50` avec une file d'attente `ipp/print`. _Forward_ te propose ensuite un pilote, où une imprimante moderne fonctionne le mieux avec le profil sans pilote _IPP Everywhere_ et une plus ancienne veut le pilote propre au modèle.

Clique avec le bouton droit sur une imprimante et choisis _Set as Default_ pour choisir celle que tes applications utiliseront en premier, et _Properties_ pour régler le format de papier, le recto verso et la qualité.

La découverte automatique, où les imprimantes du réseau apparaissent sans être ajoutées, est temporairement désactivée pendant qu'elle est retravaillée, et c'est pourquoi la première étape ci-dessus t'incombe plutôt que d'être automatique. Imprimer dans un fichier PDF fonctionne sans aucune imprimante.

### Comment changer l'endroit où les captures d'écran ou les enregistrements d'écran sont sauvegardés ?

Les captures d'écran sauvegardées vont dans `~/Pictures/Screenshots` par défaut. Pour utiliser un autre répertoire, ajoute ceci à un fichier sous `~/.config/uwsm/env.d/` (comme `~/.config/uwsm/env.d/capture`) :

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Tu peux faire la même chose pour les enregistrements d'écran en utilisant `OMARCHY_SCREENRECORD_DIR`.

Omasnap crée automatiquement son répertoire de captures d'écran. Crée toi-même le répertoire des enregistrements d'écran, puis redémarre Omarchy pour que l'un ou l'autre changement d'environnement prenne effet.

### Comment faire fonctionner les haut-parleurs + la webcam de mon Apple Studio Display ?

On pourrait penser que tout devrait fonctionner simplement en branchant l'USB C, mais malheureusement ce n'est pas le cas. La solution que j'ai trouvée pour que ça fonctionne de manière fiable est d'utiliser [le câble WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Ensuite, les haut-parleurs et la webcam fonctionnent à merveille.

N'oublie pas que tu as un contrôle de luminosité intégré dans Omarchy pour les écrans Apple (Studio et XDR) en utilisant les touches de luminosité habituelles du clavier.

### Comment me débarrasser de tous les logiciels supplémentaires ?

Si tu ne veux pas de programmes comme Obsidian ou LibreOffice ou n'importe quel autre truc préinstallé, tu peux très facilement les supprimer.

Lance _Remove > Package_ pour voir tous les paquets installés. Ensuite, tu peux sélectionner n'importe quel paquet que tu veux supprimer avec tab, et commencer à supprimer tout ce que tu as sélectionné avec return.

Et tu peux utiliser _Remove > Web App_ depuis le menu Omarchy pour supprimer n'importe laquelle des applications web préinstallées que tu ne veux pas.

Ou lance _Remove > Preinstalls_ pour balayer tous les extras préinstallés — applications web, TUIs et applications optionnelles — en une seule fois. Les raccourcis clavier qui les lançaient disparaissent avec eux, il te reste donc une ardoise vierge de raccourcis à remplir avec les tiens dans `~/.config/hypr/bindings.lua`.

---

Pour les erreurs et les trucs cassés, voir [la section Dépannage](45-troubleshooting.md).
