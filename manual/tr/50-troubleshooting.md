# Sorun Giderme

Bu bölüm bir şeyler bozulduğunda devreye girer. Belirtinizi aşağıda bulun. "Nasıl yapılır..." soruları için bkz. [SSS](51-faq.md).

Sorununuz burada yoksa, bir terminalde `omarchy debug` çalıştırın. _Upload log_ seçeneğini seçin ve bağlantıyı [Discord](https://omarchy.org/discord) üzerindeki #omarchy-help kanalında paylaşın. Çevrimdışıysanız, _Save in current directory_ seçeneğini seçin ve tekrar çevrimiçi olduğunuzda günlüğü paylaşın.

## Kurulum ve başlatma

### USB bellek önyükleme yapmıyor

Belleği başlatmadan önce UEFI ayarlarınızda (BIOS olarak da adlandırılan üretici yazılımı kurulum ekranı) **Secure Boot** seçeneğini kapatın, ancak **TPM 2.0** seçeneğini açık bırakın. Secure Boot açıkken yükleyici başlayamaz. Omarchy kurulduktan sonra [Secure Boot'u tekrar kurarsınız](49-security.md#secure-boot). Bkz. [Omarchy Kurulumu](02-getting-started.md).

### Başlangıçta disk parolasını yazamıyorum

Muhtemelen Bluetooth klavye kullanıyorsunuz. Bir PC'de Bluetooth klavyeyle BIOS'a girememeniz gibi, başlangıçta da disk parolası bir Bluetooth klavyeden girilemez. Kablolu bir klavye veya 2.4GHz dongle kullanan bir klavye kullanın. Bkz. [Omarchy Kurulumu](02-getting-started.md).

### Windows önyükleme menüsünden kayboldu

Hangi önyükleyiciye sahip olduğunuzu görmek için `omarchy boot backend` çalıştırın. `systemd-boot` ile, menüyü göstermek için bilgisayar başlarken `Space` tuşunu basılı tutun ve Windows listelenmiyorsa, bunun yerine bilgisayarınızın kendi önyükleme menüsünden Windows Boot Manager'ı seçin. `limine` ile, Windows'u eklemek için `limine-scan` çalıştırın. Bkz. [çift önyükleme](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows bir BitLocker kurtarma anahtarı istiyor

Bu, BitLocker'lı Windows Omarchy'nin önyükleme menüsünden başlatıldığında olur. Bunun yerine bilgisayarınızın kendi önyükleme menüsünden başlatın. Bkz. [çift önyükleme](04-dual-boot-install.md#turning-bitlocker-back-on).

### Secure Boot kurulumu başarısız oluyor veya hata bildiriyor

Bkz. [Secure Boot sorun giderme tablosu](49-security.md#troubleshooting).

## Güncellemeler

### Bir güncelleme sistemimi bozdu

Güncellemeden hemen önce alınan anlık görüntüye geri dönün: bkz. [sistem anlık görüntüleri](48-system-snapshots.md). Bu sorunu çözmezse, `omarchy debug` çalıştırın, _Upload log_ seçeneğini seçin ve bağlantıyı [Discord](https://omarchy.org/discord) üzerindeki #omarchy-help kanalında paylaşın. Son çare olarak, `omarchy reinstall` her varsayılan paketi ve yapılandırmayı geri koyar ve kendi yapılandırma değişikliklerinizin üzerine yazar. Bkz. [varsayılanlara sıfırlama](44-dotfiles.md#resetting-to-the-defaults).

## Oturum açma

### Parolam oturum açarken veya sudo'da reddediliyor

Muhtemelen on kez yanlış yazdınız ve kilitlendiniz. Kilitlenme iki dakika sonra kendiliğinden kalkar.

Başka bir yönetici hesabınız varsa, bir metin konsolunda o hesapta oturum açmak için `Ctrl + Alt + F2` tuşlarına basın ve `sudo faillock --reset --user <your-username>` çalıştırın. Aksi takdirde, tekrar denemeden önce kilitlenmenin kalkmasını bekleyin.

### Parolam kabul ediliyor, ancak oturum açma ekranına geri dönüyorum

Bozuk bir oturum ortam dosyası, parolanız doğru olsa bile masaüstünün başlamasını engelleyebilir. Bu, özellikle `~/.config/uwsm/env.d/` düzenledikten sonra kontrol etmeye değer.

`Ctrl + Alt + F2` tuşlarına basın, normal kullanıcı adınız ve parolanızla oturum açın ve geçerli önyüklemenin kullanıcı günlüğünü inceleyin:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Ortam dosyalarınızdan birini adlandıran bir hata arayın ve tekrar oturum açmayı denemeden önce o dosyayı `env.d` dışına taşıyın. Örneğin, hata `99-custom` adını veriyorsa:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Bir geçersiz kılma çalışırken oluşan ölümcül bir hata masaüstünün başlamasını engelleyebilir. Bir sistem anlık görüntüsüne geri dönme, bu dosyaları `/home` içinde olduğu gibi bırakır.

Oturum açabildiğinizde, kaydedilen kopyayı geri taşımadan önce düzeltin. `bash -n`, dosyayı çalıştırmadan sözdizimi hatalarını yakalar. Değişiklikleri test ederken çalışan bir terminali açık tutun.

### Masaüstü başlamıyor veya makinenin onun için çok az belleği var

Tiny, pencere yöneticisi dışında her şeyi çıkarılmış Omarchy'dir. Kısayol tuşlarınız ve gerçek pencerelerinizle birlikte Hyprland, çalışma alanları, saat ve pilin bulunduğu küçük bir durum çubuğu ve uygulamaları açan ve yeniden başlatan veya kapatan, `Super + Space` üzerinde küçük bir başlatıcı alırsınız. Üst çubuk, paneller, bildirimler ve animasyonlar kapalı kalır.

Onu iki durumda istersiniz: tam masaüstü gelmediğinde geri girmenin bir yolu olarak, veya çok az belleğe sahip bir makineyi (2 GB'lık bir dizüstü bilgisayar, bir Raspberry Pi) ya da tüm belleğini yerel bir model gibi tek bir işe vermesi gereken bir makineyi çalıştırmak için.

Masaüstü bozukken tek bir önyükleme için girmek için:

1. Bilgisayar başlarken önyükleme menüsünü getirin. systemd-boot'ta `Space` tuşunu basılı tutun. Limine'de, görünür görünmez herhangi bir tuşa basın. (`omarchy boot backend`, işler çalışırken hangisine sahip olduğunuzu söylemişti; bilmiyorsanız ikisini de deneyin.)
2. systemd-boot'ta _Tiny Omarchy_ seçeneğini seçin. Limine'de, Omarchy girdisi üzerinde `e` tuşuna basın ve çekirdek komut satırının sonuna `omarchy.tiny` ekleyin.
3. Oturum açın, bir terminal açın ve bozuk olanı düzeltin. Bir sonraki önyükleme yine tam masaüstü olur.

Siz aksini söyleyene kadar Tiny'de kalmak için:

1. System menüsünü (`Super + Escape`) açın, `Ctrl` tuşunu basılı tutun ve _Reboot_, _Reboot into Tiny_ haline gelir. Veya `omarchy system tiny on` çalıştırın.
2. Geri gelmek için, tam masaüstüne yeniden başlatan `omarchy system tiny off` çalıştırın.

`omarchy system tiny status`, hangisinde olduğunuzu ve bir sonraki önyüklemenin hangisi olacağını söyler.

Tiny'de birkaç şey farklı çalışır, çünkü onları normalde yapan parçalar çalışmıyordur:

- `Super + Ctrl + L` ile kilitlemek, kapağı kapatmak veya askıya almak sizi oturum açma ekranına çıkarır. Makine boşta otururken hiçbir şey kilitlenmez, ancak bir dizüstü bilgisayarda ekran, yazmadan veya işaretçiyi hareket ettirmeden on dakika sonra kapanır (yalnızca kaydırma, tıklama veya dokunma sayılmaz) ve herhangi bir tuş onu tekrar açar. Videolar ve oyunlar onu açık tutar.
- Bildirim yoktur.
- Wi-Fi ve Bluetooth terminalden kurulur: Wi-Fi için `nmtui` ve `omarchy bluetooth` kullanmadan önce Bluetooth'u açmak için `omarchy bluetooth start`.
- Bir parola istemi çıkaracak herhangi bir şey bunun yerine bir terminalde `sudo` gerektirir.
- Temalar `omarchy theme set` ile değiştirilir.

## Klavye ve ekran

### Tüm Super kısayol tuşlarım çalışmayı durdurdu

Bazı ASUS ROG ve TUF dizüstü bilgisayarlarda, `Fn + Super`, bir üretici yazılımı Windows tuşu kilidini açıp kapatan, gözden kaçması kolay bir tuş kombinasyonudur (oyun sırasında yanlışlıkla oyundan çıkmamanız için oyun amaçlıdır). Ekranda hiçbir şey size bunun olduğunu söylemez. Kilit açıkken, Super hiçbir şey yaymaz, bu yüzden Super kullanan her Omarchy kısayol tuşu durur ve Hyprland bozulmuş gibi görünür.

`~/.config/hypr/` içine dalmadan önce bir kez `Fn + Super` tuşlarına basın ve bu Super'i geri getirmezse, kilidi açık bırakmamak için tekrar basın. Bu, yalnızca F tuşu satırının ne yaptığını değiştiren Fn-lock değildir.

### Bazı uygulamalar ekranımda çok büyük veya çok küçük

GTK ve X11 uygulamaları tüm ekranlarda tek bir ölçeği paylaşır. Birkaç ekran bağlıyken, uygulamalar daha yoğun olanda küçük görünebilir. Uygulamalar aşırı büyükse, `~/.config/hypr/monitors.lua` içinde bir `GDK_SCALE` geçersiz kılma olup olmadığını kontrol edin. Ekran panelinde (`Super + Ctrl + D`) ekranınız için bir ölçek seçin ve etkilenen uygulamaları yeniden başlatın. Bkz. [monitörler](34-monitors.md#when-some-apps-come-out-oversized).

Spotify için, kullanıcı arayüzünü küçültmek için `Ctrl + Minus` (ve büyütmek için `Ctrl + Plus`) kullanabilirsiniz.

## Donanım

### Tüm donanımım çalışıyor mu?

Bir terminalde `omarchy rollcall` çalıştırın. Yeni veya olağandışı donanımda eksik olma eğiliminde olan şeyleri kontrol eder ve her biri için nedeni ile birlikte pass, fail veya skip der:

| Kontrol | Ne zaman geçer |
| --- | --- |
| `wifi` | Wi-Fi bağdaştırıcısının bir sürücüsü vardır ve NetworkManager onu kullanabilir |
| `bluetooth` | Bluetooth denetleyicisinin bir sürücüsü vardır ve açıktır |
| `audio-output` | Hoparlörler veya kulaklıklar ses sistemine ulaşır |
| `audio-input` | Dahili mikrofon da ulaşır (dizüstü bilgisayarlar) |
| `panel` | Dahili ekran bağlıdır (dizüstü bilgisayarlar) |
| `backlight` | Dahili ekranın parlaklığı ayarlanabilir (dizüstü bilgisayarlar) |
| `touchpad` | Dahili dokunmatik yüzey algılanır (dizüstü bilgisayarlar) |
| `graphics` | Masaüstü CPU yerine GPU tarafından çizilir |
| `battery` | Pil şarjı ve sağlığı okunabilir |
| `services` | Hiçbir sistem hizmeti başarısız olmamıştır |

Makinenizde olmayan donanım atlanır ve kendiniz kapattığınız bir radyo da atlanır. Çalışan bir sürücüsü olmadan orada olan donanım bir başarısızlıktır.

Yalnızca bazılarını çalıştırmak için kontrolleri adlandırın, örneğin `omarchy rollcall wifi bluetooth`. Hiçbir şeyi değiştirmez ve parola gerektirmez.

Rapor, ağ adları, seri numaraları ve kullanıcı adınız gibi kişisel olan her şeyi dışarıda bırakır, böylece onu doğrudan bir [GitHub issue](https://github.com/omacom/omarchy/issues) içine veya Discord'daki #omarchy-help kanalına yapıştırabilirsiniz.

### Wi-Fi, Bluetooth, ses veya dokunmatik yüzey az önce çalışmayı durdurdu

Yeniden başlatmadan önce, sorun çıkaran parçayı kendi başına yeniden başlatmayı deneyin. Omarchy menüsündeki (`Super + Space`) _Update > Hardware_, Wi-Fi, Bluetooth, Audio ve Trackpad içerir ve bunlardan birini yeniden yüklemek, "beş dakika önce çalışıyordu" durumlarının çoğunu düzeltir: yeniden bağlanmayan bir Bluetooth kulaklık, askıya alma sonrası ölen bir dokunmatik yüzey, bir monitörün fişini çektiğinizde kaybolan ses.

### Harici hoparlörlerim çalmıyor

Muhtemelen birincil çıkış olarak ayarlanmadıkları için. Üst çubuğun sağ tarafındaki hoparlör simgesine tıklayın ve çıkış cihazını seçebileceğiniz (ve uygulama başına ses düzeylerini de karıştırabileceğiniz) ses panelini açar.

### Dizüstü bilgisayarımın hoparlörleri kulağa bozuk geliyor

Bazı dizüstü bilgisayarlarda, Omarchy otomatik olarak dahili hoparlörlerin frekans yanıtını düzelten bir hoparlör ayarı uygular. `omarchy audio tuning status`, makinenizde birinin etkin olup olmadığını söyler ve hoparlörleri ham haliyle duymayı tercih ederseniz `omarchy audio tuning off` onu kapatır.

### Askıya alma veya hazırda bekletme güvenilir şekilde çalışmıyor

Tüm donanımlar iyi uyumaz. Askıya almayı `omarchy toggle suspend` ile gizleyebilir ve hazırda bekletmeyi `omarchy hibernation remove` ile kaldırabilirsiniz. Bkz. [güç, uyku ve hazırda bekletme](37-system-sleep.md).

### Intel Mac'imdeki kamera görünmüyor

Üretici yazılımı, Mac çevrimiçi olduktan sonra indirilir. Bkz. [FaceTime HD kamera](05-mac-support.md#the-facetime-hd-camera).

## Uygulamalar

### 1Password'ün SSH aracısı veya CLI için yetkilendirme istemleri görünmüyor

İki olası neden vardır:

1. Donanım hızlandırma kapalıdır. Zengin onay isteminin görünmesi için, 1Password'de _Settings > Advanced > Use Hardware Acceleration_ açık olmalıdır. Bunun çalışmaya başlaması için yeniden başlatma gerekir.
2. Önyükleme yaptığınızdan beri 1Password'ü başlatmadınız. Onu başlatın ve istemler görünür.

![Use Hardware Acceleration işaretli 1Password'ün Advanced ayarları](images/troubleshooting-1password.webp)
