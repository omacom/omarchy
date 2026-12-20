# Pag-install at Pag-alis ng Software

Ang Omarchy ay binuo sa Arch, na may kamangha-manghang yaman ng software na naka-package na at handa nang i-install. May dalawang pinagmumulan: ang mga opisyal na repository ng Arch, at ang Arch User Repository (AUR), kung saan halos lahat ng iba pa ay pina-package ng komunidad.

Dumadaan ang lahat sa menu ng Omarchy (`Super + Space`):

| Gusto mong | Menu | Terminal |
| --- | --- | --- |
| Mag-install ng opisyal na package | _Install > Package_ | `omarchy pkg add [package]` |
| Mag-install mula sa AUR | _Install > AUR_ | |
| Mag-alis ng package | _Remove > Package_ | `omarchy pkg drop [package]` |

Binubuksan ng bawat entry sa menu ang isang listahan ng mga package at fina-fuzzy filter ito habang nagta-type ka. Para mag-alis ng app na nakikita mo sa apps grid, may mas mabilis na paraan: tingnan ang [pag-uninstall ng app](#uninstalling-an-app). Inaalis din ng pag-alis ng package ang mga system-wide na config file na in-install nito at anumang awtomatikong na-install na dependency na hindi na kailangan ng ibang package. Mananatili ang sarili mong mga setting para rito, na nasa home directory mo.

Tandaan lang na hindi sinusuri ng Arch team ang AUR. Para itong RubyGems o npm. Kahit sino ay puwedeng mag-upload.

May mga one-click installer din ang menu na _Install_ para sa mga karaniwang pinipili, na naka-set up para bumagay sa Omarchy: tingnan ang [mga browser](18-browsers.md), [mga development tool](31-development-tools.md), [AI](32-ai.md), [mga komersyal na app at serbisyo](22-commercial-apps-services.md), [mga web app](19-web-apps.md), at [gaming](23-gaming.md). Para alisin ang software na kasama na ng Omarchy, tingnan ang [FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Hindi naka-set up ang Flatpak sa Omarchy paglabas pa lang sa kahon, dahil halos lahat ay isa nang Arch o AUR package, at napapanatiling updated ang mga iyon ng iisang update kasama ng iba pang bahagi ng system. Pero may ilang app na Flatpak lang ang anyo, at isang command lang ang kailangan para idagdag ito:

```
omarchy install flatpak
```

Pagkatapos niyon, gagana ang `flatpak install` tulad ng kahit saan, at lalabas ang mga app sa menu ng Omarchy at sa apps grid katabi ng lahat ng iba pa. Hindi sila ginagalaw ng sariling mga update ng Omarchy, kaya ikaw mismo ang magpatakbo ng `flatpak update` paminsan-minsan. Ang NVIDIA GeForce NOW, sa ilalim ng _Install > Gaming_, ay Flatpak ang anyo at ito na ang magse-set up nito para sa iyo.

## AppImages

Ang AppImage ay isang file lang na siya nang buong app. Walang kailangang i-install: gawin itong executable at patakbuhin ito.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Kung magreklamo ito tungkol sa FUSE, patakbuhin ito nang may dagdag na `--appimage-extract-and-run`, o i-install ang pirasong kulang nito gamit ang `omarchy pkg add fuse2`.

Hindi ito lalabas sa menu ng Omarchy o sa apps grid, at ia-update nito ang sarili nito o hindi na talaga. Kung nasa AUR din ang parehong app, iyon ang karaniwang mas magandang ruta.

## Pag-uninstall ng app

Ang pinakamabilis na paraan para mag-alis ng app ay mula sa apps grid (`Super + Alt + Space`): i-right-click ang app, o piliin ito at pindutin ang `Delete`. Gumagana iyon kahit galing pa ito sa isang package, sa isang Flatpak, o isa ito sa iyong [mga web app](19-web-apps.md).

Karamihan sa ini-install mo sa pamamagitan ng menu na _Install_ ay may katugmang entry sa ilalim ng _Remove_, at ang _Remove > Package_ na ang bahala sa kahit ano pa.
