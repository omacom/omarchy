# Gezinme

Omarchy'de her şey klavyeyle yapılır — _HER ŞEY!_ Sistem ilk başladığında, kelimenin tam anlamıyla yalnızca fareyle hiçbir şey yapamazsınız. Ama `Super + Space` tuşlarına basarak Omarchy Menu'yü görüntüleyebilirsiniz ve buradan neredeyse her şeyi yapabilirsiniz.

Ancak Omarchy menüsü, çoğu zaman sistemi çalıştırmanın ana yolu olarak bile tasarlanmadı. Bundan daha hızlı olabiliriz! En önemli uygulamaların tümü doğrudan ayrı kısayol tuşlarına bağlıdır. Terminali `Super + Return` ile ve bir tarayıcıyı `Super + Shift + Return` ile başlatırsınız. Birbiri ardına birini sonra diğerini yapmayı deneyin, Hyprland'in döşemesinin büyüsünü çalışırken göreceksiniz:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Ardından bunları yan yana yerine üst üste dizmek için `Super + J` tuşlarına basabilirsiniz:

 ![navigation-stacked](images/navigation-stacked.webp)

Bunları yan yana konumlarına döndürmek için tekrar `Super + J` tuşlarına basın. Ardından pencereleri değiştirmek için tarayıcıdayken `Super + Shift + Arrow Right` tuşlarını deneyin.

Şimdi Activity izleyicisini başlatmak için `Super + Shift + T` tuşlarını deneyin. Bu, sürükleyebileceğiniz bir başlık çubuğu ve onu simge durumuna küçültme, ekranı kaplama ve kapatma düğmeleriyle yüzen bir pencere olarak görünecektir. Her yüzen pencere, nerede olursa olsun bir tane alır. Onu `Super + T` kullanarak döşeyebilirsiniz (ve tekrar yüzen hale getirmek için buna tekrar basabilirsiniz). Şimdi dosya yöneticisini açmak için `Super + Shift + F` tuşlarına basın. Düzenli bir dörtlü kurulumunuz olacak:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Etkin olmasını istediğiniz pencere arasında `Super + Arrow` ile gezinirsiniz. Bu, odağı değiştirir ve imleci yeni uygulamanın merkezine taşır. Bir ekranın kenarında, o taraftaki monitörde devam eder.

`Super + Shift + 2` tuşlarına basarsanız, o anda odaklanılan uygulamayı ikinci çalışma alanına taşırsınız. `Super + Shift + 1` onu geri taşır. (Ve `Super + Shift + Alt + 2`, o anda odaklanılan uygulamayı ona geçiş yapmadan ikinci çalışma alanına taşır).

Birden fazla monitörle, her monitörün kendine ait 1'den 10'a kadar çalışma alanları vardır. `Super + 2`, üzerinde olduğunuz monitörün ikinci çalışma alanına gider ve her monitörün üst çubuğu kendi çalışma alanlarını ve gösterdiğini gösterir. `Super + Tab`, üzerinde olduğunuz monitördeki çalışma alanları arasında geçiş yapar. `Super + Shift + Ctrl + Arrows`, üzerinde olduğunuz pencereyi o yöndeki monitöre, onun gösterdiği çalışma alanına taşır ve `Super + Shift + Alt + Arrows`, üzerinde olduğunuz çalışma alanını o yöndeki monitörün üzerine taşır; burada boşsa aynı numarayı alır. Bir monitör, fişini çektiğinizde çalışma alanlarını korur: bunlar başka bir ekranınkine katılır, onun zaten sahip olduklarından sonra numaralandırılır ve monitör geri döndüğünde eski numaralarının altına geri döner.

`Super` tuşunu basılı tutar ve fareyle bir pencereye tıklarsanız, onun oturduğu yeri yeniden düzenleyebilirsiniz. `Super` tuşunu basılı tutar ve farenin sağ düğmesini kullanırsanız, pencereyi serbestçe yeniden boyutlandırabilirsiniz.

Bir pencereyi `Super + W` veya `Super + Q` ile kapatırsınız (ve tüm pencereleri `Ctrl + Alt + Delete` ile kapatırsınız).

Ayrıca `Super + F` ile tam ekrana geçebilir ya da `Super + Alt + F` ile yalnızca tam genişliğe (üst çubuğu koruyarak) veya `Super + Ctrl + F` ile bir pencere içinde tam ekrana geçebilirsiniz (YouTube için iyi!).

