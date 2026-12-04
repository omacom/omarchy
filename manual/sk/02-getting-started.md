# Začíname

Omarchy sa inštaluje pomocou ISO. Môžete si vybrať medzi inštaláciou na celý disk, ktorá zaberie celý disk, alebo inštaláciou do voľného priestoru, ktorá umiestni Omarchy do neprideleného priestoru na disku — takto môžete mať dual boot popri Windowse alebo inom OS (pozrite si [inštalácia s dual bootom](50-dual-boot-install.md) — všimnite si, že vo Windowse budete musieť najprv vypnúť BitLocker). Tak či onak, inštalácia predvolene používa úplné šifrovanie a možnosť celého disku vymaže vybraný disk, takže si pred použitím existujúceho disku určite urobte zálohu!

Na Macu s Apple Silicon inštalujete namiesto toho z macOS, bez ISO alebo USB kľúča. Pozrite si [Omarchy pre Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Najprv si [stiahnite ISO Omarchy](https://omarchy.org/), dajte ho na USB kľúč (použite [Rufus](https://rufus.ie/) vo Windowse, [balenaEtcher](https://etcher.balena.io/) na Macu alebo [caligula](https://github.com/ifd3f/caligula) na Linuxe) a nabootujte z kľúča.

Pred bootovaním z USB kľúča vypnite v nastaveniach UEFI **Secure Boot**, ale **TPM 2.0** nechajte zapnuté. [Secure Boot si môžete nastaviť](48-security.md#secure-boot), keď už bude Omarchy nainštalované.

Potom odpovedzte na konfiguračné otázky a potvrďte ich takto:

 ![install-config](images/install-config.webp)

Potom vyberte disk pre inštaláciu a pohodlne sa usaďte a sledujte inštalačnú šou. Na najrýchlejších moderných strojoch to môže byť hotové za menej než minútu, ale ani na staršom počítači by to nemalo trvať viac než 5 minút.

 ![install-done](images/install-done.webp)

Teraz ste pripravení na Omarchy!

### Používajte káblovú klávesnicu alebo klávesnicu s 2.4ghz!

Šifrovanie celého disku vám pri spustení neumožní zadať heslo z Bluetooth klávesnice. Rovnako ako nemôžete použiť Bluetooth klávesnicu na vstup do BIOSu na PC. Budete potrebovať klávesnicu, ktorá používa buď 2.4ghz dongle, alebo kábel (čo je aj tak oveľa lepšie kvôli latencii!). Ja osobne milujem [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Inštalácia pre iného majiteľa

Ak nastavujete stroj pre niekoho iného — člena rodiny, nového zamestnanca, kupujúceho — nemali by ste osobné otázky zodpovedať za nich. Stlačte `Ctrl + C` na úplne prvej obrazovke inštalátora (výber klávesnice) a Omarchy namiesto toho ponúkne prípravu stroja pre iného majiteľa. Systém sa nainštaluje hneď, ale celé osobné nastavenie — rozloženie klávesnice, používateľské meno, heslo — sa odloží až do prvého spustenia stroja. Disk je stále šifrovaný a heslo, ktoré si nový majiteľ vyberie pri tom prvom spustení, sa stane aj šifrovacím heslom. (Stroj, ktorý ste už používali, môžete odovzdať aj bez preinštalovania — pozrite si [resetovanie počítača](48-security.md).)

### Bezobslužné inštalácie

ISO sa dokáže nainštalovať aj úplne samo — bez klávesnice, bez sprievodcu — keď dostane svoju konfiguráciu na druhom disku. Takto môžete s Omarchy zaobchádzať ako so základným obrazom pre VM a flotily strojov. Pozrite si [bezobslužné inštalácie](51-unattended-installs.md).

### Šifrovanie

Omarchy sa vždy inštaluje so šifrovaním. Je to bezpečná a zodpovedná voľba pre každý počítač, ktorý sa môže stratiť alebo ho môžu ukradnúť. Nechcete, aby sa ktokoľvek s prístupom k vášmu hardvéru dostal k vašim dátam!

Pre stroj, ktorý sa musí spustiť bez toho, aby tam niekto bol a zadal heslo k disku, ako vzdialený stroj alebo stroj, ktorý ste odovzdali agentovi, si namiesto toho zapnite [prihlásenie bez hesla](48-security.md#passwordless-login).

### Jazyk

Omarchy hovorí 50 jazykmi — rovnakou sadou ako omarchy.org — a predvolená je angličtina. Ak chcete jazyk prepnúť, otvorte menu Omarchy a prejdite na _Nastavenie > Región > Jazyk_, alebo spustite v termináli `omarchy language <code>` (`omarchy language list` zobrazí kódy). Menu, pracovná plocha a vlastné oznámenia Omarchy zmenia jazyk okamžite a každá aplikácia, ktorú otvoríte potom, ich bude nasledovať tiež. Aplikácie, ktoré už boli otvorené, sa prepnú, keď ich reštartujete.

Ak si chcete jazyk ponechať, ale písať dátumy, časy, čísla, peniaze, jednotky a veľkosti papiera tak, ako to robí iný región (povedzme angličtinu s európskymi dátumami a 24-hodinovým formátom času), vyberte región v časti _Nastavenie > Región > Formáty_, kde každá voľba zobrazuje ukážku, alebo spustite `omarchy region formats <code>` (`omarchy region formats list` zobrazí kódy). Voľba _Rovnaké ako jazyk_ sa vráti k vlastným formátom jazyka. Rovnako ako prepnutie jazyka sa to dostane do aplikácií, ktoré otvoríte potom.

Omarchy prichádza v dvoch edíciách. Čínska edícia má čínske zrkadlá Omarchy a aplikácie, ktoré fungujú v pevninskej Číne namiesto zablokovaných, aj s ich klávesovými skratkami; globálna edícia je všetko ostatné. Inštalátor vyberie čínsku edíciu podľa časového pásma pevninskej Číny. Ak ju chcete prepnúť, vyberte _Čína_ alebo _Globálna_ v časti _Nastavenie > Región > Edícia_, alebo spustite `omarchy region set cn` alebo `omarchy region set global`. Okamžite to pridá aplikácie a klávesové skratky edície a aktualizuje systém z jej zrkadiel; vývojárske nástroje ako npm, pip a Go budú nasledovať po vašom ďalšom reštarte.

### Pomoc, ak ste sa zasekli

Ak sa zaseknete, zvyčajne nájdete niekoho ochotného pomôcť v kanáli _#omarchy-help_ na [komunitnom Discorde](https://omarchy.org/discord).
