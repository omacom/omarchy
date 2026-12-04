# Seguretat

Omarchy es pren la seguretat extremadament seriosament. Aquest vol ser un sistema operatiu que puguis fer servir per fer _Treball Real_ al _Món Real_. On perdre un portàtil no pot comportar una emergència de seguretat. Així que això és el que fem:

1. *El xifratge complet del disc sempre està activat*: Aquest és el pas més important per garantir la protecció física de les teves dades. Si perds l'ordinador o te'l roben, les dades estan completament xifrades amb LUKS (Linux Unified Key Setup) estàndard.
2. *El tallafoc està activat per defecte*: Tot el trànsit entrant està bloquejat per defecte, amb unes quantes excepcions: el port 53317 per a [LocalSend](https://localsend.org/); les consultes DNS al resolutor propi de l'ordinador a l'adreça del pont de Docker (172.17.0.1), acceptades des dels intervals d'adreces privades que Docker dona als seus contenidors; i DNS multicast (port 5353), que permet que les impressores i altres dispositius de la teva xarxa es trobin entre ells i també hi anuncia el nom del teu ordinador. A més d'aquestes, el tallafoc manté els permisos estàndard d'UFW per a ping, obtenir una adreça del teu encaminador (DHCP) i la descoberta UPnP. Fins i tot ssh està desactivat fins que l'actives a _Configuració > Seguretat > SSHD_, que autoritza la teva clau SSH, desactiva els inicis de sessió amb contrasenya i només llavors obre el port 22 (amb límit de velocitat contra la força bruta). Fins i tot restringim l'accés a Docker amb la configuració [ufw-docker](https://github.com/chaifeng/ufw-docker) per evitar que els teus contenidors quedin exposats accidentalment al món.
3. *Arch sempre té les últimes actualitzacions*: Arch, la distribució subjacent sobre la qual es construeix Omarchy, és una distribució rolling. Això vol dir que qualsevol vulnerabilitat de seguretat que es descobreixi i es corregeixi en qualsevol paquet queda ràpidament disponible per instal·lar-la amb `omarchy-update`. D'aquesta manera, sempre executes les últimes versions i les més segures de tot.
4. *Omarchy manté els seus propis paquets i mirall*: Per defecte, Omarchy només depèn de paquets dels repositoris propis d'Arch core/extra/multilib (els d'Arch Linux ARM en màquines ARM) i del seu propi Omarchy Package Repository. Pots instal·lar programari directament des de l'AUR, però la instal·lació base no ho fa: només unes quantes instal·lacions opcionals, com els navegadors de tercers, provenen de l'AUR.
5. *Cloudflare ens protegeix de DDoS*: La infraestructura de distribució d'Omarchy —les ISO, els paquets d'Omarchy, el mirall d'Arch— està protegida darrere del formidable escut contra DDoS de Cloudflare i allotjada a la seva CDN. Això proporciona una disponibilitat excel·lent.

## Canviar les contrasenyes

En una instal·lació xifrada tens dues contrasenyes: la que desbloqueja el disc a l'arrencada i la que fas servir per iniciar sessió i per a `sudo`. La configuració fa que siguin la mateixa. _Actualització > Contrasenya_ al menú d'Omarchy canvia les dues alhora, perquè continuïn sent la mateixa: demana la contrasenya actual del disc, després la nova, canvia la del disc i després ajusta la teva contrasenya d'inici de sessió perquè hi coincideixi. Sense xifratge del disc, només canvia la teva contrasenya d'inici de sessió. Si un canvi s'interromp, torna a executar _Actualització > Contrasenya_: demana la contrasenya que desbloqueja el disc ara, acaba el canvi i hi ajusta la teva contrasenya d'inici de sessió. Per canviar la contrasenya d'un altre disc xifrat, executa `omarchy-drive-password` en un terminal.

## Passar a algú altre una màquina que ja has fet servir

Si passes la teva màquina a algú altre, no cal que la reinstal·lis. Executa _Elimina > Restabliment de fàbrica_ al menú d'Omarchy, escriu `reset` per confirmar, introdueix la contrasenya de xifratge del disc si te la demana i reinicia. Això esborra tots els comptes d'usuari i tot el que hi ha a `/home`, descarta tots els paquets i canvis del sistema que hagis fet des de la instal·lació i neteja la identitat de la màquina: connexions de xarxa, claus d'amfitrió i tot. El que torna a arrencar és l'assistent de configuració de la primera arrencada, a punt perquè el seu nou propietari introdueixi el seu nom i una contrasenya, que també desbloqueja el disc si està xifrat.

Funciona restaurant la instantània de base que fa l'instal·lador, de manera que només està disponible en màquines instal·lades des de la ISO d'Omarchy. I en un disc instal·lat sense xifratge, com permetien els instal·ladors antics, un restabliment és una eliminació i no un esborrament segur, de manera que si les dades eren sensibles, fes una instal·lació de zero.

