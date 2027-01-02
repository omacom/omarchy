# Monitörler

Ekranlarınızla ilgili neredeyse her şey tek bir yerde ayarlanır: üst çubuktaki ekran paneli; bunu ekran simgesine tıklayarak veya `Super + Ctrl + D` tuşlarına basarak açarsınız. Her monitörün ölçeğini, parlaklığını, çözünürlüğünü, yenileme hızını, döndürmesini ve konumunu, ayrıca tüm masaüstü için metin boyutunu ayarlar. Bu bölüm paneli, onunla birlikte gelen kısayol tuşlarını ve panelin ulaşamadığı birkaç şey için yapılandırma dosyasını kapsar.

![Metin boyutu kaydırıcısı, 1x ile 4x arasında ölçek düğmeleri ve iki monitörün yerleşimini içeren ekran paneli](images/monitors-display-panel.webp)

### Ölçeklendirme

Ölçek, her şeyin ne kadar büyük çizildiğidir. Omarchy, Hyprland'ın her monitör için bir ölçek seçmesine izin verir, böylece düşük yoğunluklu bir ekran 2x'e zorlanmaz. Seçim zevkinize uygun değilse, örneğin 27" veya 32" 4K'da, değiştirin:

- Ekran panelinde bir ölçek seçin (`Super + Ctrl + D`), veya
- `Super + /` ile daha yükseğe ve `Super + Alt + /` ile daha düşüğe giderek başlıca ölçekler (1x, 1.25x, 1.5x, 2x, 3x, 4x) arasında adım adım ilerleyin.

Her iki durumda da değişiklik yalnızca odaklandığınız monitöre uygulanır, böylece bir dizüstü bilgisayar ekranı ve harici bir ekranın her birinin kendi ölçeği olabilir.

Paneldeki seçimleriniz `~/.local/state/omarchy/monitors/settings` içinde fiziksel monitör başına kaydedilir, böylece yeniden başlatmadan sonra da kalır ve monitörü bir sonraki takıldığı bağlantı noktasına veya dock'a kadar takip eder.

#### Bazı uygulamalar aşırı büyük çıktığında

GTK ve X11 uygulamaları tüm ekranlar için tek bir ölçek paylaşır. Omarchy, ekran panelini açmadan önce bile, bağlı en düşük monitör ölçeğinden tam sayıya yuvarlayarak `GDK_SCALE` değerini ayarlar. İki farklı ekranda bu uygulamalar daha yoğun olanda biraz küçük görünebilir.

Otomatik ölçek ekranınız için yanlışsa panelde bir ölçek seçin ve yanlış görünen uygulamaları yeniden başlatın. Başlatıcıdan açılan uygulamalar hâlâ önceki ölçeği kullanıyorsa oturumu kapatıp tekrar açın. Ayrıca `~/.config/hypr/monitors.lua` içinde `hl.env("GDK_SCALE", "1")` gibi bir satırla da `GDK_SCALE` ayarlayabilirsiniz. Bağlı bir monitör için panelde kaydedilmiş bir ölçek önceliklidir.

### Metni büyütme veya küçültme

Monitör ölçeklendirmesi her şeyin boyutunu değiştirir. Tek istediğiniz daha büyük veya daha küçük _metin_ ise ekran panelindeki metin boyutu kaydırıcısını veya arkasındaki komutu kullanın:

```
omarchy display text size 14
```

Bu, 9 ile 20 arasında bir piksel boyutu alır ve Omarchy kabuğunu, GTK uygulamalarını ve terminalinizi birlikte hareket ettirir, böylece tüm masaüstü orantılı kalır. Nerede olduğunuzu görmek için argümansız çalıştırın ve varsayılana dönmek için `omarchy display text size reset` çalıştırın. Foot tek geride kalan: yapılandırmasını yeniden yüklemenin bir yolu yok, bu yüzden çalışan terminaller yeni bir tane açana kadar eski boyutlarını korur.

### Parlaklığı kontrol etme

Monitör parlaklığı, parlaklığı artırma/azaltma için ayrılmış işlev tuşlarıyla kontrol edilir. Maksimum veya minimum parlaklığa gitmek için bunlara basarken `Shift` tuşunu basılı tutun. Tuşlar odaklandığınız ekranı kontrol eder, böylece harici monitörler dizüstü bilgisayar ekranıyla aynı şekilde ayarlanır; ya monitörün sunduğu bir kernel arka ışığı yoluyla ya da DDC/CI üzerinden (bir monitörü kablosu üzerinden kontrol etmenin standardı).

### Dizüstü bilgisayar ekranlarını genişletme ve yansıtma

Dizüstü bilgisayarınıza harici bir ekran bağladığınızda ekran otomatik olarak genişletilir. Bunu bunun yerine yansıtmaya, ekran panelindeki _Extend_ | _Mirror_ ile, Omarchy menüsündeki _Trigger > Hardware_ ile veya `Super + Ctrl + Alt + Delete` ile değiştirebilirsiniz. Bu, özellikle o harici ekran bir projektörse ve siz çalışırken bir şey göstermek istiyorsanız faydalıdır.

Genişletirken kapağı kapatmak dahili ekranı otomatik olarak kapatır ve kapağı açmak tekrar açar. Bunu Omarchy menüsündeki _Trigger > Hardware_ veya `Super + Ctrl + Delete` kullanarak elle de kontrol edebilirsiniz.

Kapağı kapatmanın ne yaptığı güç ve ekranlara bağlıdır:

