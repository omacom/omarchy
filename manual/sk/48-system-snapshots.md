# Snímky systému

Snímka je uložená kópia vášho systému, do ktorej sa môžete znova spustiť, keď sa niečo pokazí. Omarchy jednu vytvorí automaticky pred každou aktualizáciou, takže zlá aktualizácia nie je nikdy ďalej než na jeden reštart od vrátenia späť. Vlastnú si môžete vytvoriť kedykoľvek pomocou `omarchy snapshot create`.

Snímka pokrýva systém, nie vaše vlastné súbory. Vráti späť koreňový súborový systém, kde žije operačný systém a jeho balíčky, ale nie `/home`. Takže je to oprava pokazenej aktualizácie systému, a nie spôsob, ako obnoviť stratené osobné súbory. Na tie potrebujete vlastnú zálohu: pozrite [snímky nie sú zálohy](#snapshots-are-not-backups).

## Aký máte bootloader?

Bootloader je malý program, ktorý spúšťa Omarchy pri zapnutí počítača, a je to tiež miesto, kde sú snímky vypísané pri štarte. Omarchy používa jeden z dvoch a kroky sa líšia. Spustite `omarchy boot backend`, aby ste videli, ktorý máte:

| Čo vypíše | Čo máte | Nachádza sa na |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Nové inštalácie s UEFI |
| `limine` | Limine | Staršie inštalácie, počítače s BIOS a Intel Macy |

## So systemd-boot

1. **Spustite snímku.** Vyberte _System > Snapshots_ v ponuke Omarchy (`Super + Space`) a zvoľte snímku, do ktorej sa chcete spustiť. Počítač sa do nej raz reštartuje. Ak sa systém nespustí dosť ďaleko na to, aby to šlo, podržte `Space` počas štartu počítača, aby ste videli bootovaciu ponuku, kde je každá snímka vypísaná od najnovšej po najstaršiu s jej verziou Omarchy a dátumom.
2. **Vyskúšajte si ju.** Snímka sa spúšťa s dočasnou vrstvou navrchu, takže ju môžete používať ako zvyčajne, ale všetko, čo zmeníte, bude pri ďalšom reštarte preč.
3. **Urobte z nej svoj systém.** Kliknite na oznámenie, ktoré sa objaví po prihlásení, vyberte _System > Snapshots > Restore This Snapshot_ alebo spustite `omarchy snapshot restore`. Obnova prebehne počas reštartu počítača.

Systém v stave pred obnovou zostane v bootovacej ponuke ako _Before restore_ a `omarchy snapshot restore backup` ho vráti späť.

Z terminálu:

| Príkaz | Čo robí |
| --- | --- |
| `omarchy snapshot list` | Vypíše snímky, ktoré môžete spustiť |
| `omarchy snapshot boot 12` | Raz sa reštartuje do snímky 12 |
| `omarchy snapshot restore 12` | Pri ďalšom reštarte urobí zo snímky 12 systém |
| `omarchy snapshot restore --cancel` | Pred tým reštartom si to rozmyslíte |

## S Limine

1. **Otvorte bootovaciu ponuku.** Predvolene zostáva skrytá, takže hneď ako sa Limine spustí, stlačte ľubovoľnú klávesu, aby sa zobrazila.
2. **Spustite snímku.** Vyberte snímku, do ktorej sa chcete spustiť, podľa dátumu a verzie. Verzia Omarchy z času vytvorenia snímky je zobrazená v ľavom dolnom rohu.

![Bootovacia ponuka Limine so zoznamom datovaných snímok pod Omarchy](images/snapshots-bootloader.webp)

3. **Urobte z nej svoj systém.** Po prihlásení vyskočí oznámenie, ktoré vám hovorí, že ste v spustiteľnej snímke. Kliknite naň, aby ste spustili obnovu, alebo spustite `omarchy snapshot restore`.

![Oznámenie, ktoré hovorí, že ste v snímke a máte ju obnoviť pred reštartom](images/snapshots-restore.webp)

Inštalácia s Limine prejde na systemd-boot, keď spustíte _Setup > Security > Secure Boot_ (pozrite [Secure Boot](49-security.md#secure-boot)). Tento prechod sa nedá vrátiť späť a vymaže snímky vytvorené pred ním, takže sa najprv uistite, že žiadnu z nich nepotrebujete.

## Čoho sa obnova nedotkne

Keďže `/home` sa nevráti späť, po obnove vás môžu prekvapiť dve veci:

- **Váš adresár `~/.config` zostane tak, ako je.** Ak sa vraciate k staršej verzii knižnice alebo aplikácie, ktorá ukladá svoje konfiguračné súbory v novšom formáte, budete to musieť vyriešiť ručne.
- **Záznam Omarchy o tom, ktoré migrácie už prebehli, zostane tiež zachovaný.** Nachádza sa vo vašom domovskom adresári, takže migrácie, ktoré prebehli po vytvorení snímky, zostanú označené ako hotové, aj keď zmeny, ktoré urobili v koreňovom súborovom systéme, boli vrátené späť, a ďalší `omarchy update` ich už nespustí znova. Takže ak po obnove znova aktualizujete a niečo, čo mala nastaviť skoršia aktualizácia, stále chýba, toto je pravdepodobný dôvod.

## Snímky nie sú zálohy

Snímky chránia systém, nie vašu prácu. Nezahŕňajú váš domovský adresár a žijú na tom istom disku ako všetko ostatné, takže nedokážu vrátiť súbor, ktorý ste vymazali, a budú preč, ak disk zomrie alebo laptop ukradnú. Omarchy vaše súbory nezálohuje za vás. Musíte si vybrať spôsob a nastaviť ho.

Veci, ktoré stoja za to uchovať, sú všetky vo vašom domovskom adresári: vaše dokumenty, obrázky a projekty, vaše nastavenia v `~/.config` a vaše kľúče v `~/.ssh`. Tri jednoduché spôsoby, ako uchovať druhú kópiu:

- **Synchronizujte do cloudu.** Nainštalujte Dropbox cez _Install > Service > Dropbox_ a uchovávajte svoje dokumenty v jeho priečinku. Pozrite [komerčné aplikácie a služby](22-commercial-apps-services.md).
- **Kopírujte na externý disk.** Zapojte ho a skontrolujte, kde sa zobrazí v aplikácii Files. Ak sa pripojí do `/run/media/$USER/Backup`, spustite `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Neskoršie spustenia skopírujú zmenené súbory a ponechajú súbory, ktoré ste z laptopu vymazali. Ak kopírujete citlivé súbory, ako sú SSH kľúče, použite šifrovaný disk.
- **Kopírujte na iný počítač.** Ten istý `rsync` funguje cez SSH: `rsync -a ~/Work/ nas:Work/`. Pre priečinok, ktorý chcete počas práce priebežne zrkadliť, pozrite `rsw` vo [funkciách shellu](28-shell-functions.md).

Kód je najbezpečnejší odoslaný na vzdialený git repozitár. Ktoré súbory s nastaveniami sú vaše a máte si ich uchovať, pozrite v [dotfiles](44-dotfiles.md).

Nech si vyberiete čokoľvek, záloha, ktorá leží v tej istej taške ako laptop, pokrýva len polovicu toho, čo sa môže pokaziť.
