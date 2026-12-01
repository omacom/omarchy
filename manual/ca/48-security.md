# Seguretat

Omarchy es pren la seguretat extremadament seriosament. Això vol ser un sistema operatiu que puguis fer servir per fer _Feina de Veritat_ en el _Món Real_. On perdre un portàtil no pot derivar en una emergència de seguretat. Així que això és el que fem:

1. *El xifratge complet del disc està sempre activat*: Aquest és el pas més important per assegurar la protecció física de les teves dades. Si perds l'ordinador o te'l roben, les dades estan completament xifrades amb LUKS estàndard (Linux Unified Key Setup).
2. *El tallafoc està activat per defecte*: Tot el trànsit entrant està bloquejat per defecte, amb unes quantes excepcions: el port 53317 per a [LocalSend](https://localsend.org/); les consultes DNS al resolutor propi de l'ordinador a l'adreça del pont de Docker (172.17.0.1), acceptades des dels intervals d'adreces privades que Docker dona als seus contenidors; i el DNS multicast (port 5353), que permet que les impressores i altres dispositius de la teva xarxa es trobin entre ells i també hi anuncia el nom del teu ordinador. A més d'aquestes, el tallafoc manté les concessions estàndard d'UFW per al ping, per obtenir una adreça del teu encaminador (DHCP) i per a la descoberta UPnP. Fins i tot ssh està desactivat fins que l'actives mitjançant _Configuració > Seguretat > SSHD_, que autoritza la teva clau SSH, desactiva els inicis de sessió amb contrasenya i només llavors obre el port 22 (amb limitació de velocitat contra la força bruta). Fins i tot restringim l'accés a Docker amb la configuració [ufw-docker](https://github.com/chaifeng/ufw-docker) per evitar que els teus contenidors quedin exposats accidentalment al món.
3. *Arch sempre té les actualitzacions més recents*: Arch, la distribució subjacent sobre la qual està construït Omarchy, és una distribució de llançament continu. Això significa que qualsevol vulnerabilitat de seguretat que es descobreixi i es corregeixi en qualsevol paquet estarà disponible ràpidament per instal·lar-la amb `omarchy-update`. D'aquesta manera, sempre executes les versions més recents i més segures de tot.
4. *Omarchy manté els seus propis paquets i mirall*: Per defecte, Omarchy només depèn de paquets dels repositoris propis core/extra/multilib d'Arch (els d'Arch Linux ARM en màquines ARM) i del seu propi Repositori de Paquets d'Omarchy. Pots instal·lar programari directament des de l'AUR, però la instal·lació base no ho fa — només unes quantes instal·lacions opcionals, com els navegadors de tercers, recorren a l'AUR.
5. *Cloudflare ens protegeix dels DDoS*: La infraestructura de distribució d'Omarchy — les ISO, els paquets d'Omarchy, el mirall d'Arch — està protegida darrere el formidable escut contra DDoS de Cloudflare i allotjada a la seva CDN. Això proporciona una disponibilitat excel·lent.

## Canviar les teves contrasenyes

Tens dues contrasenyes en una instal·lació xifrada: la que desbloqueja la unitat en arrencar i la que fas servir per iniciar sessió i amb `sudo`. La configuració fa que siguin la mateixa. _Actualització > Contrasenya_ al menú d'Omarchy canvia totes dues alhora, perquè continuïn sent la mateixa: demana la contrasenya actual de la unitat, després la nova, canvia la de la unitat i després estableix la teva contrasenya d'inici de sessió perquè coincideixi. Sense xifratge de la unitat, només canvia la teva contrasenya d'inici de sessió. Si un canvi s'interromp, torna a executar _Actualització > Contrasenya_: demana la contrasenya que desbloqueja la unitat ara, acaba el canvi i hi estableix la teva contrasenya d'inici de sessió. Per canviar la contrasenya d'una altra unitat xifrada, executa `omarchy-drive-password` en un terminal.

