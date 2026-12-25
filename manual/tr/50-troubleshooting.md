# Sorun Giderme

Bu bölüm bir şey bozulduğunda içindir. Aşağıda belirtinizi bulun. "Nasıl ... yaparım?" soruları için bkz. [SSS](51-faq.md).

Sorununuz burada yoksa, bir terminalde `omarchy debug` çalıştırın. _Upload log_ seçeneğini seçin ve bağlantıyı [Discord](https://omarchy.org/discord) üzerindeki #omarchy-help kanalında paylaşın. Çevrimdışıysanız, _Save in current directory_ seçeneğini seçin ve tekrar çevrimiçi olduğunuzda günlüğü paylaşın.

## Kurulum ve başlatma

### USB bellek önyükleme yapmıyor

Belleği başlatmadan önce UEFI ayarlarınızda (BIOS olarak da adlandırılan donanım yazılımı kurulum ekranı) **Secure Boot** seçeneğini kapatın, ancak **TPM 2.0** seçeneğini açık bırakın. Yükleyici Secure Boot açıkken başlayamaz. Omarchy kurulduktan sonra [Secure Boot'u tekrar kurarsınız](49-security.md#secure-boot). Bkz. [Omarchy Kurulumu](02-getting-started.md).

### Başlangıçta disk parolasını yazamıyorum

Muhtemelen Bluetooth klavye kullanıyorsunuz. Disk parolası başlangıçta Bluetooth klavyeden girilemez, tıpkı bir PC'de BIOS'a Bluetooth klavyeyle giremeyeceğiniz gibi. Kablolu veya 2.4GHz dongle'lı bir klavye kullanın. Bkz. [Omarchy Kurulumu](02-getting-started.md).

### Windows önyükleme menüsünden kayboldu

Hangi önyükleyiciye sahip olduğunuzu görmek için `omarchy boot backend` çalıştırın. `systemd-boot` ile, menüyü göstermek için bilgisayar başlarken `Space` tuşunu basılı tutun ve Windows listelenmiyorsa, bunun yerine bilgisayarınızın kendi önyükleme menüsünden Windows Boot Manager'ı seçin. `limine` ile, Windows'u eklemek için `limine-scan` çalıştırın. Bkz. [çift önyükleme](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows BitLocker kurtarma anahtarı istiyor

Bu, BitLocker'lı Windows Omarchy'nin önyükleme menüsünden başlatıldığında olur. Bunun yerine bilgisayarınızın kendi önyükleme menüsünden başlatın. Bkz. [çift önyükleme](04-dual-boot-install.md#turning-bitlocker-back-on).

### Secure Boot kurulumu başarısız oluyor veya hata bildiriyor

Bkz. [Secure Boot sorun giderme tablosu](49-security.md#troubleshooting).

## Güncellemeler

### Bir güncelleme sistemimi bozdu

Güncellemeden hemen önce alınan anlık görüntüye geri dönün: bkz. [sistem anlık görüntüleri](48-system-snapshots.md). Bu sorunu çözmezse, `omarchy debug` çalıştırın, _Upload log_ seçeneğini seçin ve bağlantıyı [Discord](https://omarchy.org/discord) üzerindeki #omarchy-help kanalında paylaşın. Son çare olarak, `omarchy reinstall` her varsayılan paketi ve yapılandırmayı geri koyar ve kendi yapılandırma değişikliklerinizin üzerine yazar. Bkz. [varsayılanlara sıfırlama](44-dotfiles.md#resetting-to-the-defaults).

## Oturum açma

### Parolam oturum açarken veya sudo'da reddediliyor

Muhtemelen on kez yanlış yazdınız ve kilitlendiniz. Kilitlenme iki dakika sonra kendiliğinden kalkar.

Başka bir yönetici hesabınız varsa, bir metin konsolunda oturum açmak için `Ctrl + Alt + F2` tuşlarına basın ve `sudo faillock --reset --user <your-username>` çalıştırın. Aksi takdirde, tekrar denemeden önce kilitlenmenin kalkmasını bekleyin.

### Parolam kabul ediliyor, ancak oturum açma ekranına geri dönüyorum

Bozuk bir oturum ortam dosyası, parolanız doğru olsa bile masaüstünün başlamasını engelleyebilir. Bu, özellikle `~/.config/uwsm/env.d/` dizinini düzenledikten sonra kontrol etmeye değer.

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

Bir geçersiz kılma çalışırken oluşan ölümcül bir hata, masaüstünün başlamasını engelleyebilir. Sistem anlık görüntüsüne geri dönmek, bu dosyaları `/home` içinde olduğu gibi bırakır.

Oturum açabildiğinizde, kayıtlı kopyayı geri taşımadan önce düzeltin. `bash -n` dosyayı çalıştırmadan sözdizimi hatalarını yakalar. Değişiklikleri test ederken çalışan bir terminali açık tutun.

### Masaüstü başlamıyor veya makinede bunun için çok az bellek var

Tiny, pencere yöneticisi dışında her şeyin çıkarıldığı Omarchy'dir. Kısayollarınız ve gerçek pencerelerinizle Hyprland, çalışma alanları, saat ve pilin olduğu küçük bir durum çubuğu ve uygulamaları açan ve yeniden başlatan veya kapatan, `Super + Space` üzerinde küçük bir başlatıcı elde edersiniz. Üst çubuk, paneller, bildirimler ve animasyonlar kapalı kalır.

İki durumda istersiniz: tam masaüstü açılmadığında geri dönüş yolu olarak veya çok az belleğe sahip bir makineyi (2 GB dizüstü bilgisayar, bir Raspberry Pi) veya tüm belleğini tek bir işe, örneğin yerel bir modele, vermesi gereken bir makineyi çalıştırmak için.

Masaüstü bozukken tek bir önyükleme için girmek için:

1. Bilgisayar başlarken önyükleme menüsünü açın. systemd-boot'ta `Space` tuşunu basılı tutun. Limine'de, görünür görünmez herhangi bir tuşa basın. (`omarchy boot backend` işler yolundayken hangisine sahip olduğunuzu söylemişti; bilmiyorsanız ikisini de deneyin.)
2. systemd-boot'ta _Tiny Omarchy_ seçeneğini seçin. Limine'de Omarchy girdisinde `e` tuşuna basın ve çekirdek komut satırının sonuna `omarchy.tiny` ekleyin.
3. Oturum açın, bir terminal açın ve bozuk olanı düzeltin. Sonraki önyükleme tekrar tam masaüstüdür.

Siz aksini söyleyene kadar Tiny'de kalmak için:

1. System menüsünü (`Super + Escape`) açın, `Ctrl` tuşunu basılı tutun ve _Reboot_, _Reboot into Tiny_ olur. Veya `omarchy system tiny on` çalıştırın.
2. Geri dönmek için, tam masaüstüne yeniden başlatan `omarchy system tiny off` çalıştırın.

`omarchy system tiny status` size hangisinde olduğunuzu ve sonraki önyüklemenin hangisi olacağını söyler.

Bazı şeyler Tiny'de farklı çalışır, çünkü bunları normalde yapan parçalar çalışmıyordur:

- `Super + Ctrl + L` ile kilitlemek, kapağı kapatmak veya askıya almak sizi oturum açma ekranına çıkararak oturumunuzu kapatır. Makine boşta oturduğunda hiçbir şey kilitlenmez, ancak bir dizüstü bilgisayarda ekran, yazmadan veya işaretçiyi hareket ettirmeden on dakika sonra kapanır (yalnızca kaydırmak, tıklamak veya dokunmak sayılmaz) ve herhangi bir tuş onu tekrar açar. Videolar ve oyunlar onu açık tutar.
- Bildirim yoktur.
- Wi-Fi ve Bluetooth terminalden kurulur: Wi-Fi için `nmtui` ve `omarchy bluetooth` kullanmadan önce Bluetooth'u açmak için `omarchy bluetooth start`.
- Parola istemi açacak herhangi bir şey, bunun yerine bir terminalde `sudo` gerektirir.
- Temalar `omarchy theme set` ile değiştirilir.

## Klavye ve ekran

### Tüm Super kısayollarım çalışmayı durdurdu

Bazı ASUS ROG ve TUF dizüstü bilgisayarlarda, `Fn + Super`, donanım yazılımı Windows tuşu kilidini (oyundayken kazara oyundan çıkmamanız için tasarlanmıştır) açıp kapatan, gözden kaçması kolay bir akordur. Ekranda size bunun olduğunu söyleyen hiçbir şey yoktur. Kilit açıkken Super hiçbir şey yaymaz, bu yüzden Super kullanan her Omarchy kısayolu durur ve Hyprland bozulmuş gibi görünür.

`~/.config/hypr/` içine dalmadan önce bir kez `Fn + Super` tuşlarına basın ve bu Super'i geri getirmezse, kilidi açık bırakmamak için tekrar basın. Bu, yalnızca F tuşu sırasının ne yaptığını değiştiren Fn-lock değildir.

### Bazı uygulamalar ekranımda çok büyük

GTK ve X11 uygulamaları başlangıçta 2x ekran için çizilir. 1x ekrandaysanız, ekran panelinde (`Super + Ctrl + D`) bunun için 1x seçin, ardından büyük boyutlu olan herhangi bir uygulamayı yeniden başlatın. Bkz. [monitörler](34-monitors.md#when-some-apps-come-out-oversized).

Spotify için, kullanıcı arayüzünü küçültmek için `Ctrl + Minus` (ve büyütmek için `Ctrl + Plus`) kullanabilirsiniz.

## Donanım

### Tüm donanımım çalışıyor mu?

Bir terminalde `omarchy rollcall` çalıştırın. Yeni veya olağandışı donanımda eksik olma eğiliminde olan şeyleri kontrol eder ve her biri için nedeni ile birlikte pass, fail veya skip der:

| Kontrol | Ne zaman geçer |
| --- | --- |
| `wifi` | Wi-Fi bağdaştırıcısının bir sürücüsü var ve NetworkManager onu kullanabiliyor |
| `bluetooth` | Bluetooth denetleyicisinin bir sürücüsü var ve gücü açık |
| `audio-output` | Hoparlörler veya kulaklıklar ses sistemine ulaşıyor |
| `audio-input` | Dahili mikrofon da öyle (dizüstü bilgisayarlar) |
| `panel` | Dahili ekran bağlı (dizüstü bilgisayarlar) |
| `backlight` | Dahili ekranın parlaklığı ayarlanabiliyor (dizüstü bilgisayarlar) |
| `touchpad` | Dahili dokunmatik yüzey algılandı (dizüstü bilgisayarlar) |
| `graphics` | Masaüstü CPU değil GPU tarafından çiziliyor |
| `battery` | Pil şarjı ve sağlığı okunabiliyor |
| `services` | Hiçbir sistem hizmeti başarısız olmadı |

Makinenizde olmayan donanım atlanır ve kendiniz kapattığınız bir radyo da öyle. Çalışan bir sürücüsü olmadan orada olan donanım bir başarısızlıktır.

Yalnızca bazılarını çalıştırmak için kontrolleri adlandırın, örneğin `omarchy rollcall wifi bluetooth`. Hiçbir şeyi değiştirmez ve parola gerektirmez.

Rapor, ağ adları, seri numaraları ve kullanıcı adınız gibi kişisel hiçbir şeyi içermez, böylece doğrudan bir [GitHub sorunu](https://github.com/omacom/omarchy/issues) içine veya Discord üzerindeki #omarchy-help kanalına yapıştırabilirsiniz.

### Wi-Fi, Bluetooth, ses veya dokunmatik yüzey aniden çalışmayı durdurdu

Yeniden başlatmadan önce, sorun çıkaran parçayı kendi başına yeniden başlatmayı deneyin. Omarchy menüsündeki (`Super + Space`) _Update > Hardware_ içinde Wi-Fi, Bluetooth, Audio ve Trackpad vardır ve bunlardan birini yeniden yüklemek "beş dakika önce çalışıyordu" durumlarının çoğunu düzeltir: yeniden bağlanmayan bir Bluetooth kulaklık, askıya alma sonrası ölen bir dokunmatik yüzey, bir monitörün fişini çektiğinizde kaybolan ses.

### Harici hoparlörlerim çalmıyor

Muhtemelen birincil çıkış olarak ayarlanmadıkları için. Üst çubuğun sağ tarafındaki hoparlör simgesine tıklayın; çıkış cihazını seçebileceğiniz (ve uygulama başına sesleri de karıştırabileceğiniz) ses panelini açar.

### Dizüstü bilgisayar hoparlörlerimin sesi tuhaf geliyor

Bazı dizüstü bilgisayarlarda Omarchy, dahili hoparlörlerin frekans yanıtını düzelten bir hoparlör ayarı otomatik olarak uygular. `omarchy audio tuning status` size makinenizde bir ayarın etkin olup olmadığını söyler ve hoparlörleri ham haliyle duymayı tercih ederseniz `omarchy audio tuning off` onu kapatır.

### Askıya alma veya hazırda bekletme güvenilir şekilde çalışmıyor

Tüm donanımlar iyi uyumaz. Askıya almayı `omarchy toggle suspend` ile gizleyebilir ve hazırda bekletmeyi `omarchy hibernation remove` ile kaldırabilirsiniz. Bkz. [güç, uyku ve hazırda bekletme](37-system-sleep.md).

### Intel Mac'imdeki kamera görünmüyor

Donanım yazılımı, Mac çevrimiçi olduktan sonra bir kez indirilir. Bkz. [FaceTime HD kamera](05-mac-support.md#the-facetime-hd-camera).

## Uygulamalar

### 1Password'ün SSH agent veya CLI için yetkilendirme istemleri görünmüyor

İki olası neden vardır:

1. Donanım hızlandırma kapalıdır. Zengin onay isteminin görünmesi için 1Password'de _Settings > Advanced > Use Hardware Acceleration_ açık olmalıdır. Bunun çalışmaya başlaması için yeniden başlatma gerekir.
2. Önyüklemeden beri 1Password'ü başlatmadınız. Başlatın, istemler görünür.

![1Password'de Use Hardware Acceleration işaretli Advanced ayarları](images/troubleshooting-1password.webp)
