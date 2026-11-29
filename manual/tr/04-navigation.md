# Gezinme

Omarchy'de her şey klavye ile olur — _HER ŞEY!_ Sistem ilk başladığında, yalnızca fareyle kelimenin tam anlamıyla hiçbir şey yapamazsınız. Ama Omarchy Menüsünü göstermek için `Super + Space` tuşlarına basabilirsiniz ve buradan hemen hemen her şeyi yapabilirsiniz.

Ancak Omarchy menüsü, çoğu zaman sistemi çalıştırmanın ana yolu olarak bile tasarlanmadı. Bundan daha hızlı olabiliriz! En önemli uygulamaların tümü doğrudan ayrı kısayol tuşlarına bağlıdır. Terminali `Super + Return` ile ve bir tarayıcıyı `Super + Shift + Return` ile başlatırsınız. Birbiri ardına birini deneyin ve Hyprland'in döşeme özelliğinin büyüsünü çalışırken göreceksiniz:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Daha sonra yan yana yerine üst üste istiflemek için `Super + J` tuşlarına basabilirsiniz:

 ![navigation-stacked](images/navigation-stacked.webp)

Yan yana konumlarına döndürmek için tekrar `Super + J` tuşlarına basın. Ardından pencereleri birbiriyle değiştirmek için tarayıcıdayken `Super + Shift + Arrow Right` tuşlarını deneyin.

Şimdi Activity monitor uygulamasını başlatmak için `Super + Shift + T` tuşlarını deneyin. Bu, yüzen bir pencere olarak belirecektir; sürüklemek için bir başlık çubuğu ve simge durumuna küçültme, ekranı kaplama, döşeme ve kapatma düğmeleri olacaktır. Her yüzen pencere, nerede olursa olsun, bir tane alır. Döşeme düğmesini veya `Super + T` tuşlarını kullanarak onu döşeyebilirsiniz (ve döşenen bir pencerenin başlık çubuğu olmadığı için onu tekrar yüzen yapmak üzere aynı tuşa tekrar basabilirsiniz). Şimdi dosya yöneticisini açmak için `Super + Shift + F` tuşlarına basın. Şık bir dörtlü düzeniniz olacak:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

`Super + Arrow` tuşlarıyla etkin olmasını istediğiniz pencereye gidersiniz. Bu, odağı değiştirir ve imleci yeni uygulamanın merkezine taşır. Bir ekranın kenarında, o taraftaki monitöre devam eder.

`Super + Shift + 2` tuşlarına basarsanız, şu anda odaklanmış uygulamayı ikinci çalışma alanına taşırsınız. `Super + Shift + 1` onu geri taşır. (Ve `Super + Shift + Alt + 2`, şu anda odaklanmış uygulamayı ona geçiş yapmadan ikinci çalışma alanına taşır).

Birden fazla monitör olduğunda, her monitörün kendine ait 1'den 10'a kadar çalışma alanları olur. `Super + 2`, üzerinde olduğunuz monitörün ikinci çalışma alanına gider ve her monitörün üst çubuğu kendi çalışma alanlarını ve gösterdiği çalışma alanını gösterir. `Super + Tab`, üzerinde olduğunuz monitördeki çalışma alanları arasında geçiş yapar. `Super + Shift + Ctrl + Arrows`, üzerinde olduğunuz pencereyi o yöndeki monitöre, onun gösterdiği çalışma alanına taşır ve `Super + Shift + Alt + Arrows`, üzerinde olduğunuz çalışma alanını o yöndeki monitöre taşır; orada boşsa aynı numarayı alır. Bir monitörün bağlantısını kestiğinizde çalışma alanlarını korur: bunlar başka bir ekranınkine katılır, onun zaten sahip olduklarından sonra numaralandırılır ve monitör geri geldiğinde eski numaralarının altına geri döner.

`Super` tuşunu basılı tutar ve fareyle bir pencereye tıklarsanız, onun oturduğu yeri yeniden düzenleyebilirsiniz. `Super` tuşunu basılı tutar ve farede sağ düğmeyi kullanırsanız, pencereyi serbestçe yeniden boyutlandırabilirsiniz.

Bir pencereyi `Super + W` veya `Super + Q` ile kapatırsınız (ve tüm pencereleri `Ctrl + Alt + Delete` ile kapatırsınız).

Ayrıca `Super + F` ile tam ekrana geçebilir, hatta `Super + Alt + F` ile yalnızca tam genişliğe (üst çubuğu koruyarak) veya `Super + Ctrl + F` ile bir pencere içinde tam ekrana geçebilirsiniz (YouTube için iyidir!).

