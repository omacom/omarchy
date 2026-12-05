# Pagtulog ng sistema

Naka-enable sa Omarchy ang suspend bilang default, at ang hibernation kapag na-setup na ito, pero kung nagkakaproblema ka sa alinman sa mga ito sa iyong machine, maaari mo silang i-toggle off.

Sa mga machine na NVIDIA GB10, tulad ng DGX Spark at ASUS Ascent GX10, naka-off ang suspend at hibernation, gaya sa DGX OS ng NVIDIA, dahil hindi pa napatunayang gumagana ang sleep sa hardware na iyon. Hindi nalalapat doon ang toggle ng suspend at ang setup ng hibernation. Para i-on ulit ang sleep, alisin ang `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` gamit ang `sudo rm`; babalik na ang Suspend sa menu, at maaaring i-setup ang hibernation gaya sa ibang mga machine. Ibabalik ang file kapag pinatakbo mo ang `sudo omarchy apply hardware --install-user "$USER"`.

### Mga profile ng power

Sa laptop, hiwalay na naaalala ng Omarchy ang iyong power profile para sa nakasaksak at para sa tumatakbo sa baterya, at lumilipat ito sa pagitan ng dalawa habang nagsasaksak at nagbubunot ka. Bilang default, ibig sabihin niyan ay performance sa AC at balanced sa baterya.

Ang pinakamabilis na paraan para baguhin ito ay ang power panel sa top bar (`Super + Ctrl + P`), na naglilista ng mga profile na inaalok ng iyong machine. Sa mga sinusuportahang laptop, nagtatakda rin ito ng limit sa pag-charge, na may pag-top-up hanggang 100% para kapag bumibiyahe ka.

Makikita mo kung ano ang inaalok ng iyong machine gamit ang `omarchy powerprofiles list`, at itakda ang gusto mo para sa estado kung nasaan ka ngayon gamit ang `omarchy powerprofiles set autodetect power-saver`. Para itakda ang kabilang estado nang walang binubunot, pangalanan ito nang direkta: `omarchy powerprofiles set battery power-saver`. Kung ano ang piliin mo ay siya ring makukuha mo sa susunod na mapunta ka sa estadong iyon.

### I-toggle ang suspend

Ito-toggle mo ang suspend sa pamamagitan ng pagpapatakbo ng `omarchy toggle suspend` mula sa terminal. Ipinapakita/itinatago lang niyan ang opsyon sa ilalim ng _Sistema_ (o `Super + Esc`), at pagkatapos ay makikita mo kung tuloy-tuloy itong gumagana sa iyong sistema. Kung hindi, maaari mo itong itago ulit gamit ang parehong command.

### I-toggle ang hibernation

Sine-setup mo ang hibernation sa pamamagitan ng pagpapatakbo ng `omarchy hibernation setup` mula sa terminal (hindi ito available sa mga Apple Silicon Mac). Gumagawa ang hibernation ng /swap subvolume sa iyong boot drive na kasinglaki ng iyong physical RAM allocation, kaya tiyaking marami kang natitirang espasyo. Sa isang 32GB na machine, palagi kang mangangailangan ng 32GB+ na libre para sa volume na ito. Gumagana ang hibernation sa parehong systemd-boot at Limine, pero hindi habang naka-on ang [Secure Boot](48-security.md#secure-boot).

Kapag na-setup na, makikita mo ang opsyon na hibernate sa ilalim ng _Sistema_ (o `Super + Esc`), at pagkatapos ay makikita mo kung tuloy-tuloy itong gumagana sa iyong sistema. Kung hindi, maaari mo itong alisin ulit sa pamamagitan ng pagpapatakbo ng `omarchy hibernation remove`.
