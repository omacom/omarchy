# Suport per a Mac

## Omarchy per a Apple Silicon

Omarchy per a Apple Silicon és una solució oficial d'Omacom, llançada per primera vegada amb Omarchy 4.5. S'instal·la al costat de macOS, i tries entre els dos quan el teu Mac s'inicia.

T'ha arribat un avís sobre Omarchy Mac? Ves a [Si véns d'Omarchy Mac](#coming-from-omarchy-mac).

Funciona en aquests Mac:

| Mac | Xips |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Els Mac amb M4 i posteriors encara no són compatibles. La compatibilitat amb M4 s'està provant al canal edge i serà la següent. L'instal·lador comprova el teu Mac abans de canviar res.

En qualsevol Mac amb Apple Silicon, inclosos els M4 i posteriors, pots executar Omarchy en una màquina virtual amb [Try Omarchy](https://github.com/omacom/try-omarchy).

### Què necessites

- macOS 15 Sequoia o posterior, i un compte d'administrador
- Espai lliure al disc per a Omarchy. L'instal·lador suggereix una mida i et permet canviar-la.
- Una còpia de seguretat del teu Mac, alimentació i una connexió a internet. La instal·lació descarrega diversos gigabytes.

### Instal·lació

S'instal·la des de macOS. Instal·la l'Omarchy Installer amb [Homebrew](https://brew.sh):

```sh
brew install omacom/mac/omarchy
```

O descarrega l'Omarchy Installer des d'[omarchy.org](https://omarchy.org/#install) i obre'l.

L'instal·lador comprova el teu Mac, et mostra el pla i fa lloc per a Omarchy reduint la partició de macOS. macOS es queda al disc i no cal cap unitat USB. Quan acaba la primera fase, et guia per acabar la configuració a macOS Recovery: apaga, mantén premut el botó d'encesa fins que aparegui "Loading startup options", tria Omarchy i segueix els passos.

En la primera arrencada, Omarchy et demana una contrasenya que xifra el seu disc. No hi ha clau de recuperació: si oblides la contrasenya, els teus fitxers d'Omarchy no es podran recuperar.

Per canviar entre Omarchy i macOS més tard, apaga, després mantén premut el botó d'encesa fins que apareguin les opcions d'arrencada i tria'n una.

### Si véns d'Omarchy Mac

Omarchy Mac ara forma part d'Omarchy per a Apple Silicon, i tots els Mac que l'executaven són compatibles. La teva instal·lació actual continua funcionant, i els seus paquets de sistema encara s'actualitzen, però ja no rep cap més actualització d'Omarchy. No hi ha data límit ni actualització in situ: fas una còpia de seguretat, elimines la instal·lació antiga, instal·les de nou i restaures. Els passos del 2 al 5 es fan a macOS, així que obre aquesta pàgina al telèfon abans de reiniciar.

1. **Fes una còpia de seguretat des d'Omarchy, fora del Mac.** Eliminar la instal·lació antiga l'esborra, i macOS no pot llegir el disc d'Omarchy. Copia la teva carpeta personal a una unitat externa o a un altre ordinador, incloent-hi les claus SSH i GPG, els perfils del navegador i la feina sense fer push. Desa la llista de paquets amb `pacman -Qqe > ~/packages.txt`. Fes també una còpia de seguretat de macOS, perquè tant l'eliminació com la instal·lació en redimensionen el disc.
2. **Inicia el teu Mac a macOS.** Apaga, mantén premut el botó d'encesa fins que apareguin les opcions d'arrencada i tria macOS.
3. **Instal·la l'Omarchy Installer** com es mostra a [Instal·lació](#installing).
4. **Elimina la instal·lació antiga.** Obre l'Omarchy Installer i tria Installation > Remove Omarchy. Et mostra què eliminarà i retorna l'espai a macOS. Si no reconeix la teva instal·lació, s'atura sense canviar el disc. Demana ajuda a [Discord](https://discord.gg/tXFUdasqhY) en lloc d'eliminar particions a mà, cosa que pot esborrar macOS.
5. **Instal·la Omarchy per a Apple Silicon** amb l'instal·lador.
6. **Restaura els teus fitxers.** Recupera la teva configuració a poc a poc en lloc de copiar tot `~/.config` sobre els valors per defecte nous, perquè la configuració antiga pot sobreescriure'ls.

### És bo saber-ho

- Als MacBook amb M1 i M2, desperta'l de la suspensió obrint la tapa o prement el botó d'encesa.
- Preguntes o problemes: demana al nostre [Discord](https://discord.gg/tXFUdasqhY).

El [README de l'instal·lador](https://github.com/omacom/omarchy-mac-installer#readme) cobreix els canals de llançament, l'actualització de l'instal·lador i l'eliminació d'Omarchy.

## Mac amb Intel

En una prova senzilla, vam aconseguir guanys de rendiment del 36% en un MacBook Pro del 2019 només instal·lant Omarchy.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Instal·lar Omarchy al Mac

De moment, Omarchy només admet ser l'**únic** sistema operatiu instal·lat. Durant la instal·lació, la unitat s'esborrarà i MacOS ja no es podrà arrencar.

Encara el podràs restaurar més tard mitjançant Internet Recovery si vols.

Per a aquesta part, donarem per fet que ja has revisat [Primers passos](02-getting-started.md) i que tens la unitat USB a punt. Si no, fes-ho ara.

#### Desactiva Secure Boot

Cal desactivar Secure Boot d'Apple per poder arrencar des de l'USB d'arrencada, així com el sistema operatiu. Per desactivar-lo, fes el següent:

1. Apaga el teu Mac
2. Encén-lo i _immediatament_ mantén premut Command-R fins que vegis aparèixer la pantalla de càrrega
3. Selecciona el teu usuari i introdueix la teva contrasenya si se't demana
4. Un cop a la pantalla de recuperació, tria **Utilities > Startup Security Utility** a la barra de menús
5. Introdueix la teva contrasenya quan se't demani per autenticar-te
6. Tria "No Security" entre les opcions de Secure Boot
7. Tria "Allow booting from external or removable media" entre les opcions d'External Boot

#### Comença la instal·lació

1. Insereix la unitat USB
2. Reinicia el teu Mac i _immediatament_ mantén premut Option fins que vegis una pantalla amb els dispositius d'arrencada
3. Selecciona el dispositiu EFI Boot taronja
4. Continua amb la [instal·lació com de costum](02-getting-started.md)

L'instal·lador detecta el maquinari del Mac i aplica automàticament les correccions necessàries: els controladors i el firmware de Wi-Fi de Broadcom, el controlador de la càmera FaceTime HD en les màquines amb un Broadcom 1570 (el seu firmware es descarrega d'Apple un cop el Mac està en línia, ja que l'instal·lador funciona sense connexió), el controlador del teclat SPI en els models de MacBook que el necessiten, i una correcció de suspensió NVMe per a aquests mateixos models.

### Limitacions conegudes

Els membres de la comunitat treballen constantment en solucions per a aquests reptes, així que si et suposen un problema, uneix-te a #omarchy-on-other al nostre [Discord](https://discord.gg/tXFUdasqhY) i mira si hi ha mètodes actualitzats per resoldre'ls.

#### Càmera FaceTime HD

El controlador de la càmera penja la màquina si es carrega quan el Mac hiberna, així que es descarrega abans. No es pot descarregar mentre una aplicació té la càmera oberta, així que la hibernació es cancel·la amb una notificació que indica l'aplicació: tanca-la i torna a hibernar. Això inclou hibernar automàticament amb la bateria en nivell crític, i suspend-then-hibernate, que es rebutja abans que suspengui. La suspensió ordinària la rebutja el mateix controlador mentre la càmera està oberta, sense notificació.

El firmware de la càmera es descarrega d'Apple, així que la càmera només funciona un cop el Mac ha estat en línia. La descàrrega comença a l'arrencada i es reintenta cada 15 minuts mentre el problema sigui la xarxa; si el fitxer d'Apple ha canviat, s'atura i espera una actualització d'Omarchy. Si la càmera no apareix, `journalctl -u facetimehd-firmware-fetcher` diu per què, `sudo systemctl restart facetimehd-firmware-fetcher` ho torna a provar, i un reinici carrega el controlador si la descàrrega ha acabat però la càmera encara no hi és.

#### Dispositius amb xip T1

El xip Apple T1 es va presentar a finals del 2016 i es va utilitzar exclusivament en els models de MacBook Pro de primera generació amb Touch Bar.
- MacBook Pro de 13 polzades (2016, dos ports Thunderbolt 3) – Model: A1706
- MacBook Pro de 13 polzades (2016, quatre ports Thunderbolt 3) – Model: A1708
- MacBook Pro de 15 polzades (2016) – Model: A1707

#### Problemes coneguts

- La Touch Bar no funciona
- El so no funciona

#### Dispositius amb xip T2

El xip Apple T2 Security Chip es va presentar el 2017. El xip T2 es va deixar de fabricar amb la transició a Apple silicon (xips de la sèrie M) a partir del 2020.

- iMac Pro (2017) – Model: A1862
- MacBook Pro de 13 polzades (2018, quatre ports Thunderbolt 3) – Model: A1989
- MacBook Pro de 15 polzades (2018) – Model: A1990
- MacBook Air (Retina, de 13 polzades, 2018) – Model: A1932
- Mac mini (2018) – Model: A1998
- MacBook Pro de 13 polzades (2019, dos ports Thunderbolt 3) – Model: A2159
- MacBook Pro de 13 polzades (2019, quatre ports Thunderbolt 3) – Model: A2178
- MacBook Pro de 15 polzades (2019) – Model: A1990
- iMac (Retina 5K, de 27 polzades, 2020) – Model: A2115 (iMac20,1 i iMac20,2)
- MacBook Pro de 13 polzades (2020, dos ports Thunderbolt 3) – Model: A2265
- MacBook Pro de 15 polzades (2020) – Model: A1990

En aquests models, l'instal·lador configura automàticament el nucli `linux-t2` amb pegats, la configuració d'àudio del T2, el firmware Wi-Fi/Bluetooth Broadcom d'Apple i el control del ventilador mitjançant `t2fanrd`. La Touch Bar funciona amb la compatibilitat integrada a l'estil de Boot Camp del nucli.

#### iMac Retina 5K (2017)

L'iMac de 27 polzades del 2017 no té xip T2, així que l'instal·lador el configura com els altres Mac amb Intel.

- iMac (Retina 5K, de 27 polzades, 2017) – Model: A1419

#### Problemes coneguts

- La pantalla no funciona a la seva resolució nativa de 5120×2880: el panell està format per dues rajoles, i el controlador de sèrie només n'encén una
- El so no funciona
- El control de brillantor no té cap efecte
- La suspensió penja la màquina; només s'hi recupera amb un cicle d'alimentació

Un pegat de la comunitat per a aquest model corregeix la pantalla, el so i la brillantor: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
