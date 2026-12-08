# Seguretat

Omarchy es pren la seguretat extremadament seriosament. Això està pensat per ser un sistema operatiu que pots fer servir per fer _Feina de Veritat_ al _Món Real_, on perdre un portàtil no pot comportar una emergència de seguretat. De sèrie, sense que hagis de configurar res:

- **La ISO actual d'Omarchy xifra el sistema i els fitxers.** Fa servir LUKS, el xifratge de disc estàndard de Linux. La contrasenya del disc protegeix els teus fitxers si perds l'ordinador o te'l roben. Les instal·lacions més antigues poden haver-se configurat sense xifratge.
- **El tallafoc està activat.** Tot el trànsit entrant està bloquejat excepte el poc que necessita una xarxa domèstica. Vegeu [el tallafoc](#the-firewall).
- **Les correccions de seguretat arriben ràpidament.** Arch, la distribució sobre la qual està construït Omarchy, és una distribució rolling, de manera que una correcció per a qualsevol vulnerabilitat està disponible tan bon punt s'empaqueta. Executa `omarchy update` i ja la tens.
- **El teu programari prové d'una llista curta de fonts.** Vegeu [d'on prové el teu programari](#where-your-software-comes-from).

La resta d'aquest capítol és el que pots canviar: les contrasenyes, quan la màquina les demana, com traspassar una màquina i Secure Boot. Per a l'inici de sessió amb empremta dactilar i FIDO2, vegeu [autenticació per maquinari](38-hardware-authentication.md).

## Canviar les contrasenyes

Una instal·lació xifrada té dues contrasenyes: una desbloqueja la unitat a l'arrencada, l'altra és per a l'inici de sessió i `sudo`. La configuració inicial fa que siguin la mateixa, i _Actualitza > Contrasenya_ al menú d'Omarchy (`Super + Space`) canvia totes dues alhora, de manera que es mantenen iguals. Demana la contrasenya actual de la unitat, després la nova, canvia la de la unitat i després estableix la contrasenya d'inici de sessió perquè coincideixi.

- En una màquina sense xifratge de unitat, canvia només la contrasenya d'inici de sessió.
- Si un canvi s'interromp, torna a executar _Actualitza > Contrasenya_. Demana la contrasenya que desbloqueja la unitat ara, acaba el canvi i hi estableix la contrasenya d'inici de sessió.
- Per canviar la contrasenya d'una altra unitat xifrada, executa `omarchy drive password` en un terminal.

## Sudo sense contrasenya

De vegades vols que `sudo` deixi de demanar-la, molt sovint quan un agent d'IA està fent una llarga tirada de treball de sistema per tu. _Configuració > Seguretat > Sudo sense contrasenya_ demana quant de temps vols permetre l'accés: **15 minuts**, **1 hora**, **1 dia** o **Permanentment**. Apareix una icona d'avís vermella al costat dels altres indicadors a la barra superior mentre l'accés està actiu. Fes-hi clic o torna a executar l'ordre per desactivar l'accés. També pots passar el teu propi nombre de minuts (d'1 a 1440) amb `omarchy security passwordless sudo 30`, o fer servir `omarchy security passwordless sudo permanent`.

L'accés temporitzat caduca automàticament, inclòs immediatament després de reprendre d'una suspensió que ha creuat la data límit. Reiniciar l'ordinador l'acaba abans d'hora. L'accés permanent sobreviu als reinicis i es manté activat fins que el desactivis.

Una actualització d'Omarchy pot acabar l'accés temporitzat abans d'hora. I si l'ordre informa d'un error d'autorització o de neteja, resol-lo abans de tornar-ho a intentar: un error no vol dir que l'accés sense contrasenya estigui desactivat.

Tingues-ho ben clar pel que fa a això: mentre està activat, qualsevol cosa que s'executi com el teu usuari pot fer qualsevol cosa com a root sense que li ho demanin. Aquesta és tota la gràcia, i també tot el risc.

## Inici de sessió sense contrasenya

Algunes màquines han d'arrencar sense ningú allà per escriure la contrasenya del disc: una màquina remota, un servidor domèstic o una que has lliurat a un agent. _Configuració > Seguretat > Inici de sessió sense contrasenya_ posa una clau que desbloqueja el disc a la imatge d'arrencada, de manera que la màquina arrenca directament al teu escriptori, per a la **Propera arrencada**, les **Properes 3 arrencades** o **Sempre**. En despertar del repòs també deixa de demanar-te la contrasenya. Torna-ho a executar per desactivar-ho, cosa que elimina la clau del disc.

Mentre està activat, el xifratge ja no protegeix la màquina contra algú que se l'emporti: la clau viatja amb ella. Activa-ho només durant el temps que ho necessitis. (Per a instal·lacions sense supervisió d'aquestes màquines, vegeu [instal·lacions sense supervisió](06-unattended-installs.md).)

## Claus SSH

Tot ordinador amb un TPM, el xip de seguretat integrat a la majoria de portàtils des del 2016, pot tenir una clau SSH pròpia, vinculada a aquest xip. Mai no es copia res secret entre els teus ordinadors, i perdre un portàtil vol dir eliminar una clau. Executa `omarchy security ssh key` per veure la clau pública d'aquest ordinador. La primera vegada, en crea una.

La clau funciona sense frase de pas ni cap sol·licitud, i el seu fitxer és inútil en qualsevol altra màquina, de manera que no es pot copiar i fer servir en un altre lloc. Un programa que s'executi com tu en aquest ordinador encara la pot fer servir mentre s'executa. Les claus TPM són ECDSA, no Ed25519, cosa que tant GitHub com OpenSSH accepten.

Un ordinador sense TPM, com un Mac amb Apple Silicon, no rep cap clau d'Omarchy. Porta la teva, amb una frase de pas.

Per fer servir la clau entre els teus ordinadors, inicia sessió amb `gh auth login` perquè apareguin Publica i Revoca al menú SSH.

1. Tria _Configuració > Seguretat > SSH > Publica la clau SSH a GitHub_ a cada ordinador, o executa `omarchy security ssh publish`. Crea la clau si encara no n'hi ha una, la copia i obre la pàgina de GitHub per afegir-la. Posa-li com a títol el nom de l'ordinador, perquè puguis distingir-les. Això també és el que et permet fer `git push` per SSH.
2. En un ordinador al qual vulguis iniciar sessió, tria _Configuració > Seguretat > SSH > Permet els inicis de sessió SSH_ i tria agafar les teves claus de GitHub.
3. Quan afegeixis o retiris un ordinador, tria _Configuració > Seguretat > SSH > Sincronitza les claus SSH des de GitHub_ (o executa `omarchy security ssh sync`) en aquells als quals inicies sessió. Afegeix les claus publicades des de llavors i elimina les que has esborrat de GitHub. Les claus que has afegit a mà es deixen tranquil·les. Cada compte està fixat al seu ID de compte de GitHub, de manera que si algú altre mai es fa amb el teu nom d'usuari, la sincronització es nega en lloc de deixar entrar les seves claus. Després de canviar el nom del teu propi compte, sincronitza el nom nou.

Per retirar un ordinador, o tallar l'accés a un que has perdut, tria _Configuració > Seguretat > SSH > Revoca la clau SSH a GitHub_ (o executa `omarchy security ssh revoke`). Obre la pàgina de GitHub de les teves claus i mostra l'empremta dactilar d'aquest ordinador, perquè puguis esborrar la correcta, i després sincronitza com al pas 3. Si esborres l'última clau del teu compte de GitHub, la sincronització es nega en lloc de deixar-te fora, així que elimina la seva línia `github:` de `~/.ssh/authorized_keys` a mà.

Si cada clau d'un compte sincronitzat ja té restriccions SSH locals, la sincronització registra el seu ID de compte de GitHub en un comentari `# omarchy-ssh-sync` a `~/.ssh/authorized_keys`. Elimina aquest comentari per deixar de sincronitzar mantenint les teves claus restringides.

GitHub elimina les claus que no s'han fet servir amb ell durant un any. Un ordinador que només inicia sessió als teus altres ordinadors desapareixerà d'aquesta manera, i la pròxima sincronització li eliminarà l'accés.

## Agent SSH

En un ordinador amb un TPM, Omarchy executa un agent SSH de sèrie: l'agent TPM, que conté la clau d'aquest ordinador. Altres claus que afegeixis amb `ssh-add` van a parar al propi agent d'OpenSSH darrere seu, de manera que un sol agent serveix tots dos, i escrius la frase de pas d'una clau una vegada per inici de sessió.

Si abans vas configurar l'antic agent gcr, Omarchy el va deixar tranquil. Tria _Configuració > Seguretat > SSH > Canvia SSH a TPM_ per fer el canvi, i després tanca la sessió i torna a entrar-hi. Crea la clau d'aquest ordinador, i si `~/.ssh/config` envia ssh a gcr, apunta aquesta línia a l'agent TPM i conserva el fitxer antic com a `~/.ssh/config.bak`. Executa `ssh-add path/to/private-key` després de cada inici de sessió per desbloquejar una clau que gcr solia desbloquejar des del teu clauer d'anelles.

Si fas servir 1Password per a SSH, la seva línia `IdentityAgent` a `~/.ssh/config` envia ssh més enllà de la clau d'aquest ordinador, i `omarchy security ssh key` ho diu. Elimina aquesta línia per fer servir la clau TPM, o mantén-les totes dues: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` mostra com deixar que l'agent TPM arribi també a les claus de 1Password.

## El tallafoc

El tallafoc està activat per defecte i bloqueja tot el trànsit entrant, amb unes poques excepcions:

| Permès d'entrada | Per què |
| --- | --- |
| Port 53317 | Compartició de fitxers [LocalSend](https://localsend.org/) |
| DNS multicast (port 5353) | Permet que les impressores i altres dispositius de la teva xarxa es trobin entre ells. També hi anuncia el nom del teu ordinador. |
| Ping, DHCP i descoberta UPnP | Les permissives estàndard d'UFW, inclòs obtenir una adreça del teu encaminador |
| Consultes DNS des de contenidors Docker | Acceptades només a l'adreça del pont de Docker (172.17.0.1), el resolutor propi de l'ordinador, des dels intervals d'adreces privades que Docker dona als seus contenidors |

Dues coses més estan bloquejades que potser esperaries que estiguessin obertes:

- **SSH està desactivat** fins que l'activis mitjançant _Configuració > Seguretat > SSH > Permet els inicis de sessió SSH_, cosa que autoritza la teva clau SSH, desactiva els inicis de sessió amb contrasenya i només llavors obre el port 22 (amb limitació de freqüència contra la força bruta). _Atura els inicis de sessió SSH_ al mateix menú el torna a desactivar.
- **Docker no pot obrir ports al món per accident.** Omarchy fa servir la configuració [ufw-docker](https://github.com/chaifeng/ufw-docker) per evitar que els teus contenidors quedin exposats.

## D'on prové el teu programari

Per defecte, Omarchy només es basa en paquets dels repositoris core/extra/multilib propis d'Arch (els d'Arch Linux ARM en màquines ARM) i del seu propi Omarchy Package Repository. Pots instal·lar programari des de l'AUR, però la instal·lació base no ho fa. Només unes poques instal·lacions opcionals, com els navegadors de tercers, en treuen de l'AUR.

La infraestructura de distribució d'Omarchy (les ISO, els paquets d'Omarchy, el mirall d'Arch) està allotjada a la CDN de Cloudflare, darrere la seva protecció contra DDoS, cosa que la manté disponible. Tot està signat, vegeu [claus de signatura](#signing-keys).

## Traspassar una màquina que ja has fet servir

Si estàs lliurant la teva màquina a algú altre, no cal que la reinstal·lis. Executa _Elimina > Restabliment de fàbrica_ al menú d'Omarchy, escriu `reset` per confirmar, introdueix la contrasenya de xifratge de la unitat si te la demana, i reinicia.

Això esborra tots els comptes d'usuari i tot el que hi ha a `/home`, llença tots els paquets i canvis de sistema que has fet des de la instal·lació, i neteja la identitat de la màquina: connexions de xarxa, claus d'amfitrió i tot. El que torna a arrencar és l'assistent de configuració de la primera arrencada, a punt perquè el seu nou propietari introdueixi el seu propi nom i una contrasenya, cosa que també desbloqueja la unitat si està xifrada.

Tres coses a saber abans:

- Funciona restaurant la [instantània](48-system-snapshots.md) de referència que fa l'instal·lador, de manera que només està disponible en màquines instal·lades des de la ISO d'Omarchy.
- El restabliment de fàbrica no és un esborrat segur. En una unitat sense xifrar esborra els teus fitxers, i en una de xifrada canvia la contrasenya sense tornar a xifrar el que hi havia. Si les dades eren sensibles, fes servir el procediment d'esborrat segur del fabricant de la unitat abans de reinstal·lar i lliurar la màquina.
- Si vas activar Secure Boot, [desactiva'l](#turn-off-secure-boot) abans del restabliment. Una màquina que es va moure a systemd-boot per a Secure Boot torna al seu carregador d'arrencada original, de manera que el seu pròxim propietari configura Secure Boot des del principi.

## Claus de signatura

Tot ISO i paquet d'Omarchy està signat, perquè puguis comprovar que el que has descarregat és el que Omarchy ha publicat. La clau pública per a totes les signatures d'ISO i els paquets del repositori d'Omarchy és `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifica a openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). El paquet `omarchy/omarchy-keyring` també la conté, i és com qualsevol canvi futur de clau arriba a la teva màquina.

Pots trobar la signatura per a qualsevol versió d'ISO afegint `.sig` a la seva URL, com `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Les ISO de l'edició de la Xina comencen amb `omarchy-cn` en lloc d'això, com `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot fa que l'ordinador comprovi que el carregador d'arrencada (el petit programa que inicia Omarchy) i el nucli estan signats abans d'iniciar-los, de manera que res manipulat no es pugui carregar a l'arrencada. No ho necessites per a l'ús quotidià, però alguns jocs sí, com [Fortnite](23-gaming.md#fortnite).

Funciona a la majoria de PC Intel i AMD, i en màquines UEFI ARM64 amb TPM 2.0, ARM SMMU i el nucli ARM64 signat (`linux-omarchy-efi-signed`, com els portàtils Snapdragon compatibles). No està disponible en Macs, la Raspberry Pi, la Steam Deck, l'HP ZBook Ultra G3a 16, ni en màquines ARM sense TPM 2.0 ni gestió de claus UEFI Secure Boot. El ZBook necessita una solució alternativa per al repòs que entra en conflicte amb Secure Boot.

La manera més fàcil de configurar-ho és _Configuració > Seguretat > Secure Boot_ al menú d'Omarchy (`Super + Space`), que et guia per tot el que hi ha a continuació i es reobre després de cada reinici. Si aquest element de menú no hi és, Secure Boot no està disponible en aquesta instal·lació. Els passos següents són el mateix fet a mà.

Diversos passos passen a la configuració UEFI, la pantalla de configuració del firmware que abans s'anomenava la BIOS. `systemctl reboot --firmware-setup` reinicia directament allà.

### Abans de començar

Saps què perds:

- La hibernació no funciona mentre Secure Boot està activat.
- Algunes instantànies més antigues no es poden restaurar.

Després comprova cadascuna d'aquestes coses:

- **Windows amb BitLocker?** [Suspèn BitLocker](#windows-and-bitlocker) abans de canviar res a la configuració UEFI.
- **Estàs al dia?** Executa `omarchy update` i reinicia si t'ho demana.
- **TPM 2.0 i IOMMU activats?** A la configuració UEFI, activa **TPM 2.0**, el xip de seguretat de l'ordinador (sovint anomenat Intel PTT o AMD fTPM), i **IOMMU**, que delimita què poden assolir els dispositius a la memòria (Intel VT-d o AMD-Vi).
- **Pots esborrar les claus de Secure Boot?** La configuració UEFI t'ho ha de permetre. Alguns portàtils, com molts Razer Blades, no ho fan, i encara no poden fer servir Secure Boot.
- **Encara ets a Limine amb un disc MBR?** Abans que Omarchy pugui canviar a systemd-boot per a Secure Boot, el disc que conté la partició del sistema EFI ha de fer servir GPT. El canvi s'atura abans de fer canvis si troba MBR (`dos`).
- **Quin carregador d'arrencada?** Executa `omarchy boot backend`. Si diu `limine`, has de fer servir el menú en lloc dels passos següents, perquè primer mou l'ordinador a systemd-boot, el carregador d'arrencada que Secure Boot necessita. Això requereix dos reinicis i no es pot desfer. El canvi esborra les instantànies més antigues, i Windows pot desaparèixer del menú d'arrencada, així que assegura't que el menú d'arrencada propi de l'ordinador pot iniciar Windows abans de començar.

### Activa Secure Boot

1. Comprova si l'ordinador està a punt.

   ```bash
   sudo omarchy boot secure --check
   ```

   Si no imprimeix res, estàs a punt. Si informa d'un problema, soluciona'l (vegeu [Resolució de problemes](#troubleshooting)) i torna a executar la comprovació.

2. Si ja has configurat Omarchy Secure Boot i has conservat les seves claus, o gestiones les teves claus amb `sbctl`, salta al pas 3. Si depens d'altres claus personalitzades de Secure Boot, atura't aquí i consulta amb qui gestioni aquestes claus. Esborrar-les pot impedir que un altre sistema operatiu arrenqui. En cas contrari, reinicia a la configuració UEFI amb `systemctl reboot --firmware-setup`, esborra totes les claus de Secure Boot com es mostra a la taula següent, i després desa i surt.

3. De nou a Omarchy, inscriu les claus de Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   A l'Snapdragon X2 HP OmniBook Ultra 14, reinicia directament a la configuració UEFI amb `systemctl reboot --firmware-setup` i estableix **Secure Boot** a **Enabled** abans d'arrencar Omarchy. A la primera arrencada immediatament després de **Clear All Secure Boot Keys**, el firmware d'HP pot esborrar les claus acabades d'inscriure una vegada (fins i tot quan entres directament a UEFI); si UEFI encara mostra **Platform Key: Not Enrolled**, surt sense desar, torna a inscriure-les una vegada més, i després activa **Secure Boot** a UEFI. En altres models, reinicia normalment.

4. La majoria d'ordinadors activen Secure Boot per si sols després d'això. Si el teu no ho fa, activa'l a la configuració UEFI. A les plaques ASUS, estableix també **OS Type** a **Windows UEFI Mode**.

5. Comprova que funciona. Cada línia hauria de dir `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Si has suspès BitLocker, arrenca a Windows i [torna'l a activar](#windows-and-bitlocker).

### Esborrar les claus de Secure Boot

Tria l'opció que esborra **totes** les claus. No triïs **Restore Factory Keys**, **Reset All Keys** ni **Reset BIOS Defaults**. Els noms dels menús varien entre models, així que consulta el manual de l'ordinador si no la trobes.

| Marca | On trobar-ho |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: activa **Custom Mode**, i després **Delete All Keys**. Deixa Custom Mode activat. Si després la pantalla es queda negra a l'inici en un escriptori amb targeta gràfica, connecta el monitor a la placa base. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. En alguns models, **Reset to Setup Mode** no les esborra totes. |
| **ASUS** | _Boot > Secure Boot_: estableix **Secure Boot Mode** a **Custom**, i després _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: estableix **Secure Boot Mode** a **Custom**, desactiva **Provision Factory Default Keys**, i després _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: estableix **Secure Boot Mode** a **Custom**, i després _Key Management > Reset to Setup Mode_. Respon que no si t'ofereix **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: estableix **Secure Boot Mode** a **Custom**, i després _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (o _Boot Options_ a OmniBook): **Clear All Secure Boot Keys**, i després confirma quan reiniciïs. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Deixa **Enforce Secure Boot** activat. |

### Windows i BitLocker

BitLocker és el xifratge de disc de Windows, i pot exigir la seva clau de recuperació quan canvia la configuració d'arrencada. Així que si també fas servir Windows amb BitLocker, suspèn-lo mentre configures Secure Boot. (Suspendre'l és suficient aquí. Instal·lar Omarchy al costat de Windows és diferent: per a això, BitLocker s'ha de [desactivar completament](04-dual-boot-install.md#bitlocker).)

Primer, desa la teva clau de recuperació de 48 dígits en algun lloc que no sigui aquest ordinador. Després, abans de canviar cap configuració UEFI, obre un terminal com a administrador a Windows i executa:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quan estiguis a punt per tornar a activar BitLocker, inicia Windows des del menú d'arrencada propi de l'ordinador i executa això en un terminal d'administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desactiva Secure Boot

1. Si fas servir Windows amb BitLocker, [suspèn-lo](#windows-and-bitlocker) primer.
2. Reinicia a la configuració UEFI amb `systemctl reboot --firmware-setup` i estableix **Secure Boot** a **Disabled**.
3. De nou a Omarchy, executa:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Si has suspès BitLocker, arrenca a Windows i [torna'l a activar](#windows-and-bitlocker).

### Resolució de problemes

| Problema | Solució |
|---|---|
| La comprovació esmenta mòduls DKMS | Els mòduls DKMS són controladors que el teu ordinador ha construït ell mateix, i Secure Boot no els pot carregar. Elimina el paquet `-dkms` que anomena i la seva carpeta romanent a `/var/lib/dkms`, o substitueix-lo per la versió signada d'Omarchy, com `linux-omarchy-nvidia-open` per a `nvidia-open-dkms`. Per a comandaments Xbox, executa `omarchy install gaming xbox-controllers`. Els controladors signats necessiten que `linux-omarchy` sigui el teu únic nucli, i que no estigui retingut de les actualitzacions. |
| Falta TPM 2.0 | Activa **TPM 2.0** (Intel PTT o AMD fTPM) a la configuració UEFI. Si hi ha una configuració de banc PCR, tria **SHA-256**. |
| IOMMU no està disponible | Activa **Intel VT-d** o **AMD-Vi** a la configuració UEFI. |
| `iommu.passthrough=0 missing or overridden` | Executa `sudo omarchy boot rebuild` i reinicia. |
| Un error de clau `immutable` durant la inscripció | El teu firmware pot haver esborrat només una clau. Si estàs configurant amb claus noves, fes servir l'opció que esborra **totes** les claus de Secure Boot. |
| `SecureBoot=0` després de reiniciar | Activa **Secure Boot** a la configuració UEFI. A les plaques ASUS, estableix també **OS Type** a **Windows UEFI Mode**. |
| Un error `extra signature` | Una altra eina, com `sbctl sign`, ha tornat a signar els fitxers d'arrencada d'Omarchy. Executa `sudo omarchy boot secure status` i fes servir `sudo sbctl remove-file <path>` per a cada camí llistat a la línia `sbctl tracking`. Si l'error anomena el nucli, reinstal·la'l amb `sudo pacman -S linux-omarchy`. Si anomena el carregador, executa `sudo pacman -S systemd-boot-omarchy-signed`. Després executa `sudo omarchy boot rebuild`. No facis servir `sbctl sign` als fitxers d'Omarchy. |
| El restabliment de fàbrica o la restauració d'una instantània es nega a executar-se | [Desactiva Secure Boot](#turn-off-secure-boot) primer. |
