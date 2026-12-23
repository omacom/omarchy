# Monitörler

Ekranlarınızla ilgili neredeyse her şey tek bir yerden ayarlanır: üst çubuktaki ekran paneli; bu paneli ekran simgesine tıklayarak ya da `Super + Ctrl + D` tuşlarına basarak açarsınız. Panel, her monitörün ölçeğini, parlaklığını, çözünürlüğünü, yenileme hızını, dönüşünü ve konumunu, ayrıca tüm masaüstü için metin boyutunu ayarlar. Bu bölüm paneli, onunla birlikte gelen kısayol tuşlarını ve panelin ulaşamadığı birkaç şey için yapılandırma dosyasını kapsar.

![Metin boyutu kaydırıcısı, 1x ile 4x arasında ölçek düğmeleri ve iki monitörden oluşan bir düzen içeren ekran paneli](images/monitors-display-panel.webp)

### Ölçeklendirme

Ölçek, her şeyin ne kadar büyük çizildiğidir. Omarchy, Hyprland'in her monitör için bir ölçek seçmesine izin verir, böylece daha düşük yoğunluklu bir ekran 2x'e zorlanmaz. Bu seçim zevkinize uymazsa, örneğin 27" ya da 32" 4K bir ekranda, şöyle değiştirin:

- Ekran panelinde (`Super + Ctrl + D`) bir ölçek seçin ya da
- `Super + /` ile daha yükseğe ve `Super + Alt + /` ile daha düşüğe giderek başlıca ölçekler (1x, 1.25x, 1.6x, 2x, 3x, 4x) arasında adım adım ilerleyin.

Her iki durumda da değişiklik yalnızca odaklandığınız monitöre uygulanır, böylece bir dizüstü bilgisayar ekranı ve harici bir ekranın her birinin kendi ölçeği olabilir.

Paneldeki seçimleriniz `~/.local/state/omarchy/monitors/settings` içinde fiziksel monitör başına kaydedilir, böylece yeniden başlatmadan sonra da kalıcı olur ve monitörü bir sonraki sefer hangi bağlantı noktasına ya da dock'a takarsanız takın onunla birlikte gider.

#### Bazı uygulamalar aşırı büyük çıktığında

GTK ve X11 uygulamaları, monitör başına ölçeklendirmenin istisnasıdır. Tüm ekranlar için tek bir ölçek paylaşırlar; bu ölçek `GDK_SCALE` adlı bir ortam değişkeniyle ayarlanır ve siz ekran panelinde bir ölçek seçene kadar 2x bir ekran için çizilmiş olarak başlarlar. Bu yüzden 1080p ya da 1440p bir ekranda aşırı büyük çıkabilirler.

Çözüm, panelde o monitör için 1x seçmek, ardından aşırı büyük uygulamaları kapatıp yeniden açmaktır, çünkü değişiklik yalnızca bundan sonra başlatılan uygulamalara ulaşır. (Tüm pencereleri `Ctrl + Alt + Del` ile bir kerede kapatabilirsiniz!)

Bir ölçek seçtiğinizde, `GDK_SCALE` en düşük ölçeğe sahip monitörü izler; bu yüzden iki farklı ekranda bu uygulamalar diğerinde aşırı büyük çıkmak yerine daha yoğun olanda biraz küçük çıkar.

### Metni büyütme ya da küçültme

Monitör ölçeklendirmesi her şeyin boyutunu değiştirir. Tek istediğiniz daha büyük ya da daha küçük _metin_ ise, ekran panelindeki metin boyutu kaydırıcısını ya da arkasındaki komutu kullanın:

```
omarchy display text size 14
```

Bu, 9 ile 20 arasında bir piksel boyutu alır ve Omarchy kabuğunu, GTK uygulamalarını ve terminalinizi birlikte hareket ettirir, böylece tüm masaüstü orantılı kalır. Nerede olduğunuzu görmek için argümansız çalıştırın, varsayılana dönmek için `omarchy display text size reset` çalıştırın. Foot tek geride kalan: yapılandırmasını yeniden yüklemenin bir yolu yok, bu yüzden çalışan terminaller yeni bir tane açana kadar eski boyutlarını korur.

### Parlaklığı kontrol etme

Monitör parlaklığı, parlaklığı artırma/azaltma için ayrılmış işlev tuşlarıyla kontrol edilir. Maksimum ya da minimum parlaklığa gitmek için bunlara basarken `Shift` tuşunu basılı tutun. Tuşlar odaklandığınız ekranı kontrol eder, bu yüzden harici monitörler dizüstü bilgisayar ekranıyla aynı şekilde ayarlanır; ya monitörün sunduğu bir çekirdek arka ışığı üzerinden ya da DDC/CI (bir monitörü kablosu üzerinden kontrol etme standardı) üzerinden.

### Dizüstü bilgisayar ekranlarını genişletme ve yansıtma

Dizüstü bilgisayarınıza harici bir ekran bağladığınızda, ekran otomatik olarak genişletilir. Bunu ekran panelindeki _Genişlet_ | _Yansıt_ ile, Omarchy menüsündeki _Tetikleyici > Donanım_ ile ya da `Super + Ctrl + Alt + Delete` ile bunun yerine yansıtmaya değiştirebilirsiniz. Bu, özellikle o harici ekran bir projektörse ve çalışırken bir şey göstermek istiyorsanız faydalıdır.

Genişletirken, dizüstü bilgisayarın kapağını kapatmak dahili ekranı otomatik olarak kapatır ve kapağı açmak onu yeniden açar. Bunu Omarchy menüsündeki _Tetikleyici > Donanım_ ile ya da `Super + Ctrl + Delete` ile elle de kontrol edebilirsiniz.

