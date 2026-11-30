# Začíname

Omarchy sa inštaluje pomocou ISO. Môžete si vybrať medzi inštaláciou na celý disk, ktorá prevezme celý disk, alebo inštaláciou do voľného priestoru, ktorá umiestni Omarchy do neprideleného priestoru na disku — takto dual bootujete popri Windowse alebo inom OS (pozri [inštalácia v dual boote](50-dual-boot-install.md) — všimnite si, že najprv budete musieť vo Windowse vypnúť BitLocker). Tak či onak, inštalácia je v predvolenom nastavení úplne šifrovaná a možnosť inštalácie na celý disk vymaže vybraný disk, takže si pred použitím existujúceho disku určite urobte zálohu!

Na Macu s Apple Silicon inštalujete namiesto toho z macOS, bez ISO alebo USB kľúča. Pozri [Omarchy pre Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Najprv si [stiahnite ISO Omarchy](https://omarchy.org/), dajte ho na USB kľúč (použite [Rufus](https://rufus.ie/) vo Windowse, [balenaEtcher](https://etcher.balena.io/) na Macu alebo [caligula](https://github.com/ifd3f/caligula) na Linuxe) a nabootujte z kľúča.

_V BIOS musíte vypnúť Secure Boot a/alebo TPM. Musíte ich vypnúť, aby ste mohli nainštalovať Omarchy. Sú to bezpečnostné schémy Microsoftu určené pre Windows a linuxové distribúcie pridružené k Microsoftu._

Potom odpovedzte na konfiguračné otázky a potvrďte ich takto:

 ![install-config](images/install-config.webp)

Potom vyberte disk pre svoju inštaláciu, pohodlne sa usaďte a sledujte šou inštalácie. Na najrýchlejších moderných strojoch to môže byť hotové za menej než minútu, ale ani na staršom počítači by to nemalo trvať viac než 5 minút.

 ![install-done](images/install-done.webp)

Teraz ste pripravení na Omarchy!

### Používajte káblovú klávesnicu alebo klávesnicu s 2.4ghz!

Úplné šifrovanie disku vám nedovolí zadať heslo z Bluetooth klávesnice pri spustení. Rovnako ako nemôžete použiť Bluetooth klávesnicu na vstup do BIOS na PC. Budete potrebovať klávesnicu, ktorá používa buď 2.4ghz dongle, alebo kábel (čo je aj tak oveľa príjemnejšie kvôli latencii!). Osobne mám veľmi rád [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Inštalácia pre iného vlastníka

Ak nastavujete stroj pre niekoho iného — člena rodiny, nového zamestnanca, kupujúceho — nemali by ste odpovedať na osobné otázky v jeho mene. Stlačte `Ctrl + C` na úplne prvej obrazovke inštalátora (výber klávesnice) a Omarchy namiesto toho ponúkne prípravu stroja pre iného vlastníka. Systém sa nainštaluje okamžite, ale celé osobné nastavenie — rozloženie klávesnice, používateľské meno, heslo — sa odloží až do prvého spustenia stroja. Disk je v predvolenom nastavení stále šifrovaný a heslo, ktoré si nový vlastník vyberie pri tom prvom spustení, sa stane aj šifrovacím heslom. (Stroj, ktorý ste už používali, môžete odovzdať aj bez preinštalovania — pozri [resetovanie počítača](48-security.md).)

### Bezobslužné inštalácie

ISO sa môže nainštalovať aj úplne samo — bez klávesnice, bez sprievodcu — keď dostane svoju konfiguráciu na druhom disku. Takto sa dá s Omarchy zaobchádzať ako so základným obrazom pre VM a flotily strojov. Pozri [bezobslužné inštalácie](51-unattended-installs.md).

### Šifrovanie

Omarchy sa vždy inštaluje so šifrovaním. Je to bezpečná a zodpovedná voľba pre každý počítač, ktorý sa môže stratiť alebo môže byť ukradnutý. Nechcete, aby ktokoľvek s prístupom k vášmu hardvéru mohol získať vaše dáta!

Pre stroj, ktorý sa musí spustiť bez toho, aby tam niekto zadal heslo disku, napríklad vzdialený stroj alebo stroj, ktorý ste odovzdali agentovi, namiesto toho zapnite [prihlásenie bez hesla](48-security.md#passwordless-login).

### Jazyk

Omarchy hovorí 50 jazykmi — rovnakou sadou ako omarchy.org — a angličtina je predvolená. Ak chcete prepnúť, otvorte menu Omarchy a prejdite na _Nastavenie > Región > Jazyk_, alebo spustite `omarchy language <code>` v termináli (`omarchy language list` zobrazí kódy). Menu, pracovná plocha a vlastné oznámenia Omarchy zmenia jazyk okamžite a každá aplikácia, ktorú otvoríte potom, sa prispôsobí tiež. Aplikácie, ktoré už boli otvorené, sa prepnú, keď ich reštartujete.

Ak chcete zachovať jazyk, ale písať dátumy, časy, čísla, peniaze, jednotky a veľkosti papiera tak, ako to robí iný región (napríklad angličtinu s európskymi dátumami a 24-hodinovými hodinami), vyberte si región v _Nastavenie > Región > Formáty_, kde každá voľba zobrazuje ukážku, alebo spustite `omarchy region formats <code>` (`omarchy region formats list` zobrazí kódy). _Rovnaké ako jazyk_ vráti formáty vlastné danému jazyku. Rovnako ako prepnutie jazyka, aj toto ovplyvní aplikácie, ktoré otvoríte potom.

Omarchy sa dodáva v dvoch edíciách. Edícia China má čínske mirrory Omarchy a aplikácie, ktoré fungujú v pevninskej Číne namiesto zablokovaných, s ich klávesovými skratkami; globálna edícia je všetko ostatné. Inštalátor vyberie edíciu China na základe časového pásma pevninskej Číny. Ak chcete prepnúť, vyberte _Čína_ alebo _Globálna_ v _Nastavenie > Región > Edícia_, alebo spustite `omarchy region set cn` alebo `omarchy region set global`. Okamžite pridá aplikácie a klávesové skratky edície a aktualizuje systém z jej mirrorov; vývojárske nástroje ako npm, pip a Go budú nasledovať po vašom ďalšom reštarte. Na Apple Silicon balíčky Asahi stále pochádzajú z GitHubu, takže aktualizácia tam vyžaduje, aby bol GitHub dostupný.

### Pomoc, ak sa zaseknete

Ak sa zaseknete, zvyčajne nájdete niekoho, kto vám ochotne pomôže, v kanáli _#omarchy-help_ na [komunitnom Discorde](https://omarchy.org/discord).
