# Ağ

Wi-Fi'ye bağlanmak için [üst çubuktaki](09-the-top-bar.md) ağ simgesine tıklayın ya da `Super + Ctrl + N` tuşlarına basın. Bu panel Wi-Fi ağlarını tarar, sinyal gücünü gösterir ve bağlanır. Ethernet için hiçbir şey gerekmez: kabloyu takın, çalışır.

Terminalde kalmayı tercih ederseniz, `nmtui` size aynı kontrolleri verir, ayrıca bir de `omarchy network` komut grubu var, [aşağıda](#networking-from-the-terminal) anlatılıyor. Tüm bunların arkasında standart Linux ağ hizmeti NetworkManager var.

## Otel ve havaalanı Wi-Fi'sine giriş yapma

Oteller, havaalanları ve kahve dükkanları genellikle Wi-Fi'lerine katılmanıza izin verir ama bir web sayfasında giriş yapana ya da şartlarını kabul edene kadar interneti engeller. Omarchy bir ağın bunu yaptığını fark eder.

1. Ağ panelinden (`Super + Ctrl + N`) her zamanki gibi ağa bağlanın.
2. Ağ _Giriş gerekli_ olarak işaretlenir ve panel bir _Ağa giriş yap_ düğmesi gösterir. Ona tıklayın.
3. Ağın giriş sayfası küçük, kayan bir pencerede açılır. Giriş yapın ya da şartları kabul edin.
4. Çevrimiçi olduğunuzda pencere kendiliğinden kapanır.

Bir [Tailscale](#tailscale) çıkış düğümü kullanıyorsanız, Omarchy siz giriş yaparken onu duraklatır, çünkü giriş sayfasına tünel üzerinden ulaşılamaz, ve çevrimiçi olduğunuzda aynı çıkış düğümünü tekrar açar. Bir bildirim her ikisini de yaptığında size söyler.

Panel bunun yerine _Sınırlı internet erişimi_ diyorsa, ağın sunacak bir giriş sayfası yok demektir. Bağlıdır ama arkasındaki internet yanıt vermiyordur.

## Wi-Fi'nizi paylaşma

Uzun bir parolayı yüksek sesle okumak yerine, Wi-Fi'deyken Omarchy menüsünde (`Super + Space`) _Setup > Network > QR Code_ yolunu çalıştırın. Bu, herhangi bir telefon kamerasının tarayarak katılabileceği bir QR kodu ekrana getirir. Orada olduğunu öğrendikten sonra beklediğinizden daha çok kullanacağınız şeylerden biri.

Parolanın kendine gerçekten ihtiyacınız varsa, `omarchy network password <interface>` onu yazdırır.

## İş ve üniversite Wi-Fi'si

eduroam ya da iş Wi-Fi'si için kurumunuzun Linux kurulum talimatlarını izleyin. Sağladığı bağlantı profilini kullanın ya da NetworkManager içinde belirttiği kimlik doğrulama yöntemini, güvenilen sertifikayı ve sunucu adını yapılandırın.

Omarchy ağ paneli ve Wi-Fi komutu, bir kullanıcı adı ve paroladan bir PEAP/MSCHAPv2 profili oluşturabilir. İkisi de sunucu sertifikası ayarlarını boş bırakır, bu yüzden bilgisayarınız ağın kurumunuza ait olduğunu doğrulayamaz.

## Gizli ağlar

Adını yayınlamayan bir ağ listede olmaz, bu yüzden ona terminalden adıyla katılırsınız:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

İstenirse Wi-Fi parolasını girin. NetworkManager bağlantıyı bir sonraki sefer için kaydeder.

## Ethernet üzerinde statik bir IP

Ethernet adresini otomatik olarak alır. Sabit bir adrese ihtiyacınız varsa, örneğin bir sunucu için ya da DHCP olmayan bir ağda, terminalden ayarlayın:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` otomatik adreslemeyi geri getirir ve `omarchy network ethernet status` bağlantı hızını ve geçerli adresi gösterir. DNS'yi `--dns` ile ayarlarsanız, kablolu profil bu ayarı korur. Sistem genelinde otomatik DNS'yi geri getirmek için _Setup > Network > DNS > DHCP_ yolunu seçin.

## Terminalden ağ işlemleri

Ağ panelinin yaptığı her şeyin bir komutu var, ajanınızın kullandığı da bunlardır:

| Komut | Ne yapar |
| --- | --- |
| `omarchy network wifi status` | Radyo, bağlantı, sinyal, bant ve IP |
| `omarchy network wifi list --rescan` | Yakındaki ağlar (kayıtlı olanlar için `--known`) |
| `omarchy network wifi connect <ssid>` | Bir ağa katılın |
| `omarchy network wifi disconnect` | Geçerli ağdan ayrılın |
| `omarchy network wifi forget <ssid>` | Kayıtlı bir ağı silin |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi radyosu |
| `omarchy network ethernet status` | Kablolu arayüzler, bağlantı hızı ve IP |
| `omarchy network ethernet static`, `dhcp` | Sabit ya da otomatik adres |

Çoğuna, bir betiğin okuyabileceği çıktı için `--json` ekleyin.

## DNS

Omarchy, ağınızın DHCP üzerinden verdiği DNS'yi kullanır. Bunu tüm makine için _Setup > Network > DNS_ altında geçersiz kılabilirsiniz; orada Cloudflare ve Google bir tık uzağınızda. Kendi sunucularınızı yazmak için _Custom_ seçeneğini seçin.

Terminalden, `omarchy dns` geçerli sağlayıcıyı yazdırır ve `omarchy dns Cloudflare` bir sağlayıcı ayarlar.

## Wi-Fi bandını sabitleme

Yönlendiriciniz 2.4GHz, 5GHz ve 6GHz'i aynı ağ adına koyuyorsa, dizüstü bilgisayarınız bazen yavaş olana tutunur. `omarchy network band` hangi bantta olduğunuzu gösterir ve `omarchy network band 5` onu sabitler. Tekrar kendisinin seçmesine izin vermek için `auto` kullanın.

Bu, belirli bir erişim noktasını değil bandı sabitler, böylece AP'ler arasında normal şekilde dolaşmaya devam edersiniz.

## Ne kadar hızlı?

_Trigger > Speed Test > Network Speed Test_, bir çift göstergeyle gerçek yükleme ve indirme hızınızı ölçer. Terminalden karşılığı `omarchy network speedtest down` ya da `up` komutudur. Omarchy'nin kendi hizmetine karşı ölçüm yapar ve yalnızca kendi test aktarımlarını sayar, bu yüzden aynı anda çalışan diğer indirmeler sonucu yavaşlatabilir ama ona eklenmez. (Diğer darboğazı ölçüyorsanız, o menüde hemen yanında bir disk hızı testi de var.)

## Bilgisayarınızı yeniden adlandırma

Bilgisayarınızın adı, diğer makinelerin ağda ve Tailscale'de gördüğü addır. Onu kurulum sırasında seçtiniz ve Omarchy menüsünde _Setup > Network > Hostname_ ile, ya da terminalde `omarchy setup hostname workshop` ile değiştirirsiniz.

Bir ad harf, sayı ve tire kullanabilir, en fazla 63 karakter olabilir ve tireyle başlayıp bitemez.

## Güvenlik duvarı

Güvenlik duvarı varsayılan olarak açıktır ve gelen tüm trafiği engeller, tek bir istisnayla: 53317 numaralı bağlantı noktası, böylece LocalSend dosya paylaşımı (bkz. [GUI'ler](20-guis.md)) kutudan çıktığı gibi çalışır.

Bu makineye uzaktan giriş yapmak için kullanılan SSH, _Setup > Security > SSHD_ ile açana kadar kapalıdır; bu, hizmeti başlatır, kaba kuvvete karşı hız sınırlamalı olarak 22 numaralı bağlantı noktasını açar ve bir anahtarı yetkilendirir. Docker da kilitlidir, böylece kapsayıcılar kendilerini yanlışlıkla dünyaya açamaz. Hikayenin tamamı için bkz. [güvenlik](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/), tüm bilgisayarlarınıza ve sunucularınıza internet üzerinden ulaşmayı basit ve güvenli hale getiren bir mesh VPN'dir. _Install > Service > Tailscale_ ile kurun.

Bu size üst çubukta bir Tailscale paneli verir; bu panel tailnet'inize (Tailscale'in makinelerinizden oluşan özel ağınıza verdiği ad) bağlanır ve bağlantısını keser, hesap değiştirir ve bir çıkış düğümü seçer. Kendi makineleriniz ve Mullvad bölgeleri de o listede görünür.

Panel ayrıca makinelerinize göz atar ve Taildrop, yani Tailscale'in dosya gönderme özelliği, orada yaşar:

| Tuş | Seçili makinede |
| --- | --- |
| `s` | Ona dosya gönder |
| `c` | IP'sini kopyala |
| `n` | Adını kopyala |
| `d` | Tam DNS adını kopyala |

Terminaldeki karşılığı `omarchy tailscale send <machine> [file...]` komutudur. Size gönderilen dosyalar otomatik olarak `~/Downloads` klasörüne iner ve gelişini duyuran bildirim, siz tıklayıp açana ya da kapatana kadar bekler, böylece siz yokken gelen bir dosya döndüğünüzde hâlâ oradadır.

Kurmak ayrıca Tailscale yönetici konsolu için bir web uygulaması ekler.

## Diğer VPN'ler

Tailscale ve NordVPN'in _Install > Service_ altında kurulum araçları var (bkz. [ticari uygulamalar ve hizmetler](22-commercial-apps-services.md)). İşvereninizin ya da sağlayıcınızın size bir yapılandırma dosyası olarak verdiği bir VPN için, NetworkManager'ı doğrudan terminalden kullanırsınız. Ağ paneli VPN bağlantılarını listelemez, bu yüzden onları açıp kapatmak da orada olur.

**WireGuard** için hiçbir şey kurmak gerekmez. Size verilen `.conf` dosyasıyla:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Bağlantı, dosyanın adını alır. NetworkManager, içe aktarılan tünel için otomatik bağlantıyı etkinleştirir. Elle başlatmak istediğiniz bir bağlantı için `nmcli connection modify work connection.autoconnect no` komutunu çalıştırın. Özgün yapılandırma dosyasını gizli tutun çünkü özel anahtarınızı içerir.

**OpenVPN** için önce NetworkManager'ın eklentisi gerekir, bu önceden kurulu değildir:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask`, VPN isterse kullanıcı adı ve parola sorar. `nmtui` her iki türü de _Activate a connection_ altında açıp kapatabilir.

## Çalışmayı bıraktığında

Yeniden başlatmadan önce, sorun çıkaran parçayı kendi başına yeniden başlatmayı deneyin: Omarchy menüsünde _Update > Hardware > Wi-Fi_. Bkz. [sorun giderme](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Wi-Fi ve Bluetooth donanımının hiç çalışıp çalışmadığını kontrol etmek için `omarchy rollcall` komutunu çalıştırın. Bkz. [tüm donanımım çalışıyor mu?](50-troubleshooting.md#is-all-my-hardware-working).
