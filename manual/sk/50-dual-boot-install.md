# Inštalácia v režime dual boot

Omarchy môžete nainštalovať na jednu partíciu popri systéme Windows alebo iných inštaláciách.

Tento spôsob inštalácie partíciu stále šifruje pomocou LUKS, takže sa v podstate nelíši od inštalácie na celý disk a jednoducho vyžaduje, aby bolo na disku k dispozícii voľné miesto.

## Uvoľnenie miesta vo Windows

Ak chcete inštalovať popri systéme Windows, do ponuky Štart napíšte `disk management` a vyberte možnosť **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

Ak Windows používa BitLocker, najprv ho [vypnite](#bitlocker). Potom kliknite pravým tlačidlom myši na partíciu a vyberte možnosť **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Zadajte veľkosť, o ktorú chcete zväzok zmenšiť. Majte na pamäti, že to bude veľkosť vašej budúcej inštalácie Omarchy vrátane zavádzacej partície.

 ![dual-boot-3](images/dual-boot-3.webp)

Keď skončíte, mali by ste vidieť niečo podobné, kde 50GB časť je v tomto príklade miestom, kam nainštalujeme Omarchy.

 ![dual-boot-4](images/dual-boot-4.webp)

## Inštalácia Omarchy

Proces inštalácie Omarchy je v podstate rovnaký ako zvyčajne. Po výbere disku dostanete možnosť **Free space install**. Vyberte túto možnosť, aby ste zabránili vymazaniu celého disku.

 ![dual-boot-5](images/dual-boot-5.webp)

Skontrolujte, či všetko vyzerá dobre, a počkajte na dokončenie inštalácie ako zvyčajne.
 ![dual-boot-6](images/dual-boot-6.webp)

## Výber operačného systému pri spustení

Spustite `omarchy-boot-backend`, aby ste zistili, ktorú ponuku spúšťania máte:

- **`systemd-boot`:** Windows sa v ponuke zobrazí sám. Ak sa ponuka nezobrazí, počas spúšťania počítača podržte `Space`. Ak Windows nie je v zozname, namiesto toho vyberte Windows Boot Manager vo vlastnej ponuke spúšťania vášho počítača.
- **`limine`:** Spustite `limine-scan`, aby ste pridali Windows do ponuky. Hneď po spustení Limine stlačte ľubovoľný kláves, aby ste otvorili ponuku.

## BitLocker

Inštalátor sa zastaví, ak disk stále používa BitLocker. Vo Windows vypnite BitLocker pre každú jednotku na danom disku v časti **Control Panel > BitLocker Drive Encryption** alebo vypnite možnosť **Settings > Privacy & security > Device encryption**. Pred zmenšením zväzku počkajte, kým sa dešifrovanie nedokončí. Pozastavenie BitLockera nestačí.

 ![dual-boot-7](images/dual-boot-7.webp)

Ak BitLocker neskôr znova zapnete, spúšťajte Windows z vlastnej ponuky spúšťania vášho počítača, nie z ponuky Omarchy. Ak sa Windows spustí z ponuky Omarchy, vyžiada si svoj obnovovací kľúč BitLockera. A pred nastavením Secure Boot [pozastavte BitLocker](48-security.md#windows-and-bitlocker).

## Preinštalovanie Windows

Ak bol tento počítač dodaný so systémom Windows, jeho produktový kľúč je uložený vo firmvéri. Spustite `omarchy windows key`, aby ste ho zobrazili, aby ste mohli Windows znova aktivovať, ak ho na tomto počítači niekedy preinštalujete.
