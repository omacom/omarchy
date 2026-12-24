# Seguretat

Omarchy es pren la seguretat molt seriosament. Això vol ser un sistema operatiu que puguis fer servir per fer _Treball Real_ al _Món Real_, on perdre un portàtil no pot comportar una emergència de seguretat. De sèrie, sense que hagis de configurar res:

- **La ISO actual d'Omarchy xifra el teu sistema i els teus fitxers.** Fa servir LUKS, el xifratge de disc estàndard de Linux. La contrasenya del disc protegeix els teus fitxers si perds l'ordinador o te'l roben. Les instal·lacions més antigues poden haver-se configurat sense xifratge.
- **El tallafoc està activat.** Tot el trànsit entrant està bloquejat excepte el poc que necessita una xarxa domèstica. Consulta [el tallafoc](#the-firewall).
- **Les correccions de seguretat arriben ràpid.** Arch, la distribució en què es basa Omarchy, és una distribució rolling, de manera que una correcció per a qualsevol vulnerabilitat està disponible tan bon punt es paquetitza. Executa `omarchy update` i ja la tens.
- **El teu programari prové d'una llista curta de fonts.** Consulta [d'on prové el teu programari](#where-your-software-comes-from).

La resta d'aquest capítol és el que pots canviar: les teves contrasenyes, quan la màquina les demana, com cedir una màquina, i Secure Boot. Per a l'inici de sessió amb empremta dactilar i FIDO2, consulta [autenticació per maquinari](38-hardware-authentication.md).

## Canviar les teves contrasenyes

Una instal·lació xifrada té dues contrasenyes: una desbloqueja el disc a l'arrencada, l'altra és per a l'inici de sessió i `sudo`. La configuració inicial fa que siguin la mateixa, i _Update > Password_ al menú d'Omarchy (`Super + Space`) canvia totes dues alhora, de manera que continuen sent la mateixa. Demana la contrasenya actual del disc, després la nova, canvia la del disc, i després estableix la teva contrasenya d'inici de sessió perquè hi coincideixi.

- En una màquina sense xifratge de disc, només canvia la teva contrasenya d'inici de sessió.
- Si un canvi s'interromp, torna a executar _Update > Password_. Demana la contrasenya que desbloqueja el disc ara, acaba el canvi, i hi estableix la teva contrasenya d'inici de sessió.
- Per canviar la contrasenya d'un altre disc xifrat, executa `omarchy drive password` en un terminal.

## sudo sense contrasenya

De vegades vols que `sudo` deixi de demanar-la, molt sovint quan un agent d'IA està fent una llarga tirada de treball de sistema per tu. _Setup > Security > Passwordless Sudo_ ho activa, i es manté activat, també entre reinicis, fins que ho desactivis. Una icona d'avís vermella se situa al costat dels altres indicadors a la barra superior durant tot el temps. Fes-hi clic, o torna a executar l'ordre, per desactivar sudo sense contrasenya. Des d'un terminal, és `omarchy security passwordless sudo`.

Si l'ordre informa d'un error d'autorització o de neteja, resol-lo abans de tornar-ho a provar: un error no vol dir que sudo sense contrasenya estigui desactivat.

Sigues lúcid amb això: mentre està activat, qualsevol cosa que s'executi com el teu usuari pot fer qualsevol cosa com a root sense que se li demani. Aquest és tot el sentit, i també tot el risc.

## Inici de sessió sense contrasenya

Algunes màquines han d'arrencar sense ningú allà per escriure la contrasenya del disc: una màquina remota, un servidor domèstic, o una que has cedit a un agent. _Setup > Security > Passwordless Login_ posa una clau que desbloqueja el disc a la imatge d'arrencada, de manera que la màquina arrenca directament al teu escriptori. En despertar del repòs tampoc et demana la contrasenya. Es manté activat, amb una icona d'avís vermella a la barra superior, fins que facis clic en aquesta icona o l'executis de nou per desactivar-lo, cosa que elimina la clau del disc.

Mentre està activat, el xifratge ja no protegeix la màquina contra algú que se l'endugui: la clau viatja amb ella. Activa'l només durant el temps que el necessitis. (Per a instal·lacions desateses d'aquestes màquines, consulta [instal·lacions desateses](06-unattended-installs.md).)

## Claus SSH

Cada ordinador amb un TPM, el xip de seguretat integrat a la majoria de portàtils des del 2016, pot tenir una clau SSH pròpia, vinculada a aquest xip. Mai es copia res secret entre els teus ordinadors, i perdre un portàtil vol dir eliminar una clau. Executa `omarchy security ssh key` per veure la clau pública d'aquest ordinador. La primera vegada, en crea una.

La clau funciona sense frase de pas ni cap sol·licitud, i el seu fitxer és inútil en qualsevol altra màquina, de manera que no es pot copiar i fer servir en un altre lloc. Un programa que s'executi com tu en aquest ordinador encara la pot fer servir mentre s'executa. Les claus TPM són ECDSA, no Ed25519, cosa que tant GitHub com OpenSSH accepten.

Un ordinador sense TPM, com un Mac amb Apple Silicon, no rep cap clau d'Omarchy. Porta la teva, amb una frase de pas.

Per fer servir la clau entre els teus ordinadors, inicia sessió amb `gh auth login` per mostrar Publish i Revoke al menú SSH.

1. Tria _Setup > Security > SSH > Publish SSH Key to GitHub_ a cada ordinador, o executa `omarchy security ssh publish`. Crea la clau si encara no n'hi ha cap, la copia, i obre la pàgina de GitHub per afegir-la. Posa-li el nom de l'ordinador com a títol, perquè puguis distingir-los. Això també és el que et permet fer `git push` per SSH.
2. En un ordinador on vulguis iniciar sessió, tria _Setup > Security > SSH > Allow SSH Logins_ i tria agafar les teves claus de GitHub.
3. Quan afegeixis o retiris un ordinador, tria _Setup > Security > SSH > Sync SSH Keys from GitHub_ (o executa `omarchy security ssh sync`) als ordinadors on inicies sessió. Afegeix les claus publicades des de llavors i elimina les que has suprimit de GitHub. Les claus que has afegit a mà es deixen com estan. Cada compte està fixat al seu ID de compte de GitHub, de manera que si mai algú altre s'apodera del teu nom d'usuari, la sincronització s'hi nega en lloc de deixar entrar les seves claus. Després de canviar el nom del teu propi compte, sincronitza el nom nou.

Per retirar un ordinador, o tallar l'accés a un que has perdut, tria _Setup > Security > SSH > Revoke SSH Key on GitHub_ (o executa `omarchy security ssh revoke`). Obre la pàgina de GitHub de les teves claus i mostra l'empremta d'aquest ordinador, perquè puguis suprimit la correcta, i després sincronitza com al pas 3. Si suprimeixes l'última clau del teu compte de GitHub, la sincronització s'hi nega en lloc de deixar-te fora, així que elimina la seva línia `github:` de `~/.ssh/authorized_keys` a mà.

Si cada clau d'un compte sincronitzat ja té restriccions SSH locals, la sincronització registra el seu ID de compte de GitHub en un comentari `# omarchy-ssh-sync` a `~/.ssh/authorized_keys`. Elimina aquest comentari per deixar de sincronitzar mantenint les teves claus restringides.

GitHub elimina les claus que no s'han fet servir amb ell durant un any. Un ordinador que només inicia sessió als teus altres ordinadors desapareixerà d'aquesta manera, i la pròxima sincronització n'eliminarà l'accés.

## Agent SSH

En un ordinador amb un TPM, Omarchy executa un agent SSH de sèrie: l'agent TPM, que custodia la clau d'aquest ordinador. Les altres claus que afegeixes amb `ssh-add` van a l'agent propi d'OpenSSH darrere seu, de manera que un sol agent serveix per a tots dos, i escrius la frase de pas d'una clau un cop per inici de sessió.

Si abans vas configurar l'agent gcr antic, Omarchy el va deixar com estava. Tria _Setup > Security > SSH > Switch SSH to TPM_ per passar-hi, i després tanca la sessió i torna a iniciar-la. Crea la clau d'aquest ordinador, i si `~/.ssh/config` envia ssh a gcr, apunta aquesta línia a l'agent TPM i conserva el fitxer antic com a `~/.ssh/config.bak`. Executa `ssh-add path/to/private-key` després de cada inici de sessió per desbloquejar una clau que gcr desbloquejava des del teu clauer.

Si fas servir 1Password per a SSH, la seva línia `IdentityAgent` a `~/.ssh/config` envia ssh més enllà de la clau d'aquest ordinador, i `omarchy security ssh key` t'ho diu. Elimina aquesta línia per fer servir la clau TPM, o conserva totes dues: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` mostra com deixar que l'agent TPM arribi també a les claus de 1Password.

## El tallafoc

El tallafoc està activat per defecte i bloqueja tot el trànsit entrant, amb algunes excepcions:

| Permès d'entrada | Per què |
| --- | --- |
| Port 53317 | Compartició de fitxers de [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Permet que impressores i altres dispositius de la teva xarxa es trobin entre ells. També hi anuncia el nom del teu ordinador. |
| Ping, DHCP, i descoberta UPnP | Els permisos estàndard d'UFW, inclòs obtenir una adreça del teu router |
| Consultes DNS de contenidors Docker | S'accepten només a l'adreça del pont de Docker (172.17.0.1), el resolutor propi de l'ordinador, des dels rangs d'adreces privades que Docker assigna als seus contenidors |

Dues coses més estan tancades que potser esperaries que estiguessin obertes:

- **SSH està desactivat** fins que l'activis mitjançant _Setup > Security > SSH > Allow SSH Logins_, que autoritza la teva clau SSH, desactiva els inicis de sessió amb contrasenya, i només llavors obre el port 22 (amb límit de velocitat contra la força bruta). _Stop SSH Logins_ en el mateix menú el torna a desactivar.
- **Docker no pot obrir ports al món per accident.** Omarchy fa servir la configuració [ufw-docker](https://github.com/chaifeng/ufw-docker) per evitar que els teus contenidors quedin exposats.

## D'on prové el teu programari

Per defecte, Omarchy només es basa en paquets dels repositoris propis core/extra/multilib d'Arch (els d'Arch Linux ARM a les màquines ARM) i del seu propi Omarchy Package Repository. Pots instal·lar programari de l'AUR, però la instal·lació base no ho fa. Només unes quantes instal·lacions opcionals, com els navegadors de tercers, provenen de l'AUR.

La infraestructura de distribució d'Omarchy (les ISO, els paquets d'Omarchy, el mirall d'Arch) està allotjada a la CDN de Cloudflare, darrere de la seva protecció contra DDoS, que la manté disponible. Tot està signat, consulta [claus de signatura](#signing-keys).

## Cedir una màquina que ja has fet servir

Si cedeixes la teva màquina a algú altre, no cal que la reinstal·lis. Executa _Remove > Factory Reset_ al menú d'Omarchy, escriu `reset` per confirmar, introdueix la teva contrasenya de xifratge del disc si te la demana, i reinicia.

Això esborra cada compte d'usuari i tot el que hi ha a `/home`, llença tots els paquets i canvis del sistema que has fet des de la instal·lació, i neteja la identitat de la màquina: connexions de xarxa, claus de host, i tot. El que torna a aparèixer és l'assistent de configuració de la primera arrencada, preparat perquè el seu nou propietari introdueixi el seu propi nom i una contrasenya, que també desbloqueja el disc si està xifrat.

Tres coses que has de saber abans:

- Funciona restaurant la [instantània](48-system-snapshots.md) de referència que fa l'instal·lador, de manera que només està disponible en màquines instal·lades des de la ISO d'Omarchy.
- El restabliment de fàbrica no és un esborrat segur. En un disc sense xifrar suprimeix els teus fitxers, i en un de xifrat canvia la contrasenya sense tornar a xifrar el que hi havia. Si les dades eren confidencials, fes servir el procediment d'esborrat segur del fabricant del disc abans de reinstal·lar i cedir la màquina.
- Si vas activar Secure Boot, [desactiva'l](#turn-off-secure-boot) abans del restabliment. Una màquina que es va passar a systemd-boot per a Secure Boot torna al seu carregador d'arrencada original, de manera que el seu pròxim propietari configura Secure Boot des del principi.

## Claus de signatura

Cada ISO i paquet d'Omarchy està signat, de manera que pots comprovar que el que has baixat és el que Omarchy va publicar. La clau pública per a totes les signatures de les ISO i els paquets del repositori d'Omarchy és `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifica-ho a openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). El paquet `omarchy/omarchy-keyring` també la conté, i és com qualsevol canvi futur de clau arriba a la teva màquina.

Pots trobar la signatura de qualsevol versió ISO afegint `.sig` a la seva URL, com `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Les ISO de l'edició de la Xina comencen amb `omarchy-cn` en lloc d'això, com `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot fa que el teu ordinador comprovi que el carregador d'arrencada (el petit programa que inicia Omarchy) i el kernel estan signats abans d'iniciar-los, de manera que res manipulat no es pot carregar a l'arrencada. No el necessites per a l'ús quotidià, però alguns jocs sí, com [Fortnite](23-gaming.md#fortnite).

Funciona a la majoria de PC Intel i AMD, i en màquines UEFI ARM64 amb TPM 2.0, ARM SMMU, i el kernel ARM64 signat (`linux-omarchy-efi-signed`, com els portàtils Snapdragon compatibles). No està disponible als Mac, la Raspberry Pi, la Steam Deck, l'HP ZBook Ultra G3a 16, ni en màquines ARM sense TPM 2.0 ni gestió de claus UEFI Secure Boot. El ZBook necessita una solució alternativa per al repòs que entra en conflicte amb Secure Boot.

La manera més fàcil de configurar-lo és _Setup > Security > Secure Boot_ al menú d'Omarchy (`Super + Space`), que et guia per la configuració i es reobre després de cada reinici. Si aquest element de menú no hi és, Secure Boot no està disponible en aquesta instal·lació. Els passos de sota són el mateix fet a mà. En plaques MSI, comprova també la configuració predefinida del firmware al pas 4 d'[Activar Secure Boot](#turn-on-secure-boot).

Diversos passos passen a la teva configuració UEFI, la pantalla de configuració del firmware que abans s'anomenava BIOS. `systemctl reboot --firmware-setup` reinicia directament allà.

### Abans de començar

Sàpigues a què renuncies:

- La hibernació no funciona mentre Secure Boot està activat.
- Algunes instantànies més antigues no es poden restaurar.

Després comprova cadascun d'aquests punts:

- **Windows amb BitLocker?** [Suspèn BitLocker](#windows-and-bitlocker) abans de canviar res a la teva configuració UEFI.
- **Estàs al dia?** Executa `omarchy update` i reinicia si t'ho demana.
- **TPM 2.0 i IOMMU activats?** A la teva configuració UEFI, activa **TPM 2.0**, el xip de seguretat del teu ordinador (sovint anomenat Intel PTT o AMD fTPM), i **IOMMU**, que delimita a què poden arribar els dispositius en memòria (Intel VT-d o AMD-Vi).
- **Pots esborrar les claus de Secure Boot?** La teva configuració UEFI t'ho ha de permetre. Alguns portàtils, com molts Razer Blades, no ho permeten, i encara no poden fer servir Secure Boot.
- **Encara estàs amb Limine en un disc MBR?** Abans que Omarchy pugui passar a systemd-boot per a Secure Boot, el disc que conté la teva partició del sistema EFI ha de fer servir GPT. El canvi s'atura abans de fer modificacions si troba MBR (`dos`).
- **Quin carregador d'arrencada?** Executa `omarchy boot backend`. Si diu `limine`, has de fer servir el menú en lloc dels passos de sota, perquè primer passa el teu ordinador a systemd-boot, el carregador d'arrencada que Secure Boot necessita. Això requereix dos reinicis i no es pot desfer. El canvi suprimeix les teves instantànies més antigues, i Windows pot desaparèixer del menú d'arrencada, així que assegura't que el menú d'arrencada propi del teu ordinador pot iniciar Windows abans de començar.

### Activar Secure Boot

1. Comprova si el teu ordinador està preparat.

   ```bash
   sudo omarchy boot secure --check
   ```

   Si no imprimeix res, estàs preparat. Si informa d'un problema, soluciona'l (consulta [Resolució de problemes](#troubleshooting)) i torna a executar la comprovació.

2. Si ja has configurat Omarchy Secure Boot i has conservat les seves claus, o gestiones les teves claus amb `sbctl`, salta al pas 3. Si depens d'altres claus de Secure Boot personalitzades, atura't aquí i consulta-ho amb qui gestioni aquestes claus. Esborrar-les pot impedir que un altre sistema operatiu arrenqui. En cas contrari, reinicia a la teva configuració UEFI amb `systemctl reboot --firmware-setup`, esborra totes les claus de Secure Boot com es mostra a la taula de sota, i després desa i surt.

3. De tornada a Omarchy, inscriu les claus de Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Al Snapdragon X2 HP OmniBook Ultra 14, reinicia directament a la configuració UEFI amb `systemctl reboot --firmware-setup` i estableix **Secure Boot** a **Enabled** abans d'arrencar Omarchy. A la primera arrencada immediatament després de **Clear All Secure Boot Keys**, el firmware d'HP pot esborrar un cop les claus acabades d'inscriure (fins i tot en entrar directament a UEFI); si UEFI encara mostra **Platform Key: Not Enrolled**, surt sense desar, torna a inscriure-les un cop més, i després activa **Secure Boot** a UEFI. En altres models, reinicia normalment.

4. La majoria d'ordinadors activen Secure Boot per si sols després d'això. Si el teu no ho fa, activa'l a la teva configuració UEFI. En plaques ASUS, estableix també **OS Type** a **Windows UEFI Mode**.

   En plaques MSI, si la teva configuració UEFI té una opció **Secure Boot Preset**, assegura't que està establerta a **Maximum Security**, fins i tot si Secure Boot es va activar automàticament. Fes-ho abans de reprendre BitLocker si el vas suspendre. La configuració predefinida **Hardware/OS Compatibility** pot permetre components d'arrencada que no superen les comprovacions de signatura.

5. Comprova que funciona. Cada línia hauria de dir `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Si vas suspendre BitLocker, arrenca a Windows i [torna'l a activar](#windows-and-bitlocker).

### Esborrar les claus de Secure Boot

Tria l'opció que esborra **totes** les claus. No triïs **Restore Factory Keys**, **Reset All Keys**, ni **Reset BIOS Defaults**. Els noms dels menús varien entre models, així que consulta el manual del teu ordinador si no la trobes.

| Marca | On trobar-ho |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: activa **Custom Mode**, i després **Delete All Keys**. Deixa Custom Mode activat. En models amb un menú _Security_ d'InsydeH2O (com l'XPS 13 DX13260), estableix **Secure Boot** a **Enabled**, **Select Secure Mode** a **Audit Mode**, i després a _Expert Key Management_ activa **Custom Mode** i estableix **Delete all Keys** a **YES**; accepta qualsevol codi de confirmació que es mostri en reiniciar. Consulta [Resolució de problemes](#troubleshooting). Si la pantalla es queda negra a l'inici després en un escriptori amb una targeta gràfica, connecta el monitor a la placa base en lloc d'això. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. En alguns models, **Reset to Setup Mode** no les esborra totes. |
| **ASUS** | _Boot > Secure Boot_: estableix **Secure Boot Mode** a **Custom**, i després _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: estableix **Secure Boot Mode** a **Custom**, desactiva **Provision Factory Default Keys**, i després _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: estableix **Secure Boot Mode** a **Custom**, i després _Key Management > Reset to Setup Mode_. Respon no si t'ofereix **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: estableix **Secure Boot Mode** a **Custom**, i després _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (o _Boot Options_ a OmniBook): **Clear All Secure Boot Keys**, i després confirma quan reiniciïs. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Deixa **Enforce Secure Boot** activat. |

### Windows i BitLocker

BitLocker és el xifratge de disc de Windows, i pot exigir la seva clau de recuperació quan la configuració d'arrencada canvia. Així que si també fas servir Windows amb BitLocker, suspèn-lo mentre configures Secure Boot. (Suspendre'l és suficient aquí. Instal·lar Omarchy al costat de Windows és diferent: per a això, BitLocker ha d'estar [desactivat completament](04-dual-boot-install.md#bitlocker).)

Primer, desa la teva clau de recuperació de 48 dígits en algun lloc que no sigui aquest ordinador. Després, abans de canviar cap configuració UEFI, obre un terminal com a administrador a Windows i executa:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quan estiguis preparat per tornar a activar BitLocker, inicia Windows des del menú d'arrencada propi del teu ordinador i executa això en un terminal d'administrador.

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

4. Si vas suspendre BitLocker, arrenca a Windows i [torna'l a activar](#windows-and-bitlocker).

### Resolució de problemes

| Problema | Solució |
|---|---|
| La comprovació esmenta mòduls DKMS | Els mòduls DKMS són controladors que el teu ordinador ha construït ell mateix, i Secure Boot no els pot carregar. Elimina el paquet `-dkms` que esmenta i la seva carpeta restant a `/var/lib/dkms`, o substitueix-lo per la versió signada d'Omarchy, com `linux-omarchy-nvidia-open` per a `nvidia-open-dkms`. Per a comandaments d'Xbox, executa `omarchy install gaming xbox-controllers`. Els controladors signats necessiten que `linux-omarchy` sigui el teu únic kernel, i que no estigui retingut d'actualitzacions. |
| Falta TPM 2.0 | Activa **TPM 2.0** (Intel PTT o AMD fTPM) a la teva configuració UEFI. Si hi ha una configuració de banc PCR, tria **SHA-256**. |
| IOMMU no està disponible | Activa **Intel VT-d** o **AMD-Vi** a la teva configuració UEFI. |
| `iommu.passthrough=0 missing or overridden` | Executa `sudo omarchy boot rebuild` i reinicia. |
| Un error de clau `immutable` durant la inscripció | El teu firmware pot haver esborrat només una clau. Si estàs configurant amb claus noves, fes servir l'opció que esborra **totes** les claus de Secure Boot. |
| La configuració continua demanant-te que esborris les claus, o UEFI només ofereix **Audit Mode** | En el firmware Dell afectat, esborra totes les claus de Secure Boot i selecciona **Audit Mode** a UEFI. En el firmware InsydeH2O de l'XPS 13 DX13260 (pestanya _Security_), estableix **Secure Boot** a **Enabled**, **Select Secure Mode** a **Audit Mode**, i després a _Expert Key Management_ estableix **Custom Mode** a **Enabled** i **Delete all Keys** a **YES**, i accepta el codi de confirmació que es mostri en reiniciar. L'aplicació de Secure Boot es manté desactivada mentre el firmware està en Audit Mode. Arrenca Omarchy i obre _Setup > Security > Secure Boot_. Tria **Re-enroll Secure Boot keys** si s'ofereix, i després confirma **Enable Secure Boot now?** i segueix les instruccions de reinici de l'assistent. |
| `SecureBoot=0` després de reiniciar | Activa **Secure Boot** a la teva configuració UEFI. En plaques ASUS, estableix també **OS Type** a **Windows UEFI Mode**. |
| Un error `extra signature` | Una altra eina, com `sbctl sign`, ha tornat a signar els fitxers d'arrencada d'Omarchy. Executa `sudo omarchy boot secure status` i fes servir `sudo sbctl remove-file <path>` per a cada ruta llistada a la línia `sbctl tracking`. Si l'error esmenta el kernel, reinstal·la'l amb `sudo pacman -S linux-omarchy`. Si esmenta el carregador, executa `sudo pacman -S systemd-boot-omarchy-signed`. Després executa `sudo omarchy boot rebuild`. No facis servir `sbctl sign` amb els fitxers d'Omarchy. |
| El restabliment de fàbrica o la restauració d'una instantània es nega a executar-se | [Desactiva Secure Boot](#turn-off-secure-boot) primer. |
