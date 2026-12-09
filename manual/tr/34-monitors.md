# Monitörler

Ekranlarınızla ilgili neredeyse her şey tek bir yerden ayarlanır: üst çubuktaki ekran paneli; bu paneli ekran simgesine tıklayarak veya `Super + Ctrl + D` tuşlarına basarak açarsınız. Her monitörün ölçeğini, parlaklığını, çözünürlüğünü, yenileme hızını, döndürmesini ve konumunu, ayrıca tüm masaüstünün metin boyutunu ayarlar. Bu bölüm paneli, onunla birlikte kullanılan kısayol tuşlarını ve panelin ulaşamadığı birkaç şey için yapılandırma dosyasını kapsar.

![Metin boyutu kaydırıcısı, 1x ile 4x arasında ölçek düğmeleri ve iki monitörden oluşan bir düzen içeren ekran paneli](images/monitors-display-panel.webp)

### Ölçeklendirme

Ölçek, her şeyin ne kadar büyük çizildiğidir. Omarchy, Hyprland'in her monitör için bir ölçek seçmesine izin verir, böylece düşük yoğunluklu bir ekran 2x'e zorlanmaz. Seçim zevkinize uymuyorsa, diyelim ki 27" veya 32" 4K'da, değiştirin:

- Ekran panelinde (`Super + Ctrl + D`) bir ölçek seçin veya
- Başlıca ölçekler (1x, 1.25x, 1.6x, 2x, 3x, 4x) arasında `Super + /` ile daha yükseğe ve `Super + Alt + /` ile daha düşüğe adım adım ilerleyin.

Her iki durumda da değişiklik yalnızca odaklandığınız monitöre uygulanır, böylece bir dizüstü bilgisayar ekranı ve bir harici ekranın her biri kendi ölçeğine sahip olabilir.

Paneldeki seçimleriniz fiziksel monitör başına `~/.local/state/omarchy/monitors/settings` içinde kaydedilir, böylece yeniden başlatmadan sonra da kalıcı olur ve monitörü bir sonraki sefer hangi bağlantı noktasına veya dock'a takarsanız takın onu takip eder.

#### Bazı uygulamalar aşırı büyük çıktığında

GTK ve X11 uygulamaları monitör başına ölçeklendirmenin istisnasıdır. Tüm ekranlar için tek bir ölçeği paylaşırlar; bu ölçek `GDK_SCALE` adlı bir ortam değişkeniyle ayarlanır ve siz ekran panelinde bir ölçek seçene kadar başlangıçta 2x bir ekran için çizilirler. Bu yüzden 1080p veya 1440p bir ekranda aşırı büyük çıkabilirler.

Çözümü, panelde o monitör için 1x seçmek, ardından aşırı büyük uygulamaları kapatıp yeniden açmaktır, çünkü değişiklik yalnızca bundan sonra başlatılan uygulamalara ulaşır. (Tüm pencereleri `Ctrl + Alt + Del` ile tek seferde kapatabilirsiniz!)

Bir ölçek seçtiğinizde `GDK_SCALE`, en düşük ölçeğe sahip monitörü takip eder; böylece iki farklı ekranla bu uygulamalar diğerinde aşırı büyük çıkmak yerine daha yoğun olanda biraz küçük çıkar.

### Metni büyütme veya küçültme

Monitör ölçeklendirmesi her şeyin boyutunu değiştirir. Tek istediğiniz daha büyük veya daha küçük _metin_ ise, ekran panelindeki metin boyutu kaydırıcısını veya arkasındaki komutu kullanın:

```
omarchy display text size 14
```

Bu, 9 ile 20 arasında bir piksel boyutu alır ve Omarchy kabuğunu, GTK uygulamalarını ve terminalinizi birlikte taşır, böylece tüm masaüstü orantılı kalır. Nerede olduğunuzu görmek için bağımsız değişkensiz çalıştırın, varsayılana dönmek için de `omarchy display text size reset` çalıştırın. Foot tek geride kalan: yapılandırmasını yeniden yüklemenin bir yolu yok, bu yüzden çalışan terminaller yeni bir tane açana kadar eski boyutlarını korur.

### Parlaklığı kontrol etme

Monitör parlaklığı, parlaklığı artırma/azaltma için ayrılmış işlev tuşlarıyla kontrol edilir. Maksimum veya minimum parlaklığa gitmek için bunlara basarken `Shift` tuşunu basılı tutun. Tuşlar odaklandığınız ekranı kontrol eder, böylece DDC/CI (bir monitörü kablosu üzerinden kontrol etmenin standardı) konuşan harici monitörler de dizüstü bilgisayar ekranıyla aynı şekilde ayarlanır.

### Dizüstü bilgisayar ekranlarını genişletme ve yansıtma

Dizüstü bilgisayarınıza harici bir ekran bağladığınızda ekran otomatik olarak genişletilir. Bunu ekran panelindeki _Extend_ | _Mirror_, Omarchy menüsündeki _Trigger > Hardware_ veya `Super + Ctrl + Alt + Delete` ile bunun yerine yansıtmaya çevirebilirsiniz. Bu, özellikle o harici ekran bir projektörse ve çalışırken bir şey göstermek istiyorsanız faydalıdır.

Genişletirken, dizüstü bilgisayarın kapağını kapatmak dahili ekranı otomatik olarak kapatır, kapağı açmak ise tekrar açar. Bunu Omarchy menüsündeki _Trigger > Hardware_ veya `Super + Ctrl + Delete` kullanarak elle de kontrol edebilirsiniz.

