# Začíname

Omarchy sa inštaluje pomocou ISO. Môžete si vybrať medzi inštaláciou na celý disk, ktorá prevezme celý disk, alebo inštaláciou do voľného miesta, ktorá umiestni Omarchy do neprideleného miesta na disku — takto robíte dual boot popri Windows alebo inom OS (pozri [inštalácia dual boot](50-dual-boot-install.md) — všimnite si, že vo Windows budete musieť najprv vypnúť BitLocker). Tak či onak je inštalácia vždy úplne zašifrovaná a možnosť celého disku vymaže vybraný disk, takže si pred použitím existujúceho disku určite urobte zálohu!

Na Macu s Apple Silicon inštalujete namiesto toho z macOS, bez ISO alebo USB kľúča. Pozri [Omarchy pre Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Najprv si [stiahnite Omarchy ISO](https://omarchy.org/), dajte ho na USB kľúč (použite [Rufus](https://rufus.ie/) vo Windows, [balenaEtcher](https://etcher.balena.io/) na Macu alebo [caligula](https://github.com/ifd3f/caligula) v Linuxe) a bootujte z kľúča.

Existujú tri ISO, takže si vyberte to pre váš stroj:

- **x86** pre PC s procesorom Intel alebo AMD.
- **ARM** pre NVIDIA DGX Spark, RTX Spark laptopy od ASUS a Dell a Raspberry Pi 4.
- **Snapdragon** pre laptopy s procesorom Qualcomm Snapdragon.

V pevninskej Číne si namiesto toho stiahnite ISO China edition z [omarchy.cn](https://omarchy.cn/).

Omarchy podporuje Secure Boot a [nastavíte si ho](48-security.md#secure-boot), keď je Omarchy nainštalovaný. Samotný USB kľúč s ním zatiaľ nemôže štartovať, takže pred bootovaním kľúča vypnite **Secure Boot** v nastaveniach UEFI, ale **TPM 2.0** nechajte zapnuté.

Nie ste pripravení inštalovať? Stlačte `Space` na uvítacej obrazovke inštalátora a vyskúšajte si úplný desktop Omarchy bez toho, aby ste sa dotkli svojich diskov. Hardvér a ovládače vášho stroja sú nastavené pre reláciu, takže si môžete naozaj otestovať Wi-Fi, zvuk, témy a aplikácie.

Potom odpovedzte na konfiguračné otázky a potvrďte ich takto:

 ![install-config](images/install-config.webp)

Potom vyberte disk pre vašu inštaláciu, pohodlne sa usaďte a sledujte inštalačnú šou. Na najrýchlejších moderných strojoch to môže byť hotové za menej než minútu, ale ani na staršom počítači by to nemalo trvať viac než 5 minút.

 ![install-done](images/install-done.webp)

Teraz ste pripravení na Omarchy!

### Použite káblovú alebo 2.4ghz klávesnicu!

Šifrovanie celého disku vám pri spustení nedovolí zadať heslo z Bluetooth klávesnice. Rovnako ako nemôžete použiť Bluetooth klávesnicu na vstup do BIOS na PC. Budete potrebovať klávesnicu, ktorá buď používa 2.4ghz dongle, alebo kábel (čo je aj tak oveľa príjemnejšie kvôli latencii!). Osobne milujem [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Inštalácia pre iného vlastníka

Ak nastavujete stroj pre niekoho iného — člena rodiny, nového zamestnanca, kupujúceho — nemali by ste odpovedať na osobné otázky v jeho mene. Stlačte `Ctrl + C` na úplne prvej obrazovke inštalátora (výber klávesnice) a Omarchy namiesto toho ponúkne prípravu stroja pre iného vlastníka. Systém sa nainštaluje hneď, ale celé osobné nastavenie — rozloženie klávesnice, používateľské meno, heslo — sa odloží, až kým sa stroj prvýkrát nespustí. Disk je stále zašifrovaný a heslo, ktoré si nový vlastník vyberie pri tom prvom spustení, sa stane aj šifrovacím heslom. (Stroj, ktorý ste už používali, môžete odovzdať aj bez preinštalovania — pozri [resetovanie počítača](48-security.md).)

### Bezobslužné inštalácie

ISO sa môže nainštalovať aj úplne samo — bez klávesnice, bez sprievodcu — keď dostane svoju konfiguráciu na druhom disku. Takto sa má Omarchy používať ako základný obraz pre VM a flotilové stroje. Pozri [bezobslužné inštalácie](51-unattended-installs.md).

### Šifrovanie

Omarchy sa vždy inštaluje so šifrovaním. Je to bezpečná, zodpovedná voľba pre každý počítač, ktorý sa môže prípadne stratiť alebo byť ukradnutý. Nechcete, aby ktokoľvek s prístupom k vášmu hardvéru mohol získať vaše dáta!

Pre stroj, ktorý sa musí spustiť bez toho, aby tam niekto zadával heslo disku, ako vzdialený stroj alebo stroj, ktorý ste odovzdali agentovi, namiesto toho zapnite [Passwordless login](48-security.md#passwordless-login).

### Jazyk

Omarchy hovorí 50 jazykmi — rovnakou sadou ako omarchy.org — a predvolená je angličtina. Na prepnutie otvorte menu Omarchy a prejdite do _Setup > Region > Language_ alebo spustite `omarchy language <code>` v termináli (`omarchy language list` zobrazí kódy). Menu, desktop a vlastné oznámenia Omarchy okamžite zmenia jazyk a každá aplikácia, ktorú potom otvoríte, ich nasleduje tiež. Aplikácie, ktoré už boli otvorené, sa prepnú, keď ich reštartujete.

Ak chcete jazyk zachovať, ale písať dátumy, časy, čísla, peniaze, jednotky a formáty papiera tak, ako to robí iný región (povedzme angličtina s európskymi dátumami a 24-hodinovými hodinami), vyberte región v _Setup > Region > Formats_, kde každá voľba zobrazuje ukážku, alebo spustite `omarchy region formats <code>` (`omarchy region formats list` zobrazí kódy). _Same as language_ sa vráti k vlastným formátom jazyka. Podobne ako prepnutie jazyka zasiahne aplikácie, ktoré potom otvoríte.

Omarchy prichádza v dvoch edíciách. China edition má čínske zrkadlá Omarchy a aplikácie, ktoré fungujú v pevninskej Číne namiesto zablokovaných, s ich klávesovými skratkami; global edition je všetko ostatné. Inštalátor vyberie China edition podľa časového pásma pevninskej Číny. Na prepnutie vyberte _China_ alebo _Global_ v _Setup > Region > Edition_ alebo spustite `omarchy region set cn` alebo `omarchy region set global`. Okamžite to pridá aplikácie a klávesové skratky edície a aktualizuje systém z jej zrkadiel; vývojárske nástroje ako npm, pip a Go nasledujú po vašom ďalšom reštarte.

### Pomoc, ak uviaznete

Ak uviaznete, zvyčajne môžete nájsť niekoho ochotného pomôcť v kanáli _#omarchy-help_ na [komunitnom Discorde](https://omarchy.org/discord).
