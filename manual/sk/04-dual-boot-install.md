# Dual Boot s Windows

Omarchy môžete nainštalovať vedľa Windows (alebo iného OS) na ten istý disk a pri štarte počítača si medzi nimi vyberať. Omarchy potrebuje len nepridelené miesto, ktoré získate zmenšením Windows. Strana s Omarchy je šifrovaná presne ako pri inštalácii na celý disk, pomocou LUKS, štandardného linuxového šifrovania disku.

Celé to má štyri kroky:

1. Vypnite vo Windows [BitLocker](#bitlocker), ak je zapnutý.
2. [Uvoľnite miesto](#making-space-on-windows) zmenšením oddielu Windows.
3. [Nainštalujte Omarchy](#installing-omarchy) do voľného miesta.
4. [Vyberte si svoj OS](#choosing-your-os-at-boot) pri štarte.

Než začnete, zálohujte si všetko, o čo si nemôžete dovoliť prísť. Zmena veľkosti oddielov je rutina, no stále je to operácia na vašom disku.

## BitLocker

BitLocker je šifrovanie disku vo Windows a inštalátor Omarchy sa zastaví, ak ho disk stále používa. Preto ho najprv vypnite:

1. Vo Windows vypnite BitLocker pre všetky jednotky na danom disku v časti **Ovládací panel > Šifrovanie jednotiek BitLocker**, prípadne vypnite **Nastavenia > Ochrana osobných údajov a zabezpečenie > Šifrovanie zariadenia**.
2. Počkajte, kým sa dešifrovanie úplne nedokončí, a až potom zmenšite zväzok.

Pozastavenie BitLockera tu nestačí. (Pozastavenie je to, čo robíte pred [nastavením Secure Boot](49-security.md#windows-and-bitlocker), čo je iná úloha.)

![Nastavenia Windows s vypnutým šifrovaním zariadenia](images/dual-boot-7.webp)

## Making Space on Windows

1. Do ponuky Štart napíšte `disk management` a vyberte možnosť **Vytvoriť a formátovať oddiely pevného disku**.

   ![Vyhľadávanie „disk management“ v ponuke Štart vo Windows](images/dual-boot-1.webp)

2. Pravým tlačidlom kliknite na oddiel Windows a vyberte **Zmenšiť zväzok**.

   ![Kliknutie pravým tlačidlom na oddiel C: v Správe diskov a výber možnosti Zmenšiť zväzok](images/dual-boot-2.webp)

3. Zadajte množstvo, o ktoré chcete zväzok zmenšiť. Bude to veľkosť vašej budúcej inštalácie Omarchy vrátane jej zavádzacieho oddielu.

   ![Dialógové okno Zmenšiť s hodnotou 51200 MB zadanou ako množstvo na zmenšenie](images/dual-boot-3.webp)

Keď skončíte, mali by ste vidieť niečo takéto, kde 50GB sekcia je v tomto príklade miestom, kam sa nainštaluje Omarchy.

![Správa diskov zobrazujúca 50 GB neprideleného miesta za oddielom C:](images/dual-boot-4.webp)

## Installing Omarchy

Spustite systém z USB kľúča Omarchy a prejdite inštalátorom ako v časti [Installing Omarchy](02-getting-started.md). Jediný rozdiel nastane po výbere disku: dostanete možnosť **Free space install**. Vyberte ju, aby inštalátor nevymazal celý disk.

![Inštalátor s vybranou možnosťou „Free space install (alongside existing data)“](images/dual-boot-5.webp)

Skontrolujte, či všetko vyzerá dobre, a počkajte, kým sa inštalácia normálne dokončí.

![Inštalátor žiadajúci potvrdenie inštalácie Omarchy do 50 GB voľného miesta](images/dual-boot-6.webp)

## Choosing your OS at boot

To, ako si vyberiete medzi Omarchy a Windows, závisí od vášho bootloadera, malého programu, ktorý spúšťa operačný systém. Spustite `omarchy boot backend` a uvidíte, ktorý máte:

| Vypíše | Ako sa dostať do Windows |
| --- | --- |
| `systemd-boot` | Windows sa v ponuke zavádzania objaví sám. Ak sa ponuka nezobrazí, počas štartu počítača podržte `Space`. Ak Windows v zozname nie je, vyberte namiesto toho Windows Boot Manager z vlastnej ponuky zavádzania počítača. |
| `limine` | Spustite `limine-scan` a pridajte Windows do ponuky. Hneď ako sa Limine spustí, stlačte ľubovoľnú klávesu a ponuka sa otvorí. |

## Turning BitLocker back on

Ak BitLocker neskôr znova zapnete, spúšťajte Windows z vlastnej ponuky zavádzania počítača, nie z ponuky Omarchy. Pri spustení z ponuky Omarchy si Windows vyžiada svoj kľúč na obnovenie BitLockera.

A ak si potom nastavíte Secure Boot, predtým [pozastavte BitLocker](49-security.md#windows-and-bitlocker).

## Reinstalling Windows

Ak sa tento počítač dodával s Windows, jeho produktový kľúč je uložený vo firmvéri. Spustite `omarchy windows key` a vypíše sa vám, aby ste Windows mohli znova aktivovať, ak ho na tomto počítači niekedy preinštalujete.