### Dwindle ve scrolling düzeni karşılaştırması

Omarchy'nin varsayılan düzeni dwindle olarak adlandırılır. Bir çalışma alanında açtığınız tüm pencereleri, onları küçültmek zorunda kalsa bile, her zaman görünür tutar.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ama bir çalışma alanını, pencerelerin ekranın görünür kenarının ötesinde yan yana sıralandığı scrolling düzenine dönüştürmeyi de seçebilirsiniz. Veya pencerelerin serbestçe üst üste bindiği ve onları kendiniz yerleştirdiğiniz floating düzenine getirebilirsiniz.

`Super + L` tuşlarına basmak tek bir çalışma alanını floating yapar, tekrar basmak onu scrolling yapar ve üçüncü bir basış onu dwindle'a döndürür. `Super + Alt + L` bunlardan diğer yönde geçer. Zaten yüzen bir pencere — `Super + T` ile dışarı çıkardığınız bir pencere veya her zaman yüzen olarak açılan bir uygulama — çalışma alanı döşemeye geri döndüğünde yüzen olarak kalır. Üst çubuk, üzerinde olduğunuz çalışma alanını düzeniyle işaretler: dwindle için bir kare, floating için bir üçgen ve scrolling için bir daire. O işarete tıklamak da düzeni döngüsel olarak değiştirir ve buna sahip dizüstü bilgisayarlardaki ekran tuşu da öyle yapar.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Seçim çalışma alanı başınadır ve kalıcıdır. Yani 1. çalışma alanını gezinmek için dwindle'da ve 2. çalışma alanını kod için scrolling'de tutabilirsiniz ve bir yeniden başlatmadan sonra bu şekilde geri gelirler.

Scrolling düzenini varsayılan olarak kullanmak isterseniz, bunu `~/.config/hypr/looknfeel.lua` içinde ayarlayabilirsiniz:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Yüzen çalışma alanları

Yüzen bir çalışma alanı geleneksel bir masaüstü gibi çalışır: pencereler üst üste biner ve onları kendiniz taşır ve boyutlandırırsınız. Her pencere, temanızın renklerinde, simge durumuna küçültme, ekranı kaplama, döşeme ve kapatma düğmeleri olan bir başlık çubuğu alır. `Super + M` de odaklanmış pencereyi simge durumuna küçültür. Simge durumuna küçültülmüş bir pencere dock'ta bekler; geri getirmek için uygulamasına tıklayın. İleri getirmek için bir pencereye tıklayın. Herhangi bir kenardan veya köşeden yeniden boyutlandırın. Üst çubuğu görünümde tutarken pencereyi ekranı kaplatmak için bir başlık çubuğuna çift tıklayın ve eski boyutunu geri almak için tekrar çift tıklayın. Chrome ve diğer Chromium tabanlı tarayıcılar, Disks ve Document Viewer başlık çubuğunu atlar ve bunun yerine kendi üst bilgilerini kullanır; `Super + Alt + F` onları ekranı kaplatır ve `Super + M` onları simge durumuna küçültür.

Her çalışma alanının bir dock'u vardır; sabitlenmiş uygulamalarınız, çalışan her şey ve uygulamalar düğmesinin arkasındaki her uygulamanın bir ızgarası bulunur; `Super + Alt + Space` ve Omarchy menüsündeki _Uygulamalar_ da bunu açar. Kaldırmak için ızgaradaki bir uygulamaya sağ tıklayın veya `Delete` tuşuna basın. Açmak veya penceresini ileri getirmek için bir uygulamaya tıklayın; pencereleri arasında geçiş yapmak için tekrar tıklayın. Files yalnızca üzerinde olduğunuz çalışma alanından bir pencereyi geri getirir ve aksi takdirde yeni bir tane açar ve Terminal ile Agent her zaman bir başkasını başlatır, ancak simge durumuna küçültülmüş bir pencere önce geri gelir. Orta tıklama yeni bir pencere açar. Taşımak için bir simgeyi dock boyunca sürükleyin; çalışan bir uygulamayı diğerlerinin arasına sürüklemek onu orada tutar. Bir uygulamayı dock'ta tutmak, çıkarmak veya ondan çıkmak için sağ tıklayın. Dock, bir çalışma alanı boşken dışarıda kalır ve çalışma alanının bir penceresi olduğunda, işaretçi kenarına ulaşana kadar gizlenir. Tam ekran bir pencere onu tamamen gizler. Dock'u oraya taşımak için uygulamalar düğmesini ekranın başka bir kenarına doğru sürükleyin. Bir kenar seçmek için _Konum_, varsayılan düzeni _Görünüm > Çalışma Alanı Düzeni_ gibi ayarlamak için _Düzen_ ve dock'u her zaman açık tutmak, ilk uygulamanın onu gizlemesini sağlamak veya her zaman gizli tutmak için _Görünürlük_ için ona sağ tıklayın. `omarchy dock visibility always` bunu bir terminalden ayarlar. Konum ayrıca _Görünüm > Dock > Dock Konumu_ altındadır ve `omarchy dock position left` bunu bir terminalden ayarlar. Dock'ta tuttuğunuz uygulamalar çalışmıyorken soluktur. Dock'u yüzen çalışma alanlarıyla sınırlı tutmak için _Görünüm > Dock > Dock Yalnızca Yüzen Çalışma Alanlarında_ veya `omarchy dock tiling off` kullanın.