### Dwindle ile kaydırmalı düzen karşılaştırması

Omarchy'nin varsayılan düzeni dwindle olarak adlandırılır. Açtığınız tüm pencereleri tek bir çalışma alanında her zaman görünür tutar, onları küçültmek zorunda kalsa bile.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ancak bir çalışma alanını, pencerelerin ekranın görünür kenarının ötesinde yan yana dizildiği kaydırmalı düzene dönüştürmeyi de seçebilirsiniz. Ya da onu, pencerelerin serbestçe üst üste bindiği ve onları kendiniz yerleştirdiğiniz yüzen hale getirebilirsiniz.

`Super + L` tuşlarına basmak tek bir çalışma alanını yüzen hale getirir, tekrar basmak onu kaydırmalı hale getirir ve üçüncü bir basış onu dwindle'a döndürür. `Super + Alt + L` bunlardan diğer yönde geçer. Her durumda yüzen bir pencere — `Super + T` ile dışarı çıkardığınız ya da her zaman yüzen açılan bir uygulama — çalışma alanı döşemeye geri döndüğünde yüzen kalmaya devam eder. Üst çubuk, üzerinde olduğunuz çalışma alanını düzeniyle işaretler: dwindle için bir kare, yüzen için bir üçgen ve kaydırmalı için bir daire. O işarete tıklamak da düzeni değiştirir ve sahip olan dizüstü bilgisayarlardaki ekran tuşu da öyle yapar.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Seçim çalışma alanı başına yapılır ve kalıcıdır. Yani çalışma alanı 1'i göz atma için dwindle'da ve çalışma alanı 2'yi kod için kaydırmalıda tutabilirsiniz ve bunlar yeniden başlatmanın ardından bu şekilde geri gelir.

Kaydırmalı düzeni varsayılan olarak kullanmak isterseniz, bunu `~/.config/hypr/looknfeel.lua` içinde ayarlayabilirsiniz:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Yüzen çalışma alanları

Yüzen bir çalışma alanı geleneksel bir masaüstü gibi çalışır: pencereler üst üste biner ve onları kendiniz taşır ve boyutlandırırsınız. Her pencere temanızın renklerinde, simge durumuna küçültme, ekranı kaplama ve kapatma düğmeleri olan bir başlık çubuğu alır. `Super + M` de odaklanılan pencereyi simge durumuna küçültür. Simge durumuna küçültülmüş bir pencere dock'ta bekler; geri getirmek için uygulamasına tıklayın. Bir pencereyi öne getirmek için ona tıklayın. Onu herhangi bir kenardan veya köşeden yeniden boyutlandırın. Üst çubuğu görünümde tutarken pencereyi ekranı kaplamak için bir başlık çubuğuna çift tıklayın ve eski boyutunu geri almak için tekrar çift tıklayın. Chrome ve diğer Chromium tabanlı tarayıcılar, Disks ve Document Viewer başlık çubuğunu atlar ve bunun yerine kendi başlıklarını kullanır; `Super + Alt + F` onları ekranı kaplar ve `Super + M` onları simge durumuna küçültür.

Her çalışma alanının, sabitlenmiş uygulamalarınız, çalışan her şey ve uygulamalar düğmesinin ardında her uygulamanın bir ızgarası ile bir dock'u vardır; `Super + Alt + Space` ve Omarchy menüsündeki _Apps_ de bunu açar. Onu kaldırmak için ızgaradaki bir uygulamaya sağ tıklayın ya da `Delete` tuşuna basın. Bir uygulamayı açmak ya da penceresini öne getirmek için ona tıklayın; pencereleri arasında geçiş yapmak için tekrar tıklayın. Files yalnızca üzerinde olduğunuz çalışma alanından bir pencereyi geri getirir ve aksi halde yeni bir tane açar ve Terminal ve Agent her zaman bir başkasını başlatır, ancak simge durumuna küçültülmüş bir pencere önce geri gelir. Orta tıklama yeni bir pencere açar. Onu taşımak için bir simgeyi dock boyunca sürükleyin; çalışan bir uygulamayı diğerlerinin arasına sürüklemek onu orada tutar. Bir uygulamayı dock'ta tutmak, onu çıkarmak veya ondan çıkmak için sağ tıklayın. Dock, bir çalışma alanı boşken dışarıda kalır ve çalışma alanında bir pencere olduğunda, işaretçi kenarına ulaşana kadar gizlenir. Tam ekran bir pencere onu tamamen gizler. Dock'u oraya taşımak için uygulamalar düğmesini ekranın başka bir kenarına doğru sürükleyin. Bir kenar seçmek için _Position_, varsayılan düzeni _Appearance > Workspace Layout_ gibi ayarlamak için _Layout_ ve dock'u her zaman açık tutmak, ilk uygulamanın onu gizlemesini sağlamak veya her zaman gizli tutmak için _Visibility_ için ona sağ tıklayın. `omarchy dock visibility always` bunu bir terminalden ayarlar. Konum ayrıca _Appearance > Dock > Dock Position_ altındadır ve `omarchy dock position left` bunu bir terminalden ayarlar. Dock'ta tuttuğunuz uygulamalar çalışmıyorken soluktur. Dock'u yüzen çalışma alanlarıyla sınırlı tutmak için _Appearance > Dock > Dock Only on Floating_ veya `omarchy dock tiling off` kullanın.

