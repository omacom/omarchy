# Mga snapshot ng system

Awtomatiko kaming gumagawa ng mga snapshot sa bawat update ng Omarchy, pero kung gusto mong gumawa ng sarili mo, maaari mong gamitin ang `omarchy-snapshot create`.

Depende sa boot loader na pinagsisimulan ng makina mo kung paano ka magbo-boot at magre-restore ng snapshot. Gumagamit ng systemd-boot ang mga bagong UEFI install; gumagamit ng Limine ang mga lumang install, mga BIOS machine, at mga Intel Mac. Sasabihin sa iyo ng `omarchy-boot-backend` kung alin ang mayroon ka. Lilipat ang isang lumang install sa systemd-boot kapag pinatakbo mo ang _Setup > Security > Secure Boot_ (tingnan ang [Secure Boot](48-security.md#secure-boot)). Hindi na maaaring bawiin ang paglipat na iyon at binubura nito ang mga snapshot na kinuha bago iyon, kaya siguraduhin munang hindi mo kailangan ang alinman sa mga iyon.

## Sa systemd-boot

Piliin ang _System > Snapshots_ sa menu ng Omarchy at piliin ang snapshot na gusto mong i-boot. Magre-restart ang makina papasok dito nang isang beses. O kaya, pindutin nang matagal ang Space habang nagsisimula ang makina upang makita ang boot menu, kung saan nakalista ang bawat snapshot na pinakabago muna kasama ang bersyon ng Omarchy nito at petsa.

Nagbo-boot ang isang snapshot na may pansamantalang layer sa ibabaw, kaya magagamit mo ito nang normal, pero mawawala ang anumang babaguhin mo sa susunod na reboot. Upang panatilihin ito, gawin itong system mo: i-click ang notification na lalabas kapag nag-log in ka, piliin ang _System > Snapshots > Restore This Snapshot_, o patakbuhin ang `omarchy-snapshot restore`. Mangyayari ang restore habang nagre-restart ang makina. Mananatili sa boot menu ang system kung ano ito dati bilang _Before restore_, at ibabalik ito ng `omarchy-snapshot restore backup`.

Mula sa terminal:

- inililista ng `omarchy-snapshot list` ang mga snapshot na maaari mong i-boot;
- magre-restart ang `omarchy-snapshot boot 12` papasok sa snapshot 12 nang isang beses;
- ginagawa ng `omarchy-snapshot restore 12` na system ang snapshot 12 sa susunod na restart, at binabago ng `omarchy-snapshot restore --cancel` ang isip mo bago ang restart na iyon.

## Sa Limine

Upang mag-boot at mag-restore ng snapshot, pipiliin mo ito mula sa Limine boot loader. Nananatiling nakatago ang boot menu bilang default, kaya pindutin ang anumang key sa sandaling magsimula ang Limine upang ilabas ito.

Mula sa screen na iyon, piliin ang snapshot na gusto mong i-boot batay sa petsa at bersyon. Makikita ang bersyon ng Omarchy noong panahon ng snapshot sa kaliwang sulok sa ibaba.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Kapag nakapasok ka na, may lalabas na notification na magsasabi sa iyo na nasa isang bootable na snapshot ka at kung iki-click mo ito, sisimulan nito ang proseso ng restoration. Bilang alternatibo, maaari mong gamitin ang `omarchy-snapshot restore`.

 ![snapshots-restore](images/snapshots-restore.webp)

## Ano ang saklaw ng isang restore

Ibinabalik ng isang restore ang root filesystem mo, pero hindi ang `/home` mo. Kaya gumagana ito para ibalik ang isang sirang system update, pero hindi para bawiin ang mga nawalang personal na file.

Ibig sabihin din nito na mananatili ang `~/.config` directory mo kung ano ito. Kaya kung babalik ka sa isang mas lumang bersyon ng isang library o application na nag-iimbak ng mga configuration file sa isang bagong format, ikaw mismo ang kailangang umayos niyon nang manu-mano.

Ganoon din sa sariling tala ng Omarchy kung aling mga migration ang nakatakbo na: nasa home directory mo ito, kaya mananatili ito pagkatapos ng restore. Mananatiling markado bilang tapos na ang mga migration na tumakbo pagkatapos kunin ang snapshot, kahit naibalik na ang mga pagbabagong ginawa nila sa root filesystem, at hindi na sila muling patatakbuhin ng susunod na `omarchy update`. Kaya kung mag-a-update ka ulit pagkatapos ng isang restore at may kulang pa rin na isinaayos ng isang naunang update, iyon ang malamang na dahilan.