## Passar una màquina que ja has fet servir

Si passes la teva màquina a algú altre, no cal que la reinstal·lis. Executa _Elimina > Restabliment de fàbrica_ al menú d'Omarchy, escriu `reset` per confirmar, introdueix la contrasenya de xifratge de la unitat si te la demana i reinicia. Això esborra tots els comptes d'usuari i tot el que hi ha a `/home`, descarta tots els paquets i canvis del sistema que hagis fet des de la instal·lació i neteja la identitat de la màquina — connexions de xarxa, claus d'amfitrió i tot. El que torna a arrencar és l'assistent de configuració de la primera arrencada, a punt perquè el seu nou propietari introdueixi el seu nom i una contrasenya, que també desbloqueja la unitat si està xifrada.

Funciona restaurant la instantània de referència que fa l'instal·lador, de manera que només està disponible en màquines instal·lades des de la ISO d'Omarchy. I en una unitat instal·lada sense xifratge, com permetien els instal·ladors més antics, un restabliment és una supressió més que no pas un esborrat segur, de manera que si les dades eren sensibles, fes una instal·lació nova.

## sudo sense contrasenya

De vegades vols que `sudo` deixi de demanar-la, molt sovint quan un agent d'IA està fent un llarg tram de feina del sistema per tu. _Configuració > Seguretat > Sudo sense contrasenya_ demana quanta estona vols permetre l'accés: **15 minuts**, **1 hora**, **1 dia** o **Permanentment**. Apareix una icona d'advertència vermella al costat dels altres indicadors de la barra de menús mentre l'accés està actiu. Fes-hi clic o torna a executar l'ordre per desactivar l'accés. També pots passar el teu propi nombre de minuts (d'1 a 1440) amb `omarchy-sudo-passwordless 30`, o fer servir `omarchy-sudo-passwordless permanent`.

L'accés amb temps limitat caduca automàticament, inclòs immediatament després de reprendre d'una suspensió que hagi creuat el termini. Reiniciar l'ordinador l'acaba abans d'hora. L'accés permanent sobreviu als reinicis i es manté activat fins que el desactivis.

Actualitzar o eliminar el paquet de configuració d'Omarchy acaba qualsevol concessió temporal abans que canviï el seu suport de caducitat. Si l'ordre informa d'un error d'autorització o de neteja, resol-lo abans de provar d'activar una altra concessió; un error no significa que l'accés sense contrasenya estigui inactiu.

Tingues-ho clar: mentre està activat, qualsevol cosa que s'executi com el teu usuari pot fer qualsevol cosa com a root sense que li ho demanin. Aquesta és tota la gràcia, i també és tot el risc.

## Inici de sessió sense contrasenya

Algunes màquines han d'arrencar sense ningú allà per escriure la contrasenya del disc: una màquina remota, un servidor domèstic o una que has passat a un agent. _Configuració > Seguretat > Inici de sessió sense contrasenya_ posa una clau que desbloqueja el disc a la imatge d'arrencada, de manera que la màquina arrenca directament fins al teu escriptori, per a la **Pròxima arrencada**, les **Pròximes 3 arrencades** o **Sempre**. En despertar-se del mode de suspensió també deixa de demanar-te la contrasenya. Executa-ho de nou per desactivar-ho, cosa que elimina la clau del disc.

Mentre està activat, el xifratge ja no protegeix la màquina contra algú que se l'emporti: la clau viatja amb ella. Activa-ho només durant l'estona que ho necessitis.

## Claus de signatura

La clau pública per a totes les signatures de les ISO i els paquets del repositori d'Omarchy és `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifica-la a openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). El paquet `omarchy/omarchy-keyring` també la conté i es farà servir per desplegar sense problemes qualsevol actualització potencial.

Pots trobar la signatura de qualsevol versió de la ISO afegint `.sig` a la seva URL, com `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
