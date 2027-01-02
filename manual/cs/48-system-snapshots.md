# Systémové snímky

Snímek je uložená kopie vašeho systému, do které se můžete znovu spustit, když se něco rozbije. Omarchy jeden automaticky pořídí před každou aktualizací, takže špatná aktualizace není nikdy dál než na jedno restartování od vrácení zpět. Vlastní si můžete kdykoli pořídit příkazem `omarchy snapshot create`.

Snímek pokrývá systém, ne vaše vlastní soubory. Vrátí zpět kořenový souborový systém, kde žije operační systém a jeho balíčky, ale ne `/home`. Je to tedy oprava rozbité aktualizace systému, a ne způsob, jak obnovit ztracené osobní soubory. Na ty potřebujete vlastní zálohu: viz [snímky nejsou zálohy](#snapshots-are-not-backups).

## Jaký máte bootloader?

Bootloader je malý program, který spustí Omarchy po zapnutí počítače, a právě tam se při spouštění vypisují snímky. Omarchy používá jeden ze dvou a jednotlivé kroky se liší. Spusťte `omarchy boot backend`, abyste viděli, který máte:

| Co vypíše | Co máte | Kde se vyskytuje |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Nové instalace na UEFI |
| `limine` | Limine | Starší instalace, počítače s BIOSem a Macy s Intelem |

## Se systemd-boot

1. **Spusťte snímek.** V nabídce Omarchy (`Super + Space`) vyberte _System > Snapshots_ a zvolte snímek, do kterého se chcete spustit. Počítač se do něj jednou restartuje. Pokud se systém nespustí dost daleko na to, aby to šlo, podržte při spouštění počítače `Space`, abyste viděli spouštěcí nabídku, kde je každý snímek uveden od nejnovějšího, s jeho verzí Omarchy a datem.
2. **Vyzkoušejte ho.** Snímek se spouští s dočasnou vrstvou navrchu, takže ho můžete normálně používat, ale cokoli změníte, při příštím restartu zmizí.
3. **Udělejte z něj svůj systém.** Klikněte na oznámení, které se objeví po přihlášení, vyberte _System > Snapshots > Restore This Snapshot_, nebo spusťte `omarchy snapshot restore`. Obnovení proběhne při restartování počítače.

Systém, jaký byl před obnovením, zůstává ve spouštěcí nabídce jako _Before restore_ a příkaz `omarchy snapshot restore backup` ho vrátí zpět.

Z terminálu:

| Příkaz | Co dělá |
| --- | --- |
| `omarchy snapshot list` | Vypíše snímky, do kterých se můžete spustit |
| `omarchy snapshot boot 12` | Jednou se restartuje do snímku 12 |
| `omarchy snapshot restore 12` | Při příštím restartu udělá ze snímku 12 systém |
| `omarchy snapshot restore --cancel` | Před tímto restartem si to rozmyslí |

## S Limine

1. **Otevřete spouštěcí nabídku.** Ve výchozím stavu zůstává skrytá, takže jakmile se Limine spustí, stiskněte libovolnou klávesu, abyste ji vyvolali.
2. **Spusťte snímek.** Podle data a verze vyberte snímek, do kterého se chcete spustit. Verze Omarchy v době pořízení snímku je zobrazena v levém dolním rohu.

   ![Spouštěcí nabídka Limine se seznamem datovaných snímků pod Omarchy](images/snapshots-bootloader.webp)

3. **Udělejte z něj svůj systém.** Po přihlášení vyskočí oznámení, které vám říká, že jste ve spustitelném snímku. Kliknutím na něj spustíte obnovení, nebo spusťte `omarchy snapshot restore`.

   ![Oznámení říkající, že jste ve snímku a měli byste ho před restartem obnovit](images/snapshots-restore.webp)

Instalace s Limine přejde na systemd-boot, když spustíte _Setup > Security > Secure Boot_ (viz [Secure Boot](49-security.md#secure-boot)). Tento přechod nelze vrátit zpět a smaže snímky pořízené před ním, takže se nejdřív ujistěte, že žádný z nich nepotřebujete.

## Čeho se obnovení nedotkne

Protože se `/home` nevrací zpět, dvě věci vás po obnovení mohou překvapit:

- **Váš adresář `~/.config` zůstane tak, jak je.** Pokud se vracíte ke starší verzi knihovny nebo aplikace, která ukládá své konfigurační soubory v novějším formátu, budete si to muset vyřešit ručně.
- **Záznam Omarchy o tom, které migrace už proběhly, také zůstane.** Žije ve vašem domovském adresáři, takže migrace, které proběhly po pořízení snímku, zůstanou označené jako hotové, i když změny, které provedly v kořenovém souborovém systému, byly vráceny zpět, a příští `omarchy update` je znovu nespustí. Takže pokud po obnovení znovu aktualizujete a něco, co dřívější aktualizace nastavila, stále chybí, je tohle pravděpodobný důvod.

## Snímky nejsou zálohy

Snímky chrání systém, ne vaši práci. Nezahrnují váš domovský adresář a žijí na stejném disku jako všechno ostatní, takže nemohou přivést zpět soubor, který jste smazali, a jsou pryč, když disk umře nebo vám ukradnou laptop. Omarchy vaše soubory za vás nezálohuje. Musíte si vybrat způsob a nastavit si ho.

Věci, které stojí za to zachovat, jsou všechny ve vašem domovském adresáři: vaše dokumenty, obrázky a projekty, vaše nastavení v `~/.config` a vaše klíče v `~/.ssh`. Tři snadné způsoby, jak mít druhou kopii:

- **Synchronizace do cloudu.** Nainstalujte Dropbox přes _Install > Service > Dropbox_ a mějte své dokumenty v jeho složce. Viz [komerční aplikace a služby](22-commercial-apps-services.md).
- **Kopírování na externí disk.** Zapojte ho a zkontrolujte, kde se objeví v aplikaci Files. Pokud se připojí do `/run/media/$USER/Backup`, spusťte `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Pozdější spuštění zkopírují změněné soubory a zachovají soubory, které jste z laptopu smazali. Pokud kopírujete citlivé soubory, například klíče SSH, použijte šifrovaný disk.
- **Kopírování na jiný počítač.** Stejný `rsync` funguje přes SSH: `rsync -a ~/Work/ nas:Work/`. Pro složku, kterou chcete při práci průběžně zrcadlit, viz `rsw` ve [funkcích shellu](28-shell-functions.md).

Kód je nejbezpečnější pushnutý na vzdálený repozitář gitu. Které konfigurační soubory jsou vaše a stojí za zachování, viz [dotfiles](44-dotfiles.md).

Ať si vyberete cokoli, záloha, která leží ve stejné tašce jako laptop, pokrývá jen polovinu toho, co se může pokazit.
