# Aktualizácie

Omarchy a vaše balíčky udržiavate aktuálne cez _Aktualizácia > Omarchy_ v menu Omarchy (`Super + Space`).

Samotné Omarchy sa inštaluje ako bežné balíčky pacman z [repozitára balíčkov Omarchy](https://github.com/omacom-io/omarchy-pkgs), takže aktualizácia nainštaluje [najnovšie vydanie Omarchy](https://github.com/omacom/omarchy/releases), spustí všetky čakajúce migrácie, aby bol váš systém zosynchronizovaný s najnovšou verziou, a aktualizuje všetky systémové balíčky z [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) a [AUR](https://aur.archlinux.org/) (ak máte nainštalované nejaké balíčky z AUR).

Keď vyjdú nové vydania, napravo od vašich hodín sa objaví ikona kruhovej šípky. Kliknite na ňu a proces aktualizácie sa spustí.

![update-available](images/update-available.webp)

### Štyri kanály

Omarchy sa aktualizuje prostredníctvom štyroch kanálov: stable, RC, edge a dev. Nové inštalácie začínajú na kanáli stable (na Apple Silicon na edge, kde si môžete vybrať stable v _Aktualizácia > Kanál_), ktorý sleduje [oficiálne vydania](https://github.com/omacom/omarchy/releases/), ako aj [stabilné zrkadlo Omarchy Arch](https://github.com/omacom-io/omarchy-mirror), ktoré beží s mesačným oneskorením oproti najnovšiemu, aby sme mohli zachytiť všetky nové nekompatibility, ktoré vyžadujú zmeny konfigurácie, skôr, než ľuďom spôsobia problémy.

Ak však chcete pomôcť odhaliť tieto potenciálne problémy, môžete bežať na kanáli edge. Vaše balíčky Omarchy tak budú sledovať najnovšie vývojové zostavy a umožní vám to aktualizovať na najnovšie balíčky Arch hneď, ako budú k dispozícii. Mali by ste to robiť len vtedy, ak máte skúsenosti s Linuxom a viete, ako obnoviť systém, ktorý má problémy.

Pred každým novým hlavným vydaním budeme vykonávať finálne overovanie pomocou kanála RC. Ak máte záujem pomôcť s finálnym dolaďovaním, príďte sa porozprávať do #omarchy-release-candidates na Discorde.

Napokon je tu kanál dev, ktorý prepája Omarchy priamo s git checkoutom zdrojového kódu v `~/omarchy`, skombinovaným s balíčkami edge. Tento kanál by ste mali používať len vtedy, ak ste skúsený používateľ Linuxu, pracujete priamo na Omarchy a ste ochotní tolerovať poruchy.

Medzi kanálmi môžete prepínať pomocou _Aktualizácia > Kanál_ v menu Omarchy (alebo `omarchy channel set <stable|rc|edge|dev>` v termináli, pričom `omarchy channel current` vám ukáže, kde sa nachádzate).

### Prepínanie kernelov

Omarchy bootuje svoj vlastný kernel `linux-omarchy`, ale vedľa neho môžete mať nainštalované aj iné, napríklad štandardný kernel Arch `linux` alebo experimentálnu zostavu, ktorú testujete. Keď ich je viac ako jeden, _Aktualizácia > Kernel_ v menu Omarchy ich zobrazí so začiarknutím pri tom, ktorý sa bootuje predvolene. Vyberte iný, raz zadajte svoje heslo a po ďalšom reštarte sa nabootuje on. Ostatné kernely zostanú v bootovacom menu, takže si stále môžete ručne vybrať jeden z nich, ak vám nový predvolený spôsobí problémy. V termináli slúži `omarchy kernel` na zobrazenie aktuálneho predvoleného, `omarchy kernel list` na to, čo je nainštalované, a `omarchy kernel set <kernel>` na prepnutie.

### Aktualizácie firmvéru

Vaše balíčky nie sú to jediné, čo zastaráva. Mnoho laptopov a periférií dodáva firmvér BIOS, SSD a dokov prostredníctvom Linux Vendor Firmware Service a _Aktualizácia > Firmvér_ v menu Omarchy stiahne a nainštaluje všetko, čo má váš hardvér pripravené. Pri prvom spustení nainštaluje `fwupd`. Veľa firmvéru sa dá zapísať len počas reštartu, takže sa nečudujte, ak vás o jeden požiada.

Keď potrebujete zmeniť nastavenie v samotnom BIOSe, podržte `Alt` v systémovom menu (`Super + Escape`) a _Reštartovať_ sa zmení na _Reštartovať do BIOSu_, čo reštartuje priamo do nastavenia firmvéru bez toho, aby ste museli pri boote stihnúť správny kláves. Z terminálu je to `omarchy system firmware`.

### Varovanie pred priamymi aktualizáciami cez pacman/yay

Ak už Arch poznáte, možno vás láka jednoducho spustiť `pacman -Syu` alebo `yay -Syu` sami, ale ak to urobíte, vynecháte snapshot, migrácie a aktualizácie konfigurácie, ktoré Omarchy spúšťa spolu s novými balíčkami. Preto Omarchy priamu aktualizáciu systému skutočne zastaví a namiesto toho vás odkáže na `omarchy update`. (Ak naozaj viete, čo robíte, ochrana vám povie, ako ju pre jednu transakciu obísť.)

### Vrátenie zlých aktualizácií

Ak budete mať po vykonaní aktualizácie niekedy problém, môžete systém vrátiť späť do snapshotu vytvoreného pred aktualizáciou. Pri nových inštaláciách vyberte _Systém > Snapshoty_ v menu Omarchy alebo podržte `Space` počas štartu počítača a vyberte snapshot spred aktualizácie. Pri starších inštaláciách, ktoré bootujú s Limine, stlačte pri štarte Limine ľubovoľný kláves a vyberte snapshot tam. Pozrite si [systémové snapshoty](47-system-snapshots.md), ako zo snapshotu opäť urobiť váš systém.

![bootloader](images/bootloader.webp)

Ak sa vám nejakým spôsobom poškodili konfiguračné súbory, môžete tiež vykonať preinštalovanie Omarchy pomocou `omarchy reinstall` v termináli. Tým sa preinštalujú všetky predvolené balíčky Omarchy, prepne vás to na stable (na Apple Silicon na edge), downgradujú sa všetky balíčky, ktoré sú príliš nové, a obnovia sa všetky konfiguračné súbory. Upozorňujeme, že pri tom sa prepíšu všetky vaše používateľské zmeny konfigurácie oproti predvoleným nastaveniam Omarchy!
