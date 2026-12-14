# Networking

Para makakonekta sa Wi-Fi, i-click ang icon ng network sa [itaas na bar](09-the-top-bar.md) o pindutin ang `Super + Ctrl + N`. Nag-i-scan ang panel na iyon ng mga Wi-Fi network, ipinapakita ang lakas ng signal, at kumokonekta. Wala ka nang kailangang gawin para sa Ethernet: isaksak mo lang ito at gagana na.

Kung mas gusto mong manatili sa terminal, ibinibigay ng `nmtui` ang parehong mga kontrol, at mayroon ding grupo ng command na `omarchy network`, na tinalakay [sa ibaba](#networking-from-the-terminal). Sa likod ng lahat ng ito ay ang NetworkManager, ang karaniwang serbisyo ng networking sa Linux.

## Pag-sign in sa Wi-Fi ng hotel at airport

Madalas kang pinapayagan ng mga hotel, airport, at coffee shop na sumali sa kanilang Wi-Fi pero hinaharangan ang internet hanggang sa mag-sign in ka o tanggapin ang kanilang mga tuntunin sa isang web page. Napapansin ng Omarchy kapag ganito ang ginagawa ng isang network.

1. Kumonekta sa network gaya ng dati mula sa panel ng network (`Super + Ctrl + N`).
2. Minamarkahan ang network bilang _Kailangang mag-sign in_, at ipinapakita ng panel ang button na _Mag-sign in sa network_. I-click ito.
3. Magbubukas ang sign-in page ng network sa isang maliit na floating window. Mag-sign in o tanggapin ang mga tuntunin.
4. Kusang magsasara ang window kapag online ka na.

Kung gumagamit ka ng exit node ng [Tailscale](#tailscale), pansamantalang ihihinto ito ng Omarchy habang nagsa-sign in ka, dahil hindi maabot ang sign-in page sa pamamagitan ng tunnel, at ibabalik nito ang parehong exit node kapag online ka na. May notification na magsasabi sa iyo kapag ginawa nito ang dalawa.

Kung sa halip ay _Limitadong access sa internet_ ang sinasabi ng panel, walang sign-in page na maiaalok ang network. Nakakonekta ito, pero hindi sumasagot ang internet sa likod nito.

## Pagbabahagi ng iyong Wi-Fi

Sa halip na basahin nang malakas ang isang mahabang password, patakbuhin ang _Setup > Network > QR Code_ sa menu ng Omarchy (`Super + Space`) habang nasa Wi-Fi ka. Maglalagay iyon ng QR code sa screen na maaaring i-scan ng anumang camera ng telepono para sumali. Isa iyon sa mga bagay na mas madalas mong gagamitin kaysa sa inaasahan mo kapag alam mo nang naroon ito.

Kung talagang kailangan mo ang password mismo, ipi-print ito ng `omarchy network password <interface>`.

## Wi-Fi sa trabaho at unibersidad

Para sa eduroam o Wi-Fi sa trabaho, sundin ang mga tagubilin ng iyong institusyon para sa pag-setup sa Linux. Gamitin ang connection profile na ibinibigay nito, o i-configure ang authentication method, trusted certificate, at server name na tinutukoy nito sa NetworkManager.

Maaaring gumawa ang panel ng network ng Omarchy at ang Wi-Fi command nito ng isang PEAP/MSCHAPv2 profile mula sa isang username at passphrase. Parehong iniiwang blangko ng dalawa ang mga setting ng server certificate, kaya hindi mabeberipika ng iyong computer na pagmamay-ari ng iyong institusyon ang network.

## Mga nakatagong network

Hindi mapapasama sa listahan ang network na hindi nagbo-broadcast ng pangalan nito, kaya sasali ka rito sa pamamagitan ng pangalan mula sa terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Kung hihingan, ilagay ang password ng Wi-Fi. Sine-save ng NetworkManager ang koneksyon para sa susunod.

## Isang static IP sa Ethernet

Awtomatikong nakukuha ng Ethernet ang address nito. Kung kailangan mo ng isang nakapirmi, halimbawa para sa isang server o sa isang network na walang DHCP, itakda ito mula sa terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

Ibinabalik ng `omarchy network ethernet dhcp` ang awtomatikong pag-address, at ipinapakita ng `omarchy network ethernet status` ang bilis ng link at ang kasalukuyang address. Kung magtatakda ka ng DNS gamit ang `--dns`, pananatilihin ng wired profile ang setting na iyon. Para ibalik ang awtomatikong DNS sa buong sistema, piliin ang _Setup > Network > DNS > DHCP_.

## Networking mula sa terminal

May katumbas na command ang lahat ng ginagawa ng panel ng network, na siya ring ginagamit ng iyong agent:

| Command | Ano ang ginagawa nito |
| --- | --- |
| `omarchy network wifi status` | Radyo, koneksyon, signal, band, at IP |
| `omarchy network wifi list --rescan` | Mga kalapit na network (`--known` para sa mga naka-save) |
| `omarchy network wifi connect <ssid>` | Sumali sa isang network |
| `omarchy network wifi disconnect` | Umalis sa kasalukuyang network |
| `omarchy network wifi forget <ssid>` | Tanggalin ang isang naka-save na network |
| `omarchy network wifi on`, `off`, `toggle` | Ang radyo ng Wi-Fi |
| `omarchy network ethernet status` | Mga wired na interface, bilis ng link, at IP |
| `omarchy network ethernet static`, `dhcp` | Nakapirmi o awtomatikong address |

Idagdag ang `--json` sa karamihan sa mga ito para sa output na mababasa ng isang script.

## DNS

Ginagamit ng Omarchy ang anumang DNS na ibinibigay ng iyong network sa pamamagitan ng DHCP. Maaari mong i-override iyon para sa buong makina sa ilalim ng _Setup > Network > DNS_, kung saan isang click lang ang layo ng Cloudflare at Google. Piliin ang _Custom_ para i-type ang sarili mong mga server.

Mula sa terminal, ipi-print ng `omarchy dns` ang kasalukuyang provider at itatakda ng `omarchy dns Cloudflare` ang isa.

## Pag-pin sa band ng Wi-Fi

Kung inilalagay ng iyong router ang 2.4GHz, 5GHz, at 6GHz sa parehong pangalan ng network, kung minsan ay kakapit ang iyong laptop sa mabagal. Ipinapakita ng `omarchy network band` kung saang band ka naroon, at ipinipin ito ng `omarchy network band 5`. Gamitin ang `auto` para hayaan itong pumili ulit.

Ipinipin nito ang band sa halip na isang partikular na access point, kaya patuloy kang nagro-roam sa pagitan ng mga AP nang normal.

## Gaano ito kabilis?

Sinusukat ng _Trigger > Speed Test > Network Speed Test_ ang iyong aktuwal na bilis pataas at pababa gamit ang isang pares ng dial. Mula sa terminal, ito ay `omarchy network speedtest down` o `up`. Sinusukat ito laban sa sariling serbisyo ng Omarchy at binibilang lamang ang sarili nitong mga test transfer, kaya maaaring pabagalin ng ibang mga download na tumatakbo nang sabay ang resulta pero hindi idinaragdag ang mga ito rito. (May disk speed test na katabi nito sa menu na iyon, kung bina-benchmark mo ang kabilang bottleneck.)

## Pagpapalit ng pangalan ng iyong computer

Ang pangalan ng iyong computer ang nakikita ng ibang mga makina sa network at sa Tailscale. Pinili mo ito noong setup, at papalitan mo ito gamit ang _Setup > Network > Hostname_ sa menu ng Omarchy, o `omarchy setup hostname workshop` sa isang terminal.

Maaaring gumamit ang isang pangalan ng mga titik, numero, at hyphen, hanggang 63 character, at hindi maaaring magsimula o magtapos sa isang hyphen.

## Ang firewall

Naka-on ang firewall bilang default at hinaharangan ang lahat ng papasok na traffic, na may isang eksepsiyon: ang port 53317, kaya gumagana agad ang pagbabahagi ng file sa LocalSend (tingnan ang [GUIs](20-guis.md)).

Naka-off ang SSH, para sa pag-log in nang remote sa makinang ito, hanggang sa i-on mo ito gamit ang _Setup > Security > SSH > Allow SSH Logins_, na nagsisimula sa serbisyo, nagbubukas sa port 22 na may rate limit laban sa brute force, at nag-o-authorize ng isang key. Naka-lockdown din ang Docker, kaya hindi aksidenteng mailalantad ng mga container ang kanilang sarili sa mundo. Tingnan ang [seguridad](49-security.md#the-firewall) para sa buong kuwento.

## Tailscale

Ang [Tailscale](https://tailscale.com/) ay isang mesh VPN na ginagawang simple at secure ang pag-abot sa lahat ng iyong computer at server sa internet. I-install ito gamit ang _Install > Service > Tailscale_.

Magbibigay iyon sa iyo ng isang panel ng Tailscale sa itaas na bar, na kumokonekta at nagdi-disconnect sa iyong tailnet (ang tawag ng Tailscale sa iyong pribadong network ng mga makina), nagpapalit ng mga account, at pumipili ng isang exit node. Lumalabas sa listahang iyon ang sarili mong mga makina at ang mga rehiyon ng Mullvad.

Nagba-browse din ang panel sa iyong mga makina, at doon naroon ang Taildrop, ang pagpapadala ng file ng Tailscale:

| Key | Sa napiling makina |
| --- | --- |
| `s` | Padalhan ito ng mga file |
| `c` | Kopyahin ang IP nito |
| `n` | Kopyahin ang pangalan nito |
| `d` | Kopyahin ang buong DNS name nito |

Ang katumbas sa terminal ay `omarchy tailscale send <machine> [file...]`. Awtomatikong napupunta sa `~/Downloads` ang mga file na ipinadala sa iyo, at naghihintay ang notification na nag-aanunsyo ng pagdating hanggang sa i-click mo itong buksan o i-dismiss, kaya naroon pa rin ang file na dumating habang wala ka pagbalik mo.

Nagdaragdag din ang pag-install nito ng isang web app para sa admin console ng Tailscale.

## Iba pang mga VPN

May mga installer ang Tailscale at NordVPN sa ilalim ng _Install > Service_ (tingnan ang [mga komersyal na app at serbisyo](22-commercial-apps-services.md)). Para sa isang VPN na ibinibigay sa iyo ng iyong employer o provider bilang isang config file, direktang gagamitin mo ang NetworkManager mula sa terminal. Hindi inililista ng panel ng network ang mga koneksyon sa VPN, kaya doon din nangyayari ang pag-on at pag-off sa mga ito.

Walang kailangang i-install ang **WireGuard**. Gamit ang `.conf` file na ibinigay sa iyo:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Pinangalanan ang koneksyon ayon sa file. Pinapagana ng NetworkManager ang awtomatikong koneksyon para sa na-import na tunnel. Para sa isang koneksyon na gusto mong simulan nang mano-mano, patakbuhin ang `nmcli connection modify work connection.autoconnect no`. Panatilihing pribado ang orihinal na configuration file dahil naglalaman ito ng iyong private key.

Kailangan muna ng **OpenVPN** ang plugin ng NetworkManager, na hindi pa naka-install:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

Hihingin ng `--ask` ang username at password kung gusto ng VPN ang mga ito. Maaari ring i-on at i-off ng `nmtui` ang alinman sa dalawang uri, sa ilalim ng _Activate a connection_.

## Kapag huminto itong gumana

Bago mag-reboot, subukang i-restart nang mag-isa ang nasirang bahagi: _Update > Hardware > Wi-Fi_ sa menu ng Omarchy. Tingnan ang [pag-troubleshoot](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Para tingnan kung gumagana ba talaga ang hardware ng Wi-Fi at Bluetooth, patakbuhin ang `omarchy rollcall`. Tingnan ang [gumagana ba ang lahat ng hardware ko?](50-troubleshooting.md#is-all-my-hardware-working).
