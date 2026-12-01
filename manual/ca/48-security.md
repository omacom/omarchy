# Seguretat

Omarchy es pren la seguretat extremadament seriosament. Això està pensat per ser un sistema operatiu que pots fer servir per fer _Treball Real_ al _Món Real_. On perdre un portàtil no pot comportar una emergència de seguretat. Així que això és el que fem:

1. *El xifratge de disc complet sempre està activat*: Aquest és el pas més important per garantir la protecció física de les teves dades. Si el teu ordinador es perd o te'l roben, les dades estan completament xifrades mitjançant el LUKS estàndard (Linux Unified Key Setup).
2. *El tallafoc està activat per defecte*: Tot el trànsit entrant està bloquejat per defecte, amb algunes excepcions: el port 53317 per a [LocalSend](https://localsend.org/); les consultes DNS al resolutor propi de l'ordinador a l'adreça del pont de Docker (172.17.0.1), acceptades des dels intervals d'adreces privades que Docker dona als seus contenidors; i el DNS de multidifusió (port 5353), que permet que les impressores i altres dispositius de la teva xarxa es trobin entre ells i també anuncia el nom del teu ordinador allà. A més d'aquestes, el tallafoc manté els permisos estàndard d'UFW per a ping, per obtenir una adreça del teu encaminador (DHCP) i per a la descoberta UPnP. Fins i tot ssh està desactivat fins que l'actives mitjançant _Setup > Security > SSHD_, que autoritza la teva clau SSH, desactiva els inicis de sessió amb contrasenya i només llavors obre el port 22 (amb limitació de velocitat contra la força bruta). Fins i tot restringim l'accés a Docker mitjançant la configuració [ufw-docker](https://github.com/chaifeng/ufw-docker) per evitar que els teus contenidors quedin exposats accidentalment al món.
3. *Arch sempre té les actualitzacions més recents*: Arch, la distribució subjacent sobre la qual està construït Omarchy, és una distribució de llançament continu. Això significa que qualsevol vulnerabilitat de seguretat que es descobreixi i es corregeixi en qualsevol paquet està disponible ràpidament per instal·lar-la mitjançant `omarchy-update`. D'aquesta manera, sempre executes les versions més recents i més segures de tot.
4. *Omarchy manté els seus propis paquets i rèplica*: Omarchy només depèn per defecte de paquets dels repositoris propis core/extra/multilib d'Arch (els d'Arch Linux ARM en màquines ARM) i del seu propi Omarchy Package Repository. Pots instal·lar programari directament des de l'AUR, però la instal·lació base no ho fa — només algunes instal·lacions opcionals, com els navegadors de tercers, obtenen paquets de l'AUR.
5. *Cloudflare ens protegeix de DDoS*: La infraestructura de distribució d'Omarchy — les ISO, els paquets d'Omarchy, la rèplica d'Arch — està protegida darrere del formidable escut contra DDoS de Cloudflare i allotjada a la seva CDN. Això proporciona una disponibilitat excel·lent.

## Canviar les teves contrasenyes

Tens dues contrasenyes en una instal·lació xifrada: la que desbloqueja la unitat a l'arrencada i la que fas servir per iniciar sessió i amb `sudo`. La configuració fa que siguin la mateixa. _Update > Password_ al menú d'Omarchy canvia totes dues alhora, de manera que es mantenen igual: demana la contrasenya actual de la unitat, després la nova, canvia la de la unitat i després estableix la teva contrasenya d'inici de sessió perquè coincideixi. Sense xifratge d'unitat, canvia només la teva contrasenya d'inici de sessió. Si un canvi s'interromp, executa _Update > Password_ de nou: demana la contrasenya que desbloqueja la unitat ara, acaba el canvi i hi estableix la teva contrasenya d'inici de sessió. Per canviar la contrasenya d'una altra unitat xifrada, executa `omarchy-drive-password` en un terminal.

## Passar a algú altre una màquina que ja has fet servir

Si passes la teva màquina a algú altre, no cal que la reinstal·lis. Executa _Remove > Factory Reset_ al menú d'Omarchy, escriu `reset` per confirmar, introdueix la teva contrasenya de xifratge d'unitat si te la demana i reinicia. Això esborra tots els comptes d'usuari i tot el que hi ha a `/home`, descarta tots els paquets i canvis del sistema que hagis fet des de la instal·lació i neteja la identitat de la màquina — connexions de xarxa, claus d'amfitrió i tot. El que torna a arrencar és l'assistent de configuració de la primera arrencada, preparat perquè el seu nou propietari introdueixi el seu propi nom, contrasenya i contrasenya de xifratge.

Funciona restaurant la instantània de referència que fa l'instal·lador, de manera que només està disponible en màquines instal·lades des de la ISO d'Omarchy. I en una unitat instal·lada sense xifratge, com permetien els instal·ladors més antics, un restabliment és una eliminació en lloc d'un esborrat segur, així que si les dades eren sensibles, fes una instal·lació nova.

## sudo sense contrasenya

De vegades vols que `sudo` deixi de demanar-la, molt sovint quan un agent d'IA està fent un llarg tram de treball del sistema per tu. _Setup > Security > Passwordless Sudo_ demana quanta estona vols permetre l'accés: **15 minutes**, **1 Hour**, **1 Day**, o **Permanently**. Apareix una icona d'advertiment vermella al costat dels altres indicadors de la barra de menú mentre l'accés està actiu. Fes-hi clic o executa l'ordre de nou per desactivar l'accés. També pots passar el teu propi nombre de minuts (d'1 a 1440) amb `omarchy-sudo-passwordless 30`, o fer servir `omarchy-sudo-passwordless permanent`.

L'accés temporitzat caduca automàticament, inclòs immediatament després de reprendre d'una suspensió que hagi superat el termini. Reiniciar l'ordinador l'acaba abans d'hora. L'accés permanent sobreviu als reinicis i es manté activat fins que el desactivis.

Actualitzar o eliminar el paquet de configuració d'Omarchy acaba qualsevol concessió temporal abans que canviï el seu suport de caducitat. Si l'ordre informa d'un error d'autorització o de neteja, resol-lo abans de provar d'activar una altra concessió; un error no significa que l'accés sense contrasenya estigui inactiu.

Tingues-ho ben clar: mentre està activat, qualsevol cosa que s'executi com el teu usuari pot fer qualsevol cosa com a root sense que se li demani. Aquest és tot el propòsit, i també tot el risc.

## Inici de sessió sense contrasenya

Algunes màquines han d'arrencar sense ningú allà per escriure la contrasenya del disc: una màquina remota, un servidor domèstic o una que hagis lliurat a un agent. _Setup > Security > Passwordless Login_ posa una clau que desbloqueja el disc a la imatge d'arrencada, de manera que la màquina arrenca directament al teu escriptori, per a la **Next boot**, les **Next 3 boots**, o **Always**. Despertar de la suspensió també deixa de demanar-te la contrasenya. Executa-ho de nou per desactivar-ho, cosa que elimina la clau del disc.

Mentre està activat, el xifratge ja no protegeix la màquina contra algú que se l'emporti: la clau viatja amb ella. Activa-ho només durant el temps que ho necessitis.

## Claus de signatura

La clau pública per a totes les signatures d'ISO i el paquet del repositori d'Omarchy és `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifica-ho a openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). El paquet `omarchy/omarchy-keyring` també la conté i s'utilitzarà per desplegar qualsevol actualització potencial sense problemes.

Pots trobar la signatura de qualsevol versió d'ISO afegint `.sig` a la seva URL, com `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
