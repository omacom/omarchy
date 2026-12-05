# Sorun Giderme

Bu bölüm bir şeyler bozulduğunda içindir. Aşağıda belirtinizi bulun. "Nasıl ... yaparım?" soruları için [SSS'ye](51-faq.md) bakın.

Sorununuz burada yoksa, bir terminalde `omarchy debug` çalıştırın. _Günlüğü yükle_'yi seçin ve bağlantıyı [Discord](https://omarchy.org/discord) üzerindeki #omarchy-help kanalında paylaşın. Çevrimdışıysanız, _Geçerli dizine kaydet_'i seçin ve günlüğü tekrar çevrimiçi olduğunuzda paylaşın.

## Kurulum ve başlatma

### USB bellek önyükleme yapmıyor

Belleği önyüklemeden önce UEFI ayarlarında (BIOS olarak da adlandırılan ürün yazılımı kurulum ekranı) **Secure Boot**'u kapatın, ancak **TPM 2.0**'ı açık bırakın. Secure Boot açıkken yükleyici başlayamaz. Omarchy kurulduktan sonra [Secure Boot'u](49-security.md#secure-boot) tekrar ayarlarsınız. Bkz. [Omarchy'yi Kurma](02-getting-started.md).

### Başlangıçta disk parolasını yazamıyorum

Muhtemelen bir Bluetooth klavye kullanıyorsunuz. Disk parolası başlangıçta böyle bir klavyeden girilemez, tıpkı bir PC'de BIOS'a girmek için Bluetooth klavye kullanamayacağınız gibi. Kablolu bir klavye veya 2.4GHz dongle'lı bir klavye kullanın. Bkz. [Omarchy'yi Kurma](02-getting-started.md).

### Windows önyükleme menüsünden kayboldu

