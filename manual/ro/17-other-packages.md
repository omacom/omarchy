# Instalarea și eliminarea software-ului

Omarchy este construit pe Arch, care are o bogăție uimitoare de software împachetat și gata de instalare. Există două surse: depozitele oficiale Arch și Arch User Repository (AUR), unde comunitatea împachetează aproape tot restul.

Totul trece prin meniul Omarchy (`Super + Space`):

| Ce vrei să faci | Meniu | Terminal |
| --- | --- | --- |
| Instalezi un pachet oficial | _Install > Package_ | `omarchy pkg add [package]` |
| Instalezi din AUR | _Install > AUR_ | |
| Elimini un pachet | _Remove > Package_ | `omarchy pkg drop [package]` |

Fiecare intrare din meniu deschide o listă de pachete și o filtrează prin căutare fuzzy pe măsură ce tastezi. Pentru a elimina o aplicație pe care o vezi în grila de aplicații, există o cale mai rapidă: vezi [dezinstalarea unei aplicații](#uninstalling-an-app). Eliminarea unui pachet elimină și fișierele de configurare la nivel de sistem pe care le-a instalat și orice dependențe instalate automat de care nu mai are nevoie niciun alt pachet. Setările tale proprii pentru acesta, din directorul tău personal, rămân.

Ține minte doar că AUR nu este verificat de echipa Arch. Este ca RubyGems sau npm. Oricine poate încărca.

Meniul _Install_ are și programe de instalare cu un singur clic pentru opțiunile obișnuite, configurate ca să se potrivească cu Omarchy: vezi [browsere](18-browsers.md), [instrumente de dezvoltare](31-development-tools.md), [AI](32-ai.md), [aplicații și servicii comerciale](22-commercial-apps-services.md), [aplicații web](19-web-apps.md) și [jocuri](23-gaming.md). Pentru a curăța software-ul cu care a venit Omarchy, vezi [întrebările frecvente](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy nu configurează Flatpak din cutie, pentru că aproape totul este deja un pachet Arch sau AUR, iar acestea sunt ținute la zi prin aceeași actualizare ca restul sistemului. Dar unele aplicații vin doar ca Flatpak, iar adăugarea lui necesită o singură comandă:

```
omarchy install flatpak
```

După aceea, `flatpak install` funcționează ca oriunde altundeva, iar aplicațiile apar în meniul Omarchy și în grila de aplicații alături de tot restul. Ele nu sunt atinse de actualizările proprii ale Omarchy, așa că rulează `flatpak update` singur din când în când. NVIDIA GeForce NOW, sub _Install > Gaming_, vine ca Flatpak și configurează asta pentru tine.

## AppImages

Un AppImage este un singur fișier care este întreaga aplicație. Nu este nimic de instalat: fă-l executabil și rulează-l.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Dacă se plânge de FUSE, rulează-l cu `--appimage-extract-and-run` adăugat sau instalează componenta care îi lipsește cu `omarchy pkg add fuse2`.

Nu va fi în meniul Omarchy sau în grila de aplicații și se actualizează singur sau deloc. Dacă aceeași aplicație este în AUR, aceasta este de obicei calea mai bună.

## Dezinstalarea unei aplicații

Cea mai rapidă cale de a elimina o aplicație este din grila de aplicații (`Super + Alt + Space`): dă clic dreapta pe aplicație sau selecteaz-o și apasă `Delete`. Asta funcționează indiferent dacă a venit dintr-un pachet, dintr-un Flatpak sau este una dintre [aplicațiile tale web](19-web-apps.md).

Majoritatea a ceea ce instalezi prin meniul _Install_ are o intrare corespunzătoare sub _Remove_, iar _Remove > Package_ se ocupă de orice altceva. Dezinstalarea unei aplicații îți cere parola și îți spune când a dispărut.