Yeni çalışma alanları ve `Super + L` ile kendine ait bir düzen vermediğiniz tüm çalışma alanları varsayılan düzeni kullanır. Varsayılanı değiştirmek, penceresi olmayan her çalışma alanını ona sıfırlar; üzerinde pencereleri olan bir çalışma alanı ise sahip olduğu düzeni korur. Dock'a simge durumuna küçültülmüş bir pencere hâlâ ayrıldığı çalışma alanında bir pencere olarak sayılır. Bunu _Görünüm > Çalışma Alanı Düzeni_ altında seçin: Döşeme, Yüzen veya Kaydırmalı. `omarchy hyprland workspace layout default scrolling` bunu bir terminalden ayarlar.

### Pencereleri gruplama

Pencereler `Super + G` kullanılarak gruplandırılabilir. Bir gruba girdikten sonra, bu etkin iken başlattığınız her pencere gruba ait olacaktır. `Super + Ctrl + Arrow Left/Right` kullanarak veya sıralı olarak gruplandırılmış pencerelere doğrudan gitmek için `Super + Alt + 1/2/3/4` kullanarak bu gruplandırılmış pencereler arasında gezinebilirsiniz.

Bir pencereyi `Super + Alt + G` ile gruplandırmanın dışına taşıyabilir veya tekrar `Super + G` tuşuna basarak tüm grubu dağıtabilirsiniz. Son olarak, grup dışındaki pencereleri `Super + Alt + Arrows` ile içine taşıyabilirsiniz.

### Pencereleri dışarı çıkarma

Bir pencereyi `Super + O` ile çalışma alanı tahsisinden dışarı çıkarabilirsiniz. Bu, onu gittiğiniz her çalışma alanında sizi takip eden yüzen bir pencere olarak sabitler. Video oynatıcılar ve benzerleri için harikadır.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad çalışma alanı

Şu anda üzerinde olduğunuz çalışma alanının üstünde yer alan özel, tam boyutlu bir scratchpad çalışma alanı vardır. Üzerindekilere `Super + S` kullanarak erişirsiniz ve pencereleri oraya `Super + Alt + S` kullanarak yerleştirirsiniz.

Mevcut çalışma alanından ayrılmadan hızlıca etkileşim kurmak istediğiniz kontroller veya bir terminal için iyi çalışır.

### Quake konsolu

Son olarak, şu anda üzerinde olduğunuz çalışma alanının üzerinde aşağı açılan yarı yükseklikte bir Quake konsolu vardır. Onu `Super + the key above Tab` (ABD düzenlerinde grave) ile açıp kapatırsınız ve oraya `Super + Shift + the key above Tab` kullanarak bir pencere yerleştirirsiniz.

İlk açıldığında, varsayılan agent'ınızı başlatır veya henüz bir tane seçmediyseniz bir tane seçmenizi ister. Konsol tek bir pencere tutarken, ekranı kaplamak yerine ortalanmış bir panel olarak aşağı açılır. Üzerine ikinci bir uygulama koyarsanız tam genişliğe geri döner, böylece ikisinin yan yana oturacak yeri olur.

Bir pencereyi scratchpad'den veya konsoldan taşımak için, onu `Super + Shift + 1` gibi bir tuşla doğrudan başka bir çalışma alanına gönderin.

### Alışmak biraz zaman alıyor!

Masaüstünüzde bu şekilde gezinmeye alışmak biraz zaman alır, ancak alıştıktan sonra geleneksel fareyle çalışan bir masaüstü deneyimine geri dönmek zor olacaktır!
