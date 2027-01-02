# Mga Snapshot ng System

Ang snapshot ay naka-save na kopya ng system mo na maaari mong i-boot ulit kapag may nasira. Awtomatikong kumukuha ang Omarchy ng isa bago ang bawat update, kaya ang masamang update ay hindi kailanman lalampas sa isang restart para ma-undo. Maaari kang kumuha ng sarili mo anumang oras gamit ang `omarchy snapshot create`.

Saklaw ng snapshot ang system, hindi ang sarili mong mga file. Ibinabalik nito ang root filesystem, kung saan nakatira ang operating system at ang mga package nito, pero hindi ang `/home`. Kaya ito ang solusyon para sa sirang update ng system, at hindi paraan para mabawi ang mga nawalang personal na file. Para sa mga iyon, kailangan mo ng sarili mong backup: tingnan ang [hindi backup ang mga snapshot](#snapshots-are-not-backups).

## Aling bootloader ang mayroon ka?

Ang bootloader ay ang maliit na program na nagpapatakbo sa Omarchy kapag bumukas ang machine, at dito rin nakalista ang mga snapshot sa boot. Gumagamit ang Omarchy ng isa sa dalawa, at magkaiba ang mga hakbang. Patakbuhin ang `omarchy boot backend` para makita kung alin ang mayroon ka:

| Ang ilalabas nito | Ang mayroon ka | Matatagpuan sa |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Mga bagong UEFI install |
| `limine` | Limine | Mga lumang install, mga BIOS machine, at mga Intel Mac |

## Sa systemd-boot

1. **I-boot ang snapshot.** Piliin ang _System > Snapshots_ sa Omarchy menu (`Super + Space`) at piliin ang snapshot na gusto mong i-boot. Magre-restart ang machine papasok dito nang isang beses. Kung hindi makapagsimula nang sapat ang system para doon, pindutin nang matagal ang `Space` habang nagsisimula ang machine para makita ang boot menu, kung saan nakalista ang bawat snapshot mula pinakabago hanggang pinakaluma kasama ang bersyon at petsa nito sa Omarchy.
2. **Subukan ito.** Nagbo-boot ang snapshot na may pansamantalang layer sa ibabaw, kaya maaari mo itong gamitin nang normal, pero mawawala ang anumang baguhin mo sa susunod na reboot.
3. **Gawin itong system mo.** I-click ang notification na lalabas kapag nag-log in ka, piliin ang _System > Snapshots > Restore This Snapshot_, o patakbuhin ang `omarchy snapshot restore`. Mangyayari ang restore habang nagre-restart ang machine.

Mananatili sa boot menu bilang _Before restore_ ang system na gaya ng dati bago ang restore, at ibabalik ito ng `omarchy snapshot restore backup`.

Mula sa terminal:

| Command | Ano ang ginagawa nito |
| --- | --- |
| `omarchy snapshot list` | Inililista ang mga snapshot na maaari mong i-boot |
| `omarchy snapshot boot 12` | Magre-restart papasok sa snapshot 12 nang isang beses |
| `omarchy snapshot restore 12` | Gagawing system ang snapshot 12 sa susunod na restart |
| `omarchy snapshot restore --cancel` | Babaguhin ang isip mo bago ang restart na iyon |

## Sa Limine

1. **Buksan ang boot menu.** Nananatili itong nakatago bilang default, kaya pindutin ang anumang key sa sandaling magsimula ang Limine para ilabas ito.
2. **I-boot ang snapshot.** Piliin ang snapshot na gusto mong i-boot batay sa petsa at bersyon. Ipinapakita sa ibabang kaliwang sulok ang bersyon ng Omarchy noong panahon ng snapshot.

   ![Ang Limine boot menu na may listahan ng mga snapshot na may petsa sa ilalim ng Omarchy](images/snapshots-bootloader.webp)

3. **Gawin itong system mo.** Kapag naka-log in ka na, may lalabas na notification na nagsasabing nasa bootable snapshot ka. I-click ito para simulan ang restore, o patakbuhin ang `omarchy snapshot restore`.

   ![Isang notification na nagsasabing nasa snapshot ka at dapat mo itong i-restore bago mag-reboot](images/snapshots-restore.webp)

Lilipat sa systemd-boot ang Limine install kapag pinatakbo mo ang _Setup > Security > Secure Boot_ (tingnan ang [Secure Boot](49-security.md#secure-boot)). Hindi na maaaring i-undo ang paglipat na iyon at buburahin nito ang mga snapshot na kinuha bago ito, kaya tiyakin muna na hindi mo na kailangan ang alinman sa mga iyon.

## Ano ang hindi ginagalaw ng restore

Dahil hindi ibinabalik ang `/home`, dalawang bagay ang maaaring ikagulat mo pagkatapos ng restore:

- **Mananatili ang `~/.config` directory mo kung ano ito.** Kung babalik ka sa mas lumang bersyon ng library o application na nag-iimbak ng mga configuration file nito sa mas bagong format, ikaw mismo ang kailangang umayos niyon.
- **Mananatili rin ang talaan ng Omarchy kung aling mga migration ang tumakbo na.** Nakatira ito sa home directory mo, kaya mananatiling markado bilang tapos na ang mga migration na tumakbo pagkatapos kunin ang snapshot, kahit na na-rollback na ang mga pagbabagong ginawa ng mga iyon sa root filesystem, at hindi na muling patatakbuhin ng susunod na `omarchy update` ang mga iyon. Kaya kung mag-update ka ulit pagkatapos ng restore at may kulang pa rin na itinakda ng mas naunang update, iyon ang malamang na dahilan.

## Hindi backup ang mga snapshot

Pinoprotektahan ng mga snapshot ang system, hindi ang trabaho mo. Hindi kasama rito ang home directory mo, at nakatira ang mga ito sa parehong drive ng lahat ng iba pa, kaya hindi maibabalik ng mga ito ang file na binura mo, at mawawala ang mga ito kung masira ang drive o manakaw ang laptop. Hindi bina-back up ng Omarchy ang mga file mo para sa iyo. Kailangan mong pumili ng paraan at i-set up ito.

Nasa home directory mo ang lahat ng bagay na sulit itago: ang mga dokumento, larawan, at project mo, ang mga setting mo sa `~/.config`, at ang mga key mo sa `~/.ssh`. Tatlong madaling paraan para magtago ng pangalawang kopya:

- **Mag-sync sa cloud.** I-install ang Dropbox gamit ang _Install > Service > Dropbox_ at itago ang mga dokumento mo sa folder nito. Tingnan ang [mga commercial app at serbisyo](22-commercial-apps-services.md).
- **Kopyahin sa external drive.** Isaksak ito at tingnan kung saan ito lalabas sa Files. Kung nagma-mount ito sa `/run/media/$USER/Backup`, patakbuhin ang `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Kokopyahin ng mga susunod na pagpapatakbo ang mga nabagong file at pananatilihin ang mga file na binura mo na mula sa laptop. Gumamit ng encrypted drive kung kumokopya ka ng mga sensitibong file tulad ng mga SSH key.
- **Kopyahin sa ibang machine.** Gumagana rin ang parehong `rsync` sa SSH: `rsync -a ~/Work/ nas:Work/`. Para sa folder na gusto mong patuloy na naka-mirror habang nagtatrabaho ka, tingnan ang `rsw` sa [mga shell function](28-shell-functions.md).

Pinakaligtas ang code kapag na-push sa git remote. Para sa kung aling mga settings file ang sa iyo na dapat itago, tingnan ang [dotfiles](44-dotfiles.md).

Alinman ang piliin mo, ang backup na nasa parehong bag ng laptop ay sumasaklaw lang sa kalahati ng maaaring magkaproblema.
