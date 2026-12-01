# Začíname

Omarchy sa inštaluje pomocou ISO. Môžete si vybrať medzi inštaláciou na celý disk, ktorá zaberie celý disk, alebo inštaláciou do voľného priestoru, ktorá umiestni Omarchy do neprideleného priestoru na disku — takto funguje dual boot popri Windows alebo inom OS (pozri [inštalácia s dual bootom](50-dual-boot-install.md) — nezabudnite, že vo Windows musíte najprv vypnúť BitLocker). Tak či onak, inštalácia predvolene používa úplné šifrovanie a možnosť inštalácie na celý disk vymaže vybraný disk, takže si pred použitím existujúceho disku určite urobte zálohu!

Na Macu s Apple Silicon inštalujete namiesto toho z macOS, bez ISO alebo USB kľúča. Pozri [Omarchy pre Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Najprv si [stiahnite ISO Omarchy](https://omarchy.org/), dajte ho na USB kľúč (vo Windows použite [Rufus](https://rufus.ie/), na Macu [balenaEtcher](https://etcher.balena.io/) alebo na Linuxe [caligula](https://github.com/ifd3f/caligula)) a nabootujte z kľúča.

_Musíte vypnúť Secure Boot a/alebo TPM v BIOS. Aby ste mohli nainštalovať Omarchy, musíte ich vypnúť. Sú to bezpečnostné schémy Microsoftu určené pre Windows a Linuxové distribúcie pridružené k Microsoftu._

Potom odpovedzte na konfiguračné otázky a potvrďte ich takto:

 ![install-config](images/install-config.webp)

Potom vyberte disk pre inštaláciu, pohodlne sa usaďte a sledujte inštalačnú šou. Na najrýchlejších moderných počítačoch to zvládnete za menej než minútu, ale ani na staršom počítači by to nemalo trvať viac než 5 minút.

 ![install-done](images/install-done.webp)

Teraz ste pripravení na Omarchy!

### Používajte káblovú klávesnicu alebo klávesnicu s 2.4ghz!

Šifrovanie celého disku vám pri spustení neumožní zadať heslo z Bluetooth klávesnice. Rovnako ako nemôžete použiť Bluetooth klávesnicu na vstup do BIOS na PC. Budete potrebovať klávesnicu, ktorá používa buď 2.4ghz dongle, alebo kábel (čo je aj tak oveľa lepšie kvôli latencii!). Osobne milujem [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Inštalácia pre iného vlastníka

Ak nastavujete počítač pre niekoho iného — člena rodiny, nového zamestnanca, kupujúceho — nemali by ste odpovedať na osobné otázky za nich. Stlačte `Ctrl + C` na úplne prvej obrazovke inštalátora (výber klávesnice) a Omarchy ponúkne prípravu počítača pre iného vlastníka. Systém sa nainštaluje hneď, ale celé osobné nastavenie — rozloženie klávesnice, používateľské meno, heslo — sa odloží až do prvého spustenia počítača. Disk je stále predvolene šifrovaný a heslo, ktoré si nový vlastník vyberie pri tom prvom spustení, sa stane aj šifrovacím heslom. (Počítač, ktorý ste už používali, môžete odovzdať aj bez preinštalovania — pozri [resetovanie počítača](48-security.md).)

### Bezobslužné inštalácie

ISO sa dokáže nainštalovať aj úplne samo — bez klávesnice, bez sprievodcu — keď dostane svoju konfiguráciu na druhom disku. Takto môžete Omarchy používať ako základný obraz pre VM a flotilu počítačov. Pozri [bezobslužné inštalácie](51-unattended-installs.md).

### Šifrovanie

Omarchy sa vždy inštaluje so šifrovaním. Je to bezpečná a zodpovedná voľba pre každý počítač, ktorý sa môže stratiť alebo ho môžu ukradnúť. Nechcete, aby ktokoľvek s prístupom k vášmu hardvéru mohol získať vaše dáta!

Pre počítač, ktorý sa musí spustiť bez toho, aby tam niekto zadával heslo disku, napríklad vzdialený počítač alebo počítač, ktorý ste odovzdali agentovi, zapnite namiesto toho [prihlásenie bez hesla](48-security.md#passwordless-login).

### Jazyk

Omarchy hovorí 50 jazykmi — rovnakou sadou ako omarchy.org — a predvolená je angličtina. Ak chcete jazyk prepnúť, otvorte ponuku Omarchy a prejdite do _Nastavenie > Región > Jazyk_ alebo v termináli spustite `omarchy language <code>` (`omarchy language list` zobrazí kódy). Ponuka, pracovná plocha a vlastné oznámenia Omarchy zmenia jazyk okamžite a každá aplikácia, ktorú potom otvoríte, ich nasleduje. Aplikácie, ktoré už boli otvorené, sa prepnú, keď ich reštartujete.

Ak chcete jazyk ponechať, ale dátumy, časy, čísla, peniaze, jednotky a veľkosti papiera písať tak, ako to robí iný región (napríklad angličtina s európskymi dátumami a 24-hodinovým formátom času), vyberte región v _Nastavenie > Región > Formáty_, kde každá voľba zobrazuje ukážku, alebo spustite `omarchy region formats <code>` (`omarchy region formats list` zobrazí kódy). _Rovnaké ako jazyk_ sa vráti k vlastným formátom jazyka. Rovnako ako prepnutie jazyka, aj toto ovplyvní aplikácie, ktoré otvoríte potom.

Omarchy prichádza v dvoch edíciách. Čínska edícia má čínske zrkadlá Omarchy a aplikácie, ktoré fungujú v pevninskej Číne namiesto zablokovaných, vrátane ich klávesových skratiek; globálna edícia je všetko ostatné. Inštalátor vyberie čínsku edíciu podľa časového pásma pevninskej Číny. Ak chcete edíciu prepnúť, vyberte _Čína_ alebo _Globálna_ v _Nastavenie > Región > Edícia_ alebo spustite `omarchy region set cn` alebo `omarchy region set global`. Hneď pridá aplikácie a klávesové skratky edície a aktualizuje systém z jej zrkadiel; vývojárske nástroje ako npm, pip a Go budú nasledovať po vašom ďalšom reštarte.

### Pomoc, ak sa zaseknete

Ak sa zaseknete, zvyčajne nájdete niekoho ochotného pomôcť v kanáli _#omarchy-help_ na [komunitnom Discorde](https://omarchy.org/discord).
