# Inštalácia Omarchy

Na Macu s Apple Silicon inštalujete namiesto toho z macOS, bez ISO ani USB kľúča. Pozrite si [Omarchy pre Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Na iných podporovaných počítačoch sa Omarchy inštaluje z USB kľúča už za niekoľko sekúnd na najrýchlejších moderných počítačoch a na staršom počítači za najviac 30 sekúnd. Inštalácia je vždy plne šifrovaná a inštalácia na celý disk vymaže vybraný disk, takže si pred použitím existujúceho disku určite urobte zálohu!

1. [Stiahnite si ISO Omarchy](https://omarchy.org/) pre svoj počítač (pozrite si [ktoré ISO](#which-iso) nižšie).
2. Nahrajte ho na USB kľúč. Vo Windowse použite [Rufus](https://rufus.ie/), na Macu [balenaEtcher](https://etcher.balena.io/) alebo na Linuxe [caligula](https://github.com/ifd3f/caligula).
3. Vypnite **Secure Boot** v nastaveniach UEFI (obrazovka firmvéru, ktorú staršie PC nazývajú BIOS), ale **TPM 2.0** nechajte zapnuté. Omarchy podporuje Secure Boot, ale samotný USB kľúč sa s ním zatiaľ nedokáže spustiť, takže si ho [nastavíte](49-security.md#secure-boot) po nainštalovaní Omarchy.
4. Spustite systém z kľúča.
5. Odpovedzte na konfiguračné otázky a potvrďte ich takto:

   ![Prehľadná tabuľka vašich odpovedí v inštalátore, s možnosťami Yes a "No, change it" pod ňou](images/install-config.webp)

6. Vyberte disk pre svoju inštaláciu a pohodlne sa usaďte a sledujte inštalačnú šou.

   ![Inštalátor oznamuje, že Omarchy bolo nainštalované za 2.51 sekundy, s tlačidlom Reboot Now](images/install-done.webp)

Teraz ste pripravení na Omarchy!

Nie ste pripravení inštalovať? Stlačte `Space` na uvítacej obrazovke inštalátora a vyskúšajte si celú pracovnú plochu Omarchy bez toho, aby ste sa dotkli svojich diskov. Hardvér a ovládače vášho počítača sú pre reláciu nastavené, takže si môžete naozaj vyskúšať Wi-Fi, zvuk, témy a aplikácie.

### Ktoré ISO

Existujú tri ISO, takže si vyberte to pre svoj počítač:

- **x86** pre PC s procesorom Intel alebo AMD.
- **ARM** pre NVIDIA DGX Spark, laptopy RTX Spark od ASUS a Dell a Raspberry Pi 4.
- **Snapdragon** pre laptopy s procesorom Qualcomm Snapdragon.

V pevninskej Číne si namiesto toho stiahnite ISO čínskej edície z [omarchy.cn](https://omarchy.cn/).

### Celý disk alebo dual boot

Inštalátor ponúka dva druhy inštalácie:

- **Inštalácia na celý disk** zaberie celý disk a vymaže ho.
- **Inštalácia do voľného priestoru** umiestni Omarchy do neprideleného priestoru na disku. Takto môžete mať dual boot popri Windowse alebo inom OS. Najprv budete musieť vo Windowse vypnúť BitLocker. Pozrite si [inštaláciu s dual boot](04-dual-boot-install.md).

### Použite káblovú klávesnicu alebo klávesnicu s 2.4ghz!

Šifrovanie celého disku vám pri spustení nedovolí zadať heslo z Bluetooth klávesnice, rovnako ako na PC nemôžete Bluetooth klávesnicu použiť na vstup do BIOS. Budete potrebovať klávesnicu, ktorá používa buď 2.4ghz dongle, alebo kábel (čo je aj tak oveľa lepšie kvôli latencii!). Ja osobne milujem [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Inštalácia pre iného vlastníka

Ak nastavujete počítač pre niekoho iného (člena rodiny, nového zamestnanca, kupujúceho), nemali by ste zaňho odpovedať na osobné otázky. Stlačte `Ctrl + C` na úplne prvej obrazovke inštalátora (výber klávesnice) a Omarchy namiesto toho ponúkne prípravu počítača pre iného vlastníka.

Systém sa nainštaluje hneď, ale celé osobné nastavenie (rozloženie klávesnice, používateľské meno, heslo) sa odloží, až kým sa počítač prvýkrát nespustí. Disk je stále šifrovaný a heslo, ktoré si nový vlastník vyberie pri tomto prvom spustení, sa stane aj šifrovacím heslom.

Počítač, ktorý ste už používali, môžete odovzdať aj bez preinštalovania. Pozrite si [resetovanie počítača](49-security.md).

### Bezobslužné inštalácie

ISO sa dokáže nainštalovať aj úplne samo, bez klávesnice a bez sprievodcu, keď mu na druhom disku odovzdáte jeho konfiguráciu. Takto môžete Omarchy používať ako základný obraz pre VM a flotilu počítačov. Pozrite si [bezobslužné inštalácie](06-unattended-installs.md).

### Šifrovanie

Neexistuje možnosť inštalovať bez šifrovania. Je to bezpečná a zodpovedná voľba pre každý počítač, ktorý sa môže stratiť alebo vám ho môžu ukradnúť. Nechcete predsa, aby sa ktokoľvek s prístupom k vášmu hardvéru mohol dostať k vašim dátam!

Pre počítač, ktorý sa musí spustiť bez toho, aby tam niekto zadal heslo disku, napríklad vzdialený počítač alebo počítač, ktorý ste odovzdali agentovi, si namiesto toho zapnite [Prihlásenie bez hesla](49-security.md#passwordless-login).

### Pomoc, ak ste sa zasekli

Ak sa zaseknete, zvyčajne nájdete niekoho ochotného pomôcť v kanáli _#omarchy-help_ na [komunitnom Discorde](https://omarchy.org/discord).
