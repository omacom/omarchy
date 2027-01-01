# Seguretat

Omarchy es pren la seguretat extremadament seriosament. Això està pensat per ser un sistema operatiu que pots fer servir per fer _Feina de Veritat_ en el _Món Real_, on perdre un portàtil no pot comportar una emergència de seguretat. De sèrie, sense que hagis de configurar res:

- **La ISO actual d'Omarchy xifra el teu sistema i els teus fitxers.** Fa servir LUKS, el xifratge de disc estàndard de Linux. La contrasenya del disc protegeix els teus fitxers si perds l'ordinador o te'l roben. Les instal·lacions més antigues poden haver-se configurat sense xifratge.
- **El tallafoc està activat.** Tot el trànsit entrant està bloquejat, excepte el poc que necessita una xarxa domèstica. Consulta [el tallafoc](#the-firewall).
- **Les correccions de seguretat arriben ràpidament.** Arch, la distribució sobre la qual està construït Omarchy, és una distribució rolling, així que una correcció per a qualsevol vulnerabilitat està disponible tan bon punt s'empaqueta. Executa `omarchy update` i ja la tens.
- **El teu programari prové d'una llista curta de fonts.** Consulta [d'on prové el teu programari](#where-your-software-comes-from).

La resta d'aquest capítol és el que pots canviar: les teves contrasenyes, quan la màquina les demana, com cedir una màquina i Secure Boot. Per a l'inici de sessió amb empremta i FIDO2, consulta [autenticació de maquinari](38-hardware-authentication.md).

## Canviar les teves contrasenyes

Una instal·lació xifrada té dues contrasenyes: una desbloqueja la unitat a l'arrencada, l'altra és per a l'inici de sessió i `sudo`. La configuració fa que siguin la mateixa, i _Actualitza > Contrasenya_ al menú d'Omarchy (`Super + Space`) canvia totes dues alhora, així es mantenen iguals. Demana la contrasenya actual de la unitat, després la nova, canvia la de la unitat i després estableix la teva contrasenya d'inici de sessió perquè coincideixi.

- En una màquina sense xifratge d'unitat, canvia només la teva contrasenya d'inici de sessió.
- Si un canvi s'interromp, executa _Actualitza > Contrasenya_ un altre cop. Demana la contrasenya que desbloqueja la unitat ara, acaba el canvi i hi estableix la teva contrasenya d'inici de sessió.
- Per canviar la contrasenya d'una altra unitat xifrada, executa `omarchy drive password` en un terminal.

## Compartir un ordinador

_Configuració > Usuaris > Afegeix_ dóna a algú altre un compte al teu ordinador. Cadascú tria una contrasenya pròpia, i aquesta contrasenya és tot el que cal per dir qui ets: escriu la teva quan l'ordinador arrenca i s'obre el teu escriptori, escriu la seva i s'obre el seu. La pantalla d'inici de sessió funciona de la mateixa manera.

Per canviar de persona, bloqueja la pantalla i fes que escrigui la seva contrasenya. El teu escriptori roman obert darrere del seu, i torna tal com el vas deixar quan bloquegis el seu i escriguis la teva. La icona de persones a l'extrem dret de la barra superior mostra qui ha iniciat sessió i quant d'espai ocupen els fitxers de cadascú; triar algú allà bloqueja la pantalla per tu. Apagar o reiniciar t'avisa quan algú altre encara té la sessió iniciada.

- **Administradors** poden canviar el sistema i afegir o eliminar persones. Els usuaris **estàndard** no poden.
- Cada contrasenya ha de ser diferent de la de tothom altre. Un administrador en pot establir una de nova per a qualsevol a _Configuració > Usuaris_. Els usuaris estàndard canvien la seva a _Actualitza > Contrasenya_, llevat que l'ordinador estigui xifrat, on ho fa un administrador.
- En un ordinador xifrat, la contrasenya de cada persona obre el disc, així que el disc només és tan segur com la més feble d'elles. Els comptes mantenen les persones fora dels fitxers les unes de les altres en l'ús quotidià, però algú que pugui obrir el disc i sàpiga com fer-ho pot llegir tot el que hi ha, així que comparteix un ordinador amb persones de confiança.
- El bloqueig de disc (a sota) funciona per a una persona. Afegir-ne una segona el desactiva, juntament amb la seva clau de recuperació.
- Quan elimines algú, la seva contrasenya deixa d'obrir el disc. Pots conservar els seus fitxers, que llavors passen a ser teus.

## Sudo sense contrasenya

De vegades vols que `sudo` deixi de demanar, molt sovint quan un agent d'IA està fent un llarg tram de feina de sistema per tu. _Configuració > Seguretat > Sudo sense contrasenya_ ho activa, i es manté activat, també entre reinicis, fins que el desactivis. Una icona d'avís, vermella en la majoria de temes, es troba al costat dels altres indicadors de la barra superior durant tot el temps. Fes-hi clic, o executa l'ordre un altre cop, per desactivar el sudo sense contrasenya. Des d'un terminal, és `omarchy security passwordless sudo`.

Si l'ordre informa d'un error d'autorització o de neteja, resol-lo abans de tornar-ho a intentar: un error no vol dir que el sudo sense contrasenya estigui desactivat.

Sigues ben conscient d'això: mentre està activat, qualsevol cosa que s'executi com el teu usuari pot fer qualsevol cosa com a root sense que se li demani. Això és tot el sentit, i també és tot el risc.

## Bloqueig de disc

En un ordinador amb un xip de seguretat TPM 2.0, _Configuració > Seguretat > Bloqueig de disc_ vincula el teu disc xifrat a aquest ordinador. Encara escrius la mateixa contrasenya de disc a l'inici, però només funciona juntament amb el xip, així que algú que tregui el disc, o el copiï, no el pot obrir només amb la contrasenya. Una instal·lació nova normalment ho activa per si sola quan l'ordinador ho admet, però ho deixa desactivat en un disc xifrat que has preparat tu mateix.

Activar-lo et dóna una clau de recuperació, llevat que el disc ja en tingui una. Desa-la al teu gestor de contrasenyes: obre el disc si el xip mai es restableix o es substitueix. Tria Bloqueig de disc un altre cop per desactivar-lo, cosa que has de fer abans de moure el disc a un altre ordinador o substituir la placa base. En un terminal, `omarchy security tpm` fa el mateix.

## Inici de sessió sense contrasenya

Algunes màquines han d'iniciar-se sense ningú allà per escriure la contrasenya del disc: una màquina remota, un servidor domèstic o una que has lliurat a un agent. _Configuració > Seguretat > Inici de sessió sense contrasenya_ posa una clau que desbloqueja el disc a la imatge d'arrencada, així que la màquina arrenca directament al teu escriptori. En despertar de la suspensió o d'una pantalla inactiva també deixa de demanar-te la contrasenya, així que només te la demana quan has bloquejat la pantalla tu mateix. Es manté activat, amb una icona d'avís a la barra superior, fins que facis clic a aquesta icona o l'executis un altre cop per desactivar-lo, cosa que elimina la clau del disc.

Mentre està activat, el xifratge ja no protegeix la màquina contra algú que se l'emporti: la clau viatja amb ella. Activa'l només durant el temps que el necessitis. (Per a instal·lacions sense supervisió d'aquestes màquines, consulta [instal·lacions desateses](06-unattended-installs.md).)

## Claus SSH

Cada ordinador amb un TPM, el xip de seguretat integrat a la majoria de portàtils des del 2016, pot tenir una clau SSH pròpia, vinculada a aquest xip. Mai no es copia res secret entre els teus ordinadors, i perdre un portàtil significa eliminar una clau. Executa `omarchy security ssh key` per veure la clau pública d'aquest ordinador. La primera vegada, en crea una.

La clau funciona sense frase de pas ni cap sol·licitud, i el seu fitxer és inútil en qualsevol altra màquina, així que no es pot copiar i fer servir en un altre lloc. Un programa que s'executi com tu en aquest ordinador encara la pot fer servir mentre s'executa. Les claus TPM són ECDSA, no Ed25519, que tant GitHub com OpenSSH accepten.

Un ordinador sense TPM, com un Mac amb Apple Silicon, no rep cap clau d'Omarchy. Porta la teva, amb una frase de pas.

Per fer servir la clau entre els teus ordinadors, inicia sessió amb `gh auth login` per mostrar Publica i Revoca al menú SSH.

1. Tria _Configuració > Seguretat > SSH > Publica la clau a GitHub_ a cada ordinador, o executa `omarchy security ssh publish`. Crea la clau si encara no n'hi ha una, la copia i obre la pàgina de GitHub per afegir-la. Posa-li com a títol el nom de l'ordinador, així els pots distingir. Això també és el que et permet fer `git push` per SSH.
2. En un ordinador en el qual vols iniciar sessió, tria _Configuració > Seguretat > SSH > Permet inicis de sessió_ i tria agafar les teves claus de GitHub.
3. Quan afegeixis o retiris un ordinador, tria _Configuració > Seguretat > SSH > Sincronitza les claus des de GitHub_ (o executa `omarchy security ssh sync`) en aquells en què inicies sessió. Afegeix les claus publicades des de llavors i elimina les que has esborrat de GitHub. Les claus que has afegit a mà queden com estan. Cada compte està fixat a l'ID del seu compte de GitHub, així que si algú altre mai s'apodera del teu nom d'usuari, la sincronització es nega en lloc de deixar entrar les seves claus. Després de canviar el nom del teu compte, sincronitza el nom nou.

Per retirar un ordinador, o tallar l'accés a un que has perdut, tria _Configuració > Seguretat > SSH > Revoca la clau a GitHub_ (o executa `omarchy security ssh revoke`). Obre la pàgina de GitHub de les teves claus i mostra l'empremta d'aquest ordinador, així pots esborrar la correcta, després sincronitza com al pas 3. Si esborres l'última clau del teu compte de GitHub, la sincronització es nega en lloc de deixar-te fora, així que elimina la seva línia `github:` de `~/.ssh/authorized_keys` a mà.

Si cada clau d'un compte sincronitzat ja té restriccions SSH locals, la sincronització registra l'ID del seu compte de GitHub en un comentari `# omarchy-ssh-sync` a `~/.ssh/authorized_keys`. Elimina aquest comentari per deixar de sincronitzar mentre conserves les teves claus restringides.

GitHub elimina les claus que no s'han fet servir amb ell durant un any. Un ordinador que només inicia sessió als teus altres ordinadors desapareixerà d'aquesta manera, i la sincronització següent li eliminarà l'accés.

## Agent SSH

En un ordinador amb un TPM, Omarchy executa un agent SSH de sèrie: l'agent TPM, que conté la clau d'aquest ordinador. Les altres claus que afegeixes amb `ssh-add` passen a l'agent propi d'OpenSSH darrere seu, així que un agent serveix tots dos, i escrius la frase de pas d'una clau una vegada per inici de sessió.

Si abans vas configurar l'agent gcr antic, Omarchy el va deixar com estava. Tria _Configuració > Seguretat > SSH > Canvia a TPM_ per passar-hi, després tanca la sessió i torna a entrar-hi. Crea la clau d'aquest ordinador, i si `~/.ssh/config` envia ssh a gcr, apunta aquesta línia a l'agent TPM i conserva el fitxer antic com `~/.ssh/config.bak`. Executa `ssh-add path/to/private-key` després de cada inici de sessió per desbloquejar una clau que gcr desbloquejava des del teu clauer.

Si fas servir 1Password per a SSH, la seva línia `IdentityAgent` a `~/.ssh/config` envia ssh més enllà de la clau d'aquest ordinador, i `omarchy security ssh key` ho diu. Elimina aquesta línia per fer servir la clau TPM, o conserva totes dues: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` mostra com deixar que l'agent TPM arribi també a les claus de 1Password.

## El tallafoc

El tallafoc està activat per defecte i bloqueja tot el trànsit entrant, amb algunes excepcions:

| Permès d'entrada | Per què |
| --- | --- |
| Port 53317 | Intercanvi de fitxers amb [LocalSend](https://localsend.org/) |
| DNS multicast (port 5353) | Permet que les impressores i altres dispositius de la teva xarxa es trobin entre ells. També anuncia el nom del teu ordinador allà. |
| Ping, DHCP i detecció UPnP | Les concessions estàndard d'UFW, incloent obtenir una adreça del teu router |
| Consultes DNS des de contenidors Docker | Acceptades només a l'adreça del pont de Docker (172.17.0.1), el resolutor propi de l'ordinador, des dels intervals d'adreces privades que Docker dóna als seus contenidors |

Dues coses més estan tancades que potser esperaries que estiguessin obertes:

- **SSH està desactivat** fins que l'activis mitjançant _Configuració > Seguretat > SSH > Permet inicis de sessió_, que autoritza la teva clau SSH, desactiva els inicis de sessió amb contrasenya i només llavors obre el port 22 (amb limitació de velocitat contra la força bruta). _Atura els inicis de sessió_ al mateix menú el torna a desactivar.
- **Docker no pot obrir ports al món per accident.** Omarchy fa servir la configuració [ufw-docker](https://github.com/chaifeng/ufw-docker) per evitar que els teus contenidors quedin exposats.

## D'on prové el teu programari

Per defecte, Omarchy només es basa en paquets dels repositoris propis core/extra/multilib d'Arch (els d'Arch Linux ARM en màquines ARM) i el seu propi Omarchy Package Repository. Els instal·ladors integrats del navegador i de l'editor també fan servir aquests repositoris. Encara pots instal·lar programari des de l'AUR mitjançant _Instal·la > AUR_.

La infraestructura de distribució d'Omarchy (les ISO, els paquets d'Omarchy, el mirall d'Arch) està allotjada a la CDN de Cloudflare, darrere de la seva protecció contra DDoS, que la manté disponible. Tot està signat, consulta [claus de signatura](#signing-keys).

## Cedir una màquina que ja has fet servir

Si cedeixes la teva màquina a algú altre, no l'has de reinstal·lar. Executa _Elimina > Restabliment de fàbrica_ al menú d'Omarchy, escriu `reset` per confirmar, introdueix la contrasenya de xifratge de la unitat si te la demana, i reinicia.

Això esborra cada compte d'usuari i tot el que hi ha a `/home`, descarta tots els paquets i canvis de sistema que has fet des de la instal·lació, i neteja la identitat de la màquina: connexions de xarxa, claus d'amfitrió i tot. El que torna a arrencar és l'assistent de configuració de la primera arrencada, a punt perquè el seu nou propietari introdueixi el seu nom i una contrasenya, que també desbloqueja la unitat si està xifrada.

Tres coses que has de saber abans:

- Funciona restaurant la [instantània](48-system-snapshots.md) de referència que fa l'instal·lador, així que només està disponible en màquines instal·lades des de la ISO d'Omarchy.
- El restabliment de fàbrica no és un esborrat segur. En una unitat no xifrada elimina els teus fitxers, i en una de xifrada canvia la contrasenya sense tornar a xifrar el que hi havia. Si les dades eren sensibles, fes servir el procediment d'esborrat segur del fabricant de la unitat abans de reinstal·lar i cedir la màquina.
- Si vas activar Secure Boot, [desactiva'l](#turn-off-secure-boot) abans del restabliment. Una màquina que es va moure a systemd-boot per a Secure Boot torna al seu carregador d'arrencada original, així que el seu nou propietari configura Secure Boot des del principi.

## Claus de signatura

Cada ISO i paquet d'Omarchy està signat, així pots comprovar que el que has descarregat és el que Omarchy ha publicat. La clau pública per a totes les signatures d'ISO i paquets del repositori d'Omarchy és `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifica a openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). El paquet `omarchy/omarchy-keyring` també la conté, i és com qualsevol canvi futur de clau arriba a la teva màquina.

Pots trobar la signatura de qualsevol versió d'ISO afegint `.sig` a la seva URL, com `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Les ISO de l'edició de la Xina comencen amb `omarchy-cn` en canvi, com `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot fa que el teu ordinador comprovi que el carregador d'arrencada (el petit programa que inicia Omarchy) i el kernel estan signats abans d'iniciar-los, així que res manipulat es pot carregar a l'arrencada. No el necessites per a l'ús quotidià, però alguns jocs sí, com [Fortnite](23-gaming.md#fortnite).

Funciona en la majoria de PC Intel i AMD, i en màquines UEFI ARM64 amb TPM 2.0, ARM SMMU i el kernel ARM64 signat (`linux-omarchy-efi-signed`, com els portàtils Snapdragon admesos). No està disponible en Mac, la Raspberry Pi, la Steam Deck ni en màquines ARM sense TPM 2.0 o gestió de claus UEFI Secure Boot.

La manera més fàcil de configurar-lo és _Configuració > Seguretat > Secure Boot_ al menú d'Omarchy (`Super + Space`), que et guia per la configuració i es reobre després de cada reinici. Si aquest element del menú no hi és, Secure Boot no està disponible en aquesta instal·lació. Els passos de sota són el mateix fet a mà. En plaques MSI, consulta també el preajust del firmware al pas 4 de [Activa Secure Boot](#turn-on-secure-boot).

Diversos passos passen a la configuració UEFI, la pantalla de configuració del firmware que abans s'anomenava la BIOS. `systemctl reboot --firmware-setup` reinicia directament allà.

### Abans de començar

Sap a què renuncies:

- La hibernació no funciona mentre Secure Boot està activat.
- Algunes instantànies més antigues no es poden restaurar.

Després comprova cadascun d'aquests punts:

- **Windows amb BitLocker?** [Suspèn BitLocker](#windows-and-bitlocker) abans de canviar res a la teva configuració UEFI.
- **Estàs al dia?** Executa `omarchy update` i reinicia si t'ho demana.
- **TPM 2.0 i IOMMU activats?** A la teva configuració UEFI, activa **TPM 2.0**, el xip de seguretat del teu ordinador (sovint anomenat Intel PTT o AMD fTPM), i **IOMMU**, que delimita el que els dispositius poden assolir a la memòria (Intel VT-d o AMD-Vi).
- **Pots esborrar les claus de Secure Boot?** La teva configuració UEFI t'ho ha de permetre. Alguns portàtils, com molts Razer Blades, no ho permeten, i encara no poden fer servir Secure Boot.
- **Encara estàs en Limine amb un disc MBR?** Abans que Omarchy pugui canviar a systemd-boot per a Secure Boot, el disc que conté la teva partició de sistema EFI ha de fer servir GPT. El canvi s'atura abans de fer canvis si troba MBR (`dos`).
- **Quin carregador d'arrencada?** Executa `omarchy boot backend`. Si diu `limine`, has de fer servir el menú en lloc dels passos de sota, perquè primer mou el teu ordinador a systemd-boot, el carregador d'arrencada que Secure Boot necessita. Això requereix dos reinicis i no es pot desfer. El moviment elimina les teves instantànies més antigues, i Windows pot desaparèixer del menú d'arrencada, així que assegura't que el menú d'arrencada propi del teu ordinador pot iniciar Windows abans de començar.

### Activa Secure Boot

1. Comprova si el teu ordinador està a punt.

   ```bash
   sudo omarchy boot secure --check
   ```

   Si no imprimeix res, estàs a punt. Si informa d'un problema, soluciona'l (consulta [Resolució de problemes](#troubleshooting)) i executa la comprovació un altre cop.

2. Si ja has configurat Omarchy Secure Boot i has conservat les seves claus, o gestiones les teves claus amb `sbctl`, salta al pas 3. Si depens d'altres claus personalitzades de Secure Boot, atura't aquí i consulta amb qui gestioni aquestes claus. Canviar-les pot impedir que un altre sistema operatiu arrenqui. Altrament, reinicia a la teva configuració UEFI amb `systemctl reboot --firmware-setup` i segueix els passos per al teu firmware de sota per entrar a Setup Mode. Desa els canvis finals i arrenca Omarchy.

3. De tornada a Omarchy, inscriu les claus de Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   En el Snapdragon X2 HP OmniBook Ultra 14, reinicia directament a la configuració UEFI amb `systemctl reboot --firmware-setup` i estableix **Secure Boot** a **Enabled** abans d'arrencar Omarchy. En la primera arrencada immediatament després de **Clear All Secure Boot Keys**, el firmware d'HP pot esborrar les claus acabades d'inscriure una vegada (fins i tot en entrar directament a UEFI); si UEFI encara mostra **Platform Key: Not Enrolled**, surt sense desar, torna a inscriure-les una vegada més, després activa **Secure Boot** a UEFI. En altres models, reinicia normalment.

4. La majoria d'ordinadors activen Secure Boot per si sols després d'això. Si el teu no ho fa, activa'l a la teva configuració UEFI. En plaques ASUS, estableix també **OS Type** a **Windows UEFI Mode**.

   En plaques MSI, si la teva configuració UEFI té una opció **Secure Boot Preset**, assegura't que estigui establerta a **Maximum Security**, fins i tot si Secure Boot s'ha activat automàticament. Fes això abans de reprendre BitLocker si el vas suspendre. El preajust **Hardware/OS Compatibility** pot permetre components d'arrencada que no superen les comprovacions de signatura.

5. Comprova que funciona. Cada línia ha de dir `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Si vas suspendre BitLocker, arrenca a Windows i [torna a activar-lo](#windows-and-bitlocker).

### Esborrar les claus de Secure Boot

Fes servir els passos per al teu firmware per entrar a Setup Mode. En altres marques, tria l'opció que esborra **totes** les claus de Secure Boot. Tria **Restore Factory Keys** només quan aquests passos ho indiquin. Evita **Reset All Keys** i **Reset BIOS Defaults**. Els noms dels menús varien entre models, així que consulta el manual del teu ordinador si no trobes l'opció.

| Marca | On trobar-ho |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: activa **Custom Mode**, després **Delete All Keys**. Deixa Custom Mode activat. En models amb un menú _Security_ d'InsydeH2O (com l'XPS 13 DX13260), estableix **Secure Boot** a **Enabled**, **Select Secure Mode** a **Audit Mode**, després a _Expert Key Management_ activa **Custom Mode** i estableix **Delete all Keys** a **YES**; accepta qualsevol codi de confirmació que es mostri en reiniciar. Consulta [Resolució de problemes](#troubleshooting). Si la pantalla es queda negra a l'inici després en un escriptori amb una targeta gràfica, connecta el monitor a la placa base en canvi. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. En alguns models, **Reset to Setup Mode** no les esborra totes. |
| **ASUS** | _Boot > Secure Boot_: estableix **Secure Boot Mode** a **Custom**, després _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: estableix **Secure Boot Mode** a **Custom**, desactiva **Provision Factory Default Keys**, després _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: estableix **Secure Boot Mode** a **Custom**, després _Key Management > Reset to Setup Mode_. Respon no si ofereix **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: estableix **Secure Boot Mode** a **Custom**, després _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (o _Boot Options_ en OmniBook): **Clear All Secure Boot Keys**, després confirma quan reiniciïs. |
| **Framework** | _Security > Secure Boot > PK Options_: elimina només la **Platform Key (PK)**. Deixa **Enforce Secure Boot** com està mentre elimines la PK. Evita **Erase all Secure Boot Settings**, que pot ocultar l'estat de Secure Boot a Linux en el firmware afectat. Si ja has esborrat les claus, desactiva **Enforce Secure Boot**, tria **Restore Secure Boot to Factory Settings**, després desa i arrenca Omarchy una vegada. Torna al firmware per eliminar la PK i deixa **Enforce Secure Boot** desactivat fins que Omarchy inscrigui les seves claus. Després d'inscriure-les i reiniciar, torna a activar **Enforce Secure Boot** a UEFI si Secure Boot roman desactivat. |

### Windows i BitLocker

BitLocker és el xifratge de disc de Windows, i pot demanar la seva clau de recuperació quan canvia la configuració d'arrencada. Així que si també fas servir Windows amb BitLocker, suspèn-lo mentre configures Secure Boot. (Suspendre'l és suficient aquí. Instal·lar Omarchy al costat de Windows és diferent: per això, BitLocker ha d'estar [completament desactivat](04-dual-boot-install.md#bitlocker).)

Primer, desa la teva clau de recuperació de 48 dígits en algun lloc que no sigui aquest ordinador. Després, abans de canviar cap configuració UEFI, obre un terminal com a administrador a Windows i executa:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quan estiguis a punt per tornar a activar BitLocker, inicia Windows des del menú d'arrencada propi del teu ordinador i executa això en un terminal d'administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desactiva Secure Boot

1. Si fas servir Windows amb BitLocker, [suspèn-lo](#windows-and-bitlocker) primer.
2. Reinicia a la teva configuració UEFI amb `systemctl reboot --firmware-setup` i estableix **Secure Boot** a **Disabled**.
3. De tornada a Omarchy, executa:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Si vas suspendre BitLocker, arrenca a Windows i [torna a activar-lo](#windows-and-bitlocker).

### Resolució de problemes

| Problema | Solució |
|---|---|
| La comprovació esmenta mòduls DKMS | Els mòduls DKMS són controladors que el teu ordinador ha construït ell mateix, i Secure Boot no els pot carregar. Elimina el paquet `-dkms` que nomena i la seva carpeta romanent a `/var/lib/dkms`, o substitueix-lo per la versió signada d'Omarchy, com `linux-omarchy-nvidia-open` per a `nvidia-open-dkms`. Per a comandaments Xbox, executa `omarchy install gaming xbox-controllers`. Els controladors signats necessiten que `linux-omarchy` sigui el teu únic kernel, i que no estigui retingut de les actualitzacions. |
| Falta TPM 2.0 | Activa **TPM 2.0** (Intel PTT o AMD fTPM) a la teva configuració UEFI. Si hi ha una configuració de banc PCR, tria **SHA-256**. |
| IOMMU no està disponible | Activa **Intel VT-d** o **AMD-Vi** a la teva configuració UEFI. |
| `iommu.passthrough=0 missing or overridden` | Executa `sudo omarchy boot rebuild` i reinicia. |
| Un error de clau `immutable` durant la inscripció | Una clau de firmware existent pot estar bloquejant la inscripció. Si estàs configurant amb claus noves, segueix les [instruccions per al teu firmware](#clearing-secure-boot-keys) per entrar a Setup Mode. |
| La configuració continua demanant-te que esborris les claus, o la UEFI només ofereix **Audit Mode** | En el firmware Dell afectat, esborra totes les claus de Secure Boot i selecciona **Audit Mode** a UEFI. En el firmware InsydeH2O de l'XPS 13 DX13260 (pestanya _Security_), estableix **Secure Boot** a **Enabled**, **Select Secure Mode** a **Audit Mode**, després a _Expert Key Management_ estableix **Custom Mode** a **Enabled** i **Delete all Keys** a **YES**, i accepta el codi de confirmació que es mostra en reiniciar. L'aplicació de Secure Boot roman desactivada mentre el firmware està en Audit Mode. Arrenca Omarchy i obre _Configuració > Seguretat > Secure Boot_. Tria **Re-enroll Secure Boot keys** si s'ofereix, després confirma **Enable Secure Boot now?** i segueix les instruccions de reinici de l'assistent. |
| `SecureBoot=0` després de reiniciar | Activa **Secure Boot** a la teva configuració UEFI. En plaques ASUS, estableix també **OS Type** a **Windows UEFI Mode**. |
| Un error `extra signature` | Una altra eina, com `sbctl sign`, ha tornat a signar els fitxers d'arrencada d'Omarchy. Executa `sudo omarchy boot secure status` i fes servir `sudo sbctl remove-file <path>` per a cada ruta llistada a la línia `sbctl tracking`. Si l'error nomena el kernel, reinstal·la'l amb `sudo pacman -S linux-omarchy`. Si nomena el carregador, executa `sudo pacman -S systemd-boot-omarchy-signed`. Després executa `sudo omarchy boot rebuild`. No facis servir `sbctl sign` en els fitxers d'Omarchy. |
| El restabliment de fàbrica o la restauració d'instantània es nega a executar-se | [Desactiva Secure Boot](#turn-off-secure-boot) primer. |
