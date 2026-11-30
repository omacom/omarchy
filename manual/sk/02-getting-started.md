# Začíname

Omarchy sa inštaluje pomocou ISO. Môžete si vybrať medzi inštaláciou na celý disk, ktorá zaberie celý disk, alebo inštaláciou do voľného priestoru, ktorá umiestni Omarchy do neprideleného priestoru na disku — takto dual-bootujete popri Windows alebo inom OS (pozri [inštalácia s dual-bootom](50-dual-boot-install.md) — nezabudnite, že vo Windows budete musieť najprv vypnúť BitLocker). Tak či onak, inštalácia predvolene používa úplné šifrovanie a možnosť celého disku vymaže vybraný disk, takže si pred použitím existujúceho disku určite urobte zálohu!

Na Macu s Apple Silicon inštalujete namiesto toho z macOS, bez ISO alebo USB kľúča. Pozri [Omarchy pre Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Najprv si [stiahnite ISO Omarchy](https://omarchy.org/), dajte ho na USB kľúč (použite [Rufus](https://rufus.ie/) vo Windows, [balenaEtcher](https://etcher.balena.io/) na Macu alebo [caligula](https://github.com/ifd3f/caligula) v Linuxe) a nabootujte z kľúča.

_Musíte vypnúť Secure Boot a/alebo TPM v BIOS. Musíte ich vypnúť, aby ste mohli nainštalovať Omarchy. Sú to bezpečnostné schémy Microsoftu určené pre Windows a Linuxové distribúcie pridružené k Microsoftu._

Potom odpovedzte na konfiguračné otázky a potvrďte ich takto:

 ![install-config](images/install-config.webp)

Potom vyberte disk pre vašu inštaláciu a pohodlne sa usaďte a sledujte inštalačnú šou. Na najrýchlejších moderných strojoch to zvládnete za menej než minútu, ale ani na staršom počítači by to nemalo trvať viac než 5 minút.

 ![install-done](images/install-done.webp)

Teraz ste pripravení na Omarchy!

### Používajte káblovú klávesnicu alebo klávesnicu s 2.4ghz!

Šifrovanie celého disku vám neumožní zadať heslo z Bluetooth klávesnice pri spustení. Rovnako ako nemôžete použiť Bluetooth klávesnicu na vstup do BIOS na PC. Budete potrebovať klávesnicu, ktorá používa buď 2.4ghz dongle, alebo kábel (čo je aj tak oveľa lepšie kvôli latencii!). Osobne milujem [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Inštalácia pre iného vlastníka

Ak nastavujete stroj pre niekoho iného — rodinného príslušníka, nového zamestnanca, kupujúceho — nemali by ste zaňho odpovedať na osobné otázky. Stlačte `Ctrl + C` na úplne prvej obrazovke inštalátora (výber klávesnice) a Omarchy namiesto toho ponúkne prípravu stroja pre iného vlastníka. Systém sa nainštaluje hneď, ale celé osobné nastavenie — rozloženie klávesnice, používateľské meno, heslo — sa odloží až do prvého spustenia stroja. Disk je stále predvolene šifrovaný a heslo, ktoré si nový vlastník vyberie pri tom prvom spustení, sa stane aj šifrovacím heslom. (Stroj, ktorý ste už používali, môžete odovzdať aj bez preinštalovania — pozri [resetovanie počítača](48-security.md).)

### Bezobslužné inštalácie

ISO sa dokáže nainštalovať aj úplne samo — bez klávesnice, bez sprievodcu — keď mu odovzdáte jeho konfiguráciu na druhom disku. Takto môžete s Omarchy zaobchádzať ako so základným obrazom pre VM a flotily strojov. Pozri [bezobslužné inštalácie](51-unattended-installs.md).

### Šifrovanie

Omarchy sa vždy inštaluje so šifrovaním. Je to bezpečná a zodpovedná voľba pre každý počítač, ktorý sa môže stratiť alebo ho môžu ukradnúť. Nechcete, aby sa ktokoľvek s prístupom k vášmu hardvéru dostal k vašim údajom!

Pre stroj, ktorý sa musí spustiť bez toho, aby tam niekto zadával heslo disku, napríklad vzdialený stroj alebo stroj, ktorý ste odovzdali agentovi, si namiesto toho zapnite [prihlásenie bez hesla](48-security.md#passwordless-login).

### Jazyk

Omarchy hovorí 50 jazykmi — rovnakou sadou ako omarchy.org — a predvolená je angličtina. Ak chcete jazyk prepnúť, otvorte menu Omarchy a prejdite na _Setup > Region > Language_, alebo spustite v termináli `omarchy language <code>` (`omarchy language list` zobrazí kódy). Menu, pracovná plocha a vlastné oznámenia Omarchy zmenia jazyk okamžite a každá aplikácia, ktorú otvoríte potom, sa prispôsobí tiež. Už otvorené aplikácie sa prepnú, keď ich reštartujete.

Ak si chcete jazyk ponechať, ale dátumy, časy, čísla, peniaze, jednotky a veľkosti papiera písať tak, ako to robí iný región (povedzme angličtina s európskymi dátumami a 24-hodinovými hodinami), vyberte si región v _Setup > Region > Formats_, kde každá voľba zobrazuje ukážku, alebo spustite `omarchy region formats <code>` (`omarchy region formats list` zobrazí kódy). _Same as language_ sa vráti k vlastným formátom jazyka. Rovnako ako prepnutie jazyka sa to prejaví v aplikáciách, ktoré otvoríte potom.

### Pomoc, ak sa zaseknete

Ak sa zaseknete, zvyčajne nájdete niekoho ochotného pomôcť v kanáli _#omarchy-help_ na [komunitnom Discorde](https://omarchy.org/discord).
