# Inštalácia Omarchy

Na Macu s Apple Silicon inštalujete namiesto toho z macOS, bez ISO ani USB kľúča. Pozrite si [Omarchy pre Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Na ostatných podporovaných počítačoch sa Omarchy inštaluje z USB kľúča za menej než minútu na najrýchlejších moderných počítačoch a maximálne za 5 minút aj na staršom počítači. Inštalácia je vždy plne šifrovaná a inštalácia na celý disk vymaže vybraný disk, takže si pred použitím existujúceho disku určite urobte zálohu!

1. [Stiahnite si ISO Omarchy](https://omarchy.org/) pre váš počítač (pozrite si časť [ktoré ISO](#which-iso) nižšie).
2. Nahrajte ho na USB kľúč. Použite [Rufus](https://rufus.ie/) v systéme Windows, [balenaEtcher](https://etcher.balena.io/) na Macu alebo [caligula](https://github.com/ifd3f/caligula) v Linuxe.
3. Vypnite **Secure Boot** v nastaveniach UEFI (na obrazovke firmvéru, ktorú staršie PC nazývajú BIOS), ale **TPM 2.0** nechajte zapnuté. Omarchy podporuje Secure Boot, ale samotný USB kľúč sa s ním zapnutým zatiaľ nedokáže spustiť, takže si ho [nastavíte](49-security.md#secure-boot) až po nainštalovaní Omarchy.
4. Nabootujte z kľúča.
5. Odpovedzte na konfiguračné otázky a potvrďte ich takto:

![Prehľadná tabuľka inštalátora s vašimi odpoveďami, pod ňou Áno a „Nie, zmeniť to“](images/install-config.webp)

6. Vyberte disk pre svoju inštaláciu, pohodlne sa usaďte a sledujte, ako sa inštalačná šou rozbehne.

![Inštalátor oznamujúci, že Omarchy bolo nainštalované za 2.51 sekundy, s tlačidlom Reboot Now](images/install-done.webp)

A teraz je čas na Omarchy!

Ešte nie ste pripravení na inštaláciu? Stlačte `Space` na uvítacej obrazovke inštalátora a vyskúšajte si kompletnú pracovnú plochu Omarchy bez toho, aby ste sa dotkli svojich diskov. Hardvér a ovládače vášho počítača sa pre túto reláciu nastavia, takže si môžete naozaj otestovať Wi-Fi, zvuk, témy a aplikácie.

### Ktoré ISO

K dispozícii sú tri ISO, takže si vyberte to pre váš počítač:

- **x86** pre PC s procesorom Intel alebo AMD.
- **ARM** pre NVIDIA DGX Spark, laptopy RTX Spark od ASUS a Dell a Raspberry Pi 4.
- **Snapdragon** pre laptopy s procesorom Qualcomm Snapdragon.

V pevninskej Číne si ISO edície pre Čínu namiesto toho stiahnite z [omarchy.cn](https://omarchy.cn/).

### Celý disk alebo dual boot

Inštalátor ponúka dva druhy inštalácie:

- **Inštalácia na celý disk** prevezme celý disk a vymaže ho.
- **Inštalácia do voľného miesta** umiestni Omarchy do neprideleného miesta na disku. Takto môžete mať dual boot popri Windowse alebo inom OS. Najprv budete musieť vo Windowse vypnúť BitLocker. Pozrite si [inštaláciu v dual boote](04-dual-boot-install.md).

### Použite káblovú klávesnicu alebo klávesnicu na 2.4ghz!

Šifrovanie celého disku vám pri spustení nedovolí zadať heslo z Bluetooth klávesnice, rovnako ako nemôžete použiť Bluetooth klávesnicu na vstup do BIOSu na PC. Budete potrebovať klávesnicu, ktorá buď používa 2.4ghz dongle, alebo kábel (čo je aj tak oveľa príjemnejšie kvôli latencii!). Ja osobne milujem [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Inštalácia pre iného majiteľa

Ak nastavujete počítač pre niekoho iného (člena rodiny, nového zamestnanca, kupujúceho), nemali by ste osobné otázky zodpovedať za nich. Stlačte `Ctrl + C` na úplne prvej obrazovke inštalátora (výber klávesnice) a Omarchy namiesto toho ponúkne prípravu počítača pre iného majiteľa.

Systém sa nainštaluje hneď, ale celé osobné nastavenie (rozloženie klávesnice, používateľské meno, heslo) sa odloží, kým sa počítač prvýkrát nespustí. Disk je stále šifrovaný a heslo, ktoré si nový majiteľ vyberie pri tomto prvom spustení, sa stane aj šifrovacím heslom.

Počítač, ktorý ste už používali, môžete odovzdať aj bez preinštalovania. Pozrite si [resetovanie počítača](49-security.md).

### Inštalácie bez obsluhy

ISO sa dokáže nainštalovať aj úplne samo, bez klávesnice a bez sprievodcu, keď dostane svoju konfiguráciu na druhom disku. Takto môžete Omarchy používať ako základný obraz pre VM a flotilu počítačov. Pozrite si [inštalácie bez obsluhy](06-unattended-installs.md).

### Šifrovanie

Neexistuje možnosť inštalácie bez šifrovania. Je to bezpečná a zodpovedná voľba pre každý počítač, ktorý sa môže stratiť alebo byť ukradnutý. Nechcete, aby ktokoľvek s prístupom k vášmu hardvéru mohol získať vaše dáta!

Pre počítač, ktorý sa musí spustiť bez toho, aby tam niekto bol a zadal heslo disku, napríklad vzdialený počítač alebo počítač, ktorý ste odovzdali agentovi, si namiesto toho zapnite [Prihlásenie bez hesla](49-security.md#passwordless-login).

### Jazyk

Omarchy hovorí 50 jazykmi, rovnakou sadou ako omarchy.org, a predvolená je angličtina. Ak chcete jazyk prepnúť, otvorte menu Omarchy a prejdite do _Nastavenie > Región > Jazyk_ alebo v termináli spustite `omarchy language <code>` (`omarchy language list` zobrazí kódy). Menu, pracovná plocha a vlastné oznámenia Omarchy zmenia jazyk okamžite a každá aplikácia, ktorú otvoríte potom, ich bude nasledovať tiež. Aplikácie, ktoré už boli otvorené, sa prepnú po ich reštartovaní.

![Menu Omarchy prepínajúce medzi angličtinou, katalánčinou, gréčtinou, poľštinou a sinhalčinou](images/language-menu.webp)

Ak si chcete jazyk ponechať, ale písať dátumy, časy, čísla, peniaze, jednotky a veľkosti papiera tak, ako to robí iný región (napríklad angličtina s európskymi dátumami a 24-hodinovými hodinami), vyberte si región v _Nastavenie > Región > Formáty_, kde každá voľba zobrazuje ukážku, alebo spustite `omarchy region formats <code>` (`omarchy region formats list` zobrazí kódy). _Rovnaké ako jazyk_ vás vráti k vlastným formátom jazyka. Rovnako ako prepnutie jazyka, aj toto sa dostane k aplikáciám, ktoré otvoríte potom.

Omarchy prichádza v dvoch edíciách. Edícia pre Čínu má čínske mirrory Omarchy (servery, z ktorých sa sťahujú aktualizácie) a aplikácie, ktoré fungujú v pevninskej Číne namiesto zablokovaných, spolu s ich klávesovými skratkami. Globálna edícia je všetko ostatné. Inštalátor vyberie edíciu pre Čínu podľa časového pásma pevninskej Číny.

Ak chcete prepnúť, vyberte _Čína_ alebo _Globálna_ v _Nastavenie > Región > Edícia_ alebo spustite `omarchy region set cn` alebo `omarchy region set global`. Okamžite pridá aplikácie a klávesové skratky edície a aktualizuje systém z jej mirrorov; vývojárske nástroje ako npm, pip a Go budú nasledovať po vašom ďalšom reštarte.

### Pomoc, ak sa zaseknete

Ak sa zaseknete, zvyčajne nájdete niekoho ochotného pomôcť v kanáli _#omarchy-help_ na [komunitnom Discorde](https://omarchy.org/discord).
