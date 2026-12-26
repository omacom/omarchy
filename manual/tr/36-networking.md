# Ağ

Wi-Fi'a bağlanmak için [üst çubuk](09-the-top-bar.md) içindeki ağ simgesine tıklayın veya `Super + Ctrl + N` tuşlarına basın. Bu panel Wi-Fi ağlarını tarar, sinyal gücünü gösterir ve bağlanır. Ethernet'in hiçbir şeye ihtiyacı yoktur: takın ve çalışır.

Terminalde kalmayı tercih ederseniz, `nmtui` size aynı kontrolleri sunar ve ayrıca [aşağıda](#networking-from-the-terminal) ele alınan bir `omarchy network` komut grubu da vardır. Tüm bunların arkasında, standart Linux ağ hizmeti olan NetworkManager bulunur.

## Otel ve havaalanı Wi-Fi ağlarına giriş yapma

Oteller, havaalanları ve kahve dükkanları genellikle Wi-Fi ağlarına katılmanıza izin verir ancak bir web sayfasında giriş yapana veya koşullarını kabul edene kadar interneti engeller. Omarchy, bir ağ bunu yaptığında bunu fark eder.

1. Ağ panelinden (`Super + Ctrl + N`) her zamanki gibi ağa bağlanın.
2. Ağ _Giriş gerekli_ olarak işaretlenir ve panel bir _Ağa giriş yap_ düğmesi gösterir. Buna tıklayın.
3. Ağın giriş sayfası küçük bir yüzen pencerede açılır. Giriş yapın veya koşulları kabul edin.
4. Çevrimiçi olduğunuzda pencere kendiliğinden kapanır.

Bir [Tailscale](#tailscale) çıkış düğümü kullanırsanız, Omarchy siz giriş yaparken bunu duraklatır, çünkü giriş sayfasına tünel üzerinden ulaşılamaz, ve çevrimiçi olduğunuzda aynı çıkış düğümünü tekrar açar. Bir bildirim, her ikisini de yaptığında size bunu söyler.

Panel bunun yerine _Sınırlı internet erişimi_ diyorsa, ağın sunacak bir giriş sayfası yoktur. Bağlıdır, ancak arkasındaki internet yanıt vermiyordur.

## Wi-Fi'nizi paylaşma

Uzun bir parolayı yüksek sesle okumak yerine, Wi-Fi'dayken Omarchy menüsünde (`Super + Space`) _Kurulum > Ağ > QR Code_ seçeneğini çalıştırın. Bu, herhangi bir telefon kamerasının katılması için tarayabileceği bir QR kodunu ekrana getirir. Varlığını öğrendikten sonra beklediğinizden daha sık kullanacağınız şeylerden biridir.

Parolanın kendisine gerçekten ihtiyacınız varsa, `omarchy network password <interface>` bunu yazdırır.

## İş ve üniversite Wi-Fi ağları

eduroam veya iş Wi-Fi'ı için kurumunuzun Linux kurulum talimatlarını izleyin. Sağladığı bağlantı profilini kullanın veya NetworkManager'da belirttiği kimlik doğrulama yöntemini, güvenilen sertifikayı ve sunucu adını yapılandırın.

Omarchy ağ paneli ve Wi-Fi komutu, bir kullanıcı adı ve paroladan bir PEAP/MSCHAPv2 profili oluşturabilir. İkisi de sunucu sertifikası ayarlarını boş bırakır, bu yüzden bilgisayarınız ağın kurumunuza ait olduğunu doğrulayamaz.

## Gizli ağlar

Adını yayınlamayan bir ağ listede olmaz, bu yüzden ona terminalden adıyla katılırsınız:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

İstenirse, Wi-Fi parolasını girin. NetworkManager bağlantıyı bir sonraki sefer için kaydeder.

## Ethernet'te statik bir IP

Ethernet adresini otomatik olarak alır. Sabit bir adrese ihtiyacınız varsa, örneğin bir sunucu için veya DHCP'si olmayan bir ağ için, bunu terminalden ayarlayın:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` otomatik adreslemeyi geri yükler ve `omarchy network ethernet status` bağlantı hızını ve geçerli adresi gösterir. DNS'i `--dns` ile ayarlarsanız, kablolu profil bu ayarı korur. Sistem genelinde otomatik DNS'i geri yüklemek için _Kurulum > Ağ > DNS > DHCP_ seçeneğini seçin.

## Terminalden ağ işlemleri

Ağ panelinin yaptığı her şeyin bir komutu vardır, bu aynı zamanda agent'ınızın da kullandığı şeydir:

| Komut | Ne yapar |
| --- | --- |
| `omarchy network wifi status` | Radyo, bağlantı, sinyal, bant ve IP |
| `omarchy network wifi list --rescan` | Yakındaki ağlar (kayıtlı olanlar için `--known`) |
| `omarchy network wifi connect <ssid>` | Bir ağa katılma |
| `omarchy network wifi disconnect` | Geçerli ağdan ayrılma |
| `omarchy network wifi forget <ssid>` | Kayıtlı bir ağı silme |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi radyosu |
| `omarchy network ethernet status` | Kablolu arayüzler, bağlantı hızı ve IP |
| `omarchy network ethernet static`, `dhcp` | Sabit veya otomatik adres |

Çoğuna, bir betiğin okuyabileceği çıktı için `--json` ekleyin.

## DNS

Omarchy, ağınızın DHCP üzerinden verdiği DNS'i kullanır. Bunu tüm makine için _Kurulum > Ağ > DNS_ altında geçersiz kılabilirsiniz; burada Cloudflare ve Google bir tık uzağınızdadır. Kendi sunucularınızı yazmak için _Özel_ seçeneğini seçin.

Terminalden, `omarchy dns` geçerli sağlayıcıyı yazdırır ve `omarchy dns Cloudflare` birini ayarlar.

## Wi-Fi bandını sabitleme

Yönlendiriciniz 2.4GHz, 5GHz ve 6GHz'i aynı ağ adına koyarsa, dizüstü bilgisayarınız bazen yavaş olana tutunur. `omarchy network band` hangi bantta olduğunuzu gösterir ve `omarchy network band 5` bunu sabitler. Tekrar kendisinin seçmesine izin vermek için `auto` kullanın.

Bu, belirli bir erişim noktasını değil bandı sabitler, bu yüzden AP'ler arasında normal şekilde dolaşmaya devam edersiniz.

## Ne kadar hızlı?

_Tetikle > Hız Testi > Ağ_, bir çift kadranla gerçek yükleme ve indirme hızınızı ölçer. Terminalden bu `omarchy network speedtest down` veya `up` şeklindedir. Omarchy'nin kendi hizmetine karşı ölçüm yapar ve yalnızca kendi test aktarımlarını sayar, bu yüzden aynı anda çalışan diğer indirmeler sonucu yavaşlatabilir ancak sonuca eklenmez. (Diğer darboğazı kıyaslıyorsanız, o menüde hemen yanında bir disk hız testi de bulunur.)

## Bilgisayarınızı yeniden adlandırma

Bilgisayarınızın adı, diğer makinelerin ağda ve Tailscale'de gördüğü şeydir. Bunu kurulum sırasında seçtiniz ve Omarchy menüsünde _Kurulum > Ağ > Hostname_ ile veya bir terminalde `omarchy setup hostname workshop` ile değiştirirsiniz.

Bir ad harfler, sayılar ve tireler kullanabilir, en fazla 63 karakter olabilir ve tireyle başlayamaz veya bitemez.

## Güvenlik duvarı

Güvenlik duvarı varsayılan olarak açıktır ve gelen tüm trafiği engeller, tek bir istisnayla: 53317 numaralı port, böylece LocalSend dosya paylaşımı (bkz. [GUI'ler](20-guis.md)) kutudan çıktığı gibi çalışır.

Bu makineye uzaktan giriş yapmak için olan SSH, _Kurulum > Güvenlik > SSH > Girişlere İzin Ver_ ile açana kadar kapalıdır; bu, hizmeti başlatır, kaba kuvvete karşı hız sınırlamalı olarak 22 numaralı portu açar ve bir anahtarı yetkilendirir. Docker da kilitlidir, bu yüzden kapsayıcılar kendilerini yanlışlıkla dünyaya açamaz. Tüm hikaye için bkz. [güvenlik](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/), tüm bilgisayarlarınıza ve sunucularınıza internet üzerinden ulaşmayı basit ve güvenli hale getiren bir mesh VPN'dir. Bunu _Yükle > Hizmet > Tailscale_ ile yükleyin.

Bu size üst çubukta, tailnet'inize (Tailscale'in makinelerinizden oluşan özel ağınız için kullandığı ad) bağlanan ve bağlantısını kesen, hesaplar arasında geçiş yapan ve bir çıkış düğümü seçen bir Tailscale paneli verir. Kendi makineleriniz ve Mullvad bölgelerinin ikisi de bu listede görünür.

Panel ayrıca makinelerinize göz atar ve Taildrop, yani Tailscale'in dosya gönderme özelliği, burada bulunur:

| Tuş | Seçili makinede |
| --- | --- |
| `s` | Ona dosya gönder |
| `c` | IP'sini kopyala |
| `n` | Adını kopyala |
| `d` | Tam DNS adını kopyala |

Terminaldeki karşılığı `omarchy tailscale send <machine> [file...]` şeklindedir. Size gönderilen dosyalar otomatik olarak `~/Downloads` içine iner ve bir varışı duyuran bildirim, siz tıklayıp açana veya kapatana kadar bekler, bu yüzden siz yokken gelen bir dosya geri döndüğünüzde hâlâ oradadır.

Bunu yüklemek ayrıca Tailscale yönetim konsolu için bir web uygulaması ekler.

### Başka bir tailnet'e ulaşma

Tailscale aynı anda bir tailnet'te olur, bu yüzden ev tailnet'inizden iş makinelerine ulaşmak ileri geri geçiş yapmak anlamına gelir. Bir köprü sizi bundan kurtarır. Tailscale panelinde diğer bağlantıyı seçin ve `b` tuşuna basın (veya köprü düğmesine basın), tarayıcıda ona giriş yapın; makineleri, Tailscale olduğu yerde kalırken `<machine>.<tailnet>.local` adresinde ssh üzerinden yanıt verir:

```
ssh server.example.com.local
```

Bu, git, rsync, scp ve uzak terminaller gibi ssh üzerinden giden her şeyi kapsar. `https://server.example.com/app.git` gibi Git uzakları da standart portta çalışır. Web siteleri, köprüleme sonrasında tarayıcı yeniden başlatıldığında, ki Omarchy bunu sizin için yapmayı teklif eder, Chromium, Chrome ve Brave'de kendi adlarıyla, örneğin `https://server.example.com` veya makinenin `ts.net` adıyla açılır. Köprü kapalıyken, bu siteler doğrudan bağlanır, bu yüzden Tailscale'in kendisi o tailnet'te olduğunda yine açılırlar. Köprü, diğer tailnet'te kendi başına bir makine olarak, bunun adıyla ve sonunda `-bridge` ile görünür ve siz bir kez daha `b` tuşuna basana kadar her girişte tekrar başlar. Bu, onun oturumunu kapatır ve bu da onu, birisi yönetim konsolunda kaldırana kadar diğer tailnet'in makine listesinde çevrimdışı olarak bırakır. Makineleri ayrıca panelde, ssh'nin onlara ulaştığı adla, Makineler altında görünür ve Taildrop orada kendi cihazlarınızla her iki yönde de çalışır: panelden onlara dosya gönderin ve onların köprüye gönderdikleri, diğerleri gibi `~/Downloads` içine iner. Terminaldeki karşılığı `omarchy tailscale bridge add|remove|list` şeklindedir.

## Diğer VPN'ler

Tailscale ve NordVPN'in _Yükle > Hizmet_ altında yükleyicileri vardır (bkz. [ticari uygulamalar ve hizmetler](22-commercial-apps-services.md)). İşvereninizin veya sağlayıcınızın size bir yapılandırma dosyası olarak verdiği bir VPN için, NetworkManager'ı doğrudan terminalden kullanırsınız. Ağ paneli VPN bağlantılarını listelemez, bu yüzden onları açıp kapatmak da orada olur.

**WireGuard** hiçbir şeyin yüklenmesini gerektirmez. Size verilen `.conf` dosyasıyla:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Bağlantı, dosyanın adıyla adlandırılır. NetworkManager, içe aktarılan tünel için otomatik bağlantıyı etkinleştirir. Elinizle başlatmak istediğiniz bir bağlantı için `nmcli connection modify work connection.autoconnect no` komutunu çalıştırın. Özel anahtarınızı içerdiği için orijinal yapılandırma dosyasını gizli tutun.

**OpenVPN**, önce NetworkManager'ın eklentisini gerektirir, bu önceden yüklü değildir:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask`, VPN isterse kullanıcı adı ve parolayı sorar. `nmtui` de her iki türü de _Bir bağlantıyı etkinleştir_ altında açıp kapatabilir.

## Çalışmayı durdurduğunda

Yeniden başlatmadan önce, sorun çıkaran parçayı kendi başına yeniden başlatmayı deneyin: Omarchy menüsünde _Güncelle > Donanım > Wi-Fi_. Bkz. [sorun giderme](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Wi-Fi ve Bluetooth donanımının hiç çalışıp çalışmadığını kontrol etmek için `omarchy rollcall` çalıştırın. Bkz. [tüm donanımım çalışıyor mu?](50-troubleshooting.md#is-all-my-hardware-working).
