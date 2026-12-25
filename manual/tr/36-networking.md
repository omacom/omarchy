# Ağ

Wi-Fi'a bağlanmak için [üst çubuktaki](09-the-top-bar.md) ağ simgesine tıklayın ya da `Super + Ctrl + N` tuşlarına basın. Bu panel Wi-Fi ağlarını tarar, sinyal gücünü gösterir ve bağlantıyı kurar. Ethernet için hiçbir şey gerekmez: kabloyu takın, çalışır.

Terminalde kalmayı tercih ederseniz `nmtui` size aynı kontrolleri sunar; ayrıca [aşağıda](#networking-from-the-terminal) anlatılan bir `omarchy network` komut grubu da var. Bütün bunların arkasında standart Linux ağ hizmeti NetworkManager bulunur.

## Otel ve havaalanı Wi-Fi ağlarında oturum açma

Oteller, havaalanları ve kafeler çoğu zaman Wi-Fi ağlarına katılmanıza izin verir ama bir web sayfasında oturum açmadan ya da şartlarını kabul etmeden interneti engeller. Omarchy, bir ağın bunu yaptığını fark eder.

1. Ağ panelinden (`Super + Ctrl + N`) her zamanki gibi ağa bağlanın.
2. Ağ _Sign-in required_ olarak işaretlenir ve panelde bir _Sign into network_ düğmesi görünür. Tıklayın.
3. Ağın oturum açma sayfası küçük, kayan bir pencerede açılır. Oturum açın ya da şartları kabul edin.
4. Çevrimiçi olduğunuzda pencere kendiliğinden kapanır.

Bir [Tailscale](#tailscale) çıkış düğümü kullanıyorsanız Omarchy, siz oturum açarken onu duraklatır, çünkü oturum açma sayfasına tünel üzerinden ulaşılamaz; çevrimiçi olduğunuzda da aynı çıkış düğümünü yeniden açar. Her ikisini de yaptığında bir bildirim sizi bilgilendirir.

Panel bunun yerine _Limited internet access_ diyorsa ağın sunacağı bir oturum açma sayfası yoktur. Bağlıdır, ama arkasındaki internet yanıt vermiyordur.

## Wi-Fi ağınızı paylaşma

Uzun bir parolayı yüksek sesle okumak yerine, Wi-Fi'a bağlıyken Omarchy menüsünde (`Super + Space`) _Setup > Network > QR Code_ yolunu çalıştırın. Bu, herhangi bir telefon kamerasının tarayarak ağa katılabileceği bir QR kodu ekrana getirir. Orada olduğunu öğrendikten sonra beklediğinizden daha sık kullanacağınız şeylerden biridir.

Parolanın kendisine gerçekten ihtiyacınız varsa `omarchy network password <interface>` onu yazdırır.

## İş ve üniversite Wi-Fi ağları

eduroam ya da iş Wi-Fi'ı için kurumunuzun Linux kurulum talimatlarını izleyin. Sağladığı bağlantı profilini kullanın ya da NetworkManager'da belirttiği kimlik doğrulama yöntemini, güvenilen sertifikayı ve sunucu adını yapılandırın.

Omarchy ağ paneli ve Wi-Fi komutu, bir kullanıcı adı ve paroladan PEAP/MSCHAPv2 profili oluşturabilir. İkisi de sunucu sertifikası ayarlarını boş bırakır, bu yüzden bilgisayarınız ağın kurumunuza ait olduğunu doğrulayamaz.

## Gizli ağlar

Adını yayınlamayan bir ağ listede olmaz, bu yüzden ona terminalden adıyla katılırsınız:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

İstenirse Wi-Fi parolasını girin. NetworkManager bağlantıyı bir sonraki sefer için kaydeder.

## Ethernet'te statik IP

Ethernet adresini otomatik olarak alır. Sabit bir adrese ihtiyacınız varsa, örneğin bir sunucu için ya da DHCP olmayan bir ağda, bunu terminalden ayarlayın:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` otomatik adreslemeyi geri getirir ve `omarchy network ethernet status` bağlantı hızını ve geçerli adresi gösterir. DNS'i `--dns` ile ayarlarsanız kablolu profil bu ayarı korur. Sistem genelinde otomatik DNS'i geri getirmek için _Setup > Network > DNS > DHCP_ yolunu seçin.

## Terminalden ağ işlemleri

Ağ panelinin yaptığı her şeyin bir komutu vardır; aracınızın kullandığı da bunlardır:

| Komut | Ne yapar |
| --- | --- |
| `omarchy network wifi status` | Radyo, bağlantı, sinyal, bant ve IP |
| `omarchy network wifi list --rescan` | Yakındaki ağlar (kayıtlı olanlar için `--known`) |
| `omarchy network wifi connect <ssid>` | Bir ağa katılma |
| `omarchy network wifi disconnect` | Geçerli ağdan ayrılma |
| `omarchy network wifi forget <ssid>` | Kayıtlı bir ağı silme |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi radyosu |
| `omarchy network ethernet status` | Kablolu arayüzler, bağlantı hızı ve IP |
| `omarchy network ethernet static`, `dhcp` | Sabit ya da otomatik adres |

Bir betiğin okuyabileceği çıktı için çoğuna `--json` ekleyin.

## DNS

Omarchy, ağınızın DHCP üzerinden verdiği DNS'i kullanır. Bunu bütün makine için _Setup > Network > DNS_ altında değiştirebilirsiniz; orada Cloudflare ve Google bir tık uzağınızdadır. Kendi sunucularınızı yazmak için _Custom_ seçeneğini seçin.

Terminalden `omarchy dns` geçerli sağlayıcıyı yazdırır ve `omarchy dns Cloudflare` birini ayarlar.

## Wi-Fi bandını sabitleme

Yönlendiriciniz 2.4GHz, 5GHz ve 6GHz'i aynı ağ adı altında sunuyorsa dizüstü bilgisayarınız bazen yavaş olana tutunur. `omarchy network band` hangi bantta olduğunuzu gösterir ve `omarchy network band 5` onu sabitler. Yeniden kendisinin seçmesine izin vermek için `auto` kullanın.

Bu, belirli bir erişim noktasını değil bandı sabitler, bu yüzden AP'ler arasında normal şekilde dolaşmaya devam edersiniz.

## Ne kadar hızlı?

_Trigger > Speed Test > Network Speed Test_, bir çift göstergeyle gerçek yükleme ve indirme hızınızı ölçer. Terminalden karşılığı `omarchy network speedtest down` ya da `up` komutudur. Omarchy'nin kendi hizmetine karşı ölçüm yapar ve yalnızca kendi test aktarımlarını sayar, bu yüzden aynı anda çalışan diğer indirmeler sonucu yavaşlatabilir ama ona eklenmez. (O menüde hemen yanında bir disk hız testi de durur, diğer darboğazı ölçüyorsanız.)

## Bilgisayarınızı yeniden adlandırma

Bilgisayarınızın adı, diğer makinelerin ağda ve Tailscale'de gördüğü addır. Onu kurulum sırasında seçtiniz; Omarchy menüsünde _Setup > Network > Hostname_ ile ya da terminalde `omarchy setup hostname workshop` ile değiştirirsiniz.

Bir ad, en fazla 63 karakter olacak şekilde harfler, sayılar ve tireler kullanabilir; tireyle başlayamaz ya da bitemez.

## Güvenlik duvarı

Gelen bütün trafiği engelleyen güvenlik duvarı varsayılan olarak açıktır; tek istisna, LocalSend dosya paylaşımının (bkz. [GUI'ler](20-guis.md)) kutudan çıkar çıkmaz çalışması için 53317 numaralı bağlantı noktasıdır.

Bu makineye uzaktan giriş yapmaya yarayan SSH, _Setup > Security > SSH > Allow SSH Logins_ ile açana kadar kapalıdır; bu, hizmeti başlatır, 22 numaralı bağlantı noktasını kaba kuvvet saldırılarına karşı hız sınırlı olarak açar ve bir anahtarı yetkilendirir. Docker da kilitlidir, bu yüzden kapsayıcılar kendilerini yanlışlıkla dünyaya açamaz. Hikâyenin tamamı için bkz. [güvenlik](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/), bütün bilgisayarlarınıza ve sunucularınıza internet üzerinden ulaşmayı basit ve güvenli hale getiren bir mesh VPN'dir. _Install > Service > Tailscale_ ile kurun.

Bu size üst çubukta bir Tailscale paneli verir; bu panel tailnet'inize (Tailscale'in makinelerinizden oluşan özel ağınıza verdiği ad) bağlanır ve bağlantıyı keser, hesap değiştirir ve bir çıkış düğümü seçer. Kendi makineleriniz de Mullvad bölgeleri de o listede görünür.

Panel ayrıca makinelerinize göz atar ve Tailscale'in dosya gönderme özelliği Taildrop da orada yaşar:

| Tuş | Seçili makinede |
| --- | --- |
| `s` | Ona dosya gönderme |
| `c` | IP'sini kopyalama |
| `n` | Adını kopyalama |
| `d` | Tam DNS adını kopyalama |

Terminaldeki karşılığı `omarchy tailscale send <machine> [file...]` komutudur. Size gönderilen dosyalar otomatik olarak `~/Downloads` klasörüne düşer ve bir geliş olduğunu duyuran bildirim, siz tıklayarak açana ya da kapatana kadar bekler; bu yüzden siz yokken gelen bir dosya, geri döndüğünüzde hâlâ oradadır.

Kurulum, Tailscale yönetim konsolu için bir web uygulaması da ekler.

### Başka bir tailnet'e ulaşma

Tailscale aynı anda tek bir tailnet'te olur, bu yüzden ev tailnet'inizden iş makinelerine ulaşmak, ileri geri geçiş yapmak demektir. Bir köprü sizi bundan kurtarır. Tailscale panelinde diğer bağlantıyı seçin ve `b` tuşuna basın (ya da köprü düğmesine), tarayıcıda onda oturum açın; Tailscale olduğu yerde kalırken makineleri ssh üzerinden `<machine>.<tailnet>.local` adresinde yanıt verir:

```
ssh server.example.com.local
```

Bu, git, rsync, scp ve uzak terminaller gibi ssh üzerinden giden her şeyi kapsar. `https://server.example.com/app.git` gibi Git uzakları da standart bağlantı noktasında çalışır. Web siteleri, köprü kurulduktan sonra tarayıcı yeniden başlatıldığında, kendi adlarıyla Chromium, Chrome ve Brave içinde açılır; örneğin `https://server.example.com` ya da makinenin `ts.net` adı; Omarchy bunu sizin için yapmayı teklif eder. Köprü kapalıyken bu siteler doğrudan bağlanır, bu yüzden Tailscale'in kendisi o tailnet'teyken de açılırlar. Köprü, diğer tailnet'te kendi başına bir makine olarak görünür; bu makinenin adının sonuna `-bridge` eklenmiş haliyle adlandırılır ve siz bir kez daha `b` tuşuna basana kadar her oturum açılışında yeniden başlar. Bu, oturumunu kapatır; bu da birisi yönetim konsolunda onu kaldırana kadar onu diğer tailnet'in makine listesinde çevrimdışı olarak bırakır. Makineleri panelde Machines altında da, ssh'nin onlara ulaştığı adla görünür ve Taildrop orada kendi cihazlarınızla her iki yönde de çalışır: panelden onlara dosya gönderin; onların köprüye gönderdiği şeyler, diğer her şey gibi `~/Downloads` klasörüne düşer. Terminaldeki karşılığı `omarchy tailscale bridge add|remove|list` komutudur.

## Diğer VPN'ler

Tailscale ve NordVPN'in _Install > Service_ altında yükleyicileri vardır (bkz. [ticari uygulamalar ve hizmetler](22-commercial-apps-services.md)). İşvereninizin ya da sağlayıcınızın size yapılandırma dosyası olarak verdiği bir VPN için NetworkManager'ı doğrudan terminalden kullanırsınız. Ağ paneli VPN bağlantılarını listelemez, bu yüzden onları açıp kapatmak da orada yapılır.

**WireGuard** için hiçbir şey kurmak gerekmez. Size verilen `.conf` dosyasıyla:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Bağlantı, dosyanın adını alır. NetworkManager, içe aktarılan tünel için otomatik bağlantıyı etkinleştirir. Elinizle başlatmak istediğiniz bir bağlantı için `nmcli connection modify work connection.autoconnect no` komutunu çalıştırın. Özel anahtarınızı içerdiği için özgün yapılandırma dosyasını gizli tutun.

**OpenVPN** için önce NetworkManager eklentisi gerekir; bu önceden kurulu değildir:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask`, VPN isterse kullanıcı adı ve parolayı sorar. `nmtui` da her iki türü de _Activate a connection_ altında açıp kapatabilir.

## Çalışmayı bıraktığında

Yeniden başlatmadan önce sorun çıkaran parçayı kendi başına yeniden başlatmayı deneyin: Omarchy menüsünde _Update > Hardware > Wi-Fi_. Bkz. [sorun giderme](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Wi-Fi ve Bluetooth donanımının çalışıp çalışmadığını denetlemek için `omarchy rollcall` komutunu çalıştırın. Bkz. [tüm donanımım çalışıyor mu?](50-troubleshooting.md#is-all-my-hardware-working).
