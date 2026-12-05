# Seguretat

Omarchy es pren la seguretat extremadament seriosament. Això està pensat per ser un sistema operatiu que puguis fer servir per fer _Feina de Veritat_ al _Món Real_. On perdre un portàtil no pot comportar una emergència de seguretat. Així que això és el que fem:

1. *El xifratge de disc complet sempre està activat*: Aquest és el pas més important per assegurar la protecció física de les teves dades. Si perds l'ordinador o te'l roben, les dades estan completament xifrades amb LUKS estàndard (Linux Unified Key Setup).
2. *El tallafoc està activat per defecte*: Tot el trànsit entrant està bloquejat per defecte, amb unes quantes excepcions: el port 53317 per a [LocalSend](https://localsend.org/); les consultes DNS al resolutor propi de l'ordinador a l'adreça de pont de Docker (172.17.0.1), acceptades des dels intervals d'adreces privades que Docker assigna als seus contenidors; i el DNS de multidifusió (port 5353), que permet que les impressores i altres dispositius de la teva xarxa es trobin entre ells i també hi anuncia el nom del teu ordinador. A més d'aquestes, el tallafoc manté els permisos estàndard d'UFW per a ping, per obtenir una adreça del teu encaminador (DHCP) i per a la descoberta UPnP. Fins i tot ssh està desactivat fins que l'actives via _Setup > Security > SSHD_, que autoritza la teva clau SSH, desactiva els inicis de sessió amb contrasenya i només llavors obre el port 22 (amb límit de freqüència contra la força bruta). Fins i tot bloquegem l'accés a Docker amb la configuració [ufw-docker](https://github.com/chaifeng/ufw-docker) per evitar que els teus contenidors quedin exposats accidentalment al món.
3. *Arch sempre té les actualitzacions més recents*: Arch, la distribució subjacent sobre la qual es construeix Omarchy, és una distribució de llançament continu. Això vol dir que qualsevol vulnerabilitat de seguretat que es descobreixi i es corregeixi en qualsevol paquet queda disponible ràpidament per instal·lar-la amb `omarchy-update`. D'aquesta manera sempre executes les versions més recents i més segures de tot.
4. *Omarchy manté els seus propis paquets i mirall*: Per defecte, Omarchy només depèn de paquets dels repositoris propis d'Arch core/extra/multilib (els d'Arch Linux ARM en màquines ARM) i del seu propi Omarchy Package Repository. Pots instal·lar programari directament des de l'AUR, però la instal·lació base no ho fa: només unes quantes instal·lacions opcionals, com els navegadors de tercers, en treuen paquets de l'AUR.
5. *Cloudflare ens protegeix dels DDoS*: La infraestructura de distribució d'Omarchy — les ISO, els paquets d'Omarchy, el mirall d'Arch — està protegida darrere del formidable escut contra DDoS de Cloudflare i allotjada a la seva CDN. Això proporciona una disponibilitat excel·lent.

## Canviar les teves contrasenyes

En una instal·lació xifrada tens dues contrasenyes: la que desbloqueja la unitat a l'arrencada i la que fas servir per iniciar sessió i amb `sudo`. La configuració fa que siguin la mateixa. _Update > Password_ al menú d'Omarchy canvia totes dues alhora, perquè continuïn sent la mateixa: et demana la contrasenya actual de la unitat, després la nova, canvia la de la unitat i després estableix la teva contrasenya d'inici de sessió perquè hi coincideixi. Sense xifratge de unitat, només canvia la teva contrasenya d'inici de sessió. Si un canvi s'interromp, executa _Update > Password_ una altra vegada: et demana la contrasenya que desbloqueja la unitat ara, acaba el canvi i hi estableix la teva contrasenya d'inici de sessió. Per canviar la contrasenya d'una altra unitat xifrada, executa `omarchy-drive-password` en un terminal.

## Passar a algú altre una màquina que ja has fet servir

Si passes la teva màquina a algú altre, no cal que la reinstal·lis. Executa _Remove > Factory Reset_ al menú d'Omarchy, escriu `reset` per confirmar-ho, introdueix la teva contrasenya de xifratge de la unitat si te la demana, i reinicia. Això esborra tots els comptes d'usuari i tot el que hi ha a `/home`, descarta tots els paquets i canvis del sistema que hagis fet des de la instal·lació, i neteja la identitat de la màquina — connexions de xarxa, claus d'amfitrió i tot. El que torna a arrencar és l'assistent de configuració de la primera arrencada, a punt perquè el seu nou propietari introdueixi el seu propi nom i una contrasenya, que també desbloqueja la unitat si està xifrada.

