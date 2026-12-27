# Monitörler

Ekranlarınızla ilgili hemen her şey tek bir yerde ayarlanır: tıklayarak ya da `Super + Ctrl + D` tuşlarına basarak açtığınız, üst bardaki ekran paneli. Her monitörün ölçeğini, parlaklığını, çözünürlüğünü, yenileme hızını, döndürmesini ve konumunu, ayrıca tüm masaüstünün metin boyutunu ayarlar. Bu bölüm paneli, onunla birlikte kullanılan kısayol tuşlarını ve panelin ulaşamadığı birkaç şey için yapılandırma dosyasını kapsar.

![Metin boyutu kaydırıcısı, 1x'ten 4x'e ölçek düğmeleri ve iki monitörün yerleşimiyle ekran paneli](images/monitors-display-panel.webp)

### Ölçeklendirme

Ölçek, her şeyin ne kadar büyük çizildiğidir. Omarchy, Hyprland'in her monitör için bir ölçek seçmesine izin verir, böylece daha düşük yoğunluklu bir ekran 2x'e zorlanmaz. Örneğin 27" ya da 32" 4K'de seçim zevkinize uymazsa, bunu değiştirin:

- Ekran panelinde (`Super + Ctrl + D`) bir ölçek seçin, ya da
- Daha yükseğe çıkmak için `Super + /` ve daha düşüğe inmek için `Super + Alt + /` ile başlıca ölçekler (1x, 1.25x, 1.5x, 2x, 3x, 4x) arasında adım adım ilerleyin.

Her iki durumda da değişiklik yalnızca odaklandığınız monitöre uygulanır, böylece dizüstü bilgisayar ekranı ve harici ekranın her birinin kendi ölçeği olabilir.

Paneldeki seçimleriniz fiziksel monitör başına `~/.local/state/omarchy/monitors/settings` içinde kaydedilir, böylece yeniden başlatmanın ardından da kalıcı olur ve monitörü bir sonraki sefer hangi bağlantı noktasına ya da hangi dock'a takılırsa takılsın, onu takip eder.

#### Bazı uygulamalar çok büyük çıktığında

GTK ve X11 uygulamaları monitör başına ölçeklendirmenin istisnasıdır. Tüm ekranlar için `GDK_SCALE` adlı bir ortam değişkeni tarafından belirlenen tek bir ölçeği paylaşırlar ve siz ekran panelinde bir ölçek seçene kadar 2x bir ekran için çizilmiş olarak başlarlar. Bu yüzden 1080p ya da 1440p bir ekranda çok büyük çıkabilirler.

Çözümü, panelde o monitör için 1x'i seçmek, ardından çok büyük çıkan uygulamaları kapatıp yeniden açmaktır, çünkü değişiklik yalnızca bundan sonra başlatılan uygulamalara ulaşır. (Tüm pencereleri `Ctrl + Alt + Del` ile bir kerede kapatabilirsiniz!)

Bir ölçek seçtiğinizde, `GDK_SCALE` en düşük ölçeğe sahip monitörü izler, bu yüzden iki farklı ekranda bu uygulamalar diğerinde çok büyük çıkmak yerine daha yoğun olanda biraz küçük çıkar.

### Metni büyütmek ya da küçültmek

Monitör ölçeklendirmesi her şeyin boyutunu değiştirir. İstediğiniz tek şey daha büyük ya da daha küçük _metin_ ise, ekran panelindeki metin boyutu kaydırıcısını ya da arkasındaki komutu kullanın:

```
omarchy display text size 14
```

Bu, 9 ile 20 arasında bir piksel boyutu alır ve Omarchy kabuğunu, GTK uygulamalarını ve terminalinizi birlikte hareket ettirir, böylece tüm masaüstü orantılı kalır. Nerede olduğunuzu görmek için bağımsız değişkensiz çalıştırın, varsayılana dönmek için `omarchy display text size reset` komutunu kullanın. Foot tek geri kalandır: yapılandırmasını yeniden yüklemenin bir yolu yoktur, bu yüzden çalışan terminaller siz yenisini açana kadar eski boyutlarını korur.

### Parlaklığı denetlemek

Monitör parlaklığı, parlaklığı artırmak/azaltmak için ayrılmış işlev tuşlarıyla denetlenir. Maksimum ya da minimum parlaklığa gitmek için basarken `Shift` tuşunu basılı tutun. Tuşlar odaklandığınız ekranı denetler, böylece harici monitörler de dizüstü bilgisayar ekranıyla aynı şekilde ayarlanır; ya monitörün sunduğu bir çekirdek arka ışığı yoluyla ya da DDC/CI (bir monitörü kablosu üzerinden denetlemek için kullanılan standart) üzerinden.

### Dizüstü bilgisayar ekranlarını genişletmek ve yansıtmak

Dizüstü bilgisayarınıza harici bir ekran bağladığınızda, ekran otomatik olarak genişletilir. Bunu ekran panelinde, Omarchy menüsünde _Trigger > Hardware_ ile ya da `Super + Ctrl + Alt + Delete` ile _Extend_ | _Mirror_ üzerinden bunun yerine yansıtmaya çevirebilirsiniz. Bu, özellikle o harici ekran bir projektörse ve çalışırken bir şey göstermek istiyorsanız faydalıdır.

Genişletirken, dizüstü bilgisayarın kapağını kapatmak dahili ekranı otomatik olarak kapatır ve kapağı açmak onu yeniden açar. Bunu Omarchy menüsünde _Trigger > Hardware_ kullanarak ya da `Super + Ctrl + Delete` ile elle de denetleyebilirsiniz.

