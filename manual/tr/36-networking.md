# Ağ

Wi-Fi'ye bağlanmak için [üst çubuk](09-the-top-bar.md) içindeki ağ simgesine tıklayın ya da `Super + Ctrl + N` tuşlarına basın. Bu panel Wi-Fi ağlarını tarar, sinyal gücünü gösterir ve bağlanır. Ethernet için hiçbir şey gerekmez: takın ve çalışır.

Terminalde kalmayı tercih ederseniz, `nmtui` size aynı denetimleri verir ve bir `omarchy network` komut grubu da vardır; bu [aşağıda](#networking-from-the-terminal) ele alınır. Bütün bunların arkasında standart Linux ağ hizmeti olan NetworkManager vardır.

## Otel ve havalimanı Wi-Fi ağlarında oturum açma

Oteller, havalimanları ve kahve dükkanları çoğu zaman Wi-Fi ağlarına katılmanıza izin verir ama bir web sayfasında oturum açana ya da koşullarını kabul edene kadar interneti engeller. Omarchy bir ağın bunu yaptığını fark eder.

1. Ağ panelinden (`Super + Ctrl + N`) her zamanki gibi ağa bağlanın.
2. Ağ _Oturum açmak gerekli_ olarak işaretlenir ve panel bir _Ağa oturum aç_ düğmesi gösterir. Ona tıklayın.
3. Ağın oturum açma sayfası küçük, yüzen bir pencerede açılır. Oturum açın ya da koşulları kabul edin.
4. Çevrimiçi olduğunuzda pencere kendiliğinden kapanır.

Bir [Tailscale](#tailscale) çıkış düğümü kullanıyorsanız, Omarchy siz oturum açarken onu duraklatır, çünkü oturum açma sayfasına tünel üzerinden ulaşılamaz, ve çevrimiçi olduğunuzda aynı çıkış düğümünü yeniden açar. Bir bildirim size ikisini de yaptığını söyler.

Panel bunun yerine _Sınırlı internet erişimi_ diyorsa, ağın sunacak bir oturum açma sayfası yoktur. Bağlıdır ama arkasındaki internet yanıt vermiyordur.

## Wi-Fi'nizi paylaşma

Uzun bir parolayı yüksek sesle okumak yerine, Wi-Fi'dayken Omarchy menüsünde (`Super + Space`) _Kurulum > Ağ > QR Code_ yolunu çalıştırın. Bu, herhangi bir telefon kamerasının tarayarak katılabileceği bir QR kodunu ekrana getirir. Orada olduğunu bildikten sonra beklediğinizden daha çok kullanacağınız şeylerden biridir.

Parolanın kendine gerçekten ihtiyacınız varsa, `omarchy network password <interface>` onu yazar.

## İş ve üniversite Wi-Fi'si

eduroam ya da iş Wi-Fi'si için kurumunuzun Linux kurulum yönergelerini izleyin. Onun sağladığı bağlantı profilini kullanın ya da NetworkManager içinde onun belirttiği kimlik doğrulama yöntemini, güvenilen sertifikayı ve sunucu adını yapılandırın.

Omarchy ağ paneli ve Wi-Fi komutu, bir kullanıcı adı ve paroladan bir PEAP/MSCHAPv2 profili oluşturabilir. İkisi de sunucu sertifikası ayarlarını boş bırakır, bu yüzden bilgisayarınız ağın kurumunuza ait olduğunu doğrulayamaz.

## Gizli ağlar

Adını yayınlamayan bir ağ listede olmaz, bu yüzden ona adıyla terminalden katılırsınız:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

İstenirse Wi-Fi parolasını girin. NetworkManager bağlantıyı bir sonraki sefer için kaydeder.

## Ethernet üzerinde statik bir IP

Ethernet adresini otomatik olarak alır. Sabit bir adrese ihtiyacınız varsa, diyelim ki bir sunucu için ya da DHCP olmayan bir ağ için, onu terminalden ayarlayın:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` otomatik adreslemeyi geri getirir ve `omarchy network ethernet status` bağlantı hızını ve geçerli adresi gösterir. DNS'yi `--dns` ile ayarlarsanız, kablolu profil bu ayarı korur. Sistem genelinde otomatik DNS'yi geri getirmek için _Kurulum > Ağ > DNS > DHCP_ yolunu seçin.

## Terminalden ağ

Ağ panelinin yaptığı her şeyin bir komutu vardır; bu aynı zamanda agent'ınızın da kullandığı şeydir:

| Komut | Ne yapar |
| --- | --- |
| `omarchy network wifi status` | Radyo, bağlantı, sinyal, bant ve IP |
| `omarchy network wifi list --rescan` | Yakındaki ağlar (kaydedilenler için `--known`) |
| `omarchy network wifi connect <ssid>` | Bir ağa katılın |
| `omarchy network wifi disconnect` | Geçerli ağdan ayrılın |
| `omarchy network wifi forget <ssid>` | Kaydedilmiş bir ağı silin |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi radyosu |
| `omarchy network ethernet status` | Kablolu arayüzler, bağlantı hızı ve IP |
| `omarchy network ethernet static`, `dhcp` | Sabit ya da otomatik adres |

Bir betiğin okuyabileceği çıktı için çoğuna `--json` ekleyin.

## DNS

Omarchy, ağınızın DHCP üzerinden verdiği DNS'yi kullanır. Bunu tüm makine için _Kurulum > Ağ > DNS_ altında geçersiz kılabilirsiniz; burada Cloudflare ve Google tek tıklama uzağınızdadır. Kendi sunucularınızı yazmak için _Özel_ seçeneğini seçin.

Terminalden, `omarchy dns` geçerli sağlayıcıyı yazar ve `omarchy dns Cloudflare` bir tane ayarlar.

## Wi-Fi bandını sabitleme

Yönlendiriciniz 2.4GHz, 5GHz ve 6GHz'i aynı ağ adına koyarsa, dizüstü bilgisayarınız bazen yavaş olana tutunur. `omarchy network band` hangi bantta olduğunuzu gösterir ve `omarchy network band 5` onu sabitler. Yeniden kendisinin seçmesine izin vermek için `auto` kullanın.

Bu, belirli bir erişim noktası yerine bandı sabitler, bu yüzden AP'ler arasında normal şekilde dolaşmaya devam edersiniz.

## Ne kadar hızlı?

_Tetikleyici > Hız Testi > Ağ Hız Testi_, bir çift göstergeyle gerçek yukarı ve aşağı hızınızı ölçer. Terminalden bunun karşılığı `omarchy network speedtest down` ya da `up` komutudur. Omarchy'nin kendi hizmetine karşı ölçüm yapar ve yalnızca kendi test aktarımlarını sayar, bu yüzden aynı anda çalışan diğer indirmeler sonucu yavaşlatabilir ama sonuca eklenmez. (O menüde, yanında bir disk hız testi de durur; diğer darboğazı ölçüyorsanız.)

## Bilgisayarınızı yeniden adlandırma

Bilgisayarınızın adı, diğer makinelerin ağda ve Tailscale'de gördüğü şeydir. Onu kurulum sırasında seçtiniz ve Omarchy menüsünde _Kurulum > Ağ > Ana Makine Adı_ ile ya da bir terminalde `omarchy setup hostname workshop` ile değiştirirsiniz.

Bir ad harfleri, sayıları ve tireleri kullanabilir, en fazla 63 karakter olabilir ve bir tireyle başlayamaz ya da bitemez.

## Güvenlik duvarı

Güvenlik duvarı varsayılan olarak açıktır ve gelen tüm trafiği engeller; tek bir istisnayla: 53317 numaralı bağlantı noktası, böylece LocalSend dosya paylaşımı (bkz. [GUI'ler](20-guis.md)) kutudan çıktığı gibi çalışır.

Bu makineye uzaktan oturum açmaya yarayan SSH, siz onu _Kurulum > Güvenlik > SSH > SSH Oturumlarına İzin Ver_ ile açana kadar kapalıdır; bu, hizmeti başlatır, kaba kuvvete karşı hız sınırlamalı olarak 22 numaralı bağlantı noktasını açar ve bir anahtarı yetkilendirir. Docker da kilitlenmiştir, bu yüzden kapsayıcılar kendilerini yanlışlıkla dünyaya açamaz. Hikayenin tamamı için bkz. [güvenlik](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/), tüm bilgisayarlarınıza ve sunucularınıza internet üzerinden ulaşmayı basit ve güvenli hale getiren bir mesh VPN'dir. Onu _Kur > Hizmet > Tailscale_ ile kurun.

Bu size üst çubukta bir Tailscale paneli verir; bu panel tailnet'inize (Tailscale'in makinelerinizden oluşan özel ağınıza verdiği ad) bağlanır ve bağlantısını keser, hesapları değiştirir ve bir çıkış düğümü seçer. Kendi makineleriniz ve Mullvad bölgeleri de o listede görünür.

Panel ayrıca makinelerinize göz atar ve Taildrop, yani Tailscale'in dosya göndermesi, orada yaşar:

| Tuş | Seçili makinede |
| --- | --- |
| `s` | Ona dosya gönderir |
| `c` | IP'sini kopyalar |
| `n` | Adını kopyalar |
| `d` | Tam DNS adını kopyalar |

Terminaldeki karşılığı `omarchy tailscale send <machine> [file...]` komutudur. Size gönderilen dosyalar otomatik olarak `~/Downloads` içine gelir ve bir gelişi duyuran bildirim, siz tıklayıp açana ya da kapatana kadar bekler; bu yüzden siz uzaktayken gelen bir dosya, geri döndüğünüzde hâlâ oradadır.

Onu kurmak, Tailscale yönetim konsolu için bir web uygulaması da ekler.

### Başka bir tailnet'e ulaşma

Tailscale aynı anda bir tailnet üzerindedir, bu yüzden ev tailnet'inizden iş makinelerine ulaşmak ileri geri geçiş yapmak demektir. Bir köprü sizi bundan kurtarır. Tailscale panelinde diğer bağlantıyı seçin ve `b` tuşuna basın (ya da onun köprü düğmesine basın), tarayıcıda onda oturum açın; makineleri, Tailscale olduğu yerde kalırken, ssh üzerinden `<machine>.<tailnet>.local` adresinde yanıt verir:

```
ssh server.example.com.local
```

Bu, git, rsync, scp ve uzak terminaller gibi ssh üzerinden giden her şeyi kapsar. Onun web siteleri, köprülemeden sonra tarayıcı yeniden başlatıldıktan sonra, ki Omarchy bunu sizin için yapmayı önerir, Chromium, Chrome ve Brave içinde kendi adlarıyla, örneğin `https://server.example.com` ya da makinenin `ts.net` adıyla açılır. Köprü kapalıyken, o siteler doğrudan bağlanır, bu yüzden Tailscale'in kendisi o tailnet üzerindeyken de hâlâ açılırlar. Köprü, diğer tailnet'te kendi başına bir makine olarak görünür; adı, bu makineninkinin sonuna `-bridge` eklenmiş halidir ve siz bir kez daha `b` tuşuna basana kadar her oturum açılışında yeniden başlar. Bu, onun oturumunu kapatır; bu da onu, yönetim konsolunda birisi kaldırana kadar diğer tailnet'in makine listesinde çevrimdışı olarak bırakır. Onun makineleri ayrıca panelde Makineler altında, ssh'nin onlara ulaştığı adla görünür ve Taildrop oradaki kendi cihazlarınızla her iki yönde de çalışır: panelden onlara dosya gönderirsiniz ve onların köprüye gönderdiği şey, diğerleri gibi `~/Downloads` içine gelir. Terminaldeki karşılığı `omarchy tailscale bridge add|remove|list` komutudur.

## Diğer VPN'ler

Tailscale ve NordVPN'in _Kur > Hizmet_ altında yükleyicileri vardır (bkz. [ticari uygulamalar ve hizmetler](22-commercial-apps-services.md)). İşvereninizin ya da sağlayıcınızın size bir yapılandırma dosyası olarak verdiği bir VPN için, NetworkManager'ı doğrudan terminalden kullanırsınız. Ağ paneli VPN bağlantılarını listelemez, bu yüzden onları açıp kapatmak da orada olur.

**WireGuard** için hiçbir şeyin kurulması gerekmez. Size verilen `.conf` dosyasıyla:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Bağlantıya dosyanın adı verilir. NetworkManager, içe aktarılan tünel için otomatik bağlantıyı etkinleştirir. Elle başlatmak istediğiniz bir bağlantı için `nmcli connection modify work connection.autoconnect no` komutunu çalıştırın. Özel anahtarınızı içerdiği için özgün yapılandırma dosyasını gizli tutun.

**OpenVPN** için önce NetworkManager'ın eklentisi gerekir; bu önceden kurulu değildir:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask`, VPN isterse kullanıcı adı ve parola için sorar. `nmtui` de her iki türü de _Bir bağlantıyı etkinleştir_ altında açıp kapatabilir.

## Çalışmayı bıraktığında

Yeniden başlatmadan önce, sorun çıkaran parçayı kendi başına yeniden başlatmayı deneyin: Omarchy menüsünde _Güncelle > Donanım > Wi-Fi_. Bkz. [sorun giderme](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Wi-Fi ve Bluetooth donanımının hiç çalışıp çalışmadığını denetlemek için `omarchy rollcall` komutunu çalıştırın. Bkz. [tüm donanımım çalışıyor mu?](50-troubleshooting.md#is-all-my-hardware-working).