Funciona restaurant la instantània de referència que fa l'instal·lador, de manera que només està disponible en màquines instal·lades des de la ISO d'Omarchy. I en una unitat instal·lada sense xifratge, com permetien els instal·ladors més antics, un restabliment és una supressió més que un esborrat segur, de manera que si les dades eren sensibles, fes en canvi una instal·lació neta. Si has activat Secure Boot, [desactiva'l](#turn-off-secure-boot) abans del restabliment. Una màquina que s'ha mogut a systemd-boot per a Secure Boot torna al seu carregador d'arrencada original, de manera que el seu següent propietari configura Secure Boot des del principi.

## sudo sense contrasenya

De vegades vols que `sudo` deixi de demanar, molt sovint quan un agent d'IA està fent una llarga estona de feina del sistema per tu. _Setup > Security > Passwordless Sudo_ et demana durant quant de temps vols permetre l'accés: **15 minuts**, **1 Hour**, **1 Day**, o **Permanently**. Apareix una icona d'advertiment vermella al costat dels altres indicadors de la barra de menús mentre l'accés està actiu. Fes-hi clic o executa l'ordre una altra vegada per desactivar l'accés. També pots passar el teu propi nombre de minuts (d'1 a 1440) amb `omarchy-sudo-passwordless 30`, o fer servir `omarchy-sudo-passwordless permanent`.

L'accés temporitzat caduca automàticament, inclòs immediatament després de reprendre d'una suspensió que hagi creuat el termini. Reiniciar l'ordinador l'acaba abans d'hora. L'accés permanent sobreviu als reinicis i es manté activat fins que el desactivis.

Actualitzar o eliminar el paquet de configuració d'Omarchy acaba qualsevol concessió temporal abans que canviï el seu suport de caducitat. Si l'ordre informa d'un error d'autorització o de neteja, resol-lo abans de provar d'activar una altra concessió; un error no vol dir que l'accés sense contrasenya estigui inactiu.

Tingues-ho clar, això: mentre està activat, qualsevol cosa que s'executi com el teu usuari pot fer qualsevol cosa com a root sense que se li demani. Aquesta és tota la gràcia, i també és tot el risc.

## Inici de sessió sense contrasenya

Algunes màquines han d'arrencar sense que hi hagi ningú per escriure la contrasenya del disc: una màquina remota, un servidor domèstic o una que hagis lliurat a un agent. _Setup > Security > Passwordless Login_ posa una clau que desbloqueja el disc a la imatge d'arrencada, de manera que la màquina arrenca directament al teu escriptori, per a la **Next boot**, les **Next 3 boots**, o **Always**. En despertar del repòs també deixa de demanar-te la contrasenya. Executa-ho una altra vegada per desactivar-ho, cosa que elimina la clau del disc.

Mentre està activat, el xifratge ja no protegeix la màquina contra algú que se l'emporti: la clau viatja amb ella. Activa-ho només durant el temps que ho necessitis.

## Secure Boot

Secure Boot fa que el teu ordinador comprovi que el carregador d'arrencada i el nucli estan signats abans d'iniciar-los. Alguns jocs ho necessiten, com [Fortnite](26-gaming.md#fortnite). Funciona en la majoria de PC amb Intel i AMD. No està disponible en màquines ARM (portàtils RTX Spark, el DGX Spark, portàtils Snapdragon, la Raspberry Pi), Macs, la Steam Deck, ni l'HP ZBook Ultra G3a 16. El ZBook necessita una solució alternativa per al repòs que entra en conflicte amb Secure Boot.

### Abans de començar

- Si també fas servir Windows amb BitLocker, [suspèn BitLocker](#windows-and-bitlocker) abans de canviar res a la teva configuració UEFI.
- Executa `omarchy update` i reinicia si t'ho demana.
- A la teva configuració UEFI, activa **TPM 2.0** (sovint anomenat Intel PTT o AMD fTPM) i **IOMMU** (Intel VT-d o AMD-Vi).
- La teva configuració UEFI t'ha de permetre esborrar les claus de Secure Boot. Alguns portàtils, com molts Razer Blades, no ho permeten, i encara no poden fer servir Secure Boot.
- La manera més fàcil és _Setup > Security > Secure Boot_ al menú d'Omarchy (`Super + Space`), que et guia per tot el que hi ha a continuació i es torna a obrir després de cada reinici. Si aquest element de menú no hi és, Secure Boot no està disponible en aquesta instal·lació.
- Executa primer `omarchy-boot-backend`. Si diu `limine`, has de fer servir el menú, perquè primer mou el teu ordinador a systemd-boot, el carregador d'arrencada que Secure Boot necessita. Això requereix dos reinicis i no es pot desfer. El moviment suprimeix les teves instantànies més antigues, i Windows pot desaparèixer del menú d'arrencada, de manera que assegura't que el menú d'arrencada propi del teu ordinador pot iniciar Windows abans de començar.
- La hibernació no funciona mentre Secure Boot està activat, i algunes instantànies més antigues no es poden restaurar.

### Activar Secure Boot

1. Comprova si el teu ordinador està a punt.

   ```bash
   sudo omarchy boot secure --check
   ```

   Si no imprimeix res, estàs a punt. Si informa d'un problema, soluciona'l (vegeu [Resolució de problemes](#troubleshooting)) i executa la comprovació una altra vegada.

2. Si ja has configurat Omarchy Secure Boot i has conservat les seves claus, o gestiones les teves claus amb `sbctl`, salta al pas 3. Si depens d'altres claus personalitzades de Secure Boot, atura't aquí i consulta-ho amb qui gestioni aquestes claus. Esborrar-les pot impedir que un altre sistema operatiu arrenqui. En cas contrari, reinicia a la teva configuració UEFI amb `systemctl reboot --firmware-setup`, esborra totes les claus de Secure Boot com es mostra a la taula següent, i després desa i surt.

3. De tornada a Omarchy, activa Secure Boot i reinicia:

   ```bash
   sudo omarchy boot secure enable
   ```

4. La majoria d'ordinadors activen Secure Boot per si sols després d'això. Si el teu no ho fa, activa'l a la teva configuració UEFI. En plaques ASUS, estableix també **OS Type** a **Windows UEFI Mode**.

5. Comprova que funciona. Totes les línies haurien de dir `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Si has suspès BitLocker, arrenca a Windows i [torna a activar-lo](#windows-and-bitlocker).

### Esborrar les claus de Secure Boot

Tria l'opció que esborri **totes** les claus. No triïs **Restore Factory Keys**, **Reset All Keys**, ni **Reset BIOS Defaults**. Els noms dels menús varien entre models, així que consulta el manual del teu ordinador si no la trobes.

| Marca | On trobar-ho |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: activa **Custom Mode**, després **Delete All Keys**. Deixa Custom Mode activat. Si després la pantalla es queda negra a l'arrencada en un escriptori amb una targeta gràfica, connecta el monitor a la placa base en canvi. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. En alguns models, **Reset to Setup Mode** no les esborra totes. |
| **ASUS** | _Boot > Secure Boot_: estableix **Secure Boot Mode** a **Custom**, després _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: estableix **Secure Boot Mode** a **Custom**, desactiva **Provision Factory Default Keys**, després _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: estableix **Secure Boot Mode** a **Custom**, després _Key Management > Reset to Setup Mode_. Respon no si t'ofereix **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: estableix **Secure Boot Mode** a **Custom**, després _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, després confirma quan reiniciïs. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Deixa **Enforce Secure Boot** activat. |

### Windows i BitLocker

Si també fas servir Windows amb BitLocker, desa la teva clau de recuperació de 48 dígits en algun lloc que no sigui aquest ordinador. Abans de canviar cap configuració UEFI, obre un terminal com a administrador a Windows i executa:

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

4. Si has suspès BitLocker, arrenca a Windows i [torna a activar-lo](#windows-and-bitlocker).

### Resolució de problemes

| Problema | Solució |
|---|---|
| La comprovació esmenta mòduls DKMS | Secure Boot no pot carregar controladors que el teu ordinador ha construït ell mateix. Elimina el paquet `-dkms` que anomena i la seva carpeta restant a `/var/lib/dkms`, o substitueix-lo per la versió signada d'Omarchy, com ara `linux-omarchy-nvidia-open` per a `nvidia-open-dkms`. Per a comandaments d'Xbox, executa `omarchy install gaming xbox-controllers`. Els controladors signats necessiten que `linux-omarchy` sigui el teu únic nucli, i que no estigui retingut fora de les actualitzacions. |
| Falta TPM 2.0 | Activa **TPM 2.0** (Intel PTT o AMD fTPM) a la teva configuració UEFI. Si hi ha una configuració de banc PCR, tria **SHA-256**. |
| IOMMU no està disponible | Activa **Intel VT-d** o **AMD-Vi** a la teva configuració UEFI. |
| `iommu.passthrough=0 missing or overridden` | Executa `sudo omarchy-boot-rebuild` i reinicia. |
| Un error de clau `immutable` durant la inscripció | És possible que el teu microprogramari només hagi esborrat una clau. Si estàs configurant amb claus noves, fes servir l'opció que esborri **totes** les claus de Secure Boot. |
| `SecureBoot=0` després de reiniciar | Activa **Secure Boot** a la teva configuració UEFI. En plaques ASUS, estableix també **OS Type** a **Windows UEFI Mode**. |
| Un error `extra signature` | Una altra eina, com ara `sbctl sign`, ha tornat a signar els fitxers d'arrencada d'Omarchy. Executa `sudo omarchy boot secure status` i fes servir `sudo sbctl remove-file <path>` per a cada ruta llistada a la línia `sbctl tracking`. Si l'error anomena el nucli, reinstal·la'l amb `sudo pacman -S linux-omarchy`. Si anomena el carregador, executa `sudo pacman -S systemd-boot-omarchy-signed`. Després executa `sudo omarchy-boot-rebuild`. No facis servir `sbctl sign` en els fitxers d'Omarchy. |
| El restabliment de fàbrica o la restauració d'una instantània es nega a executar-se | [Desactiva Secure Boot](#turn-off-secure-boot) primer. |

## Claus de signatura

La clau pública per a totes les signatures d'ISO i el paquet del repositori d'Omarchy és `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifica a openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). El paquet `omarchy/omarchy-keyring` també la conté i es farà servir per desplegar qualsevol actualització potencial sense problemes.

Pots trobar la signatura de qualsevol versió d'ISO afegint `.sig` a la seva URL, com `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Les ISO de l'edició de la Xina comencen amb `omarchy-cn` en canvi, com `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
