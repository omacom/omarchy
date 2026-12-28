# Instal·lar i eliminar programari

Omarchy està construït sobre Arch, que té una riquesa increïble de programari empaquetat i llest per instal·lar. Hi ha dues fonts: els repositoris oficials d'Arch i l'Arch User Repository (AUR), on la comunitat empaqueta gairebé tota la resta.

Tot passa pel menú d'Omarchy (`Super + Space`):

| Què vols fer | Menú | Terminal |
| --- | --- | --- |
| Instal·lar un paquet oficial | _Install > Package_ | `omarchy pkg add [package]` |
| Instal·lar des de l'AUR | _Install > AUR_ | |
| Eliminar un paquet | _Remove > Package_ | `omarchy pkg drop [package]` |

Cada entrada del menú obre una llista de paquets i la filtra de manera difusa a mesura que escrius. Per eliminar una aplicació que pots veure a la graella d'aplicacions, hi ha una manera més ràpida: consulta [desinstal·lar una aplicació](#uninstalling-an-app). Eliminar un paquet també elimina els fitxers de configuració de tot el sistema que va instal·lar i qualsevol dependència instal·lada automàticament que cap altre paquet necessiti. La teva pròpia configuració, al teu directori personal, es manté.

Només recorda que l'AUR no està revisat per l'equip d'Arch. És com RubyGems o npm. Qualsevol hi pot pujar coses.

El menú _Install_ també té instal·ladors d'un sol clic per a les opcions habituals, configurats per encaixar amb Omarchy: consulta [navegadors](18-browsers.md), [eines de desenvolupament](31-development-tools.md), [IA](32-ai.md), [aplicacions i serveis comercials](22-commercial-apps-services.md), [aplicacions web](19-web-apps.md) i [jocs](23-gaming.md). Per eliminar el programari que venia amb Omarchy, consulta [les preguntes freqüents](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy no configura Flatpak de fàbrica, perquè gairebé tot ja és un paquet d'Arch o de l'AUR, i aquests es mantenen al dia amb la mateixa actualització que la resta del sistema. Però algunes aplicacions només vénen com a Flatpak, i afegir-lo només requereix una ordre:

```
omarchy install flatpak
```

Després d'això, `flatpak install` funciona com a qualsevol altre lloc, i les aplicacions apareixen al menú d'Omarchy i a la graella d'aplicacions al costat de tota la resta. Les actualitzacions pròpies d'Omarchy no les toquen, així que executa `flatpak update` tu mateix de tant en tant. NVIDIA GeForce NOW, a _Install > Gaming_, ve com a Flatpak i t'ho configura automàticament.

## AppImages

Un AppImage és un sol fitxer que és tota l'aplicació. No hi ha res a instal·lar: fes-lo executable i executa'l.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Si es queixa de FUSE, executa'l amb `--appimage-extract-and-run` afegit, o instal·la la peça que li falta amb `omarchy pkg add fuse2`.

No serà al menú d'Omarchy ni a la graella d'aplicacions, i s'actualitza sol o no s'actualitza gens. Si la mateixa aplicació és a l'AUR, aquesta sol ser la millor opció.

## Desinstal·lar una aplicació

La manera més ràpida d'eliminar una aplicació és des de la graella d'aplicacions (`Super + Alt + Space`): fes clic amb el botó dret a l'aplicació, o selecciona-la i prem `Delete`. Això funciona tant si venia d'un paquet o d'un Flatpak com si és una de les teves [aplicacions web](19-web-apps.md).

La majoria del que instal·les a través del menú _Install_ té una entrada corresponent a _Remove_, i _Remove > Package_ s'encarrega de tota la resta. Desinstal·lar una aplicació et demana la contrasenya i t'avisa quan ja no hi és.
