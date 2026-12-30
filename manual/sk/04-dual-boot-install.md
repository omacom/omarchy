# Dual Boot s Windows

Omarchy môžete nainštalovať vedľa Windows (alebo iného OS) na ten istý disk a pri štarte počítača si medzi nimi vybrať. Omarchy potrebuje len nepridelené miesto, ktoré vytvoríte zmenšením Windows. Strana s Omarchy je šifrovaná presne ako pri inštalácii na celý disk, pomocou LUKS, štandardného linuxového šifrovania disku.

Celé to má štyri kroky:

1. Vo Windows vypnite [BitLocker](#bitlocker), ak je zapnutý.
2. [Uvoľnite miesto](#making-space-on-windows) zmenšením oddielu Windows.
3. [Nainštalujte Omarchy](#installing-omarchy) do voľného miesta.
4. Pri štarte si [vyberte svoj OS](#choosing-your-os-at-boot).

Predtým, než začnete, si zálohujte všetko, o čo si nemôžete dovoliť prísť. Zmena veľkosti oddielov je rutina, ale stále je to chirurgický zásah do vášho disku.

## BitLocker

BitLocker je šifrovanie disku vo Windows a inštalátor Omarchy sa zastaví, ak ho disk stále používa. Takže ho najprv vypnite:

1. Vo Windows vypnite BitLocker pre každý disk na tom disku v **Ovládací panel > Šifrovanie jednotiek BitLocker** alebo vypnite **Nastavenia > Ochrana osobných údajov a zabezpečenie > Šifrovanie zariadenia**.
2. Pred zmenšením zväzku počkajte, kým sa dešifrovanie dokončí.

Pozastavenie BitLockera tu nestačí. (Pozastavenie je to, čo robíte pred [nastavením Secure Boot](49-security.md#windows-and-bitlocker), čo je iná úloha.)

![Nastavenia Windows s vypnutým šifrovaním zariadenia](images/dual-boot-7.webp)

## Uvoľnenie miesta vo Windows

1. Do ponuky Štart zadajte `disk management` a vyberte možnosť **Vytvoriť a formátovať oddiely pevného disku**.

![Vyhľadávanie „disk management“ v ponuke Štart vo Windows](images/dual-boot-1.webp)

2. Kliknite pravým tlačidlom na oddiel Windows a vyberte **Zmenšiť zväzok**.

![Kliknutie pravým tlačidlom na oddiel C: v Správe diskov a výber možnosti Zmenšiť zväzok](images/dual-boot-2.webp)

3. Zadajte veľkosť, o ktorú chcete zväzok zmenšiť. Bude to veľkosť vašej budúcej inštalácie Omarchy vrátane jej bootovacieho oddielu.

![Dialógové okno Zmenšiť s hodnotou 51200 MB zadanou ako veľkosť zmenšenia](images/dual-boot-3.webp)

Keď skončíte, mali by ste vidieť niečo takéto, kde 50GB časť je v tomto príklade miestom, kam sa Omarchy nainštaluje.

![Správa diskov zobrazujúca 50 GB neprideleného miesta za oddielom C:](images/dual-boot-4.webp)

## Inštalácia Omarchy

Nabootujte USB kľúč s Omarchy a prejdite inštalátorom ako v časti [Inštalácia Omarchy](02-getting-started.md). Jediný rozdiel príde po výbere disku: dostanete možnosť **Inštalácia do voľného miesta**. Vyberte ju, aby inštalátor nevymazal celý disk.

![Inštalátor s vybranou možnosťou „Free space install (alongside existing data)“](images/dual-boot-5.webp)

Skontrolujte, či všetko vyzerá dobre, a počkajte, kým sa inštalácia normálne dokončí.

![Inštalátor žiadajúci potvrdenie inštalácie Omarchy do 50 GB voľného miesta](images/dual-boot-6.webp)

## Výber operačného systému pri štarte

To, ako si vyberiete medzi Omarchy a Windows, závisí od vášho bootloadera, malého programu, ktorý spúšťa operačný systém. Spustite `omarchy boot backend` a uvidíte, ktorý máte:

| Čo vypíše | Ako sa dostať do Windows |
| --- | --- |
| `systemd-boot` | Windows sa v bootovacom menu zobrazí sám. Ak sa menu nezobrazí, počas štartu počítača podržte `Space`. Ak Windows nie je v zozname, namiesto toho vyberte Windows Boot Manager z vlastného bootovacieho menu vášho počítača. |
| `limine` | Spustite `limine-scan` a pridajte Windows do menu. Hneď ako sa Limine spustí, stlačte ľubovoľnú klávesu a menu sa otvorí. |

## Opätovné zapnutie BitLockera

Ak BitLocker neskôr znova zapnete, spúšťajte Windows z vlastného bootovacieho menu vášho počítača, nie z menu Omarchy. Keď sa Windows spustí z menu Omarchy, vyžiada si svoj obnovovací kľúč BitLockera.

A ak si potom nastavíte Secure Boot, predtým [pozastavte BitLocker](49-security.md#windows-and-bitlocker).

## Preinštalovanie Windows

Ak bol tento počítač dodaný s Windows, jeho produktový kľúč je uložený vo firmvéri. Spustite `omarchy windows key` a vypíše sa vám, aby ste si Windows mohli znova aktivovať, ak ho na tomto počítači niekedy preinštalujete.
