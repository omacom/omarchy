# Pag-install at Pag-alis ng Software

Nakabatay ang Omarchy sa Arch, na may kamangha-manghang yaman ng software na nakapackage na at handa nang i-install. May dalawang pinagmulan: ang mga opisyal na repository ng Arch, at ang Arch User Repository (AUR), kung saan ipinapackage ng komunidad ang halos lahat ng iba pa.

Dumadaan ang lahat sa menu ng Omarchy (`Super + Space`):

| Gusto mong | Menu | Terminal |
| --- | --- | --- |
| Mag-install ng opisyal na package | _Install > Package_ | `omarchy pkg add [package]` |
| Mag-install mula sa AUR | _Install > AUR_ | |
| Mag-alis ng package | _Remove > Package_ | `omarchy pkg drop [package]` |

Nagbubukas ang bawat entry sa menu ng listahan ng mga package at gumagamit ito ng fuzzy filter habang nagta-type ka. Para mag-alis ng app na nakikita mo sa apps grid, may mas mabilis na paraan: tingnan ang [pag-uninstall ng app](#uninstalling-an-app). Tinatanggal din ng pag-alis ng package ang mga system-wide na config file na in-install nito at ang anumang awtomatikong na-install na dependency na hindi na kailangan ng ibang package. Mananatili ang sarili mong mga setting para rito, sa home directory mo.

Tandaan mo lang na hindi sinisiyasat ng Arch team ang AUR. Para itong RubyGems o npm. Kahit sino, puwedeng mag-upload.

May mga one-click installer din ang _Install_ menu para sa mga karaniwang pinipili, na naka-set up para bumagay sa Omarchy: tingnan ang [mga browser](18-browsers.md), [mga development tool](31-development-tools.md), [AI](32-ai.md), [mga komersyal na app at serbisyo](22-commercial-apps-services.md), [mga web app](19-web-apps.md), at [gaming](23-gaming.md). Para alisin ang software na kasama na ng Omarchy, tingnan ang [FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Hindi naka-set up ang Flatpak sa Omarchy pagkalabas pa lang, dahil halos lahat ay Arch o AUR package na, at pinapanatiling napapanahon ang mga iyon ng iisang update gaya ng buong sistema. Pero may ilang app na Flatpak lang ang anyo, at isang command lang ang kailangan para idagdag ito:

```
omarchy install flatpak
```

Pagkatapos niyan, gumagana ang `flatpak install` gaya ng kahit saan, at lumalabas ang mga app sa menu ng Omarchy at sa apps grid katabi ng lahat ng iba pa. Hindi sila saklaw ng sariling mga update ng Omarchy, kaya paminsan-minsan, ikaw mismo ang magpatakbo ng `flatpak update`. Ang NVIDIA GeForce NOW, sa ilalim ng _Install > Gaming_, ay Flatpak ang anyo at ito na ang magse-set up nito para sa iyo.

## AppImages

Ang AppImage ay iisang file na siyang buong app. Walang kailangang i-install: gawin itong executable at patakbuhin ito.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Kung magreklamo ito tungkol sa FUSE, patakbuhin ito nang may dagdag na `--appimage-extract-and-run`, o i-install ang kulang na bahagi gamit ang `omarchy pkg add fuse2`.

Hindi ito lalabas sa menu ng Omarchy o sa apps grid, at mag-a-update ito nang kusa o hindi na talaga. Kung nasa AUR din ang parehong app, iyon ang kadalasang mas magandang ruta.

## Pag-uninstall ng app

Ang pinakamabilis na paraan para mag-alis ng app ay mula sa apps grid (`Super + Alt + Space`): i-right-click ang app, o piliin ito at pindutin ang `Delete`. Gumagana iyon kung galing man ito sa isang package, sa isang Flatpak, o isa ito sa iyong [mga web app](19-web-apps.md).

Karamihan sa mga ini-install mo sa pamamagitan ng _Install_ menu ay may katugmang entry sa ilalim ng _Remove_, at ang _Remove > Package_ ang bahala sa anumang iba pa. Hihingin ng pag-uninstall ng app ang password mo at sasabihin nito sa iyo kapag wala na ito.
