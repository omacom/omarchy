# Gezinme

Omarchy'de her şey klavyeyle yapılır — _HER ŞEY!_ Sistem ilk başladığında, yalnızca fareyle kelimenin tam anlamıyla hiçbir şey yapamazsınız. Ama `Super + Space` tuşlarına basarak Omarchy Menu'yü açabilirsiniz ve buradan hemen hemen her şeyi yapabilirsiniz.

Ama Omarchy menüsünün çoğu zaman sistemi çalıştırmanın ana yolu olması bile amaçlanmıyor. Bundan daha hızlı olabiliriz! En önemli uygulamaların tümü doğrudan ayrı kısayol tuşlarına bağlıdır. Terminali `Super + Return` ile, bir tarayıcıyı `Super + Shift + Return` ile başlatırsınız. Birini diğerinin ardından deneyin, Hyprland'in döşeme sihrini iş başında göreceksiniz:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Sonra `Super + J` tuşuna basarak bunları yan yana yerine üst üste yığabilirsiniz:

 ![navigation-stacked](images/navigation-stacked.webp)

`Super + J` tuşuna tekrar basarak yan yana konumlarına geri döndürün. Sonra tarayıcıdayken pencereleri takas etmek için `Super + Shift + Arrow Right` tuşlarını deneyin.

Şimdi Activity monitörünü başlatmak için `Super + Shift + T` tuşlarını deneyin. Bu, sürüklemek için bir başlık çubuğu ve simge durumuna küçültme, büyütme, döşeme ve kapatma düğmeleri olan yüzen bir pencere olarak görünür. Nerede olursa olsun her yüzen pencere bir tane alır. Başlık çubuğundaki döşeme düğmesini veya `Super + T` tuşunu kullanarak döşeyebilirsiniz (ve döşenmiş bir pencerenin başlık çubuğu olmadığı için, tekrar basarak yeniden yüzen yapabilirsiniz). Şimdi dosya yöneticisini açmak için `Super + Shift + F` tuşlarına basın. Düzenli bir dörtlü kurulumunuz olacak:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Aktif olmasını istediğiniz pencere arasında `Super + Arrow` ile gezinirsiniz. Bu, odağı değiştirir ve imleci yeni uygulamanın merkezine taşır. Ekranın kenarında, o taraftaki monitöre devam eder.

`Super + Shift + 2` tuşlarına basarsanız, o anda odaklanılan uygulamayı ikinci çalışma alanına taşırsınız. `Super + Shift + 1` onu geri taşır. (Ve `Super + Shift + Alt + 2`, o anda odaklanılan uygulamayı ona geçmeden ikinci çalışma alanına taşır).

Birden fazla monitörle, her monitörün kendine ait 1'den 10'a kadar çalışma alanları vardır. `Super + 2`, üzerinde olduğunuz monitörün ikinci çalışma alanına gider ve her monitörün üst çubuğu kendi çalışma alanlarını ve gösterdiğini gösterir. `Super + Tab`, üzerinde olduğunuz monitördeki çalışma alanları arasında geçiş yapar. `Super + Shift + Ctrl + Arrows`, üzerinde olduğunuz pencereyi o yöndeki monitöre, onun gösterdiği çalışma alanına taşır ve `Super + Shift + Alt + Arrows`, üzerinde olduğunuz çalışma alanını o yöndeki monitöre taşır; orada boşsa aynı numarayı alır. Bir monitörün bağlantısını kestiğinizde çalışma alanlarını korur: başka bir ekranınkine katılırlar, onun zaten sahip olduklarının ardından numaralandırılırlar ve monitör geri döndüğünde eski numaralarının altına geri giderler.

`Super` tuşunu basılı tutar ve fareyle bir pencereye tıklarsanız, pencerenin oturduğu yeri yeniden düzenleyebilirsiniz. `Super` tuşunu basılı tutar ve farenin sağ düğmesini kullanırsanız, pencereyi serbestçe yeniden boyutlandırabilirsiniz.

Bir pencereyi `Super + W` veya `Super + Q` ile kapatırsınız (ve tüm pencereleri `Ctrl + Alt + Delete` ile kapatırsınız).

Ayrıca `Super + F` ile tam ekrana geçebilir veya `Super + Alt + F` ile yalnızca tam genişliğe (üst çubuğu koruyarak) ya da `Super + Ctrl + F` ile bir pencere içinde tam ekrana geçebilirsiniz (YouTube için iyidir!).

