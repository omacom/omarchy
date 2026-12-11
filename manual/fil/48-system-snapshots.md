# Mga Snapshot ng Sistema

Ang snapshot ay isang naka-save na kopya ng iyong sistema na maaari mong i-boot pabalik kapag may nasira. Awtomatikong kumukuha ang Omarchy ng isa bago ang bawat update, kaya ang isang masamang update ay isang restart lang ang layo mula sa ma-undo. Makakakuha ka ng sarili mo anumang oras gamit ang `omarchy snapshot create`.

Saklaw ng snapshot ang sistema, hindi ang sarili mong mga file. Ibinabalik nito ang root filesystem, kung saan nakatira ang operating system at ang mga package nito, pero hindi ang `/home`. Kaya ito ang ayos para sa isang sirang update ng sistema, at hindi isang paraan para mabawi ang nawawalang personal na mga file. Para sa mga iyon kailangan mo ng sarili mong backup: tingnan ang [ang mga snapshot ay hindi backup](#snapshots-are-not-backups).

## Aling bootloader ang mayroon ka?

Ang bootloader ay ang maliit na programa na nagsisimula sa Omarchy kapag bumukas ang makina, at doon din nakalista ang mga snapshot sa boot. Gumagamit ang Omarchy ng isa sa dalawa, at magkaiba ang mga hakbang. Patakbuhin ang `omarchy boot backend` para makita kung alin ang mayroon ka:

| Ang ilalabas nito | Ang mayroon ka | Matatagpuan sa |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Mga bagong UEFI install |
| `limine` | Limine | Mas lumang mga install, mga BIOS machine, at mga Intel Mac |

## Sa systemd-boot

1. **I-boot ang snapshot.** Piliin ang _System > Snapshots_ sa menu ng Omarchy (`Super + Space`) at piliin ang snapshot na gusto mong i-boot. Magre-restart ang makina papasok dito nang isang beses. Kung hindi makapagsimula nang sapat ang sistema para doon, pindutin nang matagal ang `Space` habang nagsisimula ang makina para makita ang boot menu, kung saan nakalista ang bawat snapshot na pinakabago muna kasama ang bersyon ng Omarchy at petsa nito.
2. **Subukan ito.** Bumu-boot ang isang snapshot na may pansamantalang layer sa ibabaw, kaya magagamit mo ito nang normal, pero anumang baguhin mo ay mawawala sa susunod na reboot.
3. **Gawin itong sistema mo.** I-click ang notification na lalabas kapag nag-log in ka, piliin ang _System > Snapshots > Restore This Snapshot_, o patakbuhin ang `omarchy snapshot restore`. Mangyayari ang restore habang nagre-restart ang makina.

Ang sistema kung ano ito bago ang restore ay mananatili sa boot menu bilang _Before restore_, at ibinabalik ito ng `omarchy snapshot restore backup`.

Mula sa terminal:

| Command | Ano ang ginagawa nito |
| --- | --- |
| `omarchy snapshot list` | Inililista ang mga snapshot na maaari mong i-boot |
| `omarchy snapshot boot 12` | Magre-restart papasok sa snapshot 12 nang isang beses |
| `omarchy snapshot restore 12` | Ginagawang sistema ang snapshot 12 sa susunod na restart |
| `omarchy snapshot restore --cancel` | Binabago ang isip mo bago ang restart na iyon |

## Sa Limine

1. **Buksan ang boot menu.** Nananatili itong nakatago bilang default, kaya pindutin ang anumang key sa sandaling magsimula ang Limine para ilabas ito.
2. **I-boot ang snapshot.** Piliin ang snapshot na gusto mong i-boot batay sa petsa at bersyon. Ang bersyon ng Omarchy sa oras ng snapshot ay ipinapakita sa kaliwang ibabang sulok.

![Ang Limine boot menu na may listahan ng mga snapshot na may petsa sa ilalim ng Omarchy](images/snapshots-bootloader.webp)

3. **Gawin itong sistema mo.** Kapag naka-log in ka na, may notification na lalabas na nagsasabi sa iyo na nasa isang bootable na snapshot ka. I-click ito para simulan ang restore, o patakbuhin ang `omarchy snapshot restore`.

![Isang notification na nagsasabing nasa isang snapshot ka at dapat mo itong i-restore bago mag-reboot](images/snapshots-restore.webp)

Lumilipat sa systemd-boot ang isang Limine install kapag pinatakbo mo ang _Setup > Security > Secure Boot_ (tingnan ang [Secure Boot](49-security.md#secure-boot)). Hindi ma-undo ang paglipat na iyon at tinatanggal nito ang mga snapshot na kinuha bago ito, kaya siguraduhin muna na hindi mo na kailangan ang alinman sa mga iyon.

## Ano ang hindi ginagalaw ng isang restore

Dahil hindi niro-roll back ang `/home`, dalawang bagay ang maaaring makagulat sa iyo pagkatapos ng isang restore:

- **Pinananatiling ganoon na lang ang iyong `~/.config` directory.** Kung nagro-roll back ka sa isang mas lumang bersyon ng isang library o application na nag-iimbak ng mga configuration file nito sa isang mas bagong format, kailangan mong ayusin iyon nang mano-mano.
- **Pinananatili rin ang tala ng Omarchy kung aling mga migration ang tumakbo na.** Nakatira ito sa iyong home directory, kaya ang mga migration na tumakbo pagkatapos kunin ang snapshot ay mananatiling nakamarka bilang tapos na, kahit na na-roll back na ang mga pagbabagong ginawa nila sa root filesystem, at hindi na sila patatakbuhin muli ng susunod na `omarchy update`. Kaya kung mag-a-update ka muli pagkatapos ng isang restore at may kulang pa rin na itinakda ng isang mas naunang update, iyon ang malamang na dahilan.

## Ang mga snapshot ay hindi backup

Pinoprotektahan ng mga snapshot ang sistema, hindi ang iyong trabaho. Hindi nila kasama ang iyong home directory, at nakatira sila sa parehong drive ng lahat ng iba pa, kaya hindi nila maibabalik ang isang file na tinanggal mo, at mawawala sila kung mamatay ang drive o manakaw ang laptop. Hindi bina-back up ng Omarchy ang iyong mga file para sa iyo. Kailangan mong pumili ng isang paraan at i-set up ito.

Ang mga bagay na sulit panatilihin ay lahat nasa iyong home directory: ang iyong mga dokumento, larawan, at proyekto, ang iyong mga setting sa `~/.config`, at ang iyong mga key sa `~/.ssh`. Tatlong madaling paraan para magpanatili ng pangalawang kopya:

- **I-sync sa cloud.** I-install ang Dropbox gamit ang _Install > Service > Dropbox_ at panatilihin ang iyong mga dokumento sa folder nito. Tingnan ang [mga commercial na app at serbisyo](22-commercial-apps-services.md).
- **Kopyahin sa isang external drive.** Isaksak ito at tingnan kung saan ito lumalabas sa Files. Kung nagma-mount ito sa `/run/media/$USER/Backup`, patakbuhin ang `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Kokopyahin ng mga susunod na pagpapatakbo ang mga nabagong file at pananatilihin ang mga file na tinanggal mo mula sa laptop. Gumamit ng encrypted na drive kung kumokopya ka ng sensitibong mga file tulad ng mga SSH key.
- **Kopyahin sa ibang makina.** Gumagana ang parehong `rsync` sa SSH: `rsync -a ~/Work/ nas:Work/`. Para sa isang folder na gusto mong patuloy na naka-mirror habang nagtatrabaho ka, tingnan ang `rsw` sa [mga shell function](28-shell-functions.md).

Pinakaligtas ang code kapag na-push sa isang git remote. Para sa kung aling mga settings file ang sa iyo para panatilihin, tingnan ang [dotfiles](44-dotfiles.md).

Alinman ang piliin mo, ang isang backup na nasa parehong bag ng laptop ay sumasaklaw lang sa kalahati ng maaaring magkamali.
