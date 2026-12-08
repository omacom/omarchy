# Seguretat

Omarchy es pren la seguretat extremadament seriosament. Això està pensat per ser un sistema operatiu que podeu utilitzar per fer _Feina Real_ al _Món Real_, on perdre un portàtil no pot comportar una emergència de seguretat. De fàbrica, sense que hàgiu de configurar res:

- **La ISO actual d'Omarchy xifra el sistema i els fitxers.** Utilitza LUKS, el xifratge de disc estàndard de Linux. La contrasenya del disc protegeix els fitxers si perds l'ordinador o te'l roben. Les instal·lacions més antigues poden haver-se configurat sense xifratge.
- **El tallafoc està activat.** Tot el trànsit entrant està bloquejat excepte el poc que necessita una xarxa domèstica. Vegeu [el tallafoc](#the-firewall).
- **Les correccions de seguretat arriben ràpidament.** Arch, la distribució en què es basa Omarchy, és una distribució rolling, de manera que una correcció per a qualsevol vulnerabilitat està disponible tan aviat com s'empaqueta. Executeu `omarchy update` i ja la teniu.
- **El programari prové d'una llista curta de fonts.** Vegeu [d'on prové el programari](#where-your-software-comes-from).

La resta d'aquest capítol és el que podeu canviar: les contrasenyes, quan la màquina les demana, com traspassar una màquina, i Secure Boot. Per a l'inici de sessió amb empremta dactilar i FIDO2, vegeu [autenticació per maquinari](38-hardware-authentication.md).

## Canviar les contrasenyes

Una instal·lació xifrada té dues contrasenyes: una desbloqueja la unitat en arrencar, l'altra és per a l'inici de sessió i `sudo`. La configuració fa que siguin la mateixa, i _Update > Password_ al menú d'Omarchy (`Super + Space`) canvia totes dues alhora, de manera que continuen sent la mateixa. Demana la contrasenya actual de la unitat, després la nova, canvia la de la unitat, i després estableix la contrasenya d'inici de sessió perquè hi coincideixi.

- En una màquina sense xifratge d'unitat, canvia només la contrasenya d'inici de sessió.
- Si un canvi s'interromp, executeu _Update > Password_ de nou. Demana la contrasenya que desbloqueja la unitat ara, acaba el canvi, i hi estableix la contrasenya d'inici de sessió.
- Per canviar la contrasenya d'una altra unitat xifrada, executeu `omarchy drive password` en un terminal.

## sudo sense contrasenya

De vegades voleu que `sudo` deixi de demanar, molt sovint quan un agent d'IA està fent un llarg tram de feina del sistema per vosaltres. _Setup > Security > Passwordless Sudo_ demana quant de temps cal permetre l'accés: **15 minutes**, **1 Hour**, **1 Day**, o **Permanently**. Una icona d'advertència vermella apareix al costat dels altres indicadors a la barra superior mentre l'accés està actiu. Feu-hi clic o executeu l'ordre de nou per desactivar l'accés. També podeu passar el vostre propi nombre de minuts (d'1 a 1440) amb `omarchy security passwordless sudo 30`, o utilitzar `omarchy security passwordless sudo permanent`.

L'accés temporitzat caduca automàticament, inclòs immediatament després de reprendre d'una suspensió que hagi superat el termini. Reiniciar l'ordinador l'acaba abans d'hora. L'accés permanent sobreviu als reinicis i es manté activat fins que el desactiveu.

Una actualització d'Omarchy pot acabar l'accés temporitzat abans d'hora. I si l'ordre informa d'un error d'autorització o de neteja, resoleu-lo abans de tornar-ho a provar: un error no vol dir que l'accés sense contrasenya estigui desactivat.

Tingueu-ho clar: mentre està activat, qualsevol cosa que s'executi com el vostre usuari pot fer qualsevol cosa com a root sense que se li demani. Aquest és tot el sentit, i també és tot el risc.

## Inici de sessió sense contrasenya

Algunes màquines han d'arrencar sense ningú allà per escriure la contrasenya del disc: una màquina remota, un servidor domèstic, o una que heu lliurat a un agent. _Setup > Security > Passwordless Login_ posa una clau que desbloqueja el disc a la imatge d'arrencada, de manera que la màquina arrenca directament fins a l'escriptori, per a la **Next boot**, les **Next 3 boots**, o **Always**. Despertar de la suspensió també deixa de demanar la contrasenya. Executeu-ho de nou per desactivar-ho, la qual cosa elimina la clau del disc.

Mentre està activat, el xifratge ja no protegeix la màquina davant d'algú que se l'emporti: la clau viatja amb ella. Activeu-ho només durant el temps que ho necessiteu. (Per a instal·lacions sense intervenció d'aquestes màquines, vegeu [instal·lacions desateses](06-unattended-installs.md).)

## Agent SSH

Si la clau SSH té una frase de contrasenya, se us demana cada vegada que feu `ssh` o `git push`. Un agent SSH guarda la clau desbloquejada per vosaltres, de manera que escriviu la frase de contrasenya una vegada. Omarchy no n'executa cap de fàbrica, però activar-ne un és un sol pas:

1. Trieu _Setup > Security > SSH Agent_ al menú d'Omarchy.
2. Tanqueu la sessió i torneu a iniciar-la, perquè totes les aplicacions ho sàpiguen.

El primer cop que utilitzeu una clau amb una frase de contrasenya, un diàleg la demana, amb l'opció de recordar-la al vostre clauer perquè no se us torni a demanar.

Per desactivar-lo, trieu _Remove > Services > SSH Agent_, i tanqueu la sessió i torneu a iniciar-la.

Si utilitzeu 1Password per a les claus SSH, no necessiteu això. 1Password té el seu propi agent.

## El tallafoc

El tallafoc està activat per defecte i bloqueja tot el trànsit entrant, amb algunes excepcions:

| Permès d'entrada | Per què |
| --- | --- |
| Port 53317 | Compartició de fitxers [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Permet que impressores i altres dispositius de la xarxa es trobin entre ells. També hi anuncia el nom de l'ordinador. |
| Ping, DHCP i descoberta UPnP | Permisos estàndard d'UFW, inclòs obtenir una adreça del router |
| Consultes DNS des de contenidors Docker | Acceptades només a l'adreça del pont Docker (172.17.0.1), el resolutor propi de l'ordinador, des dels intervals d'adreces privades que Docker dona als seus contenidors |

Dues coses més estan tancades que potser esperaríeu que estiguessin obertes:

- **SSH està desactivat** fins que l'activeu via _Setup > Security > SSHD_, que autoritza la clau SSH, desactiva els inicis de sessió amb contrasenya, i només llavors obre el port 22 (amb limitació de velocitat contra la força bruta).
- **Docker no pot obrir ports al món per accident.** Omarchy utilitza la configuració [ufw-docker](https://github.com/chaifeng/ufw-docker) per evitar que els contenidors quedin exposats.

## D'on prové el programari

Per defecte, Omarchy només es basa en paquets dels repositoris propis d'Arch core/extra/multilib (els d'Arch Linux ARM en màquines ARM) i en el seu propi Omarchy Package Repository. Podeu instal·lar programari des de l'AUR, però la instal·lació base no ho fa. Només algunes instal·lacions opcionals, com els navegadors de tercers, provenen de l'AUR.

La infraestructura de distribució d'Omarchy (les ISO, els paquets d'Omarchy, el mirall d'Arch) està allotjada a la CDN de Cloudflare, darrere de la seva protecció contra DDoS, que la manté disponible. Tot està signat, vegeu [claus de signatura](#signing-keys).

## Traspassar una màquina que ja heu utilitzat

Si lliureu la màquina a algú altre, no cal que la reinstal·leu. Executeu _Remove > Factory Reset_ al menú d'Omarchy, escriviu `reset` per confirmar, introduïu la contrasenya de xifratge de la unitat si se us demana, i reinicieu.

Això esborra tots els comptes d'usuari i tot el que hi ha a `/home`, descarta tots els paquets i canvis del sistema que heu fet des de la instal·lació, i neteja la identitat de la màquina: connexions de xarxa, claus d'amfitrió i tot. El que torna a arrencar és l'assistent de configuració de la primera arrencada, a punt perquè el nou propietari introdueixi el seu propi nom i una contrasenya, que també desbloqueja la unitat si està xifrada.

Tres coses que cal saber abans:

- Funciona restaurant la [instantània](48-system-snapshots.md) de referència que fa l'instal·lador, de manera que només està disponible en màquines instal·lades des de la ISO d'Omarchy.
- El restabliment de fàbrica no és un esborrat segur. En una unitat sense xifrar elimina els fitxers, i en una de xifrada canvia la contrasenya sense tornar a xifrar el que hi havia. Si les dades eren sensibles, utilitzeu el procediment d'esborrat segur del fabricant de la unitat abans de reinstal·lar i lliurar la màquina.
- Si heu activat Secure Boot, [desactiveu-lo](#turn-off-secure-boot) abans del restabliment. Una màquina que es va moure a systemd-boot per a Secure Boot torna al seu carregador d'arrencada original, de manera que el nou propietari configura Secure Boot des de l'inici.

## Claus de signatura

Cada ISO i paquet d'Omarchy està signat, de manera que podeu comprovar que el que heu baixat és el que Omarchy va publicar. La clau pública per a totes les signatures d'ISO i paquets del repositori d'Omarchy és `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifiqueu-la a openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). El paquet `omarchy/omarchy-keyring` també la conté, i és com qualsevol canvi futur de clau arriba a la vostra màquina.

Podeu trobar la signatura de qualsevol versió d'ISO afegint `.sig` a la seva URL, com `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Les ISO de l'edició de la Xina comencen amb `omarchy-cn` en canvi, com `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot fa que l'ordinador comprovi que el carregador d'arrencada (el petit programa que inicia Omarchy) i el kernel estan signats abans d'iniciar-los, de manera que res manipulat es pugui carregar en arrencar. No el necessiteu per a l'ús diari, però alguns jocs sí, com [Fortnite](23-gaming.md#fortnite).

Funciona en la majoria de PC Intel i AMD, i en màquines ARM64 amb UEFI amb TPM 2.0, ARM SMMU, i el kernel ARM64 signat (`linux-omarchy-efi-signed`, com ara els portàtils Snapdragon compatibles). No està disponible en Macs, la Raspberry Pi, la Steam Deck, l'HP ZBook Ultra G3a 16, o màquines ARM sense TPM 2.0 o gestió de claus de Secure Boot UEFI. El ZBook necessita una solució alternativa per a la suspensió que entra en conflicte amb Secure Boot.

La manera més fàcil de configurar-ho és _Setup > Security > Secure Boot_ al menú d'Omarchy (`Super + Space`), que us guia per tot el que hi ha a continuació i es reobre després de cada reinici. Si aquest element de menú no hi és, Secure Boot no està disponible en aquesta instal·lació. Els passos següents són el mateix fet a mà.

Diversos passos passen a la configuració UEFI, la pantalla de configuració del firmware que abans s'anomenava la BIOS. `systemctl reboot --firmware-setup` reinicia directament allà.

### Abans de començar

Sapigueu a què renuncieu:

- La hibernació no funciona mentre Secure Boot està activat.
- Algunes instantànies més antigues no es poden restaurar.

Després comproveu cadascun d'aquests punts:

- **Windows amb BitLocker?** [Suspeneu BitLocker](#windows-and-bitlocker) abans de canviar res a la configuració UEFI.
- **Esteu al dia?** Executeu `omarchy update` i reinicieu si us ho demana.
- **TPM 2.0 i IOMMU activats?** A la configuració UEFI, activeu **TPM 2.0**, el xip de seguretat de l'ordinador (sovint anomenat Intel PTT o AMD fTPM), i **IOMMU**, que delimita el que els dispositius poden assolir a la memòria (Intel VT-d o AMD-Vi).
- **Podeu esborrar les claus de Secure Boot?** La configuració UEFI us ho ha de permetre. Alguns portàtils, com molts Razer Blades, no ho permeten, i encara no poden utilitzar Secure Boot.
- **Encara esteu a Limine amb un disc MBR?** Abans que Omarchy pugui canviar a systemd-boot per a Secure Boot, el disc que conté la partició del sistema EFI ha d'utilitzar GPT. El canvi s'atura abans de fer canvis si troba MBR (`dos`).
- **Quin carregador d'arrencada?** Executeu `omarchy boot backend`. Si diu `limine`, heu d'utilitzar el menú en lloc dels passos següents, perquè primer mou l'ordinador a systemd-boot, el carregador d'arrencada que Secure Boot necessita. Això requereix dos reinicis i no es pot desfer. El canvi elimina les instantànies més antigues, i Windows pot desaparèixer del menú d'arrencada, de manera que assegureu-vos que el menú d'arrencada propi de l'ordinador pot iniciar Windows abans de començar.

### Activar Secure Boot

1. Comproveu si l'ordinador està a punt.

   ```bash
   sudo omarchy boot secure --check
   ```

   Si no imprimeix res, esteu a punt. Si informa d'un problema, resoleu-lo (vegeu [Resolució de problemes](#troubleshooting)) i executeu la comprovació de nou.

2. Si ja heu configurat Omarchy Secure Boot i heu conservat les seves claus, o gestioneu les claus amb `sbctl`, salteu al pas 3. Si depeneu d'altres claus personalitzades de Secure Boot, atureu-vos aquí i consulteu qui gestioni aquestes claus. Esborrar-les pot impedir que un altre sistema operatiu arrenqui. En cas contrari, reinicieu a la configuració UEFI amb `systemctl reboot --firmware-setup`, esborreu totes les claus de Secure Boot com es mostra a la taula següent, després deseu i sortiu.

3. De tornada a Omarchy, inscriviu les claus de Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   En el Snapdragon X2 HP OmniBook Ultra 14, reinicieu directament a la configuració UEFI amb `systemctl reboot --firmware-setup` i establiu **Secure Boot** a **Enabled** abans d'arrencar Omarchy. En la primera arrencada immediatament després de **Clear All Secure Boot Keys**, el firmware d'HP pot esborrar les claus acabades d'inscriure una vegada (fins i tot en entrar directament a UEFI); si UEFI encara mostra **Platform Key: Not Enrolled**, sortiu sense desar, torneu a inscriure-les una vegada més, després activeu **Secure Boot** a UEFI. En altres models, reinicieu normalment.

4. La majoria d'ordinadors activen Secure Boot per si sols després d'això. Si el vostre no ho fa, activeu-lo a la configuració UEFI. En plaques ASUS, establiu també **OS Type** a **Windows UEFI Mode**.

5. Comproveu que funciona. Cada línia hauria de dir `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Si heu suspès BitLocker, arrenqueu a Windows i [torneu-lo a activar](#windows-and-bitlocker).

### Esborrar les claus de Secure Boot

Trieu l'opció que esborra **totes** les claus. No trieu **Restore Factory Keys**, **Reset All Keys**, ni **Reset BIOS Defaults**. Els noms dels menús varien entre models, així que consulteu el manual de l'ordinador si no la trobeu.

| Marca | On trobar-ho |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: activeu **Custom Mode**, després **Delete All Keys**. Deixeu Custom Mode activat. Si després la pantalla es queda negra en arrencar en un escriptori amb una targeta gràfica, connecteu el monitor a la placa base en canvi. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. En alguns models, **Reset to Setup Mode** no les esborra totes. |
| **ASUS** | _Boot > Secure Boot_: establiu **Secure Boot Mode** a **Custom**, després _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: establiu **Secure Boot Mode** a **Custom**, desactiveu **Provision Factory Default Keys**, després _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: establiu **Secure Boot Mode** a **Custom**, després _Key Management > Reset to Setup Mode_. Responeu no si ofereix **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: establiu **Secure Boot Mode** a **Custom**, després _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (o _Boot Options_ en OmniBook): **Clear All Secure Boot Keys**, després confirmeu quan reinicieu. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Deixeu **Enforce Secure Boot** activat. |

### Windows i BitLocker

BitLocker és el xifratge de disc de Windows, i pot exigir la seva clau de recuperació quan la configuració d'arrencada canvia. Així que si també utilitzeu Windows amb BitLocker, suspeneu-lo mentre configureu Secure Boot. (Suspendre és suficient aquí. Instal·lar Omarchy al costat de Windows és diferent: per a això, BitLocker s'ha de [desactivar completament](04-dual-boot-install.md#bitlocker).)

Primer, deseu la clau de recuperació de 48 dígits en algun lloc que no sigui aquest ordinador. Després, abans de canviar cap configuració UEFI, obriu un terminal com a administrador a Windows i executeu:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quan estigueu a punt per tornar a activar BitLocker, inicieu Windows des del menú d'arrencada propi de l'ordinador i executeu això en un terminal d'administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desactivar Secure Boot

1. Si utilitzeu Windows amb BitLocker, [suspeneu-lo](#windows-and-bitlocker) primer.
2. Reinicieu a la configuració UEFI amb `systemctl reboot --firmware-setup` i establiu **Secure Boot** a **Disabled**.
3. De tornada a Omarchy, executeu:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Si heu suspès BitLocker, arrenqueu a Windows i [torneu-lo a activar](#windows-and-bitlocker).

### Resolució de problemes

| Problema | Solució |
|---|---|
| La comprovació esmenta mòduls DKMS | Els mòduls DKMS són controladors que l'ordinador ha construït ell mateix, i Secure Boot no els pot carregar. Elimineu el paquet `-dkms` que nomena i la seva carpeta romanent a `/var/lib/dkms`, o substituïu-lo per la versió signada d'Omarchy, com ara `linux-omarchy-nvidia-open` per a `nvidia-open-dkms`. Per a comandaments Xbox, executeu `omarchy install gaming xbox-controllers`. Els controladors signats requereixen que `linux-omarchy` sigui l'únic kernel, i que no se'n retinguin les actualitzacions. |
| Falta TPM 2.0 | Activeu **TPM 2.0** (Intel PTT o AMD fTPM) a la configuració UEFI. Si hi ha una configuració de banc PCR, trieu **SHA-256**. |
| IOMMU no està disponible | Activeu **Intel VT-d** o **AMD-Vi** a la configuració UEFI. |
| `iommu.passthrough=0 missing or overridden` | Executeu `sudo omarchy boot rebuild` i reinicieu. |
| Un error de clau `immutable` durant la inscripció | El firmware pot haver esborrat només una clau. Si configureu amb claus noves, utilitzeu l'opció que esborra **totes** les claus de Secure Boot. |
| `SecureBoot=0` després de reiniciar | Activeu **Secure Boot** a la configuració UEFI. En plaques ASUS, establiu també **OS Type** a **Windows UEFI Mode**. |
| Un error `extra signature` | Una altra eina, com ara `sbctl sign`, ha tornat a signar els fitxers d'arrencada d'Omarchy. Executeu `sudo omarchy boot secure status` i utilitzeu `sudo sbctl remove-file <path>` per a cada ruta llistada a la línia `sbctl tracking`. Si l'error nomena el kernel, reinstal·leu-lo amb `sudo pacman -S linux-omarchy`. Si nomena el carregador, executeu `sudo pacman -S systemd-boot-omarchy-signed`. Després executeu `sudo omarchy boot rebuild`. No utilitzeu `sbctl sign` en els fitxers d'Omarchy. |
| El restabliment de fàbrica o la restauració d'instantànies es nega a executar-se | [Desactiveu Secure Boot](#turn-off-secure-boot) primer. |
