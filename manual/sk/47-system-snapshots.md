# Systémové snímky

Pri každej aktualizácii Omarchy vytvárame snímky automaticky, ale ak si chceš vytvoriť vlastnú, môžeš použiť `omarchy-snapshot create`.

To, ako snímku nabootuješ a obnovíš, závisí od boot loadera, ktorým tvoj počítač štartuje. Nové inštalácie s UEFI používajú systemd-boot; staršie inštalácie, počítače s BIOS a Macy s Intelom používajú Limine. Ktorý máš ty, ti povie `omarchy-boot-backend`. Staršia inštalácia prejde na systemd-boot, keď spustíš _Setup > Security > Secure Boot_ (pozri [Secure Boot](48-security.md#secure-boot)). Tento prechod sa nedá vrátiť späť a zmaže snímky vytvorené pred ním, takže sa najprv uisti, že žiadnu z nich nepotrebuješ.

## So systemd-boot

V menu Omarchy vyber _System > Snapshots_ a zvoľ snímku, do ktorej chceš nabootovať. Počítač sa do nej jedenkrát reštartuje. Alebo počas štartu počítača podrž Space, aby si videl bootovaciu ponuku, kde je každá snímka uvedená od najnovšej po najstaršiu spolu so svojou verziou Omarchy a dátumom.

Snímka sa spúšťa s dočasnou vrstvou navrchu, takže ju môžeš používať ako normálne, ale všetko, čo zmeníš, pri ďalšom reštarte zmizne. Aby si si ju ponechal, urob z nej svoj systém: klikni na notifikáciu, ktorá sa zobrazí, keď sa prihlásiš, vyber _System > Snapshots > Restore This Snapshot_ alebo spusti `omarchy-snapshot restore`. Obnova prebehne počas reštartu počítača. Systém v podobe, v akej bol predtým, zostáva v bootovacej ponuke ako _Before restore_ a `omarchy-snapshot restore backup` ho vráti späť.

Z terminálu:

- `omarchy-snapshot list` vypíše snímky, do ktorých môžeš nabootovať;
- `omarchy-snapshot boot 12` jedenkrát reštartuje do snímky 12;
- `omarchy-snapshot restore 12` pri ďalšom reštarte urobí zo snímky 12 systém a `omarchy-snapshot restore --cancel` pred týmto reštartom zmení tvoje rozhodnutie.

## S Limine

Ak chceš snímku nabootovať a obnoviť, vyberieš ju z boot loadera Limine. Bootovacia ponuka zostáva predvolene skrytá, takže hneď, ako sa Limine spustí, stlač ľubovoľnú klávesu, aby si ju zobrazil.

Z tejto obrazovky si podľa dátumu a verzie vyber snímku, do ktorej chceš nabootovať. Verziu Omarchy v čase vytvorenia snímky vidíš v ľavom dolnom rohu.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Keď sa dostaneš dovnútra, vyskočí notifikácia, ktorá ti oznámi, že sa nachádzaš v bootovateľnej snímke, a ak na ňu klikneš, spustí proces obnovy. Prípadne môžeš použiť `omarchy-snapshot restore`.

 ![snapshots-restore](images/snapshots-restore.webp)

## Čo pokrýva obnova

Obnova vráti tvoj koreňový súborový systém, ale nie tvoj `/home`. Hodí sa teda na vrátenie pokazenej aktualizácie systému, ale nie na obnovu stratených osobných súborov.

To tiež znamená, že tvoj adresár `~/.config` zostáva taký, aký je. Ak sa teda vraciaš k staršej verzii knižnice alebo aplikácie, ktorá ukladá konfiguračné súbory v novom formáte, budeš si to musieť vyriešiť ručne.

To isté platí aj pre vlastný záznam Omarchy o tom, ktoré migrácie už prebehli: nachádza sa v tvojom domovskom adresári, takže obnovu prežije. Migrácie, ktoré prebehli po vytvorení snímky, zostanú označené ako vykonané, aj keď zmeny, ktoré urobili v koreňovom súborovom systéme, boli vrátené späť, a ďalšia `omarchy update` ich už znova nespustí. Ak teda po obnove aktualizuješ znova a niečo, čo nastavila skoršia aktualizácia, stále chýba, je to pravdepodobne dôvod.