| Durum | Kapağı kapatmak |
| --- | --- |
| Şebekeye bağlı, harici ekran takılı | Harici ekran kısa süreliğine bağlantısını kesse bile dizüstü bilgisayar uyanık kalır |
| Şebekeye bağlı, harici ekran yok | Dizüstü bilgisayar kilitlenir ama uyumaz |
| Pil üzerinde | Dizüstü bilgisayar her zamanki gibi askıya alınır |

### Birden çok ekranı düzenleme

Ekran paneli ekranlarınızı oturdukları yerde çizer: birini diğerinin kenarına sürükleyerek oraya taşıyın; düzenleme, her monitörün diğer ayarlarıyla birlikte kaydedilir.

Panelin kapsamadığı her şey için `~/.config/hypr/monitors.lua` dosyasına `hl.monitor` girdileri ekleyin. Dosya, bir monitörü kapalı tutmak, panelin sunmadığı modlar, 10-bit renk ve değişken yenileme hızı için yorum satırı yapılmış örneklerle birlikte gelir ve gerisi [Hyprland monitör belgelerinde](https://wiki.hypr.land/Configuring/Basics/Monitors/) vardır. Birden çok ekranın konumlandırılmasında size yardımcı olacak bir TUI isterseniz [Hyprmon](https://github.com/erans/hyprmon/)'a da göz atabilirsiniz.

Omarchy `monitors.lua` dosyasını asla düzenlemez ve panelde yapılan seçimler, içindeki aynı monitöre yönelik her kuraldan önceliklidir. Monitörlerinizi tamamen o dosyada ayarlamayı tercih ederseniz içine `omarchy_monitor_panel_settings = false` ekleyin; panelin değişiklikleri yalnızca Hyprland yeniden yüklenene kadar geçerli olur.

### Ekranlar arasında gezinme

Ok tuşları, düzeninizde bir kenarı paylaşan monitörler arasında çalışır. Yalnızca bir köşede temas eden veya aralarında boşluk olan ekranlar komşu değildir, bu yüzden aralarında gezinmek için `Ctrl + Alt + Tab` kullanın.

| Kısayol tuşu | Monitörler arasında |
| --- | --- |
| `Super + Arrow` | O yönde artık pencere kalmadığında odağı o taraftaki monitöre taşır |
| `Super + Shift + Arrow` | O taraftaki monitördeki bir pencereyle yer değiştirir |
| `Super + Alt + Arrow` | Pencereyi o taraftaki monitördeki bir gruba taşır |
| `Super + Shift + Ctrl + Arrow` | Pencereyi o taraftaki monitöre, gösterdiği çalışma alanının üzerine taşır |
| `Super + Shift + Alt + Arrow` | Çalışma alanını o taraftaki monitöre taşır, boşsa numarasını korur |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Düzen ne olursa olsun odağı bir sonraki veya önceki monitöre taşır |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Üzerinde olduğunuz monitörde kalır |

### Her monitördeki çalışma alanları

Her monitörün kendine ait 1'den 10'a kadar çalışma alanları vardır, bu yüzden `Super + 1` her zaman üzerinde olduğunuz monitörün ilk çalışma alanı anlamına gelir.

Bunun geri kalanına yalnızca belirli bir monitör için Hyprland [çalışma alanı kuralları](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) veya pencere kuralları yazarsanız ihtiyacınız olur. Arka planda Hyprland çalışma alanlarını hâlâ tüm monitörler arasında numaralandırır: dizüstü bilgisayar ekranınız (veya ilk monitörünüz) 1–10'u, bir sonraki monitör 11–20'yi alır ve bu böyle devam eder; her monitör, her taktığınızda kendi bloğunu korur. Bu numaraları kurallarınızda kullanın; böylece çalışma alanı 12, ikinci monitörünüzün ikinci çalışma alanıdır. `~/.local/state/omarchy/monitors/workspaces`, her monitörün hangi bloğa sahip olduğunu listeler.

### Apple ekranlar

Bir Apple ekran kullanıyorsanız, üzerinde odaklandığınızda normal klavye parlaklık tuşları da otomatik olarak çalışır. Bu, ekran bir tane sunduğunda kernel arka ışığı yoluyla, aksi takdirde `asdcontrol` komutu yoluyla yapılır.

Intel makinelerde Apple ekranlara normal bir Thunderbolt kablosuyla bağlanın. Thunderbolt olmayan diğer makinelerde, çalışması için genellikle bir [DP + USB-A -> USB-C kablosu](https://www.amazon.com/dp/B0BNX7MS6N) kullanmanız gerekir. Bir Studio Display'in hoparlörlerinin ve web kamerasının güvenilir şekilde çalışmasını sağlayan da o kablodur.

Bir Apple 6K XDR ekran kullanıyorsanız, `hyprctl monitors` listenizde hayalet bir ekran görebilirsiniz. Bunu `~/.config/hypr/monitors.lua` içinde `hl.monitor({ output = "DP-2", disabled = true })` gibi bir şeyle kapatabilirsiniz.

### Hangi monitörü almalı

Omarchy en iyi hâlini 2x özellikli retina sınıfı bir ekranda gösterir. O güzel, keskin programcı yazı tiplerini elde etmek için ihtiyacınız olan şey budur ve yüksek çözünürlüklü ekranlara sahip neredeyse tüm yeni premium dizüstü bilgisayarların optimize edildiği şey de budur. Masaüstünde bu, 27" 5K bir [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) veya 32" 6K bir [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) anlamına gelir.
