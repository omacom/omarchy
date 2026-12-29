# Networking

Para makakonekta sa Wi-Fi, i-click ang icon ng network sa [bar sa itaas](09-the-top-bar.md) o pindutin ang `Super + Ctrl + N`. Ini-scan ng panel na iyon ang mga Wi-Fi network, ipinapakita ang lakas ng signal, at kumokonekta. Walang kailangan ang Ethernet: isaksak mo lang ito at gagana na.

Kung mas gusto mong manatili sa terminal, ibinibigay sa iyo ng `nmtui` ang parehong mga kontrol, at mayroon ding grupo ng utos na `omarchy network`, na tinalakay [sa ibaba](#networking-from-the-terminal). Sa likod ng lahat ng ito ay ang NetworkManager, ang karaniwang serbisyo ng networking sa Linux.

## Pag-sign in sa Wi-Fi ng hotel at airport

Madalas na pinapayagan ka ng mga hotel, airport, at coffee shop na sumali sa kanilang Wi-Fi pero hinaharangan ang internet hanggang sa mag-sign in ka o tanggapin ang kanilang mga tuntunin sa isang web page. Napapansin ng Omarchy kapag ginagawa ito ng isang network.

1. Kumonekta sa network gaya ng dati mula sa network panel (`Super + Ctrl + N`).
2. Minarkahan ang network bilang _Sign-in required_, at ipinapakita ng panel ang button na _Sign into network_. I-click ito.
3. Magbubukas ang sign-in page ng network sa isang maliit na floating window. Mag-sign in o tanggapin ang mga tuntunin.
4. Kusang magsasara ang window kapag online ka na.

Kung gumagamit ka ng [Tailscale](#tailscale) exit node, pansamantalang ihihinto ito ng Omarchy habang nagsa-sign in ka, dahil hindi maabot ang sign-in page sa pamamagitan ng tunnel, at ibabalik nito ang parehong exit node kapag online ka na. Sasabihin sa iyo ng isang notification kapag ginawa nito ang dalawa.

Kung sa halip ay _Limited internet access_ ang sinasabi ng panel, walang sign-in page na maiaalok ang network. Nakakonekta ito, pero hindi sumasagot ang internet sa likod nito.

## Pagbabahagi ng iyong Wi-Fi

Sa halip na basahin nang malakas ang isang mahabang password, patakbuhin ang _Setup > Network > QR Code_ sa menu ng Omarchy (`Super + Space`) habang nasa Wi-Fi ka. Maglalagay iyon ng QR code sa screen na maaaring i-scan ng anumang camera ng telepono para sumali. Isa ito sa mga bagay na mas madalas mong gagamitin kaysa sa inaasahan mo kapag alam mo nang nandoon ito.

Kung talagang kailangan mo ang mismong password, ipi-print ito ng `omarchy network password <interface>`.

## Wi-Fi sa trabaho at unibersidad

Para sa eduroam o Wi-Fi sa trabaho, sundin ang mga tagubilin ng iyong institusyon para sa pag-setup sa Linux. Gamitin ang connection profile na ibinibigay nito, o i-configure sa NetworkManager ang paraan ng authentication, pinagkakatiwalaang certificate, at pangalan ng server na tinutukoy nito.

Maaaring gumawa ang network panel ng Omarchy at ang utos nito para sa Wi-Fi ng PEAP/MSCHAPv2 profile mula sa isang username at passphrase. Parehong iniiwang blangko ng dalawa ang mga setting ng server certificate, kaya hindi mabeberipika ng iyong computer na pag-aari ng iyong institusyon ang network.

## Mga nakatagong network

Hindi lalabas sa listahan ang isang network na hindi ibinobroadcast ang pangalan nito, kaya sasalihan mo ito ayon sa pangalan mula sa terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Kung hingin, ilagay ang password ng Wi-Fi. Sinese-save ng NetworkManager ang koneksyon para sa susunod.

## Isang static IP sa Ethernet

Awtomatikong nakukuha ng Ethernet ang address nito. Kung kailangan mo ng nakapirming address, halimbawa para sa isang server o isang network na walang DHCP, itakda ito mula sa terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

Ibinabalik ng `omarchy network ethernet dhcp` ang awtomatikong pagkuha ng address, at ipinapakita ng `omarchy network ethernet status` ang bilis ng link at ang kasalukuyang address. Kung magtatakda ka ng DNS gamit ang `--dns`, pananatilihin ng wired profile ang setting na iyon. Para ibalik ang awtomatikong DNS sa buong system, piliin ang _Setup > Network > DNS > DHCP_.

## Networking mula sa terminal

May katumbas na utos ang lahat ng ginagawa ng network panel, na siya ring ginagamit ng iyong agent:

| Utos | Ano ang ginagawa nito |
| --- | --- |
| `omarchy network wifi status` | Radio, koneksyon, signal, band, at IP |
| `omarchy network wifi list --rescan` | Mga kalapit na network (`--known` para sa mga naka-save) |
| `omarchy network wifi connect <ssid>` | Sumali sa isang network |
| `omarchy network wifi disconnect` | Iwan ang kasalukuyang network |
| `omarchy network wifi forget <ssid>` | Burahin ang isang naka-save na network |
| `omarchy network wifi on`, `off`, `toggle` | Ang Wi-Fi radio |
| `omarchy network ethernet status` | Mga wired interface, bilis ng link, at IP |
| `omarchy network ethernet static`, `dhcp` | Nakapirmi o awtomatikong address |

Idagdag ang `--json` sa karamihan sa mga ito para sa output na mababasa ng isang script.

## DNS

Ginagamit ng Omarchy ang anumang DNS na ibinibigay ng iyong network sa pamamagitan ng DHCP. Maaari mo itong palitan para sa buong makina sa ilalim ng _Setup > Network > DNS_, kung saan isang click lang ang layo ng Cloudflare at Google. Piliin ang _Custom_ para i-type ang sarili mong mga server.

Mula sa terminal, ipi-print ng `omarchy dns` ang kasalukuyang provider at magtatakda ng isa ang `omarchy dns Cloudflare`.

## Pag-pin sa Wi-Fi band

Kung inilalagay ng iyong router ang 2.4GHz, 5GHz, at 6GHz sa iisang pangalan ng network, minsan ay kakapit ang iyong laptop sa mabagal na band. Ipinapakita ng `omarchy network band` kung aling band ang ginagamit mo, at ipinipin ito ng `omarchy network band 5`. Gamitin ang `auto` para hayaan itong pumili ulit.

Ipinipin nito ang band sa halip na isang partikular na access point, kaya patuloy kang normal na magro-roam sa pagitan ng mga AP.

## Gaano ito kabilis?

Sinusukat ng _Trigger > Speed Test > Network_ ang aktuwal mong bilis pataas at pababa gamit ang isang pares ng dial. Mula sa terminal, ito ay `omarchy network speedtest down` o `up`. Sinusukat nito laban sa sariling serbisyo ng Omarchy at binibilang lamang ang sarili nitong mga test transfer, kaya maaaring pabagalin ng ibang mga download na sabay na tumatakbo ang resulta pero hindi idinaragdag ang mga ito rito. (May disk speed test na katabi nito sa menu na iyon, kung bine-benchmark mo ang kabilang bottleneck.)

## Pagpapalit ng pangalan ng iyong computer

Ang pangalan ng iyong computer ang nakikita ng ibang mga makina sa network at sa Tailscale. Pinili mo ito noong setup, at papalitan mo ito gamit ang _Setup > Network > Hostname_ sa menu ng Omarchy, o `omarchy setup hostname workshop` sa isang terminal.

Maaaring gumamit ang isang pangalan ng mga titik, numero, at hyphen, hanggang 63 character, at hindi maaaring magsimula o magtapos sa hyphen.

## Ang firewall

Naka-on ang firewall bilang default at hinaharangan ang lahat ng papasok na traffic, na may isang eksepsiyon: port 53317, kaya gumagana agad ang pagbabahagi ng file sa LocalSend (tingnan ang [GUIs](20-guis.md)).

Naka-off ang SSH, para sa remote na pag-log in sa makinang ito, hanggang sa i-on mo ito gamit ang _Setup > Security > SSH > Allow Logins_, na magsisimula sa serbisyo, magbubukas sa port 22 na may rate limit laban sa brute force, at mag-aawtorisa ng isang key. Naka-lock down din ang Docker, kaya hindi aksidenteng mailalantad ng mga container ang kanilang sarili sa mundo. Tingnan ang [seguridad](49-security.md#the-firewall) para sa buong kuwento.

## Tailscale

Ang [Tailscale](https://tailscale.com/) ay isang mesh VPN na ginagawang simple at secure ang pag-abot sa lahat ng iyong computer at server sa internet. I-install ito gamit ang _Install > Service > Tailscale_.

Bibigyan ka niyon ng Tailscale panel sa bar sa itaas, na kumokonekta at dumidiskonekta sa iyong tailnet (ang tawag ng Tailscale sa iyong pribadong network ng mga makina), nagpapalit ng mga account, at pumipili ng exit node. Parehong lalabas sa listahang iyon ang sarili mong mga makina at ang mga rehiyon ng Mullvad.

Nagba-browse din ang panel sa iyong mga makina, at doon nakatira ang Taildrop, ang pagpapadala ng file ng Tailscale:

| Key | Sa napiling makina |
| --- | --- |
| `s` | Padalhan ito ng mga file |
| `c` | Kopyahin ang IP nito |
| `n` | Kopyahin ang pangalan nito |
| `d` | Kopyahin ang buong DNS name nito |

Ang katumbas sa terminal ay `omarchy tailscale send <machine> [file...]`. Awtomatikong dumarating sa `~/Downloads` ang mga file na ipinadala sa iyo, at naghihintay ang notification na nag-aanunsyo ng pagdating hanggang sa i-click mo itong buksan o i-dismiss, kaya naroon pa rin ang isang file na dumating habang wala ka pagbalik mo.

Nagdaragdag din ang pag-install nito ng web app para sa Tailscale admin console.

### Pag-abot sa ibang tailnet

Nasa isang tailnet lang ang Tailscale sa isang pagkakataon, kaya ang pag-abot sa mga makina sa trabaho mula sa iyong tailnet sa bahay ay nangangahulugang pabalik-balik na pagpapalit. Ililigtas ka ng isang bridge mula riyan. Piliin ang kabilang koneksyon sa Tailscale panel at pindutin ang `b` (o ang bridge button nito), mag-sign in dito sa browser, at sasagot ang mga makina nito sa ssh sa `<machine>.<tailnet>.local` habang nananatili ang Tailscale kung nasaan ito:

```
ssh server.example.com.local
```

Saklaw niyon ang lahat ng dumaraan sa ssh, tulad ng git, rsync, scp, at mga remote terminal. Gumagana rin ang mga Git remote tulad ng `https://server.example.com/app.git`, sa karaniwang port. Nagbubukas ang mga website nito sa Chromium, Chrome, at Brave ayon sa sarili nilang mga pangalan, tulad ng `https://server.example.com` o ang `ts.net` na pangalan ng makina, kapag nag-restart ang browser pagkatapos ng bridging, na iaalok ng Omarchy na gawin para sa iyo. Habang down ang bridge, direktang kumokonekta ang mga site na iyon, kaya nagbubukas pa rin ang mga ito kapag nasa tailnet na iyon mismo ang Tailscale. Lumalabas ang bridge sa kabilang tailnet bilang sarili nitong makina, na ipinangalan sa makinang ito na may `-bridge` sa dulo, at nagsisimula ito ulit sa bawat pag-login hanggang sa pindutin mo ulit ang `b`. Isasa-sign out niyon ito, na mag-iiwan dito sa listahan ng mga makina ng kabilang tailnet bilang offline hanggang sa alisin ito ng isang tao sa admin console. Lumalabas din ang mga makina nito sa ilalim ng Machines sa panel, ayon sa pangalang naaabot sila ng ssh, at gumagana ang Taildrop sa sarili mong mga device doon sa dalawang direksiyon: padalhan sila ng mga file mula sa panel, at ang ipinapadala nila sa bridge ay dumarating sa `~/Downloads` tulad ng iba pa. Ang katumbas sa terminal ay `omarchy tailscale bridge add|remove|list`.

## Iba pang mga VPN

May mga installer ang Tailscale at NordVPN sa ilalim ng _Install > Service_ (tingnan ang [mga komersyal na app at serbisyo](22-commercial-apps-services.md)). Para sa isang VPN na ibinibigay sa iyo ng iyong employer o provider bilang isang config file, direktang gagamitin mo ang NetworkManager mula sa terminal. Hindi inililista ng network panel ang mga koneksyon sa VPN, kaya doon din nangyayari ang pag-on at pag-off sa mga ito.

Walang kailangang i-install ang **WireGuard**. Gamit ang `.conf` file na ibinigay sa iyo:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Ipinapangalan ang koneksyon ayon sa file. Ina-enable ng NetworkManager ang awtomatikong koneksyon para sa inimport na tunnel. Para sa isang koneksyon na gusto mong simulan nang manu-mano, patakbuhin ang `nmcli connection modify work connection.autoconnect no`. Panatilihing pribado ang orihinal na configuration file dahil naglalaman ito ng iyong private key.

Kailangan muna ng **OpenVPN** ang plugin ng NetworkManager, na hindi pa naka-install:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

Hihingin ng `--ask` ang username at password kung kailangan sila ng VPN. Maaari ring i-on at i-off ng `nmtui` ang alinman sa dalawang uri, sa ilalim ng _Activate a connection_.

## Kapag tumigil itong gumana

Bago mag-reboot, subukang i-restart nang mag-isa ang nasirang bahagi: _Update > Hardware > Wi-Fi_ sa menu ng Omarchy. Tingnan ang [pag-troubleshoot](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Para tingnan kung gumagana talaga ang hardware ng Wi-Fi at Bluetooth, patakbuhin ang `omarchy rollcall`. Tingnan ang [gumagana ba ang lahat ng hardware ko?](50-troubleshooting.md#is-all-my-hardware-working).