Kapağı kapatmanın ne yapacağı güce ve ekranlara bağlıdır:

| Durum | Kapağı kapatınca |
| --- | --- |
| Prize takılı, harici ekran bağlı | Harici ekran kısa süreliğine ayrılsa bile dizüstü bilgisayar uyanık kalır |
| Prize takılı, harici ekran yok | Dizüstü bilgisayar kilitlenir ama uyumaz |
| Pilde | Dizüstü bilgisayar her zamanki gibi askıya alınır |

### Birden çok ekranı düzenleme

Ekran paneli ekranlarınızı oturdukları yerde çizer: birini diğerinin kenarına sürükleyerek oraya taşıyın; düzen her monitörün diğer ayarlarıyla birlikte kaydedilir.

Panelin kapsamadığı her şey için `~/.config/hypr/monitors.lua` dosyasına `hl.monitor` girişleri ekleyin. Dosya, bir monitörü kapalı tutmak, panelin sunmadığı modlar, 10-bit renk ve değişken yenileme hızı için yorum satırı yapılmış örneklerle gelir ve geri kalanı [Hyprland monitör belgelerinde](https://wiki.hypr.land/Configuring/Basics/Monitors/) bulabilirsiniz. Birden çok ekranın konumlandırılmasında size yardımcı olacak bir TUI isterseniz [Hyprmon](https://github.com/erans/hyprmon/) aracına da göz atabilirsiniz.

Omarchy `monitors.lua` dosyasını asla düzenlemez ve panelde yapılan seçimler, içindeki aynı monitöre yönelik her kuraldan öncelikli olur. Monitörlerinizi tamamen o dosyada ayarlamayı tercih ederseniz, dosyaya `omarchy_monitor_panel_settings = false` ekleyin; panelin değişiklikleri yalnızca Hyprland yeniden yüklenene kadar geçerli olur.

### Ekranlar arasında geçiş

Ok tuşları, düzeninizde ortak bir kenarı paylaşan monitörler arasında çalışır. Yalnızca bir köşede birbirine değen veya aralarında boşluk olan ekranlar komşu değildir, bu yüzden aralarında geçiş için `Ctrl + Alt + Tab` kullanın.

| Kısayol tuşu | Monitörler arasında |
| --- | --- |
| `Super + Arrow` | O yönde pencere kalmadığında odağı o taraftaki monitöre taşır |
| `Super + Shift + Arrow` | O taraftaki monitördeki bir pencereyle yer değiştirir |
| `Super + Alt + Arrow` | Pencereyi o taraftaki monitördeki bir gruba taşır |
| `Super + Shift + Ctrl + Arrow` | Pencereyi o taraftaki monitöre, gösterdiği çalışma alanının üzerine taşır |
| `Super + Shift + Alt + Arrow` | Çalışma alanını o taraftaki monitöre taşır, boşsa numarasını korur |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Düzen ne olursa olsun odağı bir sonraki veya önceki monitöre taşır |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Üzerinde olduğunuz monitörde kalır |

### Her monitördeki çalışma alanları

Her monitörün kendi 1 ile 10 arasındaki çalışma alanları vardır, böylece `Super + 1` her zaman üzerinde olduğunuz monitörün ilk çalışma alanı anlamına gelir.

Bunun geri kalanına yalnızca belirli bir monitör için Hyprland [çalışma alanı kuralları](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) veya pencere kuralları yazarsanız ihtiyacınız olur. Perde arkasında Hyprland çalışma alanlarını hâlâ tüm monitörler arasında numaralandırır: dizüstü bilgisayar ekranınız (veya ilk monitörünüz) 1–10'u, bir sonraki monitör 11–20'yi alır ve bu böyle devam eder; her monitör de her taktığınızda kendi bloğunu korur. Kurallarınızda bu numaraları kullanın, böylece çalışma alanı 12, ikinci monitörünüzün ikinci çalışma alanıdır. `~/.local/state/omarchy/monitors/workspaces`, hangi monitörün hangi bloğa sahip olduğunu listeler.

### Apple ekranlar

Bir Apple ekran kullanıyorsanız, normal klavye parlaklık tuşları da ona odaklandığınızda otomatik olarak çalışır. Bu, `asdcontrol` komutu aracılığıyla yapılır.

Intel makinelerde Apple ekranlara normal bir Thunderbolt kablosuyla bağlanın. Thunderbolt olmayan diğer makinelerde, çalışması için genellikle bir [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N) kullanmanız gerekir. O kablo, aynı zamanda bir Studio Display'in hoparlörlerinin ve web kamerasının güvenilir şekilde çalışmasını sağlayan şeydir.

Bir Apple 6K XDR ekran kullanıyorsanız, `hyprctl monitors` listenizde hayalet bir ekran görebilirsiniz. Bunu `~/.config/hypr/monitors.lua` içinde `hl.monitor({ output = "DP-2", disabled = true })` gibi bir şeyle kapatabilirsiniz.

### Hangi monitörü satın almalı

Omarchy, 2x yeteneğine sahip retina sınıfı bir ekranda en iyi hâlindedir. O güzel, keskin programcı yazı tiplerini elde etmek için ihtiyacınız olan şey budur ve neredeyse tüm yeni yüksek çözünürlüklü ekranlı premium dizüstü bilgisayarların optimize edildiği şey de budur. Masaüstünde bu, 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) veya 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) anlamına gelir.
