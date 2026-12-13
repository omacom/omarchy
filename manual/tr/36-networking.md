# Ağ

Wi-Fi'a bağlanmak için [üst çubuktaki](09-the-top-bar.md) ağ simgesine tıklayın veya `Super + Ctrl + N` tuşlarına basın. Bu panel Wi-Fi ağlarını tarar, sinyal gücünü gösterir ve bağlanır. Ethernet için hiçbir şey gerekmez: kabloyu takın, çalışır.

Terminalde kalmayı tercih ederseniz, `nmtui` size aynı kontrolleri sunar ve ayrıca [aşağıda](#networking-from-the-terminal) ele alınan bir `omarchy network` komut grubu da vardır. Arka planda ise standart Linux ağ hizmeti olan NetworkManager çalışır.

## Otel ve havaalanı Wi-Fi'ına giriş yapma

Oteller, havaalanları ve kahve dükkanları genellikle Wi-Fi'larına katılmanıza izin verir ancak bir web sayfasında giriş yapana veya şartlarını kabul edene kadar interneti engeller. Omarchy, bir ağ bunu yaptığında fark eder.

1. Her zamanki gibi ağ panelinden (`Super + Ctrl + N`) ağa bağlanın.
2. Ağ _Giriş gerekli_ olarak işaretlenir ve panelde bir _Ağa giriş yap_ düğmesi görünür. Buna tıklayın.
3. Ağın giriş sayfası küçük, kayan bir pencerede açılır. Giriş yapın veya şartları kabul edin.
4. Çevrimiçi olduğunuzda pencere kendiliğinden kapanır.

Bir [Tailscale](#tailscale) çıkış düğümü kullanıyorsanız, Omarchy siz giriş yaparken bunu duraklatır, çünkü giriş sayfasına tünel üzerinden ulaşılamaz, ve çevrimiçi olduğunuzda aynı çıkış düğümünü tekrar açar. Bir bildirim, her ikisini de yaptığında size söyler.

Panel bunun yerine _Sınırlı internet erişimi_ diyorsa, ağın sunacak bir giriş sayfası yoktur. Bağlıdır, ancak arkasındaki internet yanıt vermiyordur.

## Wi-Fi'ınızı paylaşma

Uzun bir parolayı sesli okumak yerine, Wi-Fi'a bağlıyken Omarchy menüsünde (`Super + Space`) _Kurulum > Ağ > QR Code_ yolunu çalıştırın. Bu, ekrana herhangi bir telefon kamerasının katılmak için tarayabileceği bir QR kodu koyar. Orada olduğunu bildikten sonra beklediğinizden daha çok kullanacağınız şeylerden biridir.

Parolanın kendine gerçekten ihtiyacınız varsa, `omarchy network password <interface>` bunu yazdırır.

## İş ve üniversite Wi-Fi'ı

eduroam veya iş Wi-Fi'ı için kurumunuzun Linux kurulum yönergelerini izleyin. Kurumun sağladığı bağlantı profilini kullanın veya NetworkManager'da belirttiği kimlik doğrulama yöntemini, güvenilen sertifikayı ve sunucu adını yapılandırın.

Omarchy ağ paneli ve Wi-Fi komutu, bir kullanıcı adı ve paroladan bir PEAP/MSCHAPv2 profili oluşturabilir. İkisi de sunucu sertifikası ayarlarını boş bırakır, bu yüzden bilgisayarınız ağın kurumunuza ait olduğunu doğrulayamaz.

## Gizli ağlar

Adını yayınlamayan bir ağ listede olmaz, bu yüzden ona terminalden adıyla katılırsınız:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

İstenirse Wi-Fi parolasını girin. NetworkManager bağlantıyı bir sonraki sefer için kaydeder.

## Ethernet'te statik bir IP

Ethernet adresini otomatik olarak alır. Sabit bir adrese ihtiyacınız varsa, örneğin bir sunucu için veya DHCP'si olmayan bir ağ için, bunu terminalden ayarlayın:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` otomatik adreslemeyi geri getirir ve `omarchy network ethernet status` bağlantı hızını ve geçerli adresi gösterir. DNS'i `--dns` ile ayarlarsanız, kablolu profil bu ayarı korur. Sistem genelinde otomatik DNS'i geri getirmek için _Kurulum > Ağ > DNS > DHCP_ yolunu seçin.

## Terminalden ağ işlemleri

Ağ panelinin yaptığı her şeyin bir komutu vardır ve agent'ınız da bunu kullanır:

| Command | What it does |
| --- | --- |
| `omarchy network wifi status` | Telsiz, bağlantı, sinyal, bant ve IP |
| `omarchy network wifi list --rescan` | Yakındaki ağlar (kayıtlı olanlar için `--known`) |
| `omarchy network wifi connect <ssid>` | Bir ağa katılın |
| `omarchy network wifi disconnect` | Geçerli ağdan ayrılın |
| `omarchy network wifi forget <ssid>` | Kayıtlı bir ağı silin |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi telsizi |
| `omarchy network ethernet status` | Kablolu arayüzler, bağlantı hızı ve IP |
| `omarchy network ethernet static`, `dhcp` | Sabit veya otomatik adres |

Bir betiğin okuyabileceği çıktı için çoğuna `--json` ekleyin.

## DNS

Omarchy, ağınızın DHCP üzerinden verdiği DNS'i kullanır. Bunu tüm makine için _Kurulum > Ağ > DNS_ altında geçersiz kılabilirsiniz; burada Cloudflare ve Google bir tık uzağınızdadır. Kendi sunucularınızı yazmak için _Özel_ seçeneğini seçin.

Terminalden, `omarchy dns` geçerli sağlayıcıyı yazdırır ve `omarchy dns Cloudflare` bir tane ayarlar.

## Wi-Fi bandını sabitleme

Yönlendiriciniz 2.4GHz, 5GHz ve 6GHz'i aynı ağ adına koyuyorsa, dizüstü bilgisayarınız bazen yavaş olana tutunur. `omarchy network band` hangi bantta olduğunuzu gösterir ve `omarchy network band 5` bunu sabitler. Tekrar kendisinin seçmesine izin vermek için `auto` kullanın.

Bu, belirli bir erişim noktasını değil bandı sabitler, bu yüzden AP'ler arasında normal şekilde dolaşmaya devam edersiniz.

## Ne kadar hızlı?

_Tetikleyici > Hız Testi > Ağ Hız Testi_, bir çift kadranla gerçek yükleme ve indirme hızınızı ölçer. Terminalden bu, `omarchy network speedtest down` veya `up` komutudur. Omarchy'nin kendi hizmetine karşı ölçüm yapar ve yalnızca kendi test aktarımlarını sayar, bu yüzden aynı anda çalışan diğer indirmeler sonucu yavaşlatabilir ancak sonuca eklenmez. (Diğer darboğazı kıyaslıyorsanız, o menüde bunun yanında duran bir disk hız testi de vardır.)

## Bilgisayarınızı yeniden adlandırma

Bilgisayarınızın adı, diğer makinelerin ağda ve Tailscale'de gördüğü addır. Bunu kurulum sırasında seçtiniz ve Omarchy menüsünde _Kurulum > Ağ > Hostname_ ile veya bir terminalde `omarchy setup hostname workshop` ile değiştirirsiniz.

Bir ad harfler, sayılar ve tireler kullanabilir, en fazla 63 karakter olabilir ve tireyle başlayamaz veya bitemez.

## Güvenlik duvarı

Güvenlik duvarı varsayılan olarak açıktır ve gelen tüm trafiği engeller; tek bir istisnayla: 53317 numaralı port, böylece LocalSend dosya paylaşımı (bkz. [GUI'ler](20-guis.md)) kutudan çıktığı gibi çalışır.

Bu makineye uzaktan giriş yapmaya yarayan SSH, _Kurulum > Güvenlik > SSH > Allow SSH Logins_ ile açana kadar kapalıdır; bu, hizmeti başlatır, kaba kuvvete karşı hız sınırlamalı olarak 22 numaralı portu açar ve bir anahtarı yetkilendirir. Docker da kilitlidir, bu yüzden kapsayıcılar kendilerini yanlışlıkla dünyaya açamaz. Hikayenin tamamı için bkz. [güvenlik](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/), tüm bilgisayarlarınıza ve sunucularınıza internet üzerinden ulaşmayı basit ve güvenli hale getiren bir mesh VPN'dir. Bunu _Kur > Hizmet > Tailscale_ ile kurun.

Bu size üst çubukta bir Tailscale paneli verir; bu panel tailnet'inize (Tailscale'in makinelerinizden oluşan özel ağınıza verdiği ad) bağlanır ve bağlantısını keser, hesapları değiştirir ve bir çıkış düğümü seçer. Kendi makineleriniz ve Mullvad bölgelerinizin her ikisi de o listede görünür.

Panel ayrıca makinelerinize göz atar ve Taildrop, yani Tailscale'in dosya gönderme özelliği, orada yaşar:

| Key | On the selected machine |
| --- | --- |
| `s` | Ona dosya gönder |
| `c` | IP'sini kopyala |
| `n` | Adını kopyala |
| `d` | Tam DNS adını kopyala |

Terminaldeki karşılığı `omarchy tailscale send <machine> [file...]` komutudur. Size gönderilen dosyalar otomatik olarak `~/Downloads` klasörüne iner ve bir varışı duyuran bildirim, siz tıklayıp açana veya kapatana kadar bekler, bu yüzden siz yokken gelen bir dosya geri döndüğünüzde hâlâ oradadır.

Bunu kurmak, Tailscale yönetim konsolu için bir web uygulaması da ekler.

## Diğer VPN'ler

Tailscale ve NordVPN'in _Kur > Hizmet_ altında kurulum programları vardır (bkz. [ticari uygulamalar ve hizmetler](22-commercial-apps-services.md)). İşvereninizin veya sağlayıcınızın size bir yapılandırma dosyası olarak verdiği bir VPN için NetworkManager'ı doğrudan terminalden kullanırsınız. Ağ paneli VPN bağlantılarını listelemez, bu yüzden onları açıp kapatmak da orada gerçekleşir.

**WireGuard** hiçbir şeyin kurulmasını gerektirmez. Size verilen `.conf` dosyasıyla:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Bağlantı, dosyanın adını alır. NetworkManager, içe aktarılan tünel için otomatik bağlantıyı etkinleştirir. Elle başlatmak istediğiniz bir bağlantı için `nmcli connection modify work connection.autoconnect no` komutunu çalıştırın. Özgün yapılandırma dosyasını gizli tutun, çünkü özel anahtarınızı içerir.

**OpenVPN** önce NetworkManager'ın eklentisini gerektirir ve bu önceden kurulu değildir:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask`, VPN isterse kullanıcı adı ve parolayı sorar. `nmtui` de her iki türü de _Bir bağlantıyı etkinleştir_ altında açıp kapatabilir.

## Çalışmayı durdurduğunda

Yeniden başlatmadan önce, sorun çıkaran parçayı kendi başına yeniden başlatmayı deneyin: Omarchy menüsünde _Güncelle > Donanım > Wi-Fi_. Bkz. [sorun giderme](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Wi-Fi ve Bluetooth donanımının hiç çalışıp çalışmadığını denetlemek için `omarchy rollcall` komutunu çalıştırın. Bkz. [tüm donanımım çalışıyor mu?](50-troubleshooting.md#is-all-my-hardware-working).