Kapağı kapatmanın ne yapacağı güce ve ekranlara bağlıdır:

| Durum | Kapağı kapatmak |
| --- | --- |
| Prize takılı, harici ekran bağlı | Harici ekran kısa süreliğine bağlantısı kopsa bile dizüstü bilgisayar uyanık kalır |
| Prize takılı, harici ekran yok | Dizüstü bilgisayar kilitlenir ama uyumaz |
| Pil üzerinde | Dizüstü bilgisayar her zamanki gibi askıya alınır |

### Birden çok ekranı düzenleme

Ekran paneli ekranlarınızı oturdukları yerde çizer: birini diğerinin kenarına sürükleyin, o da oraya taşınır ve düzen, her monitörün diğer ayarlarıyla birlikte kaydedilir.

Panelin kapsamadığı her şey için `~/.config/hypr/monitors.lua` dosyasına `hl.monitor` girdileri ekleyin. Dosya, bir monitörü kapalı tutmak, panelin sunmadığı modlar, 10-bit renk ve değişken yenileme hızı için yorum satırı yapılmış örneklerle gelir ve [Hyprland monitör belgeleri](https://wiki.hypr.land/Configuring/Basics/Monitors/) geri kalanını içerir. Birden çok ekranın konumlandırılmasında size yardımcı olacak bir TUI isterseniz [Hyprmon](https://github.com/erans/hyprmon/) aracına da göz atabilirsiniz.

Omarchy, `monitors.lua` dosyasını asla düzenlemez ve panelde yapılan seçimler, aynı monitör için oradaki herhangi bir kuraldan önceliklidir. Monitörlerinizi tamamen o dosyada ayarlamayı tercih ederseniz, dosyaya `omarchy_monitor_panel_settings = false` ekleyin; panelin değişiklikleri yalnızca Hyprland yeniden yüklenene kadar geçerli olur.

### Ekranlar arasında hareket etme

Ok tuşları, düzeninizde bir kenarı paylaşan monitörler arasında çalışır. Yalnızca bir köşede birbirine değen ya da aralarında boşluk olan ekranlar komşu değildir, bu yüzden aralarında geçiş yapmak için `Ctrl + Alt + Tab` tuşlarını kullanın.

| Kısayol tuşu | Monitörler arasında |
| --- | --- |
| `Super + Arrow` | O yönde artık pencere kalmadığında odağı o taraftaki monitöre taşır |
| `Super + Shift + Arrow` | O taraftaki monitördeki bir pencereyle yer değiştirir |
| `Super + Alt + Arrow` | Pencereyi o taraftaki monitördeki bir gruba taşır |
| `Super + Shift + Ctrl + Arrow` | Pencereyi o taraftaki monitöre, onun gösterdiği çalışma alanına taşır |
| `Super + Shift + Alt + Arrow` | Çalışma alanını o taraftaki monitöre taşır, boşsa numarasını korur |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Düzen ne olursa olsun odağı sonraki ya da önceki monitöre taşır |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Üzerinde olduğunuz monitörde kalır |

### Her monitördeki çalışma alanları

Her monitörün kendi 1 ile 10 arasındaki çalışma alanları vardır, bu yüzden `Super + 1` her zaman üzerinde olduğunuz monitörün ilk çalışma alanı anlamına gelir.

Bunun geri kalanına yalnızca belirli bir monitör için Hyprland [çalışma alanı kuralları](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) ya da pencere kuralları yazarsanız ihtiyacınız olur. Perde arkasında, Hyprland çalışma alanlarını hâlâ tüm monitörler arasında numaralandırır: dizüstü bilgisayar ekranınız (ya da ilk monitörünüz) 1–10, sonraki monitör 11–20 alır ve bu böyle devam eder; her monitör, her taktığınızda kendi bloğunu korur. Kurallarınızda bu numaraları kullanın, böylece çalışma alanı 12, ikinci monitörünüzün ikinci çalışma alanıdır. `~/.local/state/omarchy/monitors/workspaces` hangi bloğun hangi monitöre ait olduğunu listeler.

### Apple ekranları

Bir Apple ekranı kullanıyorsanız, normal klavye parlaklık tuşları da ona odaklandığınızda otomatik olarak çalışır. Bu, ekran bir tane sunduğunda çekirdek arka ışığı üzerinden, aksi halde `asdcontrol` komutu üzerinden yapılır.

Intel makinelerde, Apple ekranlarına normal bir Thunderbolt kablosuyla bağlanın. Thunderbolt olmayan diğer makinelerde, çalışmasını sağlamak için genellikle bir [DP + USB-A -> USB-C kablosu](https://www.amazon.com/dp/B0BNX7MS6N) kullanmanız gerekir. Bu kablo aynı zamanda bir Studio Display'in hoparlörlerinin ve web kamerasının güvenilir şekilde çalışmasını sağlayan şeydir.

Bir Apple 6K XDR ekran kullanıyorsanız, `hyprctl monitors` listenizde hayalet bir ekran görebilirsiniz. Bunu `~/.config/hypr/monitors.lua` içinde `hl.monitor({ output = "DP-2", disabled = true })` gibi bir şeyle kapatabilirsiniz.

### Hangi monitörü satın almalı

Omarchy, 2x özellikli retina sınıfı bir ekranda en iyi hâlindedir. O güzel, keskin programcı yazı tiplerini elde etmek için ihtiyacınız olan şey budur ve neredeyse tüm yeni yüksek çözünürlüklü ekranlı premium dizüstü bilgisayarların optimize edildiği şey de budur. Masaüstünde bu, 27" 5K bir [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) ya da 32" 6K bir [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) anlamına gelir.
