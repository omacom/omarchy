# Začíname

Omarchy sa inštaluje pomocou ISO. Môžete si vybrať medzi inštaláciou na celý disk, ktorá zaberie celý disk, alebo inštaláciou do voľného miesta, ktorá umiestni Omarchy do neprideleného miesta na disku — tak sa spúšťa v režime dual boot popri systéme Windows alebo inom OS (pozri [inštaláciu v režime dual boot](50-dual-boot-install.md) — nezabudnite, že najprv musíte vo Windowse vypnúť BitLocker). V oboch prípadoch je inštalácia predvolene nastavená na úplné šifrovanie a možnosť inštalácie na celý disk vymaže vybraný disk, takže pred použitím existujúceho disku si určite vytvorte zálohu!

Na Macu s Apple Silicon inštalujete namiesto toho z macOS, bez ISO alebo USB kľúča. Pozri [Omarchy pre Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Najprv si [stiahnite ISO Omarchy](https://omarchy.org/), nahrajte ho na USB kľúč (použite [Rufus](https://rufus.ie/) vo Windowse, [balenaEtcher](https://etcher.balena.io/) na Macu alebo [caligula](https://github.com/ifd3f/caligula) v Linuxe) a nabootujte z kľúča.

_Musíte vypnúť Secure Boot a/alebo TPM v BIOS. Tieto funkcie musíte vypnúť, aby ste mohli nainštalovať Omarchy. Sú to bezpečnostné schémy Microsoftu určené pre Windows a Linuxové distribúcie pridružené k Microsoftu._

Potom odpovedzte na konfiguračné otázky a potvrďte ich takto:

 ![install-config](images/install-config.webp)

Potom vyberte disk pre inštaláciu, pohodlne sa usaďte a sledujte inštalačnú šou. Na najrýchlejších moderných počítačoch to zvládnete za menej než minútu, ale ani na staršom počítači by to nemalo trvať viac než 5 minút.

 ![install-done](images/install-done.webp)

Teraz ste pripravení na Omarchy!

### Použite káblovú alebo 2.4ghz klávesnicu!

Úplné šifrovanie disku vám neumožní zadať heslo z Bluetooth klávesnice pri spustení. Rovnako ako nemôžete použiť Bluetooth klávesnicu na vstup do BIOS na PC. Budete potrebovať klávesnicu, ktorá používa buď 2.4ghz dongle, alebo kábel (čo je aj tak oveľa príjemnejšie kvôli latencii!). Osobne milujem [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Inštalácia pre iného majiteľa

Ak nastavujete počítač pre niekoho iného — člena rodiny, nového zamestnanca, kupujúceho — nemali by ste na osobné otázky odpovedať za nich. Stlačte `Ctrl + C` na úplne prvej obrazovke inštalátora (výber klávesnice) a Omarchy namiesto toho ponúkne prípravu počítača pre iného majiteľa. Systém sa nainštaluje hneď, ale celé osobné nastavenie — rozloženie klávesnice, používateľské meno, heslo — sa odloží až do prvého spustenia počítača. Disk je stále predvolene šifrovaný a heslo, ktoré si nový majiteľ zvolí pri tom prvom spustení, sa stane aj šifrovacím heslom. (Počítač, ktorý ste už používali, môžete odovzdať aj bez preinštalovania — pozri [resetovanie počítača](48-security.md).)

### Bezobslužné inštalácie

ISO sa dokáže nainštalovať aj úplne samo — bez klávesnice, bez sprievodcu — keď dostane svoju konfiguráciu na druhom disku. Takto sa k Omarchy pristupuje ako k základnému obrazu pre VM a flotily počítačov. Pozri [bezobslužné inštalácie](51-unattended-installs.md).

### Šifrovanie

Omarchy sa vždy inštaluje so šifrovaním. Je to bezpečná a zodpovedná voľba pre každý počítač, ktorý sa môže stratiť alebo byť ukradnutý. Nechcete, aby ktokoľvek s prístupom k vášmu hardvéru mohol získať vaše údaje!

Pre počítač, ktorý sa musí spustiť bez toho, aby niekto zadával heslo disku, napríklad vzdialený počítač alebo počítač, ktorý ste odovzdali agentovi, si namiesto toho zapnite [Prihlásenie bez hesla](48-security.md#passwordless-login).

### Jazyk

Omarchy hovorí 50 jazykmi — rovnakou množinou ako omarchy.org — a predvolená je angličtina. Ak chcete jazyk prepnúť, otvorte ponuku Omarchy a prejdite do _Nastavenie > Región > Jazyk_, alebo v termináli spustite `omarchy language <code>` (`omarchy language list` zobrazí kódy). Ponuka, pracovná plocha a vlastné oznámenia Omarchy zmenia jazyk okamžite a každá aplikácia, ktorú otvoríte potom, ho bude nasledovať tiež. Aplikácie, ktoré už boli otvorené, sa prepnú po ich reštartovaní.

Ak si chcete jazyk ponechať, ale písať dátumy, časy, čísla, peniaze, jednotky a veľkosti papiera spôsobom iného regiónu (povedzme angličtinu s európskymi dátumami a 24-hodinovým formátom času), vyberte región v _Nastavenie > Región > Formáty_, kde každá voľba zobrazuje ukážku, alebo spustite `omarchy region formats <code>` (`omarchy region formats list` zobrazí kódy). _Rovnaké ako jazyk_ sa vráti k formátom vlastným danému jazyku. Rovnako ako prepnutie jazyka, aj toto ovplyvní aplikácie, ktoré otvoríte potom.

Omarchy prichádza v dvoch edíciách. Čínska edícia má čínske zrkadlá Omarchy a aplikácie, ktoré fungujú v pevninskej Číne namiesto zablokovaných, s ich klávesovými skratkami; globálna edícia je všetko ostatné. Inštalátor vyberie čínsku edíciu podľa časového pásma pevninskej Číny. Ak chcete edíciu prepnúť, vyberte _Čína_ alebo _Globálna_ v _Nastavenie > Región > Edícia_, alebo spustite `omarchy region set cn` alebo `omarchy region set global`. Okamžite pridá aplikácie a klávesové skratky edície a aktualizuje systém z jej zrkadiel; vývojárske nástroje ako npm, pip a Go sa prispôsobia až po vašom ďalšom reštarte. Na počítačoch ARM systémové balíčky naďalej prichádzajú z globálnych zrkadiel, pretože čínske zatiaľ obsahujú len balíčky x86.

### Pomoc, ak neviete ďalej

Ak neviete ďalej, zvyčajne nájdete niekoho ochotného pomôcť v kanáli _#omarchy-help_ na [komunitnom Discorde](https://omarchy.org/discord).