Kapağı kapatmanın ne yapacağı güce ve ekranlara bağlıdır:

| Durum | Kapağı kapatınca |
| --- | --- |
| Prize takılı, harici ekran bağlı | Harici ekran kısa süreliğine bağlantısını kesse bile dizüstü bilgisayar uyanık kalır |
| Prize takılı, harici ekran yok | Dizüstü bilgisayar kilitlenir ama uyku moduna geçmez |
| Pilde | Dizüstü bilgisayar her zamanki gibi askıya alınır |

### Birden çok ekranı düzenlemek

Ekran paneli ekranlarınızı oturdukları yerde çizer: birini diğerinin yanına sürükleyerek oraya taşıyın; yerleşim her monitörün diğer ayarlarıyla birlikte kaydedilir.

Panelin kapsamadığı her şey için, `~/.config/hypr/monitors.lua` dosyasına `hl.monitor` girdileri ekleyin. Dosya, bir monitörü kapalı tutmak, panelin sunmadığı modlar, 10-bit renk ve değişken yenileme hızı için yorum satırı yapılmış örneklerle birlikte gelir ve [Hyprland monitör belgeleri](https://wiki.hypr.land/Configuring/Basics/Monitors/) geri kalanını içerir. Birden çok ekranın konumlandırılmasında size yardımcı olacak bir TUI isterseniz [Hyprmon](https://github.com/erans/hyprmon/) projesine de göz atabilirsiniz.

Omarchy `monitors.lua` dosyasını asla düzenlemez ve panelde yapılan seçimler, içindeki aynı monitör için olan herhangi bir kuraldan önceliklidir. Monitörlerinizi tamamen o dosyada ayarlamayı tercih ederseniz, dosyaya `omarchy_monitor_panel_settings = false` ekleyin; panelin değişiklikleri yalnızca Hyprland yeniden yüklenene kadar sürer.

### Ekranlar arasında geçiş yapmak

Ok tuşları, yerleşiminizde bir kenarı paylaşan monitörler arasında çalışır. Yalnızca bir köşede dokunan ya da arasında boşluk olan ekranlar komşu değildir, bu yüzden aralarında geçiş yapmak için `Ctrl + Alt + Tab` kullanın.

| Kısayol tuşu | Monitörler arası |
| --- | --- |
| `Super + Arrow` | O yönde artık pencere kalmadığında odağı o taraftaki monitöre taşır |
| `Super + Shift + Arrow` | O taraftaki monitördeki bir pencereyle yer değiştirir |
| `Super + Alt + Arrow` | Pencereyi o taraftaki monitördeki bir gruba taşır |
| `Super + Shift + Ctrl + Arrow` | Pencereyi o taraftaki monitöre, onun gösterdiği çalışma alanına taşır |
| `Super + Shift + Alt + Arrow` | Çalışma alanını o taraftaki monitöre taşır, boşsa numarasını korur |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Yerleşim ne olursa olsun odağı sonraki ya da önceki monitöre taşır |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Üzerinde olduğunuz monitörde kalır |

### Her monitördeki çalışma alanları

Her monitörün kendine ait 1'den 10'a kadar çalışma alanları vardır, bu yüzden `Super + 1` her zaman üzerinde olduğunuz monitörün ilk çalışma alanı anlamına gelir.

Bunun geri kalanına yalnızca belirli bir monitör için Hyprland [çalışma alanı kuralları](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) ya da pencere kuralları yazarsanız ihtiyacınız olur. Sahne arkasında Hyprland, çalışma alanlarını hâlâ tüm monitörler arasında numaralandırır: dizüstü bilgisayar ekranınız (ya da ilk monitörünüz) 1–10'u, sonraki monitör 11–20'yi alır ve bu böyle devam eder; her monitör her taktığınızda kendi bloğunu korur. Kurallarınızda o numaraları kullanın, böylece 12 numaralı çalışma alanı ikinci monitörünüzün ikinci çalışma alanı olur. `~/.local/state/omarchy/monitors/workspaces` hangi bloğun hangi monitöre ait olduğunu listeler.

### Apple ekranları

Bir Apple ekranı kullanıyorsanız, normal klavye parlaklık tuşları o ekrana odaklandığınızda da otomatik olarak çalışır. Bu, ekran arka ışık sunduğunda çekirdek arka ışığı yoluyla, aksi halde `asdcontrol` komutu yoluyla yapılır.

Intel makinelerde, Apple ekranlara normal bir Thunderbolt kablosuyla bağlanın. Thunderbolt olmayan diğer makinelerde, çalışmasını sağlamak için genellikle bir [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N) kullanmanız gerekir. O kablo aynı zamanda bir Studio Display'in hoparlörlerinin ve web kamerasının güvenilir şekilde çalışmasını sağlayan şeydir.

Bir Apple 6K XDR ekranı kullanıyorsanız, `hyprctl monitors` listenizde hayalet bir ekran görebilirsiniz. Bunu `~/.config/hypr/monitors.lua` içinde `hl.monitor({ output = "DP-2", disabled = true })` gibi bir şeyle kapatabilirsiniz.

### Hangi monitörü almalı

Omarchy, 2x kapasiteli retina sınıfı bir ekranda en iyi hâlindedir. O güzel, keskin programcı fontlarını elde etmek için ihtiyacınız olan şey budur ve neredeyse tüm yeni yüksek çözünürlüklü ekranlı premium dizüstü bilgisayarların optimize edildiği şey de budur. Masaüstünde bu, 27" 5K bir [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) ya da 32" 6K bir [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) anlamına gelir.
