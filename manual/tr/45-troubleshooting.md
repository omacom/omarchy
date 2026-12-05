# Sorun Giderme

### Sistemimi bir güncellemeyle bozdum!

Önce [sisteminizi geri almayı](47-system-snapshots.md) deneyin, son güncellemenizden önceki sürüme dönün. Bu işe yaramazsa, sorununuzu Discord'daki #omarchy-help kanalında paylaşmak için `omarchy-debug` kullanın. Ve bunların hepsi başarısız olursa, `omarchy-reinstall` kullanarak varsayılan yapılandırmaları ve paketleri yeniden kurabilirsiniz.

### Bazı uygulamalar neden ekranımda bu kadar büyük görünüyor?

Omarchy, GTK ve X11 uygulamaları için 2x yüksek çözünürlüklü bir ekran varsayar, bu nedenle siz ekran panelinde (`Super + Ctrl + D`) bir ölçek seçene kadar `GDK_SCALE` değerini 2 olarak ayarlar. 1x ekrandaysanız ve GTK veya X11 uygulamaları çok büyük görünüyorsa, ekran panelinde onun için 1x seçin veya `~/.config/hypr/monitors.lua` dosyasına `hl.env("GDK_SCALE", "1")` ekleyin (ve ardından çok büyük görünen tüm uygulamaları yeniden başlatın). Bkz. [monitörler hakkındaki kılavuz](33-monitors.md).

Spotify için, arayüzü küçültmek için `Ctrl + Minus` kullanabilirsiniz (ve büyütmek için `Ctrl + Plus`).

### Tüm Super tuş atamalarım neden çalışmayı durdurdu?

Bazı ASUS ROG ve TUF dizüstü bilgisayarlarda, `Fn + Super`, aygıt yazılımı düzeyinde Windows tuşu kilidini açıp kapatan ve kolayca gözden kaçabilen bir kombinasyondur (oyunda yanlışlıkla oyundan çıkmayı önlemek için tasarlanmıştır). Ekranda bunu size söyleyen hiçbir şey yoktur. Kilit açıkken Super hiçbir şey göndermez — bu yüzden Super kullanan her Omarchy ataması çalışmayı durdurur ve Hyprland bozulmuş gibi görünür.

`~/.config/hypr/` klasörüne dalmadan önce bir kez `Fn + Super` tuşlarına basın ve bu Super'i geri getirmezse, kilidi açık bırakmamak için bir kez daha basın. Bu, Fn kilidi değildir; Fn kilidi yalnızca F tuş sırasının ne yaptığını değiştirir.

### Wi-Fi, Bluetooth, ses veya dokunmatik yüzeyim birden çalışmayı durdurdu

Yeniden başlatmadan önce, sorun çıkaran alt sistemi tek başına yeniden başlatmayı deneyin. Omarchy menüsündeki _Update > Hardware_ bölümünde Wi-Fi, Bluetooth, Audio ve Trackpad seçenekleri bulunur ve bunlardan birini yeniden yüklemek "beş dakika önce çalışıyordu" durumlarının çoğunu düzeltir — yeniden bağlanmayı reddeden bir Bluetooth kulaklık, askıya alma sonrasında çalışmayan bir dokunmatik yüzey, monitörün fişini çektiğinizde kaybolan ses.

### Harici hoparlörlerim neden ses çalmıyor?

Muhtemelen birincil çıkış olarak ayarlanmamışlardır. Çubuğun sağ tarafındaki hoparlör simgesine tıklayın; bu, çıkış aygıtını seçebileceğiniz (ve uygulama başına ses seviyelerini de karıştırabileceğiniz) ses açılır penceresini açar.

### Dizüstü bilgisayar hoparlörlerimin sesi tuhaf geliyor

Bazı dizüstü bilgisayarlarda Omarchy, dahili hoparlörlerin frekans yanıtını düzelten bir hoparlör ayarını otomatik olarak uygular. `omarchy audio tuning status`, böyle bir ayarın makinenizde etkin olup olmadığını söyler ve hoparlörleri işlenmemiş haliyle duymayı tercih ederseniz `omarchy audio tuning off` onu kapatır.

### Parolamla neden giriş yapamıyorum veya sudo kullanamıyorum?

Muhtemelen parolanızı on kez yanlış yazdınız ve kilitlendiniz. Kilit iki dakika sonra kendiliğinden kalkar. Bekleyemiyorsanız ve bu kilit ekranında oluyorsa, root olarak giriş yapabileceğiniz yeni bir TTY başlatmak için `CTRL + ALT + F2` tuşlarına basabilir, ardından `faillock --reset --user [your-username]` komutunu çalıştırabilirsiniz. Bu, kilidi sıfırlar ve hazır olursunuz.

### Parolam kabul ediliyor ancak giriş ekranına geri dönüyorum

Bozuk bir oturum ortamı dosyası, parolanız doğru olsa bile masaüstünün başlamasını engelleyebilir. Bu, özellikle `~/.config/uwsm/env.d/` klasörünü düzenledikten sonra kontrol etmeye değerdir.

`Ctrl + Alt + F2` tuşlarına basın, normal kullanıcı adınız ve parolanızla giriş yapın ve geçerli önyüklemenin kullanıcı günlüğünü inceleyin:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Ortam dosyalarınızdan birini adlandıran bir hataya, örneğin env output mark not found mesajından hemen önce `bad substitution` hatasına bakın. Tekrar giriş yapmayı denemeden önce o dosyayı `env.d` klasöründen dışarı taşıyın. Örneğin, hata `99-custom` dosyasını adlandırıyorsa:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, sözdizimi hatası olan bir dosyayı atlar, ancak `bad substitution` gibi yalnızca dosya çalışırken ortaya çıkan önemli bir hata masaüstünün başlamasını yine de engelleyebilir. Sistem anlık görüntüsünü geri almak bu dosyaları onarmaz, çünkü `/home` geri alınmaz.

Giriş yapabildiğinizde, kaydettiğiniz kopyayı geri taşımadan önce düzeltin. `sh -n`, dosyayı çalıştırmadan sözdizimi hatalarını yakalar, ancak dosya kaynak olarak alındığında ortaya çıkan her hatayı yakalayamaz. Değişiklikleri test ederken çalışan bir terminali açık tutun.

### 1Password SSH Agent / CLI için 1Password yetkilendirme istemlerim neden görünmüyor?

Bu 2 nedenden dolayı olabilir:

Zengin onay isteminin görünmesi için Settings > Advanced > Use Hardware Acceleration açık olmalıdır. _Not: Bunun çalışmaya başlaması için yeniden başlatma gerekir._

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

Veya önyüklemeden bu yana 1Password'u başlatmadıysanız, istem görünmez.