## sudo sense contrasenya

De vegades vols que `sudo` deixi de demanar la contrasenya, sovint quan un agent d'IA fa una llarga estona de feina del sistema per tu. _Configuració > Seguretat > Sudo sense contrasenya_ demana durant quant de temps permetre l'accés: **15 minuts**, **1 Hora**, **1 Dia** o **Permanentment**. Apareix una icona d'avís vermella al costat dels altres indicadors de la barra de menú mentre l'accés està actiu. Fes-hi clic o torna a executar l'ordre per desactivar l'accés. També pots passar el teu propi nombre de minuts (de 1 a 1440) amb `omarchy-sudo-passwordless 30`, o fer servir `omarchy-sudo-passwordless permanent`.

L'accés temporitzat caduca automàticament, inclòs immediatament després de reprendre d'una suspensió que hagi superat el termini. Reiniciar l'ordinador hi posa fi abans. L'accés permanent sobreviu als reinicis i es manté activat fins que el desactives.

Actualitzar o eliminar el paquet de configuració d'Omarchy posa fi a qualsevol concessió temporal abans que canviï el seu suport de caducitat. Si l'ordre informa d'un error d'autorització o de neteja, resol-lo abans de provar d'activar una altra concessió; un error no vol dir que l'accés sense contrasenya estigui inactiu.

Sigues lúcid amb aquesta: mentre està activada, qualsevol cosa que s'executi com el teu usuari pot fer qualsevol cosa com a root sense que se li demani. Aquest és tot el propòsit, i també tot el risc.

## Inici de sessió sense contrasenya

Algunes màquines han d'arrencar sense que hi hagi ningú per escriure la contrasenya del disc: una màquina remota, un servidor domèstic o una que hagis passat a un agent. _Configuració > Seguretat > Inici de sessió sense contrasenya_ posa una clau que desbloqueja el disc a la imatge d'arrencada, de manera que la màquina arrenca directament fins a l'escriptori, per a la **Propera arrencada**, les **Properes 3 arrencades** o **Sempre**. En despertar de la suspensió també deixa de demanar la teva contrasenya. Torna-ho a executar per desactivar-ho, cosa que elimina la clau del disc.

Mentre està activat, el xifratge ja no protegeix la màquina contra algú que se l'emporti: la clau viatja amb ella. Activa-ho només durant el temps que ho necessitis.

## Secure Boot

Omarchy ofereix UEFI Secure Boot opcional en x86_64 amb carregadors d'arrencada i nuclis signats per Omarchy. No generes, emmagatzemes ni rotes claus de signatura del nucli a la teva màquina: Omarchy signa el carregador d'arrencada i el nucli de manera centralitzada, i `omarchy-boot-secure` inscribe la Root CA pública d'Omarchy al costat de les claus de Microsoft.

Abans d'activar Secure Boot, confirma que la teva màquina compleix aquests requisits:

- **Microprogramari UEFI x86_64** amb **TPM 2.0** i **IOMMU per maquinari** (Intel VT-d o AMD-Vi) activats a la configuració UEFI. L'arrencada BIOS/heretada, els Mac amb Intel i T2, Steam Deck, HP ZBook Ultra G3a 16 i ARM (`aarch64`) no són compatibles actualment.
- **`systemd-boot` actiu:** comprova-ho amb `omarchy-boot-backend`. Si la teva màquina fa servir Limine, canvia primer amb _Actualització > Carregador d'arrencada segur_ (`omarchy-update-secure-bootloader`), que requereix dues arrencades correctes per completar-se, i confirma `Switch: active` amb `omarchy-boot-switch status`. El canvi elimina les instantànies de Limine i pot eliminar altres entrades d'OS del menú d'arrencada.
- **Sense mòduls DKMS actius:** sota el bloqueig del nucli, els mòduls DKMS sense signar construïts localment no es poden carregar. Elimina qualsevol paquet `*-dkms` i els arbres restants a `/var/lib/dkms`, o canvia als paquets de controladors preconstruïts d'Omarchy (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (o claus `sbctl` existents):** el teu microprogramari t'ha de permetre esborrar les claus de Secure Boot fins a entrar en Setup Mode perquè `omarchy-boot-secure` pugui inscriure la Root CA d'Omarchy. Els portàtils el microprogramari dels quals amaga la gestió de claus de Secure Boot (com molts models Razer Blade) no poden inscriure CA personalitzades fins que Omarchy proporcioni un shim signat per Microsoft.
- **Compromís de la hibernació:** el bloqueig del nucli impedeix reprendre imatges d'hibernació no verificades, de manera que la hibernació no està disponible mentre Secure Boot està activat.

### Activar Secure Boot

