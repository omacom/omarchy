# Systémové snímky

Snímka je uložená kópia vášho systému, do ktorej sa môžete znova nabootovať, keď sa niečo pokazí. Omarchy jednu vytvorí automaticky pred každou aktualizáciou, takže zlá aktualizácia nikdy nie je ďalej než na jedno reštartovanie od vrátenia späť. Vlastnú si môžete vytvoriť kedykoľvek pomocou `omarchy snapshot create`.

Snímka pokrýva systém, nie vaše vlastné súbory. Obnoví koreňový súborový systém, kde žije operačný systém a jeho balíčky, ale nie `/home`. Je to teda oprava pokazenej aktualizácie systému, a nie spôsob, ako obnoviť stratené osobné súbory. Na tie potrebujete vlastnú zálohu: pozrite si [snímky nie sú zálohy](#snapshots-are-not-backups).

## Ktorý bootloader máte?

Bootloader je malý program, ktorý spúšťa Omarchy pri zapnutí počítača, a práve tam sa pri bootovaní zobrazujú aj snímky. Omarchy používa jeden z dvoch a kroky sa líšia. Spustite `omarchy boot backend`, aby ste zistili, ktorý máte:

| Čo vypíše | Čo máte | Kde sa nachádza |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Nové inštalácie UEFI |
| `limine` | Limine | Staršie inštalácie, počítače s BIOS a Intel Macy |

## So systemd-boot

1. **Nabootujte snímku.** Vyberte _Systém > Snímky_ v menu Omarchy (`Super + Space`) a zvoľte snímku, do ktorej chcete nabootovať. Počítač sa do nej raz reštartuje. Ak systém nenabootuje dostatočne ďaleko na to, aby to šlo, podržte počas spúšťania počítača `Space`, aby ste videli bootovacie menu, kde je každá snímka uvedená od najnovšej po najstaršiu spolu s verziou Omarchy a dátumom.
2. **Vyskúšajte ju.** Snímka sa bootuje s dočasnou vrstvou navrchu, takže ju môžete používať ako zvyčajne, ale všetko, čo zmeníte, pri ďalšom reštarte zmizne.
3. **Urobte z nej svoj systém.** Kliknite na oznámenie, ktoré sa zobrazí po prihlásení, vyberte _Systém > Snímky > Obnoviť túto snímku_ alebo spustite `omarchy snapshot restore`. Obnovenie prebehne počas reštartovania počítača.

Systém v stave pred obnovením zostane v bootovacom menu ako _Pred obnovením_ a `omarchy snapshot restore backup` ho vráti späť.

Z terminálu:

| Príkaz | Čo robí |
| --- | --- |
| `omarchy snapshot list` | Zobrazí snímky, do ktorých môžete nabootovať |
| `omarchy snapshot boot 12` | Raz reštartuje do snímky 12 |
| `omarchy snapshot restore 12` | Pri ďalšom reštarte urobí zo snímky 12 systém |
| `omarchy snapshot restore --cancel` | Zmení vaše rozhodnutie pred týmto reštartom |

## S Limine

1. **Otvorte bootovacie menu.** Predvolene zostáva skryté, takže hneď po spustení Limine stlačte ľubovoľnú klávesu, aby ste ho zobrazili.
2. **Nabootujte snímku.** Zvoľte snímku, do ktorej chcete nabootovať, podľa dátumu a verzie. Verzia Omarchy v čase vytvorenia snímky je zobrazená v ľavom dolnom rohu.

   ![Bootovacie menu Limine so zoznamom datovaných snímok pod Omarchy](images/snapshots-bootloader.webp)

3. **Urobte z nej svoj systém.** Po prihlásení sa objaví oznámenie, ktoré vám povie, že ste v bootovateľnej snímke. Kliknite naň, aby ste spustili obnovenie, alebo spustite `omarchy snapshot restore`.

   ![Oznámenie hovoriace, že ste v snímke a máte ju obnoviť pred reštartovaním](images/snapshots-restore.webp)

Inštalácia s Limine prejde na systemd-boot, keď spustíte _Nastavenie > Zabezpečenie > Secure Boot_ (pozrite si [Secure Boot](49-security.md#secure-boot)). Tento prechod sa nedá vrátiť späť a vymaže snímky vytvorené pred ním, takže sa najprv uistite, že žiadnu z nich nepotrebujete.

## Čoho sa obnovenie nedotkne

Keďže `/home` sa nevracia späť, po obnovení vás môžu prekvapiť dve veci:

- **Váš adresár `~/.config` zostane tak, ako je.** Ak sa vraciate k staršej verzii knižnice alebo aplikácie, ktorá ukladá svoje konfiguračné súbory v novšom formáte, budete si to musieť vyriešiť ručne.
- **Záznam Omarchy o tom, ktoré migrácie už prebehli, tiež zostane.** Žije vo vašom domovskom adresári, takže migrácie, ktoré prebehli po vytvorení snímky, zostanú označené ako hotové, aj keď zmeny, ktoré urobili v koreňovom súborovom systéme, boli vrátené späť, a ďalší `omarchy update` ich už znova nespustí. Ak teda po obnovení znova aktualizujete a niečo, čo mala nastaviť skoršia aktualizácia, stále chýba, je to pravdepodobný dôvod.

## Snímky nie sú zálohy

Snímky chránia systém, nie vašu prácu. Nezahŕňajú váš domovský adresár a žijú na tom istom disku ako všetko ostatné, takže nedokážu vrátiť súbor, ktorý ste vymazali, a zmiznú, ak disk odíde alebo vám ukradnú laptop. Omarchy vaše súbory za vás nezálohuje. Musíte si vybrať spôsob a nastaviť si ho.

Veci, ktoré stojí za to uchovať, sú všetky vo vašom domovskom adresári: vaše dokumenty, obrázky a projekty, vaše nastavenia v `~/.config` a vaše kľúče v `~/.ssh`. Tri jednoduché spôsoby, ako uchovať druhú kópiu:

- **Synchronizácia do cloudu.** Nainštalujte Dropbox pomocou _Inštalácia > Služba > Dropbox_ a uchovávajte svoje dokumenty v jeho priečinku. Pozrite si [komerčné aplikácie a služby](22-commercial-apps-services.md).
- **Kopírovanie na externý disk.** Zapojte ho a skontrolujte, kde sa zobrazí v aplikácii Files. Ak sa pripojí do `/run/media/$USER/Backup`, spustite `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Neskoršie spustenia skopírujú zmenené súbory a ponechajú súbory, ktoré ste z laptopu vymazali. Ak kopírujete citlivé súbory, ako sú kľúče SSH, použite šifrovaný disk.
- **Kopírovanie na iný počítač.** Ten istý `rsync` funguje cez SSH: `rsync -a ~/Work/ nas:Work/`. Pre priečinok, ktorý chcete priebežne zrkadliť počas práce, pozrite si `rsw` vo [funkciách shellu](28-shell-functions.md).

Kód je najbezpečnejší, keď ho pushnete na git remote. Ktoré súbory s nastaveniami sú vaše a máte si ich uchovať, nájdete v [dotfiles](44-dotfiles.md).

Nech si vyberiete čokoľvek, záloha, ktorá leží v tej istej taške ako laptop, pokrýva len polovicu toho, čo sa môže pokaziť.
