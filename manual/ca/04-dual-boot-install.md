# Arrencada dual amb Windows

Pots instal·lar Omarchy al costat de Windows (o d'un altre sistema operatiu) en la mateixa unitat i triar entre ells quan s'inicia l'ordinador. Omarchy només necessita espai no assignat, que crees reduint Windows. La part d'Omarchy està xifrada exactament igual que en una instal·lació en tot el disc, amb LUKS, el xifratge de disc estàndard de Linux.

Tot plegat són quatre passos:

1. Desactiva [BitLocker](#bitlocker) a Windows, si està activat.
2. [Fes espai](#making-space-on-windows) reduint la partició de Windows.
3. [Instal·la Omarchy](#installing-omarchy) a l'espai lliure.
4. [Tria el teu sistema operatiu](#choosing-your-os-at-boot) en arrencar.

Fes una còpia de seguretat de tot allò que no et pots permetre perdre abans de començar. Redimensionar particions és rutinari, però no deixa de ser cirurgia al teu disc.

## BitLocker

BitLocker és el xifratge de disc de Windows, i l'instal·lador d'Omarchy s'atura si el disc encara el fa servir. Així que desactiva'l primer:

1. A Windows, desactiva BitLocker per a cada unitat d'aquest disc a **Tauler de control > Xifratge d'unitat BitLocker**, o desactiva **Configuració > Privadesa i seguretat > Xifratge del dispositiu**.
2. Espera fins que acabi de desxifrar abans de reduir el volum.

Suspendre BitLocker no és suficient aquí. (Suspendre és el que fas abans de [configurar Secure Boot](49-security.md#windows-and-bitlocker), que és una feina diferent.)

![Configuració de Windows amb el Xifratge del dispositiu desactivat](images/dual-boot-7.webp)

## Fer espai a Windows

1. Escriu `disk management` al menú Inici i selecciona l'opció **Crea i formata particions del disc dur**.

![Cerca de "disk management" al menú Inici de Windows](images/dual-boot-1.webp)

2. Fes clic amb el botó dret a la partició de Windows i tria **Redueix el volum**.

![Clic amb el botó dret a la partició C: a Gestió de discs i selecció de Redueix el volum](images/dual-boot-2.webp)

3. Introdueix la quantitat en què vols reduir el volum. Aquesta serà la mida de la teva futura instal·lació d'Omarchy, inclosa la seva partició d'arrencada.

![El diàleg de reducció amb 51200 MB introduïts com a quantitat a reduir](images/dual-boot-3.webp)

Quan hagis acabat, hauries de veure alguna cosa així, on la secció de 50 GB és on s'instal·larà Omarchy en aquest exemple.

![Gestió de discs que mostra 50 GB d'espai no assignat després de la partició C:](images/dual-boot-4.webp)

## Instal·lar Omarchy

Arrenca la memòria USB d'Omarchy i segueix l'instal·lador com a [Instal·lar Omarchy](02-getting-started.md). L'única diferència arriba després que seleccionis el disc: se't dona l'opció d'**Instal·lació en espai lliure**. Selecciona-la per evitar que l'instal·lador esborri tot el disc.

![L'instal·lador amb "Instal·lació en espai lliure (juntament amb les dades existents)" seleccionada](images/dual-boot-5.webp)

Confirma que tot sembla correcte i espera que la instal·lació acabi com de costum.

![L'instal·lador que demana confirmar la instal·lació d'Omarchy als 50 GB d'espai lliure](images/dual-boot-6.webp)

## Triar el teu sistema operatiu en arrencar

La manera de triar entre Omarchy i Windows depèn del teu carregador d'arrencada, el petit programa que inicia el sistema operatiu. Executa `omarchy boot backend` per veure quin tens:

| El que mostra | Com arribar a Windows |
| --- | --- |
| `systemd-boot` | Windows apareix sol al menú d'arrencada. Si el menú no apareix, mantén premuda `Space` mentre l'ordinador s'inicia. Si Windows no hi apareix a la llista, tria Windows Boot Manager des del menú d'arrencada propi de l'ordinador. |
| `limine` | Executa `limine-scan` per afegir Windows al menú. Prem qualsevol tecla tan bon punt s'iniciï Limine per obrir el menú. |

## Tornar a activar BitLocker

Si tornes a activar BitLocker més endavant, inicia Windows des del menú d'arrencada propi de l'ordinador en lloc del d'Omarchy. Si s'inicia des del menú d'Omarchy, Windows demana la seva clau de recuperació de BitLocker.

I si configures Secure Boot després, [suspèn BitLocker](49-security.md#windows-and-bitlocker) abans de fer-ho.

## Reinstal·lar Windows

Si aquest ordinador venia amb Windows, la seva clau de producte està emmagatzemada al microprogramari. Executa `omarchy windows key` per mostrar-la, de manera que puguis tornar a activar Windows si mai el reinstal·les en aquesta màquina.
