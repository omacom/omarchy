# Monitörler

Omarchy en iyi hâlini 2x kapasiteli retina sınıfı bir ekranda gösterir. Güzel, net programcı fontları için ihtiyacınız olan şey budur. Neredeyse tüm yeni, yüksek çözünürlüklü ekranlı premium dizüstüler bunun için optimize edilmiştir. 27" 5K bir [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) veya 32" 6K bir [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) üzerinde çalıştırmak isteyeceğiniz şey budur.

Omarchy, Hyprland'ın her monitör için bir ölçek seçmesine izin verir, böylece daha düşük yoğunluklu bir ekran 2x'e zorlanmaz. Seçim zevkinize uymazsa, diyelim 27" veya 32" 4K'da, üst çubuktaki ekran panelinden (`Super + Ctrl + D`) kesirli bir ölçek seçin ya da `~/.config/hypr/monitors.lua` dosyasını açıp o kombinasyon için önerilene geçerek her monitör için varsayılanı ayarlayın:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

GTK ve X11 uygulamaları istisnadır: siz ekran panelinde bir ölçek seçene kadar 2x bir ekran için çizilmiş olarak başlarlar. 1080p veya 1440p bir ekran kullanıyorsanız ve bunlar aşırı büyük çıkıyorsa, panelde 1x'i seçin ya da kendiniz ayarlayın:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

`GDK_SCALE` değişiklikleri, değişiklikten sonra başlatılan uygulamalar için geçerlidir (ve GTK yalnızca tam sayıları dikkate alır, bu yüzden onu monitör ölçeğinizin en yakın tam sayısında tutun). Bu yüzden değişiklikten sonra aşırı büyük olan pencereleri kapattığınızdan emin olun (ya da tüm pencereleri `Ctrl + Alt + Del` ile kapatın!).

Ayrıca başlıca monitör ölçekleme oranları (1x, 1.25x, 1.6x, 2x, 3x, 4x) arasında daha yükseğe gitmek için `Super + /` ve daha düşüğe gitmek için `Super + Alt + /` kullanarak hızla geçiş yapabilir ya da üst çubuktaki ekran panelinden birini seçebilirsiniz. Bunlar yalnızca odaklandığınız monitörü değiştirir, böylece bir dizüstü ekranı ve harici bir ekranın her birinin kendi ölçeği olabilir. Panel ayrıca her monitörün parlaklığını, çözünürlüğünü, yenileme hızını ve dönüşünü ayarlar ve aşağıda anlatılan metin boyutu kaydırıcısına sahiptir. Seçimleriniz o fiziksel monitör için `~/.local/state/omarchy/monitors/settings` içinde kaydedilir, böylece yeniden başlatmadan sonra da kalır ve monitörü bir sonraki sefer hangi bağlantı noktasına veya dock'a takarsanız takın onu takip eder. Bunlar, Omarchy'nin asla düzenlemediği `~/.config/hypr/monitors.lua` içindeki aynı monitöre ait herhangi bir kuraldan öncelikli olarak geçerlidir. Monitörlerinizi tamamen o dosyada ayarlamayı tercih ederseniz, içine `omarchy_monitor_panel_settings = false` ekleyin ve panelin değişiklikleri yalnızca Hyprland yeniden yüklenene kadar geçerli olur. `GDK_SCALE` tüm ekranlar için tek bir değer olduğundan, seçilen bir ölçek onu en düşük ölçeğe sahip monitörden ayarlar, böylece X11 uygulamaları diğer ekranda aşırı büyük çıkmak yerine daha yoğun ekranda biraz küçük çıkar.

### Metni büyütme veya küçültme

Monitör ölçeklemesi her şeyin boyutunu değiştirir. Tek istediğiniz daha büyük veya daha küçük _metin_ ise, bunun için tek bir ayar var:

```
omarchy display text size 14
```

Bu, 9 ile 20 arasında bir piksel boyutu alır ve Omarchy kabuğunu, GTK uygulamalarını ve terminalinizi birlikte hareket ettirir, böylece tüm masaüstü orantılı kalır. Nerede olduğunuzu görmek için argümansız çalıştırın ve varsayılana dönmek için `omarchy display text size reset` kullanın. Foot tek geride kalandır: yapılandırmasını yeniden yüklemenin bir yolu yoktur, bu yüzden çalışan terminaller yeni bir tane açana kadar eski boyutlarını korur.

### Dizüstü ekranlarını genişletme ve yansıtma

Dizüstünüze harici bir ekran bağladığınızda, ekran otomatik olarak genişletilir. Ancak bunu üst çubuktaki ekran panelindeki _Extend_ | _Mirror_, Omarchy menüsündeki _Trigger > Hardware_ veya `Super + Ctrl + Alt + Delete` ile yansıtma olarak değiştirebilirsiniz. Bu, özellikle o harici ekran bir projektörse ve çalışırken bir şey göstermek istiyorsanız faydalıdır.

