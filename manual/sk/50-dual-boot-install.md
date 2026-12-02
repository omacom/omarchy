# Inštalácia dual boot

Omarchy môžete nainštalovať na jednu partíciu popri Windowse alebo iných inštaláciách.

Táto metóda inštalácie stále predvolene zahŕňa šifrovanie partície LUKS, takže sa v podstate nelíši od inštalácie na celý disk a jednoducho vyžaduje voľné miesto na disku.

## Uvoľnenie miesta vo Windowse

Ak chcete inštalovať popri Windowse, zadajte do ponuky Štart `disk management` a vyberte možnosť **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

Nájdite príslušnú partíciu, kliknite na ňu pravým tlačidlom a vyberte **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Zadajte veľkosť, o ktorú chcete zväzok zmenšiť. Majte na pamäti, že to bude veľkosť vašej budúcej inštalácie Omarchy vrátane zavádzacej partície.

 ![dual-boot-3](images/dual-boot-3.webp)

Po dokončení by ste mali vidieť niečo takéto, kde 50GB sekcia je miesto, kam v tomto príklade nainštalujeme Omarchy.

 ![dual-boot-4](images/dual-boot-4.webp)

## Inštalácia Omarchy

Proces inštalácie Omarchy je v podstate rovnaký ako zvyčajne. Po výbere disku dostanete možnosť **Free space install**. Vyberte túto možnosť, aby ste zabránili vymazaniu celého disku.

 ![dual-boot-5](images/dual-boot-5.webp)

Skontrolujte, či všetko vyzerá dobre, a počkajte, kým sa inštalácia dokončí ako zvyčajne.
 ![dual-boot-6](images/dual-boot-6.webp)

## Pridanie ďalších inštalácií do zavádzača

Po dokončení inštalácie Omarchy si všimnete, že zavádzač Limine je teraz predvolený. Pomocou neho môžete do Limine pridať aj možnosti pre vaše ďalšie inštalácie, napríklad Windows.

Ak chcete pridať ďalšie operačné systémy, spustite `limine-scan` a podľa pokynov pridajte požadované položky do konfigurácie Limine. Ponuka zavádzania zostáva predvolene skrytá a Omarchy spustí po jednej sekunde. Ak chcete vybrať Windows alebo inú položku, stlačte ľubovoľnú klávesu hneď, ako sa Limine spustí; keď sa zobrazí ponuka, použite klávesy so šípkami na výber položky a stlačte Enter. Ak sa Omarchy spustí skôr, než stihnete stlačiť klávesu, reštartujte počítač a skúste to znova.

## Bitlocker

Je dôležité poznamenať, že táto metóda inštalácie nie je kompatibilná s Bitlockerom, pretože ten šifruje celý disk, nielen partíciu. Ak sa zobrazí chyba, že je Bitlocker povolený, spustite Windows, prejdite do **Settings -> Privacy & Security -> Device encryption** a vypnite Bitlocker. Dešifrovanie disku môže chvíľu trvať.

 ![dual-boot-7](images/dual-boot-7.webp)

## Preinštalovanie Windowsu

Ak bol tento počítač dodaný s Windowsom, jeho produktový kľúč je uložený vo firmvéri. Spustite `omarchy windows key`, aby sa zobrazil, takže budete môcť Windows znova aktivovať, ak ho na tomto počítači niekedy preinštalujete.
