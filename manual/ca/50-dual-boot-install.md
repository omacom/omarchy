# Instal·lació amb arrencada dual

Pots instal·lar Omarchy en una única partició juntament amb Windows o altres instal·lacions.

Aquest mètode d'instal·lació continua xifrant la partició amb LUKS, de manera que a la pràctica no és diferent d'una instal·lació a tot el disc i només requereix que hi hagi espai lliure disponible al disc.

## Fer espai a Windows

Per instal·lar-lo juntament amb Windows, escriu `disk management` al menú d'inici i selecciona l'opció **Crea i formata particions del disc dur**.

 ![dual-boot-1](images/dual-boot-1.webp)

Si Windows utilitza BitLocker, [desactiva'l](#bitlocker) primer. A continuació, fes clic amb el botó dret a la partició i tria **Redueix el volum**.

![dual-boot-2](images/dual-boot-2.webp)

 Introdueix la quantitat en què vols reduir el volum. Tingues en compte que aquesta serà la mida de la teva futura instal·lació d'Omarchy, inclosa la partició d'arrencada.

 ![dual-boot-3](images/dual-boot-3.webp)

Quan hagis acabat, hauries de veure una cosa com aquesta, en què la secció de 50GB és on instal·larem Omarchy en aquest exemple.

 ![dual-boot-4](images/dual-boot-4.webp)

## Instal·lar Omarchy

El procés d'instal·lació d'Omarchy és a la pràctica el mateix que el normal. Després de seleccionar el disc, tindràs l'opció **Instal·lació en espai lliure**. Selecciona aquesta opció per evitar esborrar tot el disc.

 ![dual-boot-5](images/dual-boot-5.webp)

Confirma que tot sembla correcte i espera que la instal·lació acabi com de costum.
 ![dual-boot-6](images/dual-boot-6.webp)

## Triar el teu sistema operatiu a l'arrencada

Executa `omarchy-boot-backend` per veure quin menú d'arrencada tens:

- **`systemd-boot`:** Windows apareix sol al menú. Si el menú no apareix, mantén premut `Space` mentre l'ordinador s'inicia. Si Windows no apareix a la llista, tria en el seu lloc Windows Boot Manager des del menú d'arrencada propi de l'ordinador.
- **`limine`:** Executa `limine-scan` per afegir Windows al menú. Prem qualsevol tecla tan bon punt s'iniciï Limine per obrir el menú.

## BitLocker

L'instal·lador s'atura si el disc encara utilitza BitLocker. A Windows, desactiva BitLocker per a totes les unitats d'aquest disc a **Tauler de control > Xifratge d'unitat BitLocker**, o desactiva **Configuració > Privadesa i seguretat > Xifratge del dispositiu**. Espera fins que acabi de desxifrar abans de reduir el volum. Suspendre BitLocker no n'hi ha prou.

 ![dual-boot-7](images/dual-boot-7.webp)

Si més endavant tornes a activar BitLocker, inicia Windows des del menú d'arrencada propi de l'ordinador en lloc del d'Omarchy. Si s'inicia des del menú d'Omarchy, Windows demana la seva clau de recuperació de BitLocker. I [suspèn BitLocker](48-security.md#windows-and-bitlocker) abans de configurar Secure Boot.

## Reinstal·lar Windows

Si aquest ordinador venia amb Windows, la seva clau de producte està emmagatzemada al microprogramari. Executa `omarchy windows key` per imprimir-la, perquè puguis activar Windows de nou si algun cop el reinstal·les en aquesta màquina.