### Dwindle ile kaydırma düzeni karşılaştırması

Omarchy'nin varsayılan düzenine dwindle denir. Tek bir çalışma alanında açtığınız tüm pencereleri, onları küçültmek zorunda kalsa bile her zaman görünür tutar.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ama bir çalışma alanını, pencerelerin ekranın görünür kenarının ötesinde yan yana sıralandığı kaydırma düzenine dönüştürmeyi de seçebilirsiniz. Ya da pencerelerin serbestçe üst üste bindiği ve onları kendiniz yerleştirdiğiniz yüzen düzen yapabilirsiniz.

`Super + L` tuşuna basmak tek bir çalışma alanını yüzen yapar, tekrar basmak kaydırma yapar ve üçüncü kez basmak dwindle düzenine geri döndürür. `Super + Alt + L` bunlar arasında ters yönde ilerler. Zaten yüzen bir pencere — `Super + T` ile dışarı çıkardığınız veya her zaman yüzen olarak açılan bir uygulama — çalışma alanı döşemeye geri döndüğünde yüzen kalmaya devam eder. Üst çubuk, üzerinde olduğunuz çalışma alanını düzeniyle işaretler: dwindle için bir kare, yüzen için bir üçgen ve kaydırma için bir daire. O işarete tıklamak da düzenler arasında geçiş yapar, aynı şeyi olan dizüstü bilgisayarlardaki ekran tuşu da yapar.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Seçim çalışma alanı başına yapılır ve kalıcıdır. Yani 1. çalışma alanını gezinmek için dwindle'da, 2. çalışma alanını kod için kaydırmada tutabilirsiniz ve yeniden başlatmanın ardından o şekilde geri gelirler.

Kaydırma düzenini varsayılan olarak kullanmak isterseniz, bunu `~/.config/hypr/looknfeel.lua` içinde ayarlayabilirsiniz:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Yüzen çalışma alanları

Yüzen bir çalışma alanı geleneksel bir masaüstü gibi çalışır: pencereler üst üste biner ve onları kendiniz taşıyıp boyutlandırırsınız. Her pencere, temanızın renklerinde, simge durumuna küçültme, büyütme, döşeme ve kapatma düğmeleri olan bir başlık çubuğu alır. `Super + M` de odaklanılan pencereyi simge durumuna küçültür. Simge durumuna küçültülmüş bir pencere dock'ta bekler; geri getirmek için uygulamasına tıklayın. Bir pencereyi öne getirmek için tıklayın. Herhangi bir kenarından veya köşesinden yeniden boyutlandırın. Üst çubuğu görünürde tutarken pencereyi büyütmek için bir başlık çubuğuna çift tıklayın, eski boyutunu geri almak için tekrar çift tıklayın. Chrome ve diğer Chromium tabanlı tarayıcılar, Disks ve Document Viewer başlık çubuğunu atlar ve bunun yerine kendi üstbilgilerini kullanır; `Super + Alt + F` onları büyütür ve `Super + M` onları simge durumuna küçültür.

Her çalışma alanının, sabitlenmiş uygulamalarınız, çalışan her şey ve uygulamalar düğmesinin arkasındaki her uygulamanın bir ızgarası olan bir dock'u vardır; `Super + Alt + Space` ve Omarchy menüsündeki _Apps_ da onu açar. Kaldırmak için ızgaradaki bir uygulamaya sağ tıklayın veya `Delete` tuşuna basın. Açmak veya penceresini öne getirmek için bir uygulamaya tıklayın; pencereleri arasında geçiş yapmak için tekrar tıklayın. Files yalnızca üzerinde olduğunuz çalışma alanından bir pencereyi geri getirir, aksi halde yeni bir tane açar ve Terminal ile Agent her zaman başka bir tane başlatır, ancak simge durumuna küçültülmüş bir pencere önce geri gelir. Orta tıklama yeni bir pencere açar. Taşımak için bir simgeyi dock boyunca sürükleyin; çalışan bir uygulamayı diğerlerinin arasına sürüklemek onu orada tutar. Bir uygulamayı dock'ta tutmak, çıkarmak veya kapatmak için sağ tıklayın. Dock, bir çalışma alanı boşken dışarıda kalır ve çalışma alanında bir pencere olduğunda işaretçi kenarına ulaşana kadar gizlenir. Tam ekran bir pencere onu tamamen gizler. Dock'u oraya taşımak için uygulamalar düğmesini ekranın başka bir kenarına doğru sürükleyin. Bir kenar seçmek için _Position_, _Appearance > Workspace Layout_'un yaptığı gibi varsayılan düzeni ayarlamak için _Layout_ ve dock'u her zaman açık tutmak, ilk uygulamanın onu gizlemesini sağlamak veya her zaman gizli tutmak için _Visibility_ için ona sağ tıklayın. `omarchy dock visibility always` bunu bir terminalden ayarlar. Simgeler, arkalarında ne varsa onun üzerinde çıplak durur; aynı menüdeki _Backdrop_, _Appearance > Dock > Dock Backdrop_ ve `omarchy dock backdrop on`'un yaptığı gibi altlarına bulanık bir raf koyar. Konum ayrıca _Appearance > Dock > Dock Position_ altındadır ve `omarchy dock position left` bunu bir terminalden ayarlar. Dock'ta tuttuğunuz uygulamalar çalışmadıkları sırada soluktur. Dock'u kapatmak için _Appearance > Dock > Dock Visibility > Disable Dock_ veya `omarchy dock visibility off` kullanın.

