# Inštalácia Dual Boot

Omarchy môžete nainštalovať na jednu oblasť popri Windowse alebo iných inštaláciách.

Tento spôsob inštalácie stále štandardne zahŕňa šifrovanie oblasti pomocou LUKS, takže sa v podstate nijako nelíši od inštalácie na celý disk a jednoducho len vyžaduje, aby bolo na disku k dispozícii voľné miesto.

## Uvoľnenie miesta vo Windowse

Ak chcete inštaláciu popri Windowse, zadajte do ponuky Štart `disk management` a vyberte možnosť **Vytvoriť a formátovať oblasti pevného disku**.

 ![dual-boot-1](images/dual-boot-1.webp)

Ak Windows používa BitLocker, najprv ho [vypnite](#bitlocker). Potom kliknite pravým tlačidlom na oblasť a vyberte **Zmenšiť zväzok**.

![dual-boot-2](images/dual-boot-2.webp)

 Zadajte veľkosť, o ktorú chcete zväzok zmenšiť. Upozorňujeme, že to bude veľkosť vašej budúcej inštalácie Omarchy vrátane zavádzacej oblasti.

 ![dual-boot-3](images/dual-boot-3.webp)

Keď skončíte, mali by ste vidieť niečo takéto, kde 50 GB časť je tá, kam v tomto príklade nainštalujeme Omarchy.

 ![dual-boot-4](images/dual-boot-4.webp)

## Inštalácia Omarchy

Proces inštalácie Omarchy je v podstate rovnaký ako zvyčajne. Po výbere disku dostanete možnosť **Inštalácia do voľného miesta**. Vyberte túto možnosť, aby ste zabránili vymazaniu celého disku.

 ![dual-boot-5](images/dual-boot-5.webp)

Skontrolujte, či všetko vyzerá dobre, a počkajte, kým sa inštalácia ako zvyčajne dokončí.
 ![dual-boot-6](images/dual-boot-6.webp)

## Výber operačného systému pri zavádzaní

Spustite `omarchy-boot-backend`, aby ste zistili, akú ponuku zavádzania máte:

- **`systemd-boot`:** Windows sa v ponuke zobrazí sám. Ak sa ponuka nezobrazí, počas spúšťania počítača podržte `Space`. Ak Windows nie je v zozname, namiesto toho vyberte Windows Boot Manager z vlastnej ponuky zavádzania vášho počítača.
- **`limine`:** Spustite `limine-scan`, aby ste pridali Windows do ponuky. Hneď ako sa Limine spustí, stlačte ľubovoľnú klávesu, aby ste otvorili ponuku.

## BitLocker

Inštalátor sa zastaví, ak disk stále používa BitLocker. Vo Windowse vypnite BitLocker pre každú jednotku na tom disku v časti **Ovládací panel > BitLocker Drive Encryption** alebo vypnite **Nastavenia > Ochrana osobných údajov a zabezpečenie > Šifrovanie zariadenia**. Pred zmenšením zväzku počkajte, kým sa dešifrovanie nedokončí. Pozastavenie BitLockera nestačí.

 ![dual-boot-7](images/dual-boot-7.webp)

Ak BitLocker neskôr znova zapnete, pred nastavením Secure Boot ho [pozastavte](48-security.md#windows-and-bitlocker).

## Preinštalovanie Windowsu

Ak sa tento počítač dodával s Windowsom, jeho produktový kľúč je uložený vo firmvéri. Spustite `omarchy windows key`, aby ste ho vypísali, aby ste mohli Windows znova aktivovať, ak ho na tomto počítači niekedy preinštalujete.
