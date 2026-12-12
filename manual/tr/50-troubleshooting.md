# Sorun Giderme

Bu bölüm, bir şeyler bozulduğu zamanlar için. Belirtinizi aşağıda bulun. "Nasıl ... yaparım?" soruları için bkz. [SSS](51-faq.md).

Sorununuz burada yoksa, bir terminalde `omarchy debug` komutunu çalıştırın. _Upload log_ seçeneğini seçin ve bağlantıyı [Discord](https://omarchy.org/discord) üzerindeki #omarchy-help kanalında paylaşın. Çevrimdışıysanız, _Save in current directory_ seçeneğini seçin ve tekrar çevrimiçi olduğunuzda günlüğü paylaşın.

## Kurulum ve başlatma

### USB bellek önyükleme yapmıyor

Belleği önyüklemeden önce UEFI ayarlarınızda (BIOS olarak da adlandırılan ürün yazılımı kurulum ekranında) **Secure Boot**'u kapatın, ancak **TPM 2.0**'yi açık bırakın. Secure Boot açıkken yükleyici başlayamaz. Omarchy kurulduktan sonra [Secure Boot'u tekrar ayarlarsınız](49-security.md#secure-boot). Bkz. [Omarchy'yi Kurma](02-getting-started.md).

### Başlangıçta disk parolasını yazamıyorum

Muhtemelen bir Bluetooth klavye kullanıyorsunuz. Disk parolası başlangıçta böyle bir klavyeden girilemez, tıpkı bir PC'de BIOS'a girmek için Bluetooth klavye kullanamayacağınız gibi. Kablolu veya 2.4GHz dongle'a sahip bir klavye kullanın. Bkz. [Omarchy'yi Kurma](02-getting-started.md).

### Windows önyükleme menüsünden kayboldu

