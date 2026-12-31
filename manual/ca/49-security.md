# Seguretat

Omarchy es pren la seguretat extremadament seriosament. Això vol ser un sistema operatiu que puguis fer servir per fer _feina de debò_ al _món real_, on perdre un portàtil no pot comportar una emergència de seguretat. De sèrie, sense que hagis de configurar res:

- **La ISO actual d'Omarchy xifra el sistema i els fitxers.** Fa servir LUKS, el xifratge de disc estàndard de Linux. La contrasenya del disc protegeix els teus fitxers si perds l'ordinador o te'l roben. Les instal·lacions més antigues poden haver-se configurat sense xifratge.
- **El tallafoc està activat.** Tot el trànsit entrant està bloquejat, excepte el poc que necessita una xarxa domèstica. Consulta [el tallafoc](#the-firewall).
- **Les correccions de seguretat arriben ràpidament.** Arch, la distribució sobre la qual es basa Omarchy, és una distribució de llançament continu, de manera que una correcció per a qualsevol vulnerabilitat està disponible tan bon punt es paquetitza. Executa `omarchy update` i ja la tens.
- **El programari prové d'una llista curta de fonts.** Consulta [d'on prové el programari](#where-your-software-comes-from).

La resta d'aquest capítol és el que pots canviar: les teves contrasenyes, quan la màquina te les demana, com passar una màquina a algú altre i Secure Boot. Per a l'inici de sessió amb empremta digital i FIDO2, consulta [l'autenticació de maquinari](38-hardware-authentication.md).

## Com canviar les contrasenyes

Una instal·lació xifrada té dues contrasenyes: una desbloqueja la unitat a l'arrencada i l'altra és per a l'inici de sessió i per a `sudo`. La configuració fa que siguin la mateixa, i _Update > Password_ al menú d'Omarchy (`Super + Space`) canvia totes dues alhora, de manera que continuen sent la mateixa. Demana la contrasenya actual de la unitat i després la nova, canvia la de la unitat i després estableix la contrasenya d'inici de sessió perquè hi coincideixi.

- En una màquina sense xifratge de la unitat, només canvia la contrasenya d'inici de sessió.
- Si un canvi s'interromp, executa _Update > Password_ una altra vegada. Demana la contrasenya que desbloqueja la unitat ara, acaba el canvi i hi estableix la contrasenya d'inici de sessió.
- Per canviar la contrasenya d'una altra unitat xifrada, executa `omarchy drive password` en un terminal.

## Sudo sense contrasenya

De vegades vols que `sudo` deixi de demanar la contrasenya, sobretot quan un agent d'IA fa una llarga tirada de feina de sistema per tu. _Setup > Security > Passwordless Sudo_ ho activa, i continua activat, també després de reiniciar, fins que ho desactivis. Una icona d'advertiment, vermella en la majoria de temes, roman al costat dels altres indicadors de la barra superior tot el temps. Fes-hi clic, o executa l'ordre una altra vegada, per desactivar sudo sense contrasenya. Des d'un terminal, és `omarchy security passwordless sudo`.

Si l'ordre informa d'un error d'autorització o de neteja, resol-lo abans de tornar-ho a provar: un error no significa que sudo sense contrasenya estigui desactivat.

Tingues-ho ben clar: mentre està activat, qualsevol cosa que s'executi com el teu usuari pot fer qualsevol cosa com a root sense que se li demani. Aquesta és tota la gràcia, i també és tot el risc.

## Bloqueig de disc

En un ordinador amb un xip de seguretat TPM 2.0, _Setup > Security > Disk Lock_ lliga el disc xifrat a aquest ordinador. Continues escrivint la mateixa contrasenya del disc a l'arrencada, però només funciona juntament amb el xip, de manera que algú que tregui el disc, o el copiï, no el pot obrir només amb la contrasenya. Una instal·lació nova normalment ho activa per si sola quan l'ordinador ho admet, però ho deixa desactivat en un disc xifrat que has preparat tu mateix.

Activar-ho et dona una clau de recuperació, tret que el disc ja en tingui una. Desa-la al gestor de contrasenyes: obre el disc si mai es reinicialitza o es reemplaça el xip. Tria Disk Lock una altra vegada per desactivar-ho, cosa que has de fer abans de moure el disc a un altre ordinador o de reemplaçar la placa base. En un terminal, `omarchy security tpm` fa el mateix.

## Inici de sessió sense contrasenya

Algunes màquines han d'arrencar sense ningú allà per escriure la contrasenya del disc: una màquina remota, un servidor domèstic o una que has lliurat a un agent. _Setup > Security > Passwordless Login_ posa una clau que desbloqueja el disc a la imatge d'arrencada, de manera que la màquina arrenca directament a l'escriptori. Despertar de la suspensió o d'una pantalla inactiva també deixa de demanar-te la contrasenya, de manera que només se't demana quan has bloquejat la pantalla tu mateix. Continua activat, amb una icona d'advertiment a la barra superior, fins que facis clic en aquesta icona o ho executis una altra vegada per desactivar-ho, cosa que elimina la clau del disc.

Mentre està activat, el xifratge ja no protegeix la màquina contra algú que se l'emporti: la clau viatja amb ella. Activa-ho només durant el temps que ho necessitis. (Per a instal·lacions sense intervenció d'aquestes màquines, consulta [les instal·lacions desateses](06-unattended-installs.md).)

## Claus SSH

Tot ordinador amb un TPM, el xip de seguretat integrat en la majoria de portàtils des de 2016, pot tenir una clau SSH pròpia, lligada a aquest xip. Mai no es copia res secret entre els teus ordinadors, i perdre un portàtil significa eliminar una sola clau. Executa `omarchy security ssh key` per veure la clau pública d'aquest ordinador. La primera vegada, en crea una.

La clau funciona sense frase de contrasenya ni cap sol·licitud, i el seu fitxer no serveix en cap altra màquina, de manera que no es pot copiar i fer servir en un altre lloc. Un programa que s'executi com tu en aquest ordinador encara la pot fer servir mentre s'executa. Les claus TPM són ECDSA, no Ed25519, que tant GitHub com OpenSSH accepten.

Un ordinador sense TPM, com un Mac amb Apple Silicon, no rep cap clau d'Omarchy. Porta la teva, amb una frase de contrasenya.

Per fer servir la clau entre els teus ordinadors, inicia sessió amb `gh auth login` per mostrar Publish i Revoke al menú SSH.

1. Tria _Setup > Security > SSH > Publish Key to GitHub_ en cada ordinador, o executa `omarchy security ssh publish`. Crea la clau si encara no n'hi ha una, la copia i obre la pàgina de GitHub per afegir-la. Posa-li com a títol el nom de l'ordinador, perquè puguis distingir-los. Això també és el que et permet fer `git push` per SSH.
2. En un ordinador en el qual vulguis iniciar sessió, tria _Setup > Security > SSH > Allow Logins_ i tria agafar les claus de GitHub.
3. Quan afegeixis o retiris un ordinador, tria _Setup > Security > SSH > Sync Keys from GitHub_ (o executa `omarchy security ssh sync`) en aquells en què inicies sessió. Afegeix les claus publicades des de llavors i elimina les que has suprimit de GitHub. Les claus que has afegit a mà queden com estan. Cada compte està fixat a l'ID del seu compte de GitHub, de manera que si algú altre mai es fa amb el teu nom d'usuari, la sincronització es nega en lloc de deixar entrar les seves claus. Després de canviar el nom del teu propi compte, sincronitza el nom nou.

Per retirar un ordinador, o per tallar l'accés a un que has perdut, tria _Setup > Security > SSH > Revoke Key on GitHub_ (o executa `omarchy security ssh revoke`). Obre la pàgina de GitHub de les teves claus i mostra l'empremta d'aquest ordinador, perquè puguis suprimir la correcta, i després sincronitza com al pas 3. Si suprimeixes l'última clau del teu compte de GitHub, la sincronització es nega en lloc de deixar-te fora, de manera que elimina la seva línia `github:` de `~/.ssh/authorized_keys` a mà.

Si cada clau d'un compte sincronitzat ja té restriccions SSH locals, la sincronització registra l'ID del seu compte de GitHub en un comentari `# omarchy-ssh-sync` a `~/.ssh/authorized_keys`. Elimina aquest comentari per deixar de sincronitzar i alhora conservar les claus restringides.

GitHub elimina les claus que no s'han fet servir amb ell durant un any. Un ordinador que només inicia sessió en els teus altres ordinadors desapareixerà d'aquesta manera, i la sincronització següent n'eliminarà l'accés.

## Agent SSH

En un ordinador amb un TPM, Omarchy executa un agent SSH de sèrie: l'agent TPM, que conté la clau d'aquest ordinador. Les altres claus que afegeixes amb `ssh-add` van a l'agent propi d'OpenSSH darrere seu, de manera que un sol agent serveix totes dues, i escrius la frase de contrasenya d'una clau una vegada per inici de sessió.

Si abans has configurat l'agent gcr antic, Omarchy l'ha deixat com estava. Tria _Setup > Security > SSH > Switch to TPM_ per passar-hi, i després tanca la sessió i torna a iniciar-la. Crea la clau d'aquest ordinador i, si `~/.ssh/config` envia ssh a gcr, apunta aquesta línia a l'agent TPM i conserva el fitxer antic com a `~/.ssh/config.bak`. Executa `ssh-add path/to/private-key` després de cada inici de sessió per desbloquejar una clau que gcr desbloquejava des del teu anell de claus.

Si fas servir 1Password per a SSH, la seva línia `IdentityAgent` a `~/.ssh/config` envia ssh més enllà de la clau d'aquest ordinador, i `omarchy security ssh key` ho diu. Elimina aquesta línia per fer servir la clau TPM, o conserva totes dues: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` mostra com deixar que l'agent TPM arribi també a les claus de 1Password.

## El tallafoc

El tallafoc està activat per defecte i bloqueja tot el trànsit entrant, amb algunes excepcions:

| Entrada permesa | Motiu |
| --- | --- |
| Port 53317 | Ús compartit de fitxers amb [LocalSend](https://localsend.org/) |
| DNS multidifusió (port 5353) | Permet que les impressores i altres dispositius de la teva xarxa es trobin entre si. També hi anuncia el nom del teu ordinador. |
| Ping, DHCP i detecció UPnP | Permisos estàndard d'UFW, inclosa l'obtenció d'una adreça del router |
| Consultes DNS de contenidors Docker | S'accepten només a l'adreça del pont de Docker (172.17.0.1), el resolutor propi de l'ordinador, des dels intervals d'adreces privades que Docker assigna als seus contenidors |

Dues coses més estan bloquejades que potser esperaries que estiguessin obertes:

- **SSH està desactivat** fins que l'activis mitjançant _Setup > Security > SSH > Allow Logins_, que autoritza la teva clau SSH, desactiva els inicis de sessió amb contrasenya i només llavors obre el port 22 (amb limitació de freqüència contra la força bruta). _Stop Logins_ en el mateix menú el torna a desactivar.
- **Docker no pot obrir ports al món per accident.** Omarchy fa servir la configuració [ufw-docker](https://github.com/chaifeng/ufw-docker) per evitar que els contenidors quedin exposats.

## D'on prové el programari

Per defecte, Omarchy només depèn de paquets dels repositoris propis core/extra/multilib d'Arch (els d'Arch Linux ARM en màquines ARM) i del seu propi Omarchy Package Repository. Els instal·ladors integrats del navegador i de l'editor també fan servir aquests repositoris. Encara pots instal·lar programari des de l'AUR mitjançant _Install > AUR_.

La infraestructura de distribució d'Omarchy (les ISO, els paquets d'Omarchy, el mirall d'Arch) està allotjada a la CDN de Cloudflare, darrere de la seva protecció contra DDoS, que la manté disponible. Tot està signat, consulta [les claus de signatura](#signing-keys).

## Passar a algú altre una màquina que ja has fet servir

Si passes la màquina a algú altre, no l'has de reinstal·lar. Executa _Remove > Factory Reset_ al menú d'Omarchy, escriu `reset` per confirmar-ho, introdueix la contrasenya de xifratge de la unitat si se't demana, i reinicia.

Això esborra cada compte d'usuari i tot el que hi ha a `/home`, llença tots els paquets i canvis del sistema que has fet des de la instal·lació, i neteja la identitat de la màquina: connexions de xarxa, claus d'amfitrió i tot. El que torna a arrencar és l'assistent de configuració de la primera arrencada, preparat perquè el nou propietari introdueixi el seu nom i una contrasenya, que també desbloqueja la unitat si està xifrada.

Tres coses que has de saber abans:

- Funciona restaurant la [instantània](48-system-snapshots.md) de referència que fa l'instal·lador, de manera que només està disponible en màquines instal·lades des de la ISO d'Omarchy.
- El restabliment de fàbrica no és un esborrat segur. En una unitat sense xifrar suprimeix els fitxers, i en una de xifrada canvia la contrasenya sense tornar a xifrar el que hi havia. Si les dades eren confidencials, fes servir el procediment d'esborrat segur del fabricant de la unitat abans de reinstal·lar i passar la màquina a algú altre.
- Si has activat Secure Boot, [desactiva'l](#turn-off-secure-boot) abans del restabliment. Una màquina que s'ha mogut a systemd-boot per a Secure Boot torna al seu carregador d'arrencada original, de manera que el propietari següent configura Secure Boot des del principi.

## Claus de signatura

Cada ISO i cada paquet d'Omarchy està signat, de manera que pots comprovar que el que has baixat és el que Omarchy ha publicat. La clau pública per a totes les signatures d'ISO i per als paquets del repositori d'Omarchy és `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifica-la a openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). El paquet `omarchy/omarchy-keyring` també la conté, i és com qualsevol canvi de clau futur arriba a la teva màquina.

Pots trobar la signatura de qualsevol versió d'ISO afegint `.sig` a la seva URL, com `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Les ISO de l'edició de la Xina comencen amb `omarchy-cn`, en canvi, com `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot fa que l'ordinador comprovi que el carregador d'arrencada (el petit programa que inicia Omarchy) i el nucli estan signats abans d'iniciar-los, de manera que res que s'hagi manipulat es pugui carregar a l'arrencada. No el necessites per a l'ús diari, però alguns jocs sí, com [Fortnite](23-gaming.md#fortnite).

Funciona en la majoria de PC amb Intel i AMD, i en màquines UEFI ARM64 amb TPM 2.0, ARM SMMU i el nucli ARM64 signat (`linux-omarchy-efi-signed`, com els portàtils Snapdragon compatibles). No està disponible en Mac, la Raspberry Pi, la Steam Deck ni en màquines ARM sense TPM 2.0 ni gestió de claus de Secure Boot d'UEFI.

La manera més fàcil de configurar-ho és _Setup > Security > Secure Boot_ al menú d'Omarchy (`Super + Space`), que et guia per la configuració i es torna a obrir després de cada reinici. Si aquest element del menú no hi és, Secure Boot no està disponible en aquesta instal·lació. Els passos següents són el mateix fet a mà. En plaques MSI, consulta també el preajust del microprogramari al pas 4 d'[Activar Secure Boot](#turn-on-secure-boot).

Diversos passos es fan a la configuració UEFI, la pantalla de configuració del microprogramari que abans s'anomenava BIOS. `systemctl reboot --firmware-setup` reinicia directament allà.

### Abans de començar

Sapigues a què renuncies:

- La hibernació no funciona mentre Secure Boot està activat.
- Algunes instantànies més antigues no es poden restaurar.

Després comprova cadascuna d'aquestes coses:

- **Windows amb BitLocker?** [Suspèn BitLocker](#windows-and-bitlocker) abans de canviar res a la configuració UEFI.
- **Està actualitzat?** Executa `omarchy update` i reinicia si t'ho demana.
- **TPM 2.0 i IOMMU activats?** A la configuració UEFI, activa **TPM 2.0**, el xip de seguretat de l'ordinador (sovint anomenat Intel PTT o AMD fTPM), i **IOMMU**, que limita el que els dispositius poden assolir a la memòria (Intel VT-d o AMD-Vi).
- **Pots esborrar les claus de Secure Boot?** La configuració UEFI t'ho ha de permetre. Alguns portàtils, com molts Razer Blades, no ho permeten, i encara no poden fer servir Secure Boot.
- **Continues a Limine amb un disc MBR?** Abans que Omarchy pugui canviar a systemd-boot per a Secure Boot, el disc que conté la partició del sistema EFI ha de fer servir GPT. El canvi s'atura abans de fer cap modificació si troba MBR (`dos`).
- **Quin carregador d'arrencada?** Executa `omarchy boot backend`. Si diu `limine`, has de fer servir el menú en lloc dels passos següents, perquè primer mou l'ordinador a systemd-boot, el carregador d'arrencada que Secure Boot necessita. Això requereix dos reinicis i no es pot desfer. El canvi suprimeix les instantànies més antigues, i Windows pot desaparèixer del menú d'arrencada, de manera que assegura't que el menú d'arrencada propi de l'ordinador pot iniciar Windows abans de començar.

### Activar Secure Boot

1. Comprova si l'ordinador està preparat.

   ```bash
   sudo omarchy boot secure --check
   ```

   Si no imprimeix res, estàs preparat. Si informa d'un problema, soluciona'l (consulta [Resolució de problemes](#troubleshooting)) i executa la comprovació una altra vegada.

2. Si ja has configurat Omarchy Secure Boot i has conservat les seves claus, o gestiones les claus amb `sbctl`, salta al pas 3. Si depens d'altres claus personalitzades de Secure Boot, atura't aquí i consulta-ho amb qui gestioni aquestes claus. Canviar-les pot impedir que un altre sistema operatiu arrenqui. Si no, reinicia a la configuració UEFI amb `systemctl reboot --firmware-setup` i segueix els passos següents per al teu microprogramari per entrar a Setup Mode. Desa els canvis finals i arrenca Omarchy.

3. De tornada a Omarchy, inscriu les claus de Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   En el Snapdragon X2 HP OmniBook Ultra 14, reinicia directament a la configuració UEFI amb `systemctl reboot --firmware-setup` i estableix **Secure Boot** a **Enabled** abans d'arrencar Omarchy. En la primera arrencada immediatament després de **Clear All Secure Boot Keys**, el microprogramari d'HP pot esborrar una vegada les claus acabades d'inscriure (fins i tot quan entres a UEFI directament); si UEFI encara mostra **Platform Key: Not Enrolled**, surt sense desar, inscriu-les una vegada més i després activa **Secure Boot** a UEFI. En altres models, reinicia normalment.

4. La majoria d'ordinadors activen Secure Boot per si sols després d'això. Si el teu no ho fa, activa'l a la configuració UEFI. En plaques ASUS, estableix també **OS Type** a **Windows UEFI Mode**.

   En plaques MSI, si la configuració UEFI té una opció **Secure Boot Preset**, assegura't que està establerta a **Maximum Security**, fins i tot si Secure Boot s'ha activat automàticament. Fes-ho abans de reprendre BitLocker si l'has suspès. El preajust **Hardware/OS Compatibility** pot permetre components d'arrencada que no superen les comprovacions de signatura.

5. Comprova que funciona. Cada línia ha de dir `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Si has suspès BitLocker, arrenca a Windows i [torna'l a activar](#windows-and-bitlocker).

### Esborrar les claus de Secure Boot

Fes servir els passos per al teu microprogramari per entrar a Setup Mode. En altres marques, tria l'opció que esborra **totes** les claus de Secure Boot. Tria **Restore Factory Keys** només quan aquests passos ho indiquin. Evita **Reset All Keys** i **Reset BIOS Defaults**. Els noms dels menús varien entre models, de manera que consulta el manual de l'ordinador si no trobes l'opció.

| Marca | On trobar-ho |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: activa **Custom Mode** i després **Delete All Keys**. Deixa Custom Mode activat. En models amb un menú _Security_ d'InsydeH2O (com l'XPS 13 DX13260), estableix **Secure Boot** a **Enabled**, **Select Secure Mode** a **Audit Mode**, i després a _Expert Key Management_ activa **Custom Mode** i estableix **Delete all Keys** a **YES**; accepta qualsevol codi de confirmació que es mostri en reiniciar. Consulta [Resolució de problemes](#troubleshooting). Si la pantalla continua negra en arrencar després en un ordinador d'escriptori amb una targeta gràfica, connecta el monitor a la placa base. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. En alguns models, **Reset to Setup Mode** no les esborra totes. |
| **ASUS** | _Boot > Secure Boot_: estableix **Secure Boot Mode** a **Custom**, i després _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: estableix **Secure Boot Mode** a **Custom**, desactiva **Provision Factory Default Keys**, i després _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: estableix **Secure Boot Mode** a **Custom**, i després _Key Management > Reset to Setup Mode_. Respon que no si ofereix **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: estableix **Secure Boot Mode** a **Custom**, i després _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (o _Boot Options_ en OmniBook): **Clear All Secure Boot Keys**, i després confirma quan reiniciïs. |
| **Framework** | _Security > Secure Boot > PK Options_: suprimeix només la **Platform Key (PK)**. Deixa **Enforce Secure Boot** com està mentre suprimeixes la PK. Evita **Erase all Secure Boot Settings**, que pot amagar l'estat de Secure Boot a Linux en el microprogramari afectat. Si ja has esborrat les claus, desactiva **Enforce Secure Boot**, tria **Restore Secure Boot to Factory Settings**, i després desa i arrenca Omarchy una vegada. Torna al microprogramari per suprimir la PK i deixa **Enforce Secure Boot** desactivat fins que Omarchy inscrigui les seves claus. Després d'inscriure-les i de reiniciar, torna a activar **Enforce Secure Boot** a UEFI si Secure Boot continua desactivat. |

### Windows i BitLocker

BitLocker és el xifratge de disc de Windows, i pot exigir la seva clau de recuperació quan canvia la configuració d'arrencada. Així que si també fas servir Windows amb BitLocker, suspèn-lo mentre configures Secure Boot. (Suspendre'l és suficient aquí. Instal·lar Omarchy al costat de Windows és diferent: per a això, BitLocker s'ha d'haver [desactivat completament](04-dual-boot-install.md#bitlocker).)

Primer, desa la clau de recuperació de 48 dígits en algun lloc que no sigui aquest ordinador. Després, abans de canviar cap configuració UEFI, obre un terminal com a administrador a Windows i executa:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quan estiguis preparat per tornar a activar BitLocker, inicia Windows des del menú d'arrencada propi de l'ordinador i executa això en un terminal d'administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desactivar Secure Boot

1. Si fas servir Windows amb BitLocker, [suspèn-lo](#windows-and-bitlocker) primer.
2. Reinicia a la configuració UEFI amb `systemctl reboot --firmware-setup` i estableix **Secure Boot** a **Disabled**.
3. De tornada a Omarchy, executa:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Si has suspès BitLocker, arrenca a Windows i [torna'l a activar](#windows-and-bitlocker).

### Resolució de problemes

| Problema | Solució |
|---|---|
| La comprovació esmenta mòduls DKMS | Els mòduls DKMS són controladors que l'ordinador ha construït ell mateix, i Secure Boot no els pot carregar. Elimina el paquet `-dkms` que esmenta i la seva carpeta romanent a `/var/lib/dkms`, o reemplaça'l per la versió signada d'Omarchy, com `linux-omarchy-nvidia-open` per a `nvidia-open-dkms`. Per a comandaments Xbox, executa `omarchy install gaming xbox-controllers`. Els controladors signats necessiten que `linux-omarchy` sigui l'únic nucli, i que no quedi retingut sense actualitzacions. |
| Falta TPM 2.0 | Activa **TPM 2.0** (Intel PTT o AMD fTPM) a la configuració UEFI. Si hi ha una configuració de banc PCR, tria **SHA-256**. |
| IOMMU no està disponible | Activa **Intel VT-d** o **AMD-Vi** a la configuració UEFI. |
| `iommu.passthrough=0 missing or overridden` | Executa `sudo omarchy boot rebuild` i reinicia. |
| Un error de clau `immutable` durant la inscripció | Una clau de microprogramari existent pot estar bloquejant la inscripció. Si ho configures amb claus noves, segueix [les instruccions per al teu microprogramari](#clearing-secure-boot-keys) per entrar a Setup Mode. |
| La configuració continua demanant-te que esborris les claus, o UEFI només ofereix **Audit Mode** | En el microprogramari Dell afectat, esborra totes les claus de Secure Boot i selecciona **Audit Mode** a UEFI. En el microprogramari InsydeH2O de l'XPS 13 DX13260 (pestanya _Security_), estableix **Secure Boot** a **Enabled**, **Select Secure Mode** a **Audit Mode**, i després a _Expert Key Management_ estableix **Custom Mode** a **Enabled** i **Delete all Keys** a **YES**, i accepta el codi de confirmació que es mostra en reiniciar. L'aplicació de Secure Boot continua desactivada mentre el microprogramari estigui en Audit Mode. Arrenca Omarchy i obre _Setup > Security > Secure Boot_. Tria **Re-enroll Secure Boot keys** si s'ofereix, i després confirma **Enable Secure Boot now?** i segueix les instruccions de reinici de l'assistent. |
| `SecureBoot=0` després de reiniciar | Activa **Secure Boot** a la configuració UEFI. En plaques ASUS, estableix també **OS Type** a **Windows UEFI Mode**. |
| Un error `extra signature` | Una altra eina, com `sbctl sign`, ha tornat a signar els fitxers d'arrencada d'Omarchy. Executa `sudo omarchy boot secure status` i fes servir `sudo sbctl remove-file <path>` per a cada camí llistat a la línia `sbctl tracking`. Si l'error esmenta el nucli, reinstal·la'l amb `sudo pacman -S linux-omarchy`. Si esmenta el carregador, executa `sudo pacman -S systemd-boot-omarchy-signed`. Després executa `sudo omarchy boot rebuild`. No facis servir `sbctl sign` en els fitxers d'Omarchy. |
| El restabliment de fàbrica o la restauració d'una instantània es nega a executar-se | [Desactiva Secure Boot](#turn-off-secure-boot) primer. |