1. Executa `omarchy update` i reinicia si s'ha instal·lat un nucli nou.

2. Instal·la l'eina de configuració i comprova la teva màquina abans de tocar la configuració UEFI:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Si fas doble arrencada amb Windows amb **BitLocker**, suspèn BitLocker en un Windows PowerShell elevat **abans** de canviar qualsevol clau o configuració de Secure Boot (inclòs les actualitzacions de claus en User Mode), i tingues a mà la teva clau de recuperació de BitLocker de 48 dígits:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Entra a UEFI Setup Mode (pas únic de la BIOS).** Salta't aquest pas si ja gestiones les claus amb `sbctl` en User Mode o si la Root CA d'Omarchy ja està inscrita. Fes una còpia de seguretat de les claus personalitzades que vulguis conservar, reinicia fins a la configuració UEFI amb `systemctl reboot --firmware-setup` i esborra **totes** les claus de Secure Boot (no triïs _Restore Factory Keys_, _Reset All Keys_ de Dell ni _Reset BIOS Defaults_):

   | Microprogramari / Fabricant | On entrar a Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (mantingues _Enforce Secure Boot_ activat). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Deixa _Custom Mode_ activat i evita _Reset All Keys_. En escriptoris Dell XPS amb GPU discretes (com XPS 8950/8960), canvia el monitor a la sortida de pantalla integrada si la POST queda en blanc després d'eliminar les claus. |
   | **ThinkPad / Lenovo** | Fes servir l'opció específica del model a _Security > Secure Boot_ que esborra **totes** les claus de Secure Boot. Esborrar només `PK` pot fer que `KEK` i `db` quedin immutables. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, escriptoris)** | _Security_ o _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (o _Delete all Secure Boot variables_). |

5. Torna a arrencar a Omarchy i activa Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Reinicia. Moltes plaques activen Secure Boot automàticament després de la inscripció; si la teva el deixa desactivat, obre la configuració UEFI i ajusta **Secure Boot** a **Enabled**. Després de tornar a arrencar a Omarchy, verifica que passen les 14 comprovacions:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Si fas doble arrencada amb Windows, arrenca Windows mitjançant el menú d'arrencada del microprogramari per confirmar que s'inicia sense problemes. Si BitLocker s'ha suspès al pas 3, verifica que `Confirm-SecureBootUEFI` retorna `True` en un PowerShell elevat i reprèn BitLocker perquè es torni a segellar contra la base de dades de Secure Boot actualitzada:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

No executis mai `sbctl sign` sobre el nucli d'Omarchy ni `systemd-boot`: tots dos arriben presignats per Omarchy, i `omarchy-boot-secure` rebutja les còpies tornades a signar localment.

### Desactivar Secure Boot

1. Si fas doble arrencada amb Windows amb BitLocker, suspèn BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) abans de canviar la configuració UEFI de Secure Boot o restaurar les claus de fàbrica.
2. Reinicia fins a la configuració del microprogramari UEFI i ajusta **Secure Boot** a **Disabled**.
3. Torna a arrencar a Omarchy i executa:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` es nega mentre el microprogramari encara informa que Secure Boot està activat, de manera que no pots deixar accidentalment la teva màquina sense poder arrencar. Un cop desactivat, opcionalment pots restaurar les claus de fàbrica a la BIOS i després arrencar Windows per reprendre BitLocker.

### Resolució de problemes

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Elimina el paquet `*-dkms` indicat i el directori restant a `/var/lib/dkms`, o canvia a un paquet signat preconstruït com `linux-omarchy-nvidia-open` o `linux-omarchy-nvidia-580xx`, i després torna a executar `sudo omarchy-boot-secure --check`.
- **`File is immutable: .../KEK-...` o `db-...`:** Només s'ha esborrat `PK`. Fes servir l'opció del microprogramari que esborra **totes** les claus de Secure Boot, reinicia i torna a provar `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` o `Signed systemd-boot loader has an extra signature`:** Deixa de seguir la ruta indicada amb `sudo sbctl remove-file <path>`, reinstal·la `linux-omarchy` o `systemd-boot-omarchy-signed`, executa `sudo omarchy-boot-rebuild` i torna-ho a provar.
- **`Omarchy Secure Boot is enabled` durant un restabliment de fàbrica o la restauració d'una instantània antiga:** Desactiva Secure Boot al microprogramari i executa primer `sudo omarchy-boot-secure disable`.

## Claus de signatura

La clau pública per a totes les signatures ISO i el paquet del repositori d'Omarchy és `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifica-la a openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). El paquet `omarchy/omarchy-keyring` també la conté i s'utilitzarà per desplegar sense problemes qualsevol actualització potencial.

Pots trobar la signatura de qualsevol versió ISO afegint `.sig` a la seva URL, com `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