Hangi önyükleyiciye sahip olduğunuzu görmek için `omarchy boot backend` komutunu çalıştırın. `systemd-boot` ile, menüyü göstermek için bilgisayar başlatılırken `Space` tuşunu basılı tutun ve Windows listelenmiyorsa, bunun yerine bilgisayarınızın kendi önyükleme menüsünden Windows Boot Manager'ı seçin. `limine` ile, Windows'u eklemek için `limine-scan` komutunu çalıştırın. Bkz. [çift önyükleme](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows bir BitLocker kurtarma anahtarı istiyor

Bu, BitLocker'lı Windows Omarchy'nin önyükleme menüsünden başlatıldığında olur. Bunun yerine bilgisayarınızın kendi önyükleme menüsünden başlatın. Bkz. [çift önyükleme](04-dual-boot-install.md#turning-bitlocker-back-on).

### Secure Boot kurulumu başarısız oluyor veya bir hata bildiriyor

Bkz. [Secure Boot sorun giderme tablosu](49-security.md#troubleshooting).

## Güncellemeler

### Bir güncelleme sistemimi bozdu

Güncellemeden hemen önce alınan anlık görüntüye geri dönün: bkz. [sistem anlık görüntüleri](48-system-snapshots.md). Bu sorunu düzeltmezse, `omarchy debug` komutunu çalıştırın, _Upload log_ seçeneğini seçin ve bağlantıyı [Discord](https://omarchy.org/discord) üzerindeki #omarchy-help kanalında paylaşın. Son çare olarak, `omarchy reinstall` her varsayılan paketi ve yapılandırmayı geri koyar ve kendi yapılandırma değişikliklerinizin üzerine yazar. Bkz. [varsayılanlara sıfırlama](44-dotfiles.md#resetting-to-the-defaults).

## Oturum açma

### Parolam oturum açarken veya sudo'da reddediliyor

Muhtemelen on kez yanlış yazdınız ve kilitlendiniz. Kilitlenme iki dakika sonra kendiliğinden kalkar.

Başka bir yönetici hesabınız varsa, bir metin konsolunda o hesapta oturum açmak için `Ctrl + Alt + F2` tuşlarına basın ve `sudo faillock --reset --user <your-username>` komutunu çalıştırın. Aksi takdirde, tekrar denemeden önce kilitlenmenin kalkmasını bekleyin.

### Parolam kabul ediliyor, ancak oturum açma ekranına geri dönüyorum

Bozuk bir oturum ortamı dosyası, parolanız doğru olsa bile masaüstünün başlamasını engelleyebilir. Bu, özellikle `~/.config/uwsm/env.d/` dizinini düzenledikten sonra kontrol etmeye değer.

`Ctrl + Alt + F2` tuşlarına basın, normal kullanıcı adınız ve parolanızla oturum açın ve geçerli önyüklemenin kullanıcı günlüğünü inceleyin:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

`bad substitution` gibi, ortam dosyalarınızdan birini adlandıran bir hatayı, env çıktı işaretinin bulunamadığını belirten iletinin hemen öncesinde arayın. Tekrar oturum açmayı denemeden önce o dosyayı `env.d` dizininden çıkarın. Örneğin, hata `99-custom` dosyasını adlandırıyorsa:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Masaüstünü başlatan oturum yöneticisi UWSM, sözdizimi hatası olan bir dosyayı atlar, ancak yalnızca dosya çalışırken ortaya çıkan `bad substitution` gibi ölümcül bir hata, masaüstünün başlamasını yine de engelleyebilir. Bir sistem anlık görüntüsüne geri dönmek bu dosyaları onarmaz, çünkü `/home` geri alınmaz.

Oturum açabildiğinizde, kaydedilen kopyayı geri taşımadan önce düzeltin. `sh -n`, dosyayı çalıştırmadan sözdizimi hatalarını yakalar, ancak dosya kaynaklandığında meydana gelen her hatayı yakalayamaz. Değişiklikleri test ederken çalışan bir terminali açık tutun.

### Masaüstü başlamıyor veya makinenin bunun için çok az belleği var

Tiny, pencere yöneticisi dışında her şeyi çıkarılmış Omarchy'dir. Kısayol tuşlarınız ve gerçek pencerelerinizle birlikte Hyprland'i, çalışma alanlarını, saati ve pili içeren küçük bir durum çubuğunu ve uygulamaları açan, yeniden başlatan veya kapatan `Super + Space` ile çalışan küçük bir başlatıcıyı elde edersiniz. Üst çubuk, paneller, bildirimler ve animasyonlar kapalı kalır.

Bunu iki durumda istersiniz: tam masaüstü açılmadığında içeri geri girmenin bir yolu olarak ya da çok az belleği olan bir makineyi (2 GB'lik bir dizüstü bilgisayar, bir Raspberry Pi) veya tüm belleğini yerel bir model gibi tek bir işe vermesi gereken bir makineyi çalıştırmak için.

Masaüstü bozukken tek bir önyükleme için girmek için:

1. Bilgisayar başlatılırken önyükleme menüsünü açın. systemd-boot'ta `Space` tuşunu basılı tutun. Limine'de, görünür görünmez herhangi bir tuşa basın. (`omarchy boot backend`, her şey çalışırken hangisine sahip olduğunuzu size söylemişti; bilmiyorsanız ikisini de deneyin.)
2. systemd-boot'ta _Tiny Omarchy_ seçeneğini seçin. Limine'de, Omarchy girdisinin üzerinde `e` tuşuna basın ve çekirdek komut satırının sonuna `omarchy.tiny` ekleyin.
3. Oturum açın, bir terminal açın ve bozuk olanı düzeltin. Bir sonraki önyükleme yine tam masaüstü olur.

Aksini söyleyene kadar Tiny'de kalmak için:

1. Sistem menüsünü (`Super + Escape`) açın, `Ctrl` tuşunu basılı tutun ve _Reboot_ seçeneği _Reboot into Tiny_ seçeneğine dönüşür. Ya da `omarchy system tiny on` komutunu çalıştırın.
2. Geri dönmek için, tam masaüstüne yeniden başlatan `omarchy system tiny off` komutunu çalıştırın.

`omarchy system tiny status`, hangisinde olduğunuzu ve bir sonraki önyüklemenin hangisi olacağını size söyler.

Tiny'de birkaç şey farklı çalışır, çünkü bunları normalde yapan parçalar çalışmıyordur:

- `Super + Ctrl + L` ile kilitlemek, kapağı kapatmak veya askıya almak, oturumunuzu kapatır ve sizi oturum açma ekranına götürür. Makine boşta beklerken hiçbir şey kilitlenmez, ancak bir dizüstü bilgisayarda yazmadan veya işaretçiyi hareket ettirmeden on dakika geçtikten sonra ekran kapanır (yalnızca kaydırma, tıklama veya dokunma sayılmaz) ve herhangi bir tuş ekranı tekrar açar. Videolar ve oyunlar ekranı açık tutar.
- Bildirim yoktur.
- Wi-Fi ve Bluetooth terminalden kurulur: Wi-Fi için `nmtui` ve `omarchy bluetooth` kullanmadan önce Bluetooth'u açmak için `omarchy bluetooth start`.
- Parola istemi açacak herhangi bir şey için bunun yerine bir terminalde `sudo` kullanmanız gerekir.
- Temalar `omarchy theme set` ile değiştirilir.

## Klavye ve ekran

### Tüm Super kısayol tuşlarım çalışmayı durdurdu

Bazı ASUS ROG ve TUF dizüstü bilgisayarlarda, `Fn + Super`, bir ürün yazılımı Windows tuşu kilidini açıp kapatan, gözden kaçması kolay bir tuş birleşimidir (oyun sırasında yanlışlıkla oyundan çıkmamanız için oyun amaçlıdır). Ekranda hiçbir şey bunun olduğunu söylemez. Kilit açıkken, Super hiçbir şey göndermez, bu nedenle Super kullanan her Omarchy kısayol tuşu çalışmayı durdurur ve Hyprland bozulmuş gibi görünür.

`~/.config/hypr/` içine dalmadan önce `Fn + Super` tuşlarına bir kez basın; bu Super'i geri getirmezse, kilidi açık bırakmamak için tekrar basın. Bu, yalnızca F tuşları satırının işlevini değiştiren Fn-lock değildir.

### Bazı uygulamalar ekranımda çok büyük

GTK ve X11 uygulamaları ilk başta 2x ekran için çizilir. 1x ekrandaysanız, ekran panelinde (`Super + Ctrl + D`) onun için 1x'i seçin, ardından aşırı boyutlu uygulamaları yeniden başlatın. Bkz. [monitörler](34-monitors.md#when-some-apps-come-out-oversized).

Spotify'da, kullanıcı arayüzünü küçültmek için `Ctrl + Minus` (ve büyütmek için `Ctrl + Plus`) kullanabilirsiniz.

## Donanım

### Tüm donanımım çalışıyor mu?

Bir terminalde `omarchy rollcall` komutunu çalıştırın. Yeni veya alışılmadık donanımlarda eksik olma eğiliminde olan şeyleri denetler ve her biri için gerekçesiyle birlikte pass, fail veya skip bildirir:

| Kontrol | Şu durumda geçer |
| --- | --- |
| `wifi` | Wi-Fi bağdaştırıcısının bir sürücüsü var ve NetworkManager onu kullanabiliyor |
| `bluetooth` | Bluetooth denetleyicisinin bir sürücüsü var ve gücü açık |
| `audio-output` | Hoparlörler veya kulaklıklar ses sistemine ulaşıyor |
| `audio-input` | Dahili mikrofon da ulaşıyor (dizüstü bilgisayarlar) |
| `panel` | Dahili ekran bağlı (dizüstü bilgisayarlar) |
| `backlight` | Dahili ekranın parlaklığı ayarlanabiliyor (dizüstü bilgisayarlar) |
| `touchpad` | Dahili dokunmatik yüzey algılandı (dizüstü bilgisayarlar) |
| `graphics` | Masaüstü, CPU tarafından değil GPU tarafından çiziliyor |
| `battery` | Pil şarjı ve sağlığı okunabiliyor |
| `services` | Hiçbir sistem hizmeti başarısız olmadı |

Makinenizin sahip olmadığı donanım atlanır; kendiniz kapattığınız bir radyo da atlanır. Orada olup çalışan bir sürücüsü olmayan donanım başarısız sayılır.

Yalnızca bazılarını çalıştırmak için denetimleri adlandırın, örneğin `omarchy rollcall wifi bluetooth`. Hiçbir şeyi değiştirmez ve parola gerektirmez.

Rapor, ağ adları, seri numaraları ve kullanıcı adınız gibi kişisel olan her şeyi dışarıda bırakır, böylece onu doğrudan bir [GitHub issue](https://github.com/omacom/omarchy/issues) içine veya Discord'daki #omarchy-help kanalına yapıştırabilirsiniz.

### Wi-Fi, Bluetooth, ses veya dokunmatik yüzey aniden çalışmayı bıraktı

Yeniden başlatmadan önce, sorun çıkaran parçayı tek başına yeniden başlatmayı deneyin. Omarchy menüsündeki (`Super + Space`) _Update > Hardware_ öğesinde Wi-Fi, Bluetooth, Audio ve Trackpad bulunur ve bunlardan birini yeniden yüklemek, "beş dakika önce çalışıyordu" durumlarının çoğunu giderir: yeniden bağlanmayan bir Bluetooth kulaklık, askıya alma sonrasında ölen bir dokunmatik yüzey, bir monitörü çıkardığınızda kaybolan ses.

### Harici hoparlörlerim çalmıyor

Muhtemelen birincil çıkış olarak ayarlanmadıkları için. Üst çubuğun sağ tarafındaki hoparlör simgesine tıklayın; bu, çıkış aygıtını seçebileceğiniz (ve uygulama başına ses düzeylerini de ayarlayabileceğiniz) ses panelini açar.

### Dizüstü bilgisayarımın hoparlörleri bozuk ses veriyor

Bazı dizüstü bilgisayarlarda, Omarchy dahili hoparlörlerin frekans yanıtını düzelten bir hoparlör ayarını otomatik olarak uygular. `omarchy audio tuning status`, makinenizde birinin etkin olup olmadığını söyler ve hoparlörleri ham hâliyle duymayı tercih ederseniz `omarchy audio tuning off` onu kapatır.

### Askıya alma veya hazırda bekletme güvenilir şekilde çalışmıyor

Tüm donanımlar iyi uyumaz. Askıya almayı `omarchy toggle suspend` ile gizleyebilir ve hazırda bekletmeyi `omarchy hibernation remove` ile kaldırabilirsiniz. Bkz. [güç, uyku ve hazırda bekletme](37-system-sleep.md).

### Intel Mac'imdeki kamera görünmüyor

Ürün yazılımı, Mac çevrimiçi olduktan sonra indirilir. Bkz. [FaceTime HD kamera](05-mac-support.md#the-facetime-hd-camera).

## Uygulamalar

### 1Password'ün SSH aracısı veya CLI için yetkilendirme istemleri görünmüyor

İki olası neden vardır:

1. Donanım hızlandırma kapalıdır. Zengin onay isteminin görünmesi için, 1Password'de _Settings > Advanced > Use Hardware Acceleration_ açık olmalıdır. Bunun çalışmaya başlaması için yeniden başlatma gerekir.
2. Bilgisayarı başlattığınızdan beri 1Password'ü başlatmadınız. Onu başlatın ve istemler görünür.

![Use Hardware Acceleration seçeneği işaretlenmiş 1Password'ün Gelişmiş ayarları](images/troubleshooting-1password.webp)