Yeni çalışma alanları ve `Super + L` ile kendine ait bir düzen vermediğiniz tüm çalışma alanları varsayılan düzeni kullanır. Varsayılanı değiştirmek, penceresi olmayan her çalışma alanını ona sıfırlar; üzerinde pencereler olan bir çalışma alanı ise sahip olduğu düzeni korur. Dock'a simge durumuna küçültülmüş bir pencere, ayrıldığı çalışma alanındaki bir pencere olarak sayılmaya devam eder. Bunu _Appearance > Workspace Layout_ altında seçin: Tiling, Floating veya Scrolling. `omarchy hyprland workspace layout default scrolling` bunu bir terminalden ayarlar.

### Pencereleri gruplama

Pencereler `Super + G` kullanılarak gruplanabilir. Bir gruba girdiğinizde, o aktifken başlattığınız her pencere gruba ait olur. Bu gruplanmış pencereler arasında `Super + Ctrl + Arrow Left/Right` kullanarak veya sıralı olarak gruplanmış pencerelere doğrudan gitmek için `Super + Alt + 1/2/3/4` kullanarak hareket edebilirsiniz.

Bir pencereyi `Super + Alt + G` ile grubun dışına taşıyabilir veya `Super + G` tuşuna tekrar basarak tüm grubu dağıtabilirsiniz. Son olarak, grubun dışındaki pencereleri `Super + Alt + Arrows` ile içine taşıyabilirsiniz.

### Pencereleri dışarı çıkarma

Bir pencereyi `Super + O` ile çalışma alanı tahsisinin dışına çıkarabilirsiniz. Bu, onu hangi çalışma alanına giderseniz gidin sizi takip eden yüzen bir pencere olarak sabitler. Video oynatıcılar ve benzerleri için harikadır.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad çalışma alanı

Üzerinde olduğunuz çalışma alanının üstüne binen özel, tam boyutlu bir scratchpad çalışma alanı vardır. Üzerindekilere `Super + S` kullanarak erişirsiniz ve `Super + Alt + S` kullanarak oraya pencereler yerleştirirsiniz.

Mevcut çalışma alanından ayrılmadan hızlıca etkileşim kurmak istediğiniz kontroller veya bir terminal için iyi çalışır.

### Quake konsolu

Son olarak, üzerinde olduğunuz çalışma alanının üzerine açılan yarım yükseklikte bir Quake konsolu vardır. `Super + the key above Tab` (ABD düzenlerinde grave) ile açıp kapatırsınız ve `Super + Shift + the key above Tab` kullanarak oraya bir pencere yerleştirirsiniz.

İlk açıldığında, varsayılan agent'ınızı başlatır veya henüz bir tane seçmediyseniz bir tane seçmenizi ister. Konsol tek bir pencere tutarken, ekranı kaplamak yerine ortalanmış bir panel olarak açılır. Üzerine ikinci bir uygulama koyun, tam genişliğe geri döner, böylece ikisinin yan yana oturacak yeri olur.

Bir pencereyi scratchpad'den veya konsoldan taşımak için, `Super + Shift + 1` gibi bir tuşla doğrudan başka bir çalışma alanına gönderin.

### Alışmak biraz zaman alıyor!

Masaüstünüzde bu şekilde gezinmeye alışmak biraz zaman alır, ama alıştığınızda geleneksel fareyle yönetilen bir masaüstü deneyimine geri dönmek zor olacaktır!