Yeni çalışma alanları ve `Super + L` ile kendine ait bir düzen vermedikleriniz varsayılan düzeni kullanır. Varsayılanı değiştirmek, penceresi olmayan her çalışma alanını ona sıfırlar; üzerinde pencereler olan biri sahip olduğu düzeni korur. Dock'a simge durumuna küçültülmüş bir pencere, hâlâ ayrıldığı çalışma alanındaki bir pencere olarak sayılır. Onu _Appearance > Workspace Layout_ altında seçin: Tiling, Floating veya Scrolling. `omarchy hyprland workspace layout default scrolling` bunu bir terminalden ayarlar.

### Pencereleri gruplama

Pencereler `Super + G` kullanılarak gruplanabilir. Bir gruba girdikten sonra, o etkin iken başlattığınız her pencere gruba ait olacaktır. `Super + Ctrl + Arrow Left/Right` kullanarak ya da sırayla gruplanmış pencerelere doğrudan gitmek için `Super + Alt + 1/2/3/4` kullanarak bu gruplanmış pencereler arasında hareket edebilirsiniz.

Bir pencereyi `Super + Alt + G` ile gruplamanın dışına taşıyabilir veya tekrar `Super + G` tuşlarına basarak tüm grubu dağıtabilirsiniz. Son olarak, grup dışındaki pencereleri `Super + Alt + Arrows` ile onun içine taşıyabilirsiniz.

### Pencereleri çıkarma

Bir pencereyi `Super + O` ile çalışma alanı tahsisinden çıkarabilirsiniz. Bu, onu gittiğiniz her çalışma alanında sizi takip eden yüzen bir pencere olarak sabitler. Video oynatıcılar ve benzerleri için harika.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Karalama alanı çalışma alanı

O anda üzerinde olduğunuz çalışma alanının üzerinde yer alan özel tam boyutlu bir karalama alanı çalışma alanı vardır. Üzerindekine `Super + S` kullanarak erişirsiniz ve oraya `Super + Alt + S` kullanarak pencereler yerleştirirsiniz.

Bu, mevcut çalışma alanından ayrılmadan hızlıca etkileşimde bulunmak istediğiniz kontroller veya bir terminal için iyi çalışır.

### Quake konsolu

Son olarak, o anda üzerinde olduğunuz çalışma alanının üzerine inen yarı yükseklikte bir Quake konsolu vardır. Onu `Super + Tab'in üstündeki tuş` (ABD düzenlerinde grave) ile değiştirin ve oraya `Super + Shift + Tab'in üstündeki tuş` kullanarak bir pencere yerleştirin.

İlk açıldığında, varsayılan agent'ınızı başlatır ya da henüz bir tane seçmediyseniz bir tane seçmenizi ister. Konsol tek bir pencere barındırırken, ekranı kaplamak yerine ortalanmış bir panel olarak aşağı iner. Ona ikinci bir uygulama koyun, tam genişliğe geri döner, böylece ikisinin yan yana oturması için yeri olur.

Bir pencereyi karalama alanından ya da konsoldan taşımak için, onu `Super + Shift + 1` gibi bir şeyle doğrudan başka bir çalışma alanına gönderin.

### Alışmak biraz zaman alır!

Masaüstünüzde bu şekilde gezinmeye alışmak biraz zaman alır, ancak bir kez alıştığınızda, geleneksel fareyle sürülen bir masaüstü deneyimine geri dönmek zor olacaktır!
