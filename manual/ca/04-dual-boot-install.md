# Arrencada dual amb Windows

Podeu instal·lar Omarchy al costat de Windows (o d'un altre sistema operatiu) al mateix disc, i triar entre l'un i l'altre quan l'ordinador s'engega. Omarchy només necessita espai no assignat, que creeu reduint Windows. La part d'Omarchy es xifra exactament igual que en una instal·lació a tot el disc, amb LUKS, el xifratge de disc estàndard de Linux.

Tot plegat són quatre passos:

1. Desactiveu [BitLocker](#bitlocker) a Windows, si està activat.
2. [Feu espai](#making-space-on-windows) reduint la partició de Windows.
3. [Instal·leu Omarchy](#installing-omarchy) a l'espai lliure.
4. [Trieu el vostre sistema operatiu](#choosing-your-os-at-boot) en arrencar.

Feu una còpia de seguretat de tot allò que no us podeu permetre perdre abans de començar. Redimensionar particions és rutinari, però continua sent cirurgia al vostre disc.

## BitLocker

BitLocker és el xifratge de disc de Windows, i l'instal·lador d'Omarchy s'atura si el disc encara el fa servir. Així que desactiveu-lo primer:

1. A Windows, desactiveu BitLocker per a cada unitat d'aquest disc des de **Tauler de control > Xifratge d'unitats BitLocker**, o desactiveu **Configuració > Privadesa i seguretat > Xifratge del dispositiu**.
2. Espereu fins que hagi acabat de desxifrar abans de reduir el volum.

Suspendre BitLocker no n'hi ha prou aquí. (Suspendre'l és el que feu abans de [configurar l'arrencada segura](49-security.md#windows-and-bitlocker), que és una altra feina.)

![Configuració de Windows amb el xifratge del dispositiu desactivat](images/dual-boot-7.webp)

## Fer espai a Windows

1. Escriviu `disk management` al menú Inici i seleccioneu l'opció **Crea i formata particions del disc dur**.

   ![Cercant "disk management" al menú d'inici de Windows](images/dual-boot-1.webp)

2. Feu clic amb el botó dret a la partició de Windows i trieu **Redueix el volum**.

   ![Clic amb el botó dret a la partició C: a l'Administració de discs i selecció de Redueix el volum](images/dual-boot-2.webp)

3. Introduïu la quantitat en què voleu reduir el volum. Aquesta serà la mida de la vostra futura instal·lació d'Omarchy, inclosa la seva partició d'arrencada.

   ![El quadre de diàleg Redueix amb 51200 MB introduïts com a quantitat a reduir](images/dual-boot-3.webp)

Quan hàgiu acabat, hauríeu de veure una cosa així, on la secció de 50 GB és on s'instal·larà Omarchy en aquest exemple.

![Administració de discs que mostra 50 GB d'espai no assignat després de la partició C:](images/dual-boot-4.webp)

## Instal·lar Omarchy

Arrenqueu amb la memòria USB d'Omarchy i seguiu l'instal·lador com a [Instal·lar Omarchy](02-getting-started.md). L'única diferència arriba després que seleccioneu el disc: se us ofereix l'opció **Free space install**. Seleccioneu-la per evitar que l'instal·lador esborri tot el disc.

![L'instal·lador amb "Free space install (alongside existing data)" seleccionat](images/dual-boot-5.webp)

Confirmeu que tot es veu bé i espereu que la instal·lació acabi com de costum.

![L'instal·lador que demana confirmació per instal·lar Omarchy als 50 GB d'espai lliure](images/dual-boot-6.webp)

## Triar el vostre sistema operatiu en arrencar

La manera de triar entre Omarchy i Windows depèn del vostre carregador d'arrencada, el petit programa que inicia el sistema operatiu. Executeu `omarchy boot backend` per veure quin teniu:

| Mostra | Com arribar a Windows |
| --- | --- |
| `systemd-boot` | Windows apareix tot sol al menú d'arrencada. Si el menú no apareix, manteniu premuda `Space` mentre l'ordinador s'engega. Si Windows no hi apareix, trieu Windows Boot Manager des del menú d'arrencada propi de l'ordinador. |
| `limine` | Executeu `limine-scan` per afegir Windows al menú. Premeu qualsevol tecla tan bon punt s'iniciï Limine per obrir el menú. |

## Tornar a activar BitLocker

Si torneu a activar BitLocker més endavant, inicieu Windows des del menú d'arrencada propi de l'ordinador, no des del d'Omarchy. Si s'inicia des del menú d'Omarchy, Windows demana la seva clau de recuperació de BitLocker.

I si després configureu Secure Boot, [suspendeu BitLocker](49-security.md#windows-and-bitlocker) abans de fer-ho.

## Reinstal·lar Windows

Si aquest ordinador venia amb Windows, la seva clau de producte està emmagatzemada al microprogramari. Executeu `omarchy windows key` per mostrar-la, perquè pugueu tornar a activar Windows si mai el reinstal·leu en aquesta màquina.
