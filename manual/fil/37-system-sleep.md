# Power, Sleep at Hibernation

Sinasaklaw ng kabanatang ito kung paano nagtitipid ng kuryente ang makina mo: ang power profile na pinapatakbo nito, ang suspend (sleep, kung saan nananatili sa memory ang session mo), at ang hibernation (naka-save sa disk ang session mo at naka-off ang makina). Naka-on ang suspend bilang default. Isang command lang ang kailangan para i-set up ang hibernation. Kung magloko ang alinman sa hardware mo, puwede mo itong i-off.

### Mga power profile

Pinagpapalit ng power profile ang performance at buhay ng baterya. Sa laptop, naaalala ng Omarchy ang profile mo nang hiwalay para sa nakasaksak at para sa tumatakbo sa baterya, at nagpapalipat-lipat ito sa dalawa habang nagsasaksak at nagbubunot ka. Pagkakakuha mo pa lang, ibig sabihin niyan ay performance sa AC at balanced sa baterya.

Ang pinakamabilis na paraan para baguhin ito ay ang power panel sa top bar (`Super + Ctrl + P`), na naglilista ng mga profile na inaalok ng makina mo. Kung may performance key ang laptop mo, iniikot nito ang mga iyon. Sa mga sinusuportahang laptop, nagtatakda rin ito ng charge limit, na may top-up hanggang 100% para kapag bumibiyahe ka.

![Ang power panel na nagpapakita ng charge ng baterya, health, isang araw ng history ng baterya, at ang tatlong power profile](images/power-panel.webp)

Mula sa terminal:

| Command | Ano ang ginagawa nito |
| --- | --- |
| `omarchy powerprofiles list` | Ipinapakita ang mga profile na inaalok ng makina mo |
| `omarchy powerprofiles set autodetect power-saver` | Itinatakda ang profile para sa state na kinaroroonan mo ngayon |
| `omarchy powerprofiles set battery power-saver` | Itinatakda ang profile para sa isang state ayon sa pangalan, nang walang binubunot na anuman |

Anuman ang piliin mo, iyon ang makukuha mo ulit sa susunod na nasa state kang iyon.

Sa makinang napakaliit ng memory, o sa makinang dapat ibigay ang lahat ng kaya nito sa iisang trabaho, puwede mong patakbuhin ang Omarchy nang wala ang top bar, mga panel, at mga animation. Tingnan ang [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### I-toggle ang suspend

Nasa system menu ang suspend, sa ilalim ng _System_ sa Omarchy menu o sa `Super + Esc`. Ang pagsasara ng takip ng laptop habang nasa baterya ay nagsu-suspend din (tingnan ang [mga monitor](34-monitors.md#extending-and-mirroring-laptop-displays) para sa ginagawa ng takip kapag nakasaksak ka).

Kung hindi tuloy-tuloy na gumagana ang suspend sa makina mo, patakbuhin ang `omarchy toggle suspend` sa terminal para itago ang option mula sa system menu. Ibinabalik ito ng parehong command.

### I-toggle ang hibernation

Hindi naka-set up ang hibernation hangga't hindi mo ito hinihingi:

1. Siguraduhing may espasyo ka sa disk. Gumagawa ang hibernation ng `/swap` volume sa boot drive mo na kasinglaki ng RAM mo, kaya sa 32GB na makina, palagi kang mangangailangan ng 32GB+ na libre para rito.
2. Patakbuhin ang `omarchy hibernation setup` sa terminal.
3. Hanapin ang hibernate option sa system menu (_System_ o `Super + Esc`), at tingnan kung tuloy-tuloy itong gumagana sa system mo.

Kung hindi, alisin itong muli gamit ang `omarchy hibernation remove`.

Gumagana ang hibernation sa alinmang bootloader (systemd-boot o Limine), pero hindi habang naka-on ang [Secure Boot](49-security.md#secure-boot), at hindi ito available sa mga Apple Silicon Mac.

### NVIDIA DGX Spark at iba pang GB10 machine

Sa mga NVIDIA GB10 machine, gaya ng DGX Spark at ng ASUS Ascent GX10, naka-off ang suspend at hibernation, gaya sa DGX OS ng NVIDIA, dahil hindi pa naipapakitang gumagana ang sleep sa hardware na iyon. Hindi nalalapat doon ang suspend toggle at hibernation setup.

Para i-on pa rin ulit ang sleep, alisin ang `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` gamit ang `sudo rm`. Babalik ang suspend sa menu, at puwedeng i-set up ang hibernation gaya sa ibang makina. Ibinabalik ang file ng pagpapatakbo ng `sudo omarchy apply hardware --install-user "$USER"`.
