# Power, Sleep at Hibernation

Saklaw ng kabanatang ito kung paano nagtitipid ng power ang makina mo: ang power profile na ginagamit nito, ang suspend (sleep, na nananatili ang session mo sa memory), at ang hibernation (naka-save ang session mo sa disk at nakapatay ang makina). Naka-on ang suspend bilang default. Isang command lang ang kailangan para i-setup ang hibernation. Kung magloko ang alinman sa mga ito sa hardware mo, maaari mo itong i-off.

### Mga power profile

Nagpapalitan ang isang power profile sa pagitan ng performance at buhay ng baterya. Sa laptop, hiwalay na tinatandaan ng Omarchy ang profile mo kapag nakasaksak at kapag baterya ang gamit, at nagpapalit sa pagitan ng dalawa habang nagsasaksak at nagbubunot ka. Pagkabukas pa lang, ibig sabihin nito ay performance sa AC at balanced sa baterya.

Ang pinakamabilis na paraan para baguhin ito ay ang power panel sa top bar (`Super + Ctrl + P`), na naglilista ng mga profile na inaalok ng makina mo. Sa mga sinusuportahang laptop, nagtatakda rin ito ng charge limit, na may top-up hanggang 100% para kapag bumibiyahe ka.

![Ang power panel na nagpapakita ng charge ng baterya, health, isang araw ng kasaysayan ng baterya, at ang tatlong power profile](images/power-panel.webp)

Mula sa terminal:

| Utos | Ano ang ginagawa nito |
| --- | --- |
| `omarchy powerprofiles list` | Ipinapakita ang mga profile na inaalok ng makina mo |
| `omarchy powerprofiles set autodetect power-saver` | Itinatakda ang profile para sa state na kinaroroonan mo ngayon |
| `omarchy powerprofiles set battery power-saver` | Itinatakda ang profile para sa isang state ayon sa pangalan, nang hindi nagbubunot ng anuman |

Anuman ang piliin mo ay iyon ang makukuha mo sa susunod na mapunta ka sa state na iyon.

Sa makinang napakaliit ng memory, o sa makinang dapat ibigay ang lahat ng kaya nito sa iisang trabaho, maaari mong patakbuhin ang Omarchy nang wala ang top bar, mga panel, at mga animation. Tingnan ang [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### I-toggle ang suspend

Nasa system menu ang suspend, sa ilalim ng _System_ sa Omarchy menu o sa `Super + Esc`. Nagsu-suspend din ang pagsasara ng takip ng laptop habang nasa baterya (tingnan ang [mga monitor](34-monitors.md#extending-and-mirroring-laptop-displays) para sa ginagawa ng takip kapag nakasaksak ka).

Kung hindi gumagana nang maayos ang suspend sa makina mo, patakbuhin ang `omarchy toggle suspend` sa terminal para itago ang opsyon mula sa system menu. Ibinabalik ito ng parehong command.

### I-toggle ang hibernation

Hindi naka-setup ang hibernation hangga't hindi mo ito hinihingi:

1. Tiyaking mayroon kang espasyo sa disk. Gumagawa ang hibernation ng `/swap` volume sa boot drive mo na kasinglaki ng RAM mo, kaya sa isang 32GB na makina, palagi mong kakailanganin ng 32GB+ na libre para dito.
2. Patakbuhin ang `omarchy hibernation setup` sa terminal.
3. Hanapin ang opsyon ng hibernate sa system menu (_System_ o `Super + Esc`), at tingnan kung gumagana ito nang maayos sa system mo.

Kung hindi, alisin itong muli gamit ang `omarchy hibernation remove`.

Gumagana ang hibernation sa alinman sa bootloader (systemd-boot o Limine), pero hindi habang naka-on ang [Secure Boot](49-security.md#secure-boot), at hindi ito available sa mga Apple Silicon Mac.

### NVIDIA DGX Spark at iba pang GB10 na makina

Sa mga NVIDIA GB10 na makina, tulad ng DGX Spark at ASUS Ascent GX10, naka-off ang suspend at hibernation, tulad ng sa DGX OS ng NVIDIA, dahil hindi pa naipapakitang gumagana ang sleep sa hardware na iyon. Hindi nalalapat doon ang toggle ng suspend at setup ng hibernation.

Para i-on pa rin muli ang sleep, alisin ang `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` gamit ang `sudo rm`. Babalik ang suspend sa menu, at maaaring i-setup ang hibernation tulad ng sa ibang mga makina. Ang pagpapatakbo ng `sudo omarchy apply hardware --install-user "$USER"` ang magbabalik ng file.
