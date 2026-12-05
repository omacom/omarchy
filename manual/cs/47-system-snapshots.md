# Systémové snapshoty

Snapshoty vytváříme automaticky při každé aktualizaci Omarchy, ale pokud si chcete vytvořit vlastní, můžete použít `omarchy-snapshot create`.

Způsob, jak snapshot nabootovat a obnovit, závisí na zavaděči, se kterým se váš počítač spouští. Nové instalace s UEFI používají systemd-boot; starší instalace, počítače s BIOSem a Macy s Intelem používají Limine. `omarchy-boot-backend` vám řekne, který máte vy. Starší instalace přejde na systemd-boot, když spustíte _Setup > Security > Secure Boot_ (viz [Secure Boot](48-security.md#secure-boot)). Tento přechod nelze vrátit zpět a smaže snapshoty pořízené před ním, takže se nejprve ujistěte, že žádný z nich nepotřebujete.

## Se systemd-boot

V nabídce Omarchy vyberte _System > Snapshots_ a zvolte snapshot, do kterého chcete nabootovat. Počítač se do něj jednou restartuje. Nebo při spouštění počítače podržte Space, abyste viděli spouštěcí nabídku, kde je každý snapshot uveden od nejnovějšího s jeho verzí Omarchy a datem.

Snapshot se spouští s dočasnou vrstvou navrchu, takže ho můžete používat jako obvykle, ale vše, co změníte, při příštím restartu zmizí. Chcete-li si ho ponechat, udělejte z něj svůj systém: klikněte na oznámení, které se zobrazí, když se přihlásíte, vyberte _System > Snapshots > Restore This Snapshot_, nebo spusťte `omarchy-snapshot restore`. Obnovení proběhne během restartu počítače. Systém v podobě, v jaké byl předtím, zůstává ve spouštěcí nabídce jako _Before restore_ a `omarchy-snapshot restore backup` ho vrátí zpět.

Z terminálu:

- `omarchy-snapshot list` vypíše snapshoty, do kterých můžete nabootovat;
- `omarchy-snapshot boot 12` se jednou restartuje do snapshotu 12;
- `omarchy-snapshot restore 12` udělá ze snapshotu 12 při příštím restartu systém a `omarchy-snapshot restore --cancel` vaše rozhodnutí před tímto restartem zruší.

## S Limine

Snapshot nabootujete a obnovíte tak, že ho vyberete ze zavaděče Limine. Spouštěcí nabídka zůstává ve výchozím nastavení skrytá, takže ji zobrazíte stisknutím libovolné klávesy hned, jak se Limine spustí.

Na této obrazovce si podle data a verze vyberte snapshot, do kterého chcete nabootovat. Verzi Omarchy v době pořízení snapshotu vidíte v levém dolním rohu.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Když se do něj dostanete, vyskočí oznámení, které vás upozorní, že jste v bootovatelném snapshotu, a pokud na něj kliknete, spustí proces obnovení. Případně můžete použít `omarchy-snapshot restore`.

 ![snapshots-restore](images/snapshots-restore.webp)

## Co obnova pokrývá

Obnova vrátí zpět váš kořenový souborový systém, ale ne váš `/home`. Hodí se tedy k vrácení rozbité aktualizace systému, ale ne k obnově ztracených osobních souborů.

To také znamená, že váš adresář `~/.config` zůstává tak, jak je. Pokud se tedy vracíte ke starší verzi knihovny nebo aplikace, která ukládá konfigurační soubory v novém formátu, budete to muset vyřešit ručně.

Totéž platí pro vlastní záznam Omarchy o tom, které migrace už proběhly: nachází se ve vašem domovském adresáři, takže obnovu přežije. Migrace, které proběhly po pořízení snapshotu, zůstanou označené jako dokončené, i když změny, které provedly v kořenovém souborovém systému, byly vráceny zpět, a příští `omarchy update` je znovu nespustí. Pokud tedy po obnově znovu aktualizujete a něco, co dřívější aktualizace nastavila, stále chybí, je to pravděpodobný důvod.
