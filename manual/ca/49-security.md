# Seguretat

Omarchy es pren la seguretat extremadament seriosament. Això vol ser un sistema operatiu que pots fer servir per fer _Feina de Veritat_ al _Món Real_, on perdre un portàtil no pot comportar una emergència de seguretat. De sèrie, sense que hagis de configurar res:

- **La ISO actual d'Omarchy xifra el teu sistema i els teus fitxers.** Fa servir LUKS, el xifratge de disc estàndard de Linux. La contrasenya del teu disc protegeix els teus fitxers si perds l'ordinador o te'l roben. Les instal·lacions més antigues poden haver-se configurat sense xifratge.
- **El tallafoc està activat.** Tot el trànsit entrant està bloquejat excepte el poc que necessita una xarxa domèstica. Vegeu [el tallafoc](#the-firewall).
- **Les correccions de seguretat arriben ràpidament.** Arch, la distribució en què es basa Omarchy, és una distribució rolling, de manera que una correcció per a qualsevol vulnerabilitat està disponible tan bon punt es paquetitza. Executa `omarchy update` i ja la tens.
- **El teu programari prové d'una llista curta de fonts.** Vegeu [d'on prové el teu programari](#where-your-software-comes-from).

La resta d'aquest capítol és el que pots canviar: les teves contrasenyes, quan la màquina les demana, com cedir una màquina a algú altre i Secure Boot. Per a l'inici de sessió amb empremta dactilar i FIDO2, vegeu [autenticació per maquinari](38-hardware-authentication.md).

## Canviar les teves contrasenyes

Una instal·lació xifrada té dues contrasenyes: una desbloqueja la unitat en arrencar, l'altra és per a l'inici de sessió i `sudo`. La configuració inicial les fa iguals, i _Update > Password_ al menú d'Omarchy (`Super + Space`) canvia totes dues alhora, de manera que continuen sent la mateixa. Et demana la contrasenya actual de la unitat, després la nova, canvia la de la unitat i després estableix la teva contrasenya d'inici de sessió perquè coincideixi.

- En una màquina sense xifratge d'unitat, canvia només la teva contrasenya d'inici de sessió.
- Si un canvi s'interromp, executa _Update > Password_ de nou. Et demana la contrasenya que desbloqueja la unitat ara, acaba el canvi i hi estableix la teva contrasenya d'inici de sessió.
- Per canviar la contrasenya d'una altra unitat xifrada, executa `omarchy drive password` en un terminal.

## Sudo sense contrasenya

De vegades vols que `sudo` deixi de demanar-la, molt sovint quan un agent d'IA està fent un llarg tram de feina de sistema per tu. _Setup > Security > Passwordless Sudo_ et demana quant de temps vols permetre l'accés: **15 minutes**, **1 Hour**, **1 Day** o **Permanently**. Apareix una icona d'advertència vermella al costat dels altres indicadors a la barra superior mentre l'accés està actiu. Fes-hi clic o executa l'ordre de nou per desactivar l'accés. També pots passar el teu propi nombre de minuts (d'1 a 1440) amb `omarchy sudo passwordless 30`, o fer servir `omarchy sudo passwordless permanent`.

L'accés temporitzat caduca automàticament, fins i tot immediatament després de reprendre d'una suspensió que hagi creuat el termini. Reiniciar l'ordinador l'acaba abans d'hora. L'accés permanent sobreviu als reinicis i es manté activat fins que el desactivis.

Una actualització d'Omarchy pot acabar l'accés temporitzat abans d'hora. I si l'ordre informa d'un error d'autorització o de neteja, resol-lo abans de tornar-ho a provar: un error no vol dir que l'accés sense contrasenya estigui desactivat.

Sigues-ne ben conscient: mentre està activat, qualsevol cosa que s'executi com el teu usuari pot fer qualsevol cosa com a root sense que se li demani. Aquesta és tota la gràcia, i també tot el risc.

## Inici de sessió sense contrasenya

Algunes màquines han d'arrencar sense que hi hagi ningú per escriure la contrasenya del disc: una màquina remota, un servidor domèstic o una que has cedit a un agent. _Setup > Security > Passwordless Login_ posa una clau que desbloqueja el disc dins la imatge d'arrencada, de manera que la màquina arrenca directament fins al teu escriptori, per a la **Next boot**, les **Next 3 boots** o **Always**. En despertar-se del mode de suspensió també deixa de demanar-te la contrasenya. Executa-ho de nou per desactivar-ho, cosa que elimina la clau del disc.

Mentre està activat, el xifratge ja no protegeix la màquina contra algú que se l'endugui: la clau viatja amb ella. Activa-ho només durant el temps que ho necessitis. (Per a instal·lacions desateses d'aquestes màquines, vegeu [instal·lacions desateses](06-unattended-installs.md).)

## Agent SSH

Si la teva clau SSH té una frase de pas, te la demana cada vegada que fas `ssh` o `git push`. Un agent SSH guarda la clau desbloquejada per tu, de manera que escrius la frase de pas una sola vegada. Omarchy no n'executa cap de sèrie, però activar-ne un és un sol pas:

1. Tria _Setup > Security > SSH Agent_ al menú d'Omarchy.
2. Tanca la sessió i torna a iniciar-la, perquè totes les aplicacions en sàpiguen.

La primera vegada que facis servir una clau amb una frase de pas, un diàleg te la demana, amb l'opció de recordar-la al teu anell de claus perquè no te la torni a demanar.

Per desactivar-ho, tria _Remove > Services > SSH Agent_, i tanca la sessió i torna a iniciar-la.

Si fas servir 1Password per a les teves claus SSH, no necessites això. 1Password té el seu propi agent.

## El tallafoc

El tallafoc està activat per defecte i bloqueja tot el trànsit entrant, amb unes quantes excepcions:

| Permès d'entrada | Per què |
| --- | --- |
| Port 53317 | Compartició de fitxers amb [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Permet que les impressores i altres dispositius de la teva xarxa es trobin entre ells. També hi anuncia el nom del teu ordinador. |
| Ping, DHCP, and UPnP discovery | Les concessions estàndard d'UFW, incloent-hi obtenir una adreça del teu router |
| DNS queries from Docker containers | S'accepten només a l'adreça del pont de Docker (172.17.0.1), el resolutor propi de l'ordinador, des dels intervals d'adreces privades que Docker dona als seus contenidors |

Dues coses més estan tancades que potser esperaries que estiguessin obertes:

- **SSH està desactivat** fins que l'activis mitjançant _Setup > Security > SSHD_, que autoritza la teva clau SSH, desactiva els inicis de sessió amb contrasenya i només llavors obre el port 22 (amb limitació de velocitat contra la força bruta).
- **Docker no pot obrir ports al món per accident.** Omarchy fa servir la configuració d'[ufw-docker](https://github.com/chaifeng/ufw-docker) per evitar que els teus contenidors quedin exposats.

## D'on prové el teu programari

Per defecte, Omarchy només es basa en paquets dels repositoris propis d'Arch core/extra/multilib (els d'Arch Linux ARM en màquines ARM) i en el seu propi Omarchy Package Repository. Pots instal·lar programari des de l'AUR, però la instal·lació base no ho fa. Només unes quantes instal·lacions opcionals, com els navegadors de tercers, provenen de l'AUR.

La infraestructura de distribució d'Omarchy (les ISO, els paquets d'Omarchy, el mirall d'Arch) està allotjada a la CDN de Cloudflare, darrere la seva protecció contra DDoS, cosa que la manté disponible. Tot està signat, vegeu [claus de signatura](#signing-keys).

## Cedir una màquina que ja has fet servir

Si cedeixes la teva màquina a algú altre, no cal que la reinstal·lis. Executa _Remove > Factory Reset_ al menú d'Omarchy, escriu `reset` per confirmar, introdueix la contrasenya de xifratge de la unitat si te la demana, i reinicia.

Això esborra tots els comptes d'usuari i tot el que hi ha a `/home`, descarta tots els paquets i canvis del sistema que has fet des de la instal·lació i neteja la identitat de la màquina: connexions de xarxa, claus d'amfitrió i tot. El que torna a arrencar és l'assistent de configuració de la primera arrencada, a punt perquè el seu nou propietari introdueixi el seu propi nom i una contrasenya, que també desbloqueja la unitat si està xifrada.

Tres coses que has de saber abans:

- Funciona restaurant la [instantània](48-system-snapshots.md) de base que pren l'instal·lador, de manera que només està disponible en màquines instal·lades des de la ISO d'Omarchy.
- El restabliment de fàbrica no és un esborrat segur. En una unitat sense xifrar elimina els teus fitxers, i en una de xifrada canvia la contrasenya sense tornar a xifrar el que hi havia. Si les dades eren sensibles, fes servir el procediment d'esborrat segur del fabricant de la unitat abans de reinstal·lar i cedir la màquina.
- Si has activat Secure Boot, [desactiva'l](#turn-off-secure-boot) abans del restabliment. Una màquina que es va moure a systemd-boot per a Secure Boot torna al seu carregador d'arrencada original, de manera que el seu següent propietari configura Secure Boot des del principi.

## Claus de signatura

Cada ISO i paquet d'Omarchy està signat, de manera que pots comprovar que el que has descarregat és el que Omarchy ha publicat. La clau pública per a totes les signatures de les ISO i els paquets del repositori d'Omarchy és `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifica-la a openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). El paquet `omarchy/omarchy-keyring` també la conté, i és com qualsevol canvi futur de clau arriba a la teva màquina.

Pots trobar la signatura de qualsevol versió d'ISO afegint `.sig` a la seva URL, com `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Les ISO de l'edició de la Xina comencen amb `omarchy-cn` en lloc d'això, com `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot fa que el teu ordinador comprovi que el carregador d'arrencada (el petit programa que inicia Omarchy) i el kernel estan signats abans d'iniciar-los, de manera que res que s'hagi manipulat no es pot carregar en arrencar. No ho necessites per a l'ús diari, però alguns jocs sí, com [Fortnite](23-gaming.md#fortnite).

Funciona en la majoria de PC amb Intel i AMD, i en màquines UEFI ARM64 amb TPM 2.0, ARM SMMU i el kernel ARM64 signat (`linux-omarchy-efi-signed`, com els portàtils Snapdragon compatibles). No està disponible en Macs, la Raspberry Pi, la Steam Deck, l'HP ZBook Ultra G3a 16, ni en màquines ARM sense TPM 2.0 o sense gestió de claus UEFI Secure Boot. El ZBook necessita una solució alternativa per a la suspensió que entra en conflicte amb Secure Boot.

La manera més fàcil de configurar-ho és _Setup > Security > Secure Boot_ al menú d'Omarchy (`Super + Space`), que et guia per tot el que hi ha a continuació i es torna a obrir després de cada reinici. Si aquest element del menú no hi és, Secure Boot no està disponible en aquesta instal·lació. Els passos següents són el mateix fet a mà.

Diversos passos passen a la configuració UEFI, la pantalla de configuració del firmware que abans s'anomenava BIOS. `systemctl reboot --firmware-setup` reinicia directament allà.

### Abans de començar

Sàpigues a què renuncies:

- La hibernació no funciona mentre Secure Boot està activat.
- Algunes instantànies més antigues no es poden restaurar.

Després comprova cadascuna d'aquestes coses:

- **Windows amb BitLocker?** [Suspèn BitLocker](#windows-and-bitlocker) abans de canviar res a la teva configuració UEFI.
- **Estàs al dia?** Executa `omarchy update` i reinicia si t'ho demana.
- **TPM 2.0 i IOMMU activats?** A la teva configuració UEFI, activa **TPM 2.0**, el xip de seguretat del teu ordinador (sovint anomenat Intel PTT o AMD fTPM), i **IOMMU**, que delimita el que els dispositius poden assolir a la memòria (Intel VT-d o AMD-Vi).
- **Pots esborrar les claus de Secure Boot?** La teva configuració UEFI t'ho ha de permetre. Alguns portàtils, com molts Razer Blades, no ho permeten i encara no poden fer servir Secure Boot.
- **Quin carregador d'arrencada?** Executa `omarchy boot backend`. Si diu `limine`, has de fer servir el menú en lloc dels passos següents, perquè primer mou el teu ordinador a systemd-boot, el carregador d'arrencada que Secure Boot necessita. Això pren dos reinicis i no es pot desfer. El canvi elimina les teves instantànies més antigues, i Windows pot desaparèixer del menú d'arrencada, de manera que assegura't que el menú d'arrencada propi del teu ordinador pot iniciar Windows abans de començar.

### Activar Secure Boot

1. Comprova si el teu ordinador està a punt.

   ```bash
   sudo omarchy boot secure --check
   ```

   Si no imprimeix res, estàs a punt. Si informa d'un problema, soluciona'l (vegeu [Resolució de problemes](#troubleshooting)) i executa la comprovació de nou.

2. Si ja has configurat Omarchy Secure Boot i has conservat les seves claus, o gestiones les teves claus amb `sbctl`, salta al pas 3. Si depens d'altres claus personalitzades de Secure Boot, atura't aquí i consulta-ho amb qui gestioni aquestes claus. Esborrar-les pot impedir que un altre sistema operatiu arrenqui. En cas contrari, reinicia a la teva configuració UEFI amb `systemctl reboot --firmware-setup`, esborra totes les claus de Secure Boot tal com es mostra a la taula següent, i després desa i surt.

3. De tornada a Omarchy, inscriu les claus de Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   En el Snapdragon X2 HP OmniBook Ultra 14, reinicia directament a la configuració UEFI amb `systemctl reboot --firmware-setup` i estableix **Secure Boot** a **Enabled** abans d'arrencar Omarchy. En la primera arrencada immediatament després de **Clear All Secure Boot Keys**, el firmware d'HP pot esborrar una vegada les claus acabades d'inscriure (fins i tot en entrar directament a UEFI); si UEFI encara mostra **Platform Key: Not Enrolled**, surt sense desar, torna a inscriure-les una vegada més i després activa **Secure Boot** a UEFI. En altres models, reinicia normalment.

4. La majoria d'ordinadors activen Secure Boot per si sols després d'això. Si el teu no ho fa, activa'l a la teva configuració UEFI. En plaques ASUS, estableix també **OS Type** a **Windows UEFI Mode**.

5. Comprova que funciona. Cada línia hauria de dir `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Si has suspès BitLocker, arrenca a Windows i [torna'l a activar](#windows-and-bitlocker).

### Esborrar les claus de Secure Boot

Tria l'opció que esborra **totes** les claus. No triïs **Restore Factory Keys**, **Reset All Keys** ni **Reset BIOS Defaults**. Els noms dels menús varien entre models, de manera que consulta el manual del teu ordinador si no la trobes.

| Marca | On trobar-ho |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: activa **Custom Mode** i després **Delete All Keys**. Deixa Custom Mode activat. Si després la pantalla es queda negra a l'inici en un escriptori amb una targeta gràfica, connecta el monitor a la placa base. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. En alguns models, **Reset to Setup Mode** no les esborra totes. |
| **ASUS** | _Boot > Secure Boot_: estableix **Secure Boot Mode** a **Custom** i després _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: estableix **Secure Boot Mode** a **Custom**, desactiva **Provision Factory Default Keys** i després _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: estableix **Secure Boot Mode** a **Custom** i després _Key Management > Reset to Setup Mode_. Respon que no si t'ofereix **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: estableix **Secure Boot Mode** a **Custom** i després _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (o _Boot Options_ en OmniBook): **Clear All Secure Boot Keys**, i després confirma quan reiniciïs. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Deixa **Enforce Secure Boot** activat. |

### Windows i BitLocker

BitLocker és el xifratge de disc de Windows, i pot exigir la seva clau de recuperació quan canvia la configuració d'arrencada. Així que si també fas servir Windows amb BitLocker, suspèn-lo mentre configures Secure Boot. (Suspendre'l és suficient aquí. Instal·lar Omarchy al costat de Windows és diferent: per a això, BitLocker ha d'estar [desactivat completament](04-dual-boot-install.md#bitlocker).)

Primer, desa la teva clau de recuperació de 48 dígits en algun lloc que no sigui aquest ordinador. Després, abans de canviar cap configuració UEFI, obre un terminal com a administrador a Windows i executa:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quan estiguis a punt per tornar a activar BitLocker, inicia Windows des del menú d'arrencada propi del teu ordinador i executa això en un terminal d'administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desactivar Secure Boot

1. Si fas servir Windows amb BitLocker, [suspèn-lo](#windows-and-bitlocker) primer.
2. Reinicia a la teva configuració UEFI amb `systemctl reboot --firmware-setup` i estableix **Secure Boot** a **Disabled**.
3. De tornada a Omarchy, executa:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Si has suspès BitLocker, arrenca a Windows i [torna'l a activar](#windows-and-bitlocker).

### Resolució de problemes

| Problema | Solució |
|---|---|
| La comprovació esmenta mòduls DKMS | Els mòduls DKMS són controladors que el teu ordinador ha construït ell mateix, i Secure Boot no els pot carregar. Elimina el paquet `-dkms` que nomena i la seva carpeta restant a `/var/lib/dkms`, o substitueix-lo per la versió signada d'Omarchy, com `linux-omarchy-nvidia-open` per a `nvidia-open-dkms`. Per a comandaments d'Xbox, executa `omarchy install gaming xbox-controllers`. Els controladors signats necessiten que `linux-omarchy` sigui el teu únic kernel, i que no estigui retingut fora de les actualitzacions. |
| Falta TPM 2.0 | Activa **TPM 2.0** (Intel PTT o AMD fTPM) a la teva configuració UEFI. Si hi ha una configuració de banc PCR, tria **SHA-256**. |
| IOMMU no està disponible | Activa **Intel VT-d** o **AMD-Vi** a la teva configuració UEFI. |
| `iommu.passthrough=0 missing or overridden` | Executa `sudo omarchy boot rebuild` i reinicia. |
| Un error de clau `immutable` durant la inscripció | Pot ser que el teu firmware només hagi esborrat una clau. Si estàs configurant amb claus noves, fes servir l'opció que esborra **totes** les claus de Secure Boot. |
| `SecureBoot=0` després de reiniciar | Activa **Secure Boot** a la teva configuració UEFI. En plaques ASUS, estableix també **OS Type** a **Windows UEFI Mode**. |
| Un error `extra signature` | Una altra eina, com `sbctl sign`, ha tornat a signar els fitxers d'arrencada d'Omarchy. Executa `sudo omarchy boot secure status` i fes servir `sudo sbctl remove-file <path>` per a cada ruta llistada a la línia `sbctl tracking`. Si l'error nomena el kernel, reinstal·la'l amb `sudo pacman -S linux-omarchy`. Si nomena el carregador, executa `sudo pacman -S systemd-boot-omarchy-signed`. Després executa `sudo omarchy boot rebuild`. No facis servir `sbctl sign` en els fitxers d'Omarchy. |
| El restabliment de fàbrica o la restauració d'una instantània es nega a executar-se | [Desactiva Secure Boot](#turn-off-secure-boot) primer. |
