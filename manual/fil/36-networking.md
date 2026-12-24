# Networking

Para makakonekta sa Wi-Fi, i-click ang icon ng network sa [top bar](09-the-top-bar.md) o pindutin ang `Super + Ctrl + N`. Nag-i-scan ang panel na iyon para sa mga Wi-Fi network, ipinapakita ang lakas ng signal, at kumokonekta. Wala ka nang kailangang gawin para sa Ethernet: isaksak mo lang ito at gagana na ito.

Kung mas gusto mong manatili sa terminal, ibinibigay ng `nmtui` ang parehong mga kontrol, at mayroon ding grupo ng utos na `omarchy network`, na tinalakay [sa ibaba](#networking-from-the-terminal). Nasa likod ng lahat ng ito ang NetworkManager, ang karaniwang serbisyo ng networking sa Linux.

## Pag-sign in sa Wi-Fi ng hotel at airport

Madalas kang pinapayagan ng mga hotel, airport, at coffee shop na sumali sa kanilang Wi-Fi pero hinaharangan ang internet hanggang sa mag-sign in ka o tanggapin ang kanilang mga tuntunin sa isang web page. Napapansin ng Omarchy kapag ginagawa ito ng isang network.

1. Kumonekta sa network gaya ng dati mula sa network panel (`Super + Ctrl + N`).
2. Minamarkahan ang network bilang _Sign-in required_, at ipinapakita ng panel ang button na _Sign into network_. I-click ito.
3. Magbubukas ang sign-in page ng network sa isang maliit na floating window. Mag-sign in o tanggapin ang mga tuntunin.
4. Kusang magsasara ang window kapag online ka na.

Kung gumagamit ka ng exit node ng [Tailscale](#tailscale), pansamantalang pinapahinto ito ng Omarchy habang nag-sa-sign in ka, dahil hindi maabot ang sign-in page sa pamamagitan ng tunnel, at muling binubuksan ang parehong exit node kapag online ka na. Sinasabi sa iyo ng isang notification kapag ginawa nito ang dalawa.

Kung sa halip ay _Limited internet access_ ang sinasabi ng panel, walang sign-in page na maiaalok ang network. Nakakonekta ito, pero hindi sumasagot ang internet sa likod nito.

## Pagbabahagi ng iyong Wi-Fi

Sa halip na basahin nang malakas ang isang mahabang password, patakbuhin ang _Setup > Network > QR Code_ sa menu ng Omarchy (`Super + Space`) habang nasa Wi-Fi ka. Naglalagay iyon ng QR code sa screen na maaaring i-scan ng anumang camera ng telepono para sumali. Isa iyon sa mga bagay na mas madalas mong gagamitin kaysa sa inaasahan mo kapag nalaman mong nandoon iyon.

Kung talagang kailangan mo mismo ang password, ipi-print ito ng `omarchy network password <interface>`.

## Wi-Fi sa trabaho at unibersidad

Para sa eduroam o Wi-Fi sa trabaho, sundin ang mga tagubilin sa pag-setup sa Linux ng iyong institusyon. Gamitin ang connection profile na ibinibigay nito, o i-configure ang paraan ng authentication, pinagkakatiwalaang certificate, at pangalan ng server na tinutukoy nito sa NetworkManager.

Maaaring gumawa ang Omarchy network panel at ang Wi-Fi command nito ng PEAP/MSCHAPv2 profile mula sa isang username at passphrase. Parehong iniiwang blangko ng dalawa ang mga setting ng server certificate, kaya hindi mabeberipika ng iyong computer na pag-aari ng iyong institusyon ang network.

## Mga nakatagong network

Ang network na hindi nagbo-broadcast ng pangalan nito ay wala sa listahan, kaya sasalihan mo ito ayon sa pangalan mula sa terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Kung hihingin, ilagay ang password ng Wi-Fi. Sine-save ng NetworkManager ang koneksyon para sa susunod.

## Isang static IP sa Ethernet

Awtomatikong nakukuha ng Ethernet ang address nito. Kung kailangan mo ng nakapirmi, halimbawa para sa isang server o network na walang DHCP, itakda ito mula sa terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

Ibinabalik ng `omarchy network ethernet dhcp` ang awtomatikong pagkuha ng address, at ipinapakita ng `omarchy network ethernet status` ang bilis ng link at kasalukuyang address. Kung magtatakda ka ng DNS gamit ang `--dns`, pananatilihin ng wired profile ang setting na iyon. Para ibalik ang awtomatikong DNS sa buong sistema, piliin ang _Setup > Network > DNS > DHCP_.

## Networking mula sa terminal

May utos ang lahat ng ginagawa ng network panel, na siya ring ginagamit ng iyong agent:

| Utos | Ano ang ginagawa nito |
| --- | --- |
| `omarchy network wifi status` | Radio, koneksyon, signal, band, at IP |
| `omarchy network wifi list --rescan` | Mga kalapit na network (`--known` para sa mga naka-save) |
| `omarchy network wifi connect <ssid>` | Sumali sa isang network |
| `omarchy network wifi disconnect` | Umalis sa kasalukuyang network |
| `omarchy network wifi forget <ssid>` | Burahin ang isang naka-save na network |
| `omarchy network wifi on`, `off`, `toggle` | Ang radio ng Wi-Fi |
| `omarchy network ethernet status` | Mga wired interface, bilis ng link, at IP |
| `omarchy network ethernet static`, `dhcp` | Nakapirmi o awtomatikong address |

Idagdag ang `--json` sa karamihan sa mga ito para sa output na mababasa ng isang script.

## DNS

Ginagamit ng Omarchy ang anumang DNS na ibinibigay ng iyong network sa pamamagitan ng DHCP. Maaari mong i-override iyon para sa buong makina sa ilalim ng _Setup > Network > DNS_, kung saan isang click lang ang layo ng Cloudflare at Google. Piliin ang _Custom_ para mag-type ng sarili mong mga server.

Mula sa terminal, ipi-print ng `omarchy dns` ang kasalukuyang provider at itinatakda ng `omarchy dns Cloudflare` ang isa.

## Pag-pin sa band ng Wi-Fi

Kung inilalagay ng iyong router ang 2.4GHz, 5GHz, at 6GHz sa parehong pangalan ng network, minsan ay kakapit ang iyong laptop sa mabagal. Ipinapakita ng `omarchy network band` kung saang band ka naroroon, at ipinipin ito ng `omarchy network band 5`. Gamitin ang `auto` para hayaan itong pumili ulit.

Ipinipin nito ang band sa halip na isang partikular na access point, kaya normal ka pa ring magro-roam sa pagitan ng mga AP.

## Gaano ito kabilis?

Sinusukat ng _Trigger > Speed Test > Network Speed Test_ ang iyong aktwal na bilis pataas at pababa gamit ang isang pares ng dial. Mula sa terminal, ito ay `omarchy network speedtest down` o `up`. Sinusukat ito laban sa sariling serbisyo ng Omarchy at binibilang lamang ang sarili nitong mga test transfer, kaya ang iba pang download na tumatakbo nang sabay ay maaaring magpabagal sa resulta pero hindi idinaragdag dito. (May disk speed test na katabi nito sa menu na iyon, kung bine-benchmark mo ang kabilang bottleneck.)

## Pagpapalit ng pangalan ng iyong computer

Ang pangalan ng iyong computer ay kung ano ang nakikita ng ibang mga makina sa network at sa Tailscale. Pinili mo ito noong setup, at papalitan mo ito gamit ang _Setup > Network > Hostname_ sa menu ng Omarchy, o `omarchy setup hostname workshop` sa isang terminal.

Maaaring gumamit ang isang pangalan ng mga titik, numero, at gitling, hanggang 63 character, at hindi maaaring magsimula o magtapos sa isang gitling.

## Ang firewall

Naka-on ang firewall bilang default at hinaharangan ang lahat ng papasok na trapiko, na may isang eksepsiyon: port 53317, kaya gumagana agad ang LocalSend file sharing (tingnan ang [GUIs](20-guis.md)).

Naka-off ang SSH, para sa pag-log in nang remote sa makinang ito, hanggang sa buksan mo ito gamit ang _Setup > Security > SSH > Allow SSH Logins_, na nagsisimula ng serbisyo, nagbubukas ng port 22 na rate-limited laban sa brute force, at nag-a-authorize ng isang key. Naka-lock down din ang Docker, kaya hindi aksidenteng mailalantad ng mga container ang kanilang sarili sa mundo. Tingnan ang [seguridad](49-security.md#the-firewall) para sa buong kuwento.

## Tailscale

Ang [Tailscale](https://tailscale.com/) ay isang mesh VPN na ginagawang simple at secure ang pag-abot sa lahat ng iyong computer at server sa internet. I-install ito gamit ang _Install > Service > Tailscale_.

Ibinibigay nito sa iyo ang isang Tailscale panel sa top bar, na kumokonekta at dumidiskonekta sa iyong tailnet (ang tawag ng Tailscale sa iyong pribadong network ng mga makina), nagpapalit ng mga account, at pumipili ng exit node. Lumalabas ang sarili mong mga makina at mga rehiyon ng Mullvad sa listahang iyon.

Nagba-browse din ang panel ng iyong mga makina, at doon naroroon ang Taildrop, ang pagpapadala ng file ng Tailscale:

| Key | Sa napiling makina |
| --- | --- |
| `s` | Magpadala dito ng mga file |
| `c` | Kopyahin ang IP nito |
| `n` | Kopyahin ang pangalan nito |
| `d` | Kopyahin ang buong DNS name nito |

Ang katumbas sa terminal ay `omarchy tailscale send <machine> [file...]`. Awtomatikong dumarating ang mga file na ipinadala sa iyo sa `~/Downloads`, at naghihintay ang notification na nag-aanunsyo ng pagdating hanggang sa i-click mo itong buksan o i-dismiss, kaya ang file na dumating habang wala ka ay naroon pa rin pagbalik mo.

Nagdaragdag din ang pag-install nito ng web app para sa Tailscale admin console.

### Pag-abot sa ibang tailnet

Isang tailnet lang ang ginagamit ng Tailscale sa isang pagkakataon, kaya ang pag-abot sa mga makina sa trabaho mula sa iyong tailnet sa bahay ay nangangahulugang pabalik-balik na pagpapalit. Inililigtas ka ng isang bridge mula roon. Piliin ang ibang koneksyon sa Tailscale panel at pindutin ang `b` (o ang bridge button nito), mag-sign in dito sa browser, at sasagot ang mga makina nito sa ssh sa `<machine>.<tailnet>.local` habang nananatili ang Tailscale kung nasaan ito:

```
ssh server.example.com.local
```

Sinasaklaw niyon ang lahat ng dumadaan sa ssh, tulad ng git, rsync, scp, at mga remote terminal. Gumagana rin ang mga Git remote tulad ng `https://server.example.com/app.git`, sa karaniwang port. Magbubukas ang mga website nito sa Chromium, Chrome, at Brave ayon sa sarili nilang mga pangalan, tulad ng `https://server.example.com` o ang `ts.net` name ng makina, kapag nag-restart ang browser pagkatapos ng bridging, na inaalok ng Omarchy na gawin para sa iyo. Habang down ang bridge, direktang kumokonekta ang mga site na iyon, kaya magbubukas pa rin sila kapag nasa tailnet na iyon mismo ang Tailscale. Lumalabas ang bridge sa kabilang tailnet bilang sarili nitong makina, na pinangalanan ayon dito na may `-bridge` sa dulo, at nagsisimula itong muli sa bawat pag-login hanggang sa pindutin mo ulit ang `b`. Pina-sa-sign out niyon ito, na nag-iiwan dito sa listahan ng mga makina ng kabilang tailnet bilang offline hanggang sa alisin ito ng isang tao sa admin console. Lumalabas din ang mga makina nito sa ilalim ng Machines sa panel, ayon sa pangalang inaabot sila ng ssh, at gumagana ang Taildrop sa sarili mong mga device doon sa parehong direksyon: padalhan sila ng mga file mula sa panel, at ang ipinapadala nila sa bridge ay dumarating sa `~/Downloads` tulad ng iba. Ang katumbas sa terminal ay `omarchy tailscale bridge add|remove|list`.

## Iba pang mga VPN

May mga installer ang Tailscale at NordVPN sa ilalim ng _Install > Service_ (tingnan ang [mga commercial app at serbisyo](22-commercial-apps-services.md)). Para sa VPN na ibinibigay sa iyo ng iyong employer o provider bilang config file, direktang gamitin ang NetworkManager mula sa terminal. Hindi inililista ng network panel ang mga VPN connection, kaya doon din sila binubuksan at pinapatay.

Walang kailangang i-install ang **WireGuard**. Gamit ang `.conf` file na ibinigay sa iyo:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Ang koneksyon ay pinangalanan ayon sa file. Pinapagana ng NetworkManager ang awtomatikong koneksyon para sa imported tunnel. Para sa koneksyong gusto mong simulan nang mano-mano, patakbuhin ang `nmcli connection modify work connection.autoconnect no`. Panatilihing pribado ang orihinal na configuration file dahil naglalaman ito ng iyong private key.

Kailangan muna ng **OpenVPN** ang plugin ng NetworkManager, na hindi pa naka-install:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

Ang `--ask` ay humihingi ng username at password kung kailangan sila ng VPN. Maaari ring buksan at patayin ng `nmtui` ang alinman sa dalawang uri, sa ilalim ng _Activate a connection_.

## Kapag tumigil itong gumana

Bago mag-reboot, subukang i-restart nang mag-isa ang nasirang bahagi: _Update > Hardware > Wi-Fi_ sa menu ng Omarchy. Tingnan ang [pag-troubleshoot](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Para tingnan kung gumagana man lang ang Wi-Fi at Bluetooth hardware, patakbuhin ang `omarchy rollcall`. Tingnan ang [gumagana ba ang lahat ng aking hardware?](50-troubleshooting.md#is-all-my-hardware-working).