Genişletme kullanırken, dizüstü kapağını kapatmak dahili ekranı otomatik olarak kapatır. Kapağı açmak onu tekrar açar. Bunu Omarchy menüsündeki _Trigger > Hardware_ veya `Super + Ctrl + Delete` kullanarak elle de kontrol edebilirsiniz.

Dizüstü prize takılıyken, kapağı kapatmak onu asla uyku moduna geçirmez, böylece dock'a bağlı bir dizüstü, harici ekran kısa süreliğine bağlantısı kopsa bile uyanık kalır. Harici ekran bağlı değilken, güçteyken kapağı kapatmak yalnızca kilitler. Pildeyken, kapağı kapatmak her zamanki gibi askıya alır.

### Birden çok ekranı düzenleme

Hyprland birden çok ekranla harika çalışır. Üst çubuktaki ekran paneli onları oturdukları yerde çizer: birini diğerinin yanına sürükleyerek oraya taşıyın ve düzenleme her monitörün diğer ayarlarıyla birlikte kaydedilir. Panelin kapsamadığı her şey için, nasıl yerleştirilecekleri hakkında [Hyprland monitör belgelerinde](https://wiki.hypr.land/Configuring/Basics/Monitors/) daha fazla bilgi edinin. Omarchy'de bunlar `~/.config/hypr/monitors.lua` içine `hl.monitor` girdileri olarak gider — dosya, bir monitörü kapalı tutmak, panelin sunmadığı modlar, 10-bit renk ve değişken yenileme hızı için yorum satırı hâlinde örneklerle gelir.

Her monitörün kendine ait 1'den 10'a kadar çalışma alanları vardır, böylece `Super + 1` her zaman bulunduğunuz monitörün ilk çalışma alanı anlamına gelir. Perde arkasında, Hyprland çalışma alanlarını hâlâ tüm monitörler genelinde numaralandırır: dizüstü ekranınız (veya ilk monitörünüz) 1–10'u alır, sonraki monitör 11–20'yi alır ve bu böyle devam eder ve her monitör her taktığınızda bloğunu korur. Belirli bir monitör için [çalışma alanı kuralları](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) veya pencere kuralları yazarsanız bu numaraları kullanın, böylece çalışma alanı 12 ikinci monitörünüzün ikinci çalışma alanı olur. `~/.local/state/omarchy/monitors/workspaces` hangi bloğun hangi monitöre ait olduğunu listeler.

Ok tuşları, düzeninizde bir kenarı paylaşan monitörler arasında çalışır. Yalnızca bir köşede temas eden veya aralarında boşluk olan ekranlar komşu değildir, bu yüzden aralarında geçiş yapmak için `Ctrl + Alt + Tab` kullanın.

| Hotkey | Across monitors |
| --- | --- |
| `Super + Arrow` | O yönde pencere kalmadığında odağı o taraftaki monitöre taşır |
| `Super + Shift + Arrow` | O taraftaki monitördeki bir pencereyle yer değiştirir |
| `Super + Alt + Arrow` | Pencereyi o taraftaki monitördeki bir gruba taşır |
| `Super + Shift + Ctrl + Arrow` | Pencereyi o taraftaki monitöre, onun gösterdiği çalışma alanına taşır |
| `Super + Shift + Alt + Arrow` | Çalışma alanını o taraftaki monitöre taşır, boşsa numarasını korur |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Düzen ne olursa olsun odağı sonraki veya önceki monitöre taşır |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Bulunduğunuz monitörde kalır |

Birden çok ekranın konumlandırılmasında size yardımcı olacak bir TUI istiyorsanız, [Hyprmon](https://github.com/erans/hyprmon/)'a da göz atabilirsiniz.

### Parlaklığı kontrol etme

Monitör parlaklığı, parlaklığı artırma/azaltma için ayrılmış işlev tuşlarıyla kontrol edilir. Bunlara basarken shift'i basılı tutarsanız, maksimum veya minimum parlaklığa gidersiniz. Tuşlar odaklandığınız ekranı kontrol eder, böylece DDC/CI konuşan harici monitörler dizüstü ekranıyla aynı şekilde ayarlanır.

### Apple Ekranları

Apple bir ekran kullanıyorsanız, Apple ekrana odaklandığınızda normal klavye parlaklık tuşları da otomatik olarak çalışır. Bu, `asdcontrol` komutu aracılığıyla yapılır.

Apple 6K XDR ekran kullanıyorsanız, `hyprctl monitors` listenizde hayalet bir ekran görebileceğinizi unutmayın. Bunu `~/.config/hypr/monitors.lua` içinde `hl.monitor({ output = "DP-2", disabled = true })` gibi bir şeyle kapatabilirsiniz.

Intel makinelerde, Apple ekranlara normal bir Thunderbolt kablosu kullanarak bağlanmalısınız. Thunderbolt olmayan diğer makinelerde, çalışması için genellikle bir [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N) kullanmanız gerekir.
