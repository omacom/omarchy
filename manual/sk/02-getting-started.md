# Začíname

Omarchy sa inštaluje pomocou ISO. Môžete si vybrať medzi inštaláciou na celý disk, ktorá zaberie celý disk, alebo inštaláciou do voľného priestoru, ktorá umiestni Omarchy do neprideleného priestoru na disku — takto máte dual boot popri Windowse alebo inom OS (pozrite si [inštalácia s dual bootom](50-dual-boot-install.md) — upozorňujeme, že vo Windowse budete musieť najprv vypnúť BitLocker). Tak či onak, inštalácia predvolene používa úplné šifrovanie a možnosť inštalácie na celý disk vymaže vybraný disk, takže si pred použitím existujúceho disku určite urobte zálohu!

Na Macu s Apple Silicon inštalujete namiesto toho z macOS, bez ISO alebo USB kľúča. Pozrite si [Omarchy pre Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Najprv si [stiahnite ISO Omarchy](https://omarchy.org/), nahrajte ho na USB kľúč (použite [Rufus](https://rufus.ie/) vo Windowse, [balenaEtcher](https://etcher.balena.io/) na Macu alebo [caligula](https://github.com/ifd3f/caligula) na Linuxe) a nabootujte z kľúča.

_V BIOSe musíte vypnúť Secure Boot a/alebo TPM. Musíte ich vypnúť, aby ste mohli nainštalovať Omarchy. Sú to bezpečnostné schémy Microsoftu určené pre Windows a linuxové distribúcie pridružené k Microsoftu._

Potom odpovedzte na konfiguračné otázky a potvrďte ich takto:

 ![install-config](images/install-config.webp)

Potom vyberte disk pre svoju inštaláciu, pohodlne sa usaďte a sledujte inštalačnú show. Na najrýchlejších moderných strojoch to môže byť hotové za menej ako minútu, ale ani na staršom počítači by to nemalo trvať viac ako 5 minút.

 ![install-done](images/install-done.webp)

Teraz ste pripravení na Omarchy!

### Používajte káblovú alebo 2.4ghz klávesnicu!

Úplné šifrovanie disku vám pri spustení nedovolí zadať heslo z Bluetooth klávesnice. Rovnako ako na PC nemôžete použiť Bluetooth klávesnicu na vstup do BIOSu. Budete potrebovať klávesnicu, ktorá buď používa 2.4ghz dongle, alebo kábel (čo je aj tak oveľa lepšie kvôli latencii!). Osobne milujem [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Inštalácia pre iného majiteľa

Ak nastavujete počítač pre niekoho iného — člena rodiny, nového zamestnanca, kupujúceho — nemali by ste na osobné otázky odpovedať za neho. Na úplne prvej obrazovke inštalátora (výber klávesnice) stlačte `Ctrl + C` a Omarchy ponúkne, že počítač namiesto toho pripraví pre iného majiteľa. Systém sa nainštaluje hneď, ale celé osobné nastavenie — rozloženie klávesnice, používateľské meno, heslo — sa odloží až do prvého spustenia počítača. Disk je stále šifrovaný a heslo, ktoré si nový majiteľ zvolí pri tom prvom spustení, sa stane aj šifrovacím heslom. (Počítač, ktorý ste už používali, môžete odovzdať aj bez preinštalovania — pozrite si [resetovanie počítača](48-security.md).)

### Inštalácie bez obsluhy

ISO sa môže nainštalovať aj úplne samo — bez klávesnice, bez sprievodcu — keď mu odovzdáte jeho konfiguráciu na druhom disku. Takto môžete s Omarchy zaobchádzať ako so základným obrazom pre VM a flotily počítačov. Pozrite si [inštalácie bez obsluhy](51-unattended-installs.md).

### Šifrovanie

Omarchy sa vždy inštaluje so šifrovaním. Je to bezpečná a zodpovedná voľba pre každý počítač, ktorý sa môže stratiť alebo ho môžu ukradnúť. Nechcete, aby ktokoľvek s prístupom k vášmu hardvéru mohol získať vaše dáta!

Pre počítač, ktorý sa musí spustiť bez toho, aby tam bol niekto, kto zadá heslo disku, ako vzdialený počítač alebo počítač, ktorý ste odovzdali agentovi, namiesto toho zapnite [prihlásenie bez hesla](48-security.md#passwordless-login).

### Jazyk

Omarchy hovorí 50 jazykmi — rovnakou sadou ako omarchy.org — a predvolená je angličtina. Ak chcete jazyk prepnúť, otvorte menu Omarchy a prejdite do _Setup > Region > Language_ alebo v termináli spustite `omarchy language <code>` (`omarchy language list` zobrazí kódy). Menu, pracovná plocha a vlastné oznámenia Omarchy okamžite zmenia jazyk a každá aplikácia, ktorú potom otvoríte, bude nasledovať. Aplikácie, ktoré už boli otvorené, sa prepnú, keď ich reštartujete.

Ak chcete jazyk zachovať, ale dátumy, časy, čísla, peniaze, jednotky a veľkosti papiera písať tak, ako to robí iný región (povedzme angličtina s európskymi dátumami a 24-hodinovými hodinami), vyberte si región v _Setup > Region > Formats_, kde každá voľba zobrazuje ukážku, alebo spustite `omarchy region formats <code>` (`omarchy region formats list` zobrazí kódy). _Same as language_ sa vráti k vlastným formátom daného jazyka. Rovnako ako prepnutie jazyka sa to týka aplikácií, ktoré otvoríte potom.

Omarchy prichádza v dvoch edíciách. Edícia pre Čínu má čínske mirrory Omarchy a aplikácie, ktoré fungujú v pevninskej Číne namiesto zablokovaných, aj s ich klávesovými skratkami; globálna edícia je všetko ostatné. Inštalátor vyberie edíciu pre Čínu na základe časového pásma pevninskej Číny. Ak chcete edíciu prepnúť, vyberte _China_ alebo _Global_ v _Setup > Region > Edition_ alebo spustite `omarchy region set cn` alebo `omarchy region set global`. Okamžite pridá aplikácie a klávesové skratky danej edície a aktualizuje systém z jej mirrorov; vývojárske nástroje ako npm, pip a Go budú nasledovať po vašom ďalšom reštarte.

### Pomoc, ak sa zaseknete

Ak sa zaseknete, zvyčajne nájdete niekoho ochotného pomôcť v kanáli _#omarchy-help_ na [komunitnom Discorde](https://omarchy.org/discord).