Hangi önyükleyiciniz olduğunu görmek için `omarchy boot backend` çalıştırın. `systemd-boot` ile, menüyü göstermek için bilgisayar başlarken `Space` tuşunu basılı tutun ve Windows listelenmiyorsa, bunun yerine bilgisayarınızın kendi önyükleme menüsünden Windows Boot Manager'ı seçin. `limine` ile, Windows'u eklemek için `limine-scan` çalıştırın. Bkz. [çift önyükleme](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows BitLocker kurtarma anahtarı istiyor

Bu, BitLocker'lı Windows Omarchy'nin önyükleme menüsünden başlatıldığında olur. Bunun yerine onu bilgisayarınızın kendi önyükleme menüsünden başlatın. Bkz. [çift önyükleme](04-dual-boot-install.md#turning-bitlocker-back-on).

### Secure Boot kurulumu başarısız oluyor veya hata veriyor

Bkz. [Secure Boot sorun giderme tablosu](49-security.md#troubleshooting).

## Güncellemeler

### Bir güncelleme sistemimi bozdu

Güncellemeden hemen önce alınan anlık görüntüye geri dönün: bkz. [sistem anlık görüntüleri](48-system-snapshots.md). Bu sorunu çözmezse, `omarchy debug` çalıştırın, _Günlüğü yükle_'yi seçin ve bağlantıyı [Discord](https://omarchy.org/discord) üzerindeki #omarchy-help kanalında paylaşın. Son çare olarak, `omarchy reinstall` her varsayılan paketi ve yapılandırmayı geri getirir ve kendi yapılandırma değişikliklerinizin üzerine yazar. Bkz. [varsayılanlara sıfırlama](44-dotfiles.md#resetting-to-the-defaults).

## Oturum açma

### Parolam oturum açarken veya sudo'da reddediliyor

Muhtemelen parolayı on kez yanlış yazdınız ve kilitlendiniz. Kilitlenme iki dakika sonra kendiliğinden kalkar.

Başka bir yönetici hesabınız varsa, bir metin konsolunda o hesapla oturum açmak için `Ctrl + Alt + F2` tuşlarına basın ve `sudo faillock --reset --user <your-username>` çalıştırın. Aksi takdirde, tekrar denemeden önce kilitlenmenin kalkmasını bekleyin.

### Parolam kabul ediliyor ama oturum açma ekranına geri dönüyorum

Bozuk bir oturum ortamı dosyası, parolanız doğru olsa bile masaüstünün başlamasını engelleyebilir. Bunu özellikle `~/.config/uwsm/env.d/` dizinini düzenledikten sonra kontrol etmeye değer.

`Ctrl + Alt + F2` tuşlarına basın, normal kullanıcı adınız ve parolanızla oturum açın ve geçerli önyüklemenin kullanıcı günlüğünü inceleyin:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Ortam çıktı işaretinin bulunamadığını söyleyen bir iletiden hemen önce, ortam dosyalarınızdan birini adlandıran `bad substitution` gibi bir hata arayın. Tekrar oturum açmayı denemeden önce o dosyayı `env.d` dışına taşıyın. Örneğin, hata `99-custom` dosyasını adlandırıyorsa:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Masaüstünü başlatan oturum yöneticisi UWSM, söz dizimi hatası olan bir dosyayı atlar, ancak `bad substitution` gibi yalnızca dosya çalışırken ortaya çıkan ölümcül bir hata yine de masaüstünün başlamasını engelleyebilir. Bir sistem anlık görüntüsüne geri dönmek bu dosyaları onarmaz, çünkü `/home` geri alınmaz.

Oturum açabildikten sonra, kaydedilen kopyayı geri taşımadan önce düzeltin. `sh -n`, dosyayı çalıştırmadan söz dizimi hatalarını yakalar, ancak dosya kaynak olarak kullanıldığında ortaya çıkan her hatayı yakalayamaz. Değişiklikleri test ederken çalışan bir terminali açık tutun.

### Masaüstü başlamıyor veya makinede masaüstü için çok az bellek var

Tiny, pencere yöneticisi dışında her şeyi çıkarılmış Omarchy'dir. Kısayollarınız ve gerçek pencerelerinizle Hyprland, çalışma alanları, saat ve pille birlikte küçük bir durum çubuğu ve uygulamaları açıp yeniden başlatan veya kapatan, `Super + Space` üzerindeki küçük bir başlatıcı elde edersiniz. Üst çubuk, paneller, bildirimler ve animasyonlar kapalı kalır.

Onu iki durumda istersiniz: tam masaüstü açılmadığında geri dönüş yolu olarak veya çok az belleğe sahip bir makineyi (2 GB'lık bir dizüstü bilgisayar, bir Raspberry Pi) ya da tüm belleğini yerel bir model gibi tek bir işe vermesi gereken bir makineyi çalıştırmak için.

Masaüstü bozukken tek bir önyükleme için girmek için:

1. Bilgisayar başlarken önyükleme menüsünü açın. systemd-boot'ta `Space` tuşunu basılı tutun. Limine'de, görünür görünmez herhangi bir tuşa basın. (`omarchy boot backend` size hangisine sahip olduğunuzu söylemişti, her şey çalışırken; bilmiyorsanız ikisini de deneyin.)
2. systemd-boot'ta _Tiny Omarchy_'yi seçin. Limine'de, Omarchy girdisinde `e` tuşuna basın ve çekirdek komut satırının sonuna `omarchy.tiny` ekleyin.
3. Oturum açın, bir terminal açın ve bozuk olanı düzeltin. Sonraki önyükleme yine tam masaüstü olur.

Siz aksini söyleyene kadar Tiny'de kalmak için:

1. Sistem menüsünü (`Super + Escape`) açın, `Ctrl` tuşunu basılı tutun; _Yeniden Başlat_, _Tiny ile Yeniden Başlat_'a dönüşür. Ya da `omarchy system tiny on` çalıştırın.
2. Geri dönmek için, tam masaüstüne yeniden başlatan `omarchy system tiny off` çalıştırın.

`omarchy system tiny status` size hangisinde olduğunuzu ve sonraki önyüklemenin hangisi olacağını söyler.

Tiny'de birkaç şey farklı çalışır, çünkü bunları normalde yapan parçalar çalışmıyordur:

- `Super + Ctrl + L` ile kilitlemek, kapağı kapatmak veya askıya almak sizi oturum açma ekranına çıkararak oturumunuzu kapatır. Makine boşta oturduğunda hiçbir şey kilitlenmez.
- Bildirim yoktur.
- Wi-Fi ve Bluetooth terminalden ayarlanır: Wi-Fi için `nmtui` ve `omarchy bluetooth` kullanmadan önce Bluetooth'u açmak için `omarchy bluetooth start`.
- Bir parola istemi açacak herhangi bir şey, bunun yerine bir terminalde `sudo` gerektirir.
- Temalar `omarchy theme set` ile değiştirilir.

## Klavye ve ekran

### Tüm Super kısayollarım çalışmayı durdurdu

Bazı ASUS ROG ve TUF dizüstü bilgisayarlarda, `Fn + Super`, ürün yazılımı Windows tuşu kilidini açıp kapatan, gözden kaçması kolay bir akordur (yanlışlıkla bir oyundan çıkmamanız için oyun amaçlıdır). Ekranda hiçbir şey size bunun olduğunu söylemez. Kilit açıkken Super hiçbir şey yaymaz, bu yüzden Super kullanan her Omarchy kısayolu öylece durur ve Hyprland bozulmuş gibi görünür.

`~/.config/hypr/` dizinini kazmadan önce bir kez `Fn + Super` tuşlarına basın ve bu Super'i geri getirmezse, kilidi açık bırakmamak için tekrar basın. Bu Fn-lock değildir; o yalnızca F tuşu satırının ne yaptığını değiştirir.

### Bazı uygulamalar ekranımda çok büyük

GTK ve X11 uygulamaları 2x bir ekran için çizilmiş olarak başlar. 1x bir ekrandaysanız, ekran panelinde (`Super + Ctrl + D`) onun için 1x seçin, ardından aşırı büyük olan uygulamaları yeniden başlatın. Bkz. [monitörler](34-monitors.md#when-some-apps-come-out-oversized).

Spotify için, arayüzü küçültmek amacıyla `Ctrl + Minus` (ve büyütmek için `Ctrl + Plus`) kullanabilirsiniz.

## Donanım

### Tüm donanımım çalışıyor mu?

Bir terminalde `omarchy rollcall` çalıştırın. Yeni veya alışılmadık donanımlarda eksik olma eğiliminde olan şeyleri kontrol eder ve her biri için nedeni ile birlikte geçer, kalır veya atlanır der:

| Kontrol | Şu durumda geçer |
| --- | --- |
| `wifi` | Wi-Fi adaptörünün bir sürücüsü vardır ve NetworkManager onu kullanabilir |
| `bluetooth` | Bluetooth denetleyicisinin bir sürücüsü vardır ve güç açıktır |
| `audio-output` | Hoparlörler veya kulaklıklar ses sistemine ulaşır |
| `audio-input` | Dahili mikrofon da ulaşır (dizüstü bilgisayarlar) |
| `panel` | Dahili ekran bağlıdır (dizüstü bilgisayarlar) |
| `backlight` | Dahili ekranın parlaklığı ayarlanabilir (dizüstü bilgisayarlar) |
| `touchpad` | Dahili touchpad algılanır (dizüstü bilgisayarlar) |
| `graphics` | Masaüstü CPU tarafından değil, GPU tarafından çizilir |
| `battery` | Pil şarjı ve sağlığı okunabilir |
| `services` | Hiçbir sistem hizmeti başarısız olmamıştır |

Makinenizde olmayan donanım atlanır, kendiniz kapattığınız bir kablosuz bağlantı da öyle. Orada olup çalışan bir sürücüsü olmayan donanım bir başarısızlıktır.

Yalnızca bazılarını çalıştırmak için kontrolleri adlandırın, örneğin `omarchy rollcall wifi bluetooth`. Hiçbir şeyi değiştirmez ve parola gerektirmez.

Rapor, ağ adları, seri numaraları ve kullanıcı adınız gibi kişisel olan her şeyi dışarıda bırakır, böylece onu doğrudan bir [GitHub issue'suna](https://github.com/omacom/omarchy/issues) veya Discord üzerindeki #omarchy-help kanalına yapıştırabilirsiniz.

### Wi-Fi, Bluetooth, ses veya trackpad aniden çalışmayı durdurdu

Yeniden başlatmadan önce, sorun çıkaran parçayı kendi başına yeniden başlatmayı deneyin. Omarchy menüsündeki (`Super + Space`) _Güncelle > Donanım_, Wi-Fi, Bluetooth, Audio ve Trackpad'e sahiptir ve bunlardan birini yeniden yüklemek "beş dakika önce çalışıyordu" durumlarının çoğunluğunu düzeltir: yeniden bağlanmayan bir Bluetooth kulaklık, askıya alma sonrası ölen bir trackpad, bir monitörün fişini çektiğinizde kaybolan ses.

### Harici hoparlörlerim ses çalmıyor

Muhtemelen birincil çıkış olarak ayarlanmadıkları için. Üst çubuğun sağ tarafındaki hoparlör simgesine tıklayın; çıkış aygıtını seçebileceğiniz (ve uygulama başına ses seviyelerini de karıştırabileceğiniz) ses panelini açar.

### Dizüstü bilgisayarımın hoparlörlerinden garip ses geliyor

Bazı dizüstü bilgisayarlarda Omarchy, dahili hoparlörlerin frekans yanıtını düzelten bir hoparlör ayarını otomatik olarak uygular. `omarchy audio tuning status` size makinenizde bir ayarın etkin olup olmadığını söyler ve hoparlörleri ham haliyle duymayı tercih ederseniz `omarchy audio tuning off` onu kapatır.

### Askıya alma veya hazırda bekletme güvenilir şekilde çalışmıyor

Tüm donanımlar iyi uyumaz. Askıya almayı `omarchy toggle suspend` ile gizleyebilir ve hazırda bekletmeyi `omarchy hibernation remove` ile kaldırabilirsiniz. Bkz. [güç, uyku ve hazırda bekletme](37-system-sleep.md).

### Intel Mac'imdeki kamera görünmüyor

Ürün yazılımı, Mac çevrimiçi olduktan sonra indirilir. Bkz. [FaceTime HD kamera](05-mac-support.md#the-facetime-hd-camera).

## Uygulamalar

### 1Password'ün SSH agent veya CLI için yetkilendirme istemleri görünmüyor

İki olası neden vardır:

1. Donanım hızlandırma kapalıdır. Zengin onay isteminin görünmesi için 1Password'de _Ayarlar > Gelişmiş > Donanım Hızlandırmayı Kullan_ açılmalıdır. Bunun çalışmaya başlaması için yeniden başlatma gerekir.
2. Bilgisayarı başlattığınızdan beri 1Password'ü başlatmadınız. Onu başlatın, istemler görünür.

![Donanım Hızlandırmayı Kullan işaretli 1Password Gelişmiş ayarları](images/troubleshooting-1password.webp)
