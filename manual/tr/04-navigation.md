# Gezinti

Omarchy'de her şey klavye ile olur — _HER ŞEY!_ Sistem ilk başladığında, fareyle tek başına kelimenin tam anlamıyla hiçbir şey yapamazsınız. Ama `Super + Space` tuşuna basarak Omarchy Menüsünü açabilirsiniz ve buradan hemen hemen her şeyi yapabilirsiniz.

Ama Omarchy menüsünün çoğu zaman sistemi çalıştırmanın ana yolu olması bile amaçlanmamıştır. Bundan daha hızlı olabiliriz! En önemli uygulamaların tamamı doğrudan ayrı kısayol tuşlarına bağlıdır. Terminali `Super + Return` ile, tarayıcıyı ise `Super + Shift + Return` ile başlatırsınız. Bunları arka arkaya yapmayı deneyin, Hyprland'in döşeme sihrini iş başında göreceksiniz:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Ardından bunları yan yana yerine üst üste dizmek için `Super + J` tuşuna basabilirsiniz:

 ![navigation-stacked](images/navigation-stacked.webp)

Yan yana konumlarına geri döndürmek için tekrar `Super + J` tuşuna basın. Ardından tarayıcıdayken pencereleri takas etmek için `Super + Shift + Arrow Right` tuşunu deneyin.

Şimdi Activity izleyicisini başlatmak için `Super + Shift + T` tuşunu deneyin. Bu, yüzen bir pencere olarak görünecek; sürüklemek için bir başlık çubuğu ve simge durumuna küçültme, ekranı kaplama, döşeme ve kapatma düğmeleri olacak. Her yüzen pencere, nerede olursa olsun, bunlardan birine sahip olur. Onu döşeme düğmesiyle ya da `Super + T` ile döşeyebilirsiniz (ve tekrar basarsanız yeniden yüzen hale gelir, çünkü döşenmiş bir pencerenin başlık çubuğu yoktur). Şimdi dosya yöneticisini açmak için `Super + Shift + F` tuşuna basın. Şık bir dörtlü düzeniniz olacak:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Etkin olmasını istediğiniz pencere arasında `Super + Arrow` ile gezersiniz. Bu, odağı değiştirir ve imleci yeni uygulamanın ortasına taşır. Ekranın kenarında, o taraftaki monitöre devam eder.

`Super + Shift + 2` tuşuna basarsanız, o anda odaklanılan uygulamayı ikinci çalışma alanına taşırsınız. `Super + Shift + 1` onu geri taşır. (Ve `Super + Shift + Alt + 2`, o anda odaklanılan uygulamayı o çalışma alanına geçmeden ikinci çalışma alanına taşır).

Birden fazla monitörle, her monitörün kendine ait 1'den 10'a kadar çalışma alanları vardır. `Super + 2`, bulunduğunuz monitörün ikinci çalışma alanına gider ve her monitörün üst çubuğu kendi çalışma alanlarını ve gösterdiği çalışma alanını gösterir. `Super + Tab`, bulunduğunuz monitördeki çalışma alanları arasında geçiş yapar. `Super + Shift + Ctrl + Arrows`, bulunduğunuz pencereyi o yöndeki monitöre, onun gösterdiği çalışma alanına taşır ve `Super + Shift + Alt + Arrows`, bulunduğunuz çalışma alanını o yöndeki monitöre taşır; orada boşsa aynı numarayı alır. Bir monitörün bağlantısını kestiğinizde çalışma alanlarını korur: bunlar başka bir ekranınkine katılır, onun zaten sahip olduklarından sonra numaralandırılır ve monitör geri geldiğinde eski numaralarının altına geri döner.

`Super` tuşunu basılı tutar ve fareyle bir pencereye tıklarsanız, pencerenin nerede durduğunu yeniden düzenleyebilirsiniz. `Super` tuşunu basılı tutar ve farede sağ düğmeyi kullanırsanız, pencereyi serbestçe yeniden boyutlandırabilirsiniz.

Bir pencereyi `Super + W` ya da `Super + Q` ile kapatırsınız (ve tüm pencereleri `Ctrl + Alt + Delete` ile kapatırsınız).

`Super + F` ile tam ekrana da geçebilirsiniz ya da `Super + Alt + F` ile sadece tam genişliğe (üst çubuğu koruyarak) ya da `Super + Ctrl + F` ile bir pencere içinde tam ekrana geçebilirsiniz (YouTube için idealdir!).

### Dwindle ve kaydırma düzeni

Omarchy'nin varsayılan düzenine dwindle denir. Tek bir çalışma alanında açtığınız tüm pencereleri, onları küçültmek zorunda kalsa bile, her zaman görünür tutar.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ama bir çalışma alanını, pencerelerin yan yana, ekranın görünür kenarının ötesine sıralandığı kaydırma düzenine çevirmeyi de seçebilirsiniz. Ya da onu, pencerelerin serbestçe üst üste bindiği ve onları kendiniz yerleştirdiğiniz yüzen düzen yapabilirsiniz.

`Super + L` tuşuna basmak tek bir çalışma alanını yüzen yapar, tekrar basmak onu kaydırma yapar ve üçüncü basış onu dwindle düzenine geri döndürür. `Super + Alt + L` bunlardan diğer yönde geçer. Zaten yüzen bir pencere — `Super + T` ile dışarı çıkardığınız bir pencere ya da her zaman yüzen olarak açılan bir uygulama — çalışma alanı döşemeye geri döndüğünde yüzen kalır. Üst çubuk, bulunduğunuz çalışma alanını düzeniyle işaretler: dwindle için bir kare, yüzen için bir üçgen ve kaydırma için bir daire. O işarete tıklamak da düzeni değiştirir, buna sahip dizüstü bilgisayarlardaki ekran tuşu da öyle yapar.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Seçim çalışma alanı başına yapılır ve kalıcıdır. Yani 1. çalışma alanını gezinmek için dwindle düzeninde, 2. çalışma alanını kod için kaydırma düzeninde tutabilirsiniz ve yeniden başlatmadan sonra da o şekilde geri gelirler.

Kaydırma düzenini varsayılan olarak kullanmak isterseniz, bunu `~/.config/hypr/looknfeel.lua` içinde ayarlayabilirsiniz:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Yüzen çalışma alanları

Yüzen bir çalışma alanı geleneksel bir masaüstü gibi çalışır: pencereler üst üste biner ve onları kendiniz taşıyıp boyutlandırırsınız. Her pencere, temanızın renklerinde bir başlık çubuğu alır; üzerinde simge durumuna küçültme, ekranı kaplama, döşeme ve kapatma düğmeleri bulunur. `Super + M` de odaklanılan pencereyi simge durumuna küçültür. Simge durumuna küçültülmüş bir pencere dock'ta bekler; geri getirmek için uygulamasına tıklayın. Bir pencereyi öne getirmek için ona tıklayın. Onu herhangi bir kenardan ya da köşeden yeniden boyutlandırın. Üst çubuğu görünür tutarken pencereyi ekranı kaplatmak için bir başlık çubuğuna çift tıklayın, eski boyutunu geri almak için tekrar çift tıklayın. Chrome ve diğer Chromium tabanlı tarayıcılar, Disks ve Document Viewer başlık çubuğunu atlar ve bunun yerine kendi başlığını kullanır; `Super + Alt + F` onları ekranı kaplatır ve `Super + M` onları simge durumuna küçültür.

Her çalışma alanının bir dock'u vardır; sabitlenmiş uygulamalarınız, çalışan her şey ve uygulamalar düğmesinin arkasındaki tüm uygulamaların ızgarası ile birlikte. Bunu `Super + Alt + Space` ve Omarchy menüsündeki _Apps_ de açar. Bir uygulamayı kaldırmak için ızgarada ona sağ tıklayın ya da `Delete` tuşuna basın. Bir uygulamayı açmak ya da penceresini öne getirmek için ona tıklayın; pencereleri arasında geçiş yapmak için tekrar tıklayın. Files, yalnızca bulunduğunuz çalışma alanından bir pencereyi geri getirir ve aksi halde yeni bir tane açar; Terminal ve Agent ise her zaman bir tane daha başlatır, ancak simge durumuna küçültülmüş bir pencere önce geri gelir. Orta tıklama yeni bir pencere açar. Bir simgeyi taşımak için dock boyunca sürükleyin; çalışan bir uygulamayı diğerlerinin arasına sürüklemek onu orada tutar. Bir uygulamayı dock'ta tutmak, oradan çıkarmak ya da uygulamadan çıkmak için sağ tıklayın. Dock, bir çalışma alanı boşken dışarıda kalır ve çalışma alanında bir pencere olduğunda işaretçi kenarına ulaşana kadar gizlenir. Tam ekran bir pencere onu tamamen gizler. Dock'u oraya taşımak için uygulamalar düğmesini ekranın başka bir kenarına doğru sürükleyin. Bir kenar seçmek için _Position_, _Appearance > Workspace Layout_ seçeneğinin yaptığı gibi varsayılan düzeni ayarlamak için _Layout_ ve dock'u her zaman açık tutmak, ilk uygulamanın onu gizlemesini sağlamak ya da her zaman gizli tutmak için _Visibility_ seçenekleri için ona sağ tıklayın. `omarchy dock visibility always` bunu bir terminalden ayarlar. Konum ayrıca _Appearance > Dock > Dock Position_ altındadır ve `omarchy dock position left` bunu bir terminalden ayarlar. Dock'ta tuttuğunuz uygulamalar çalışmıyorken soluk görünür. Dock'u kapatmak için _Appearance > Dock > Dock Visibility > Disable Dock_ seçeneğini ya da `omarchy dock visibility off` komutunu kullanın.

Yeni çalışma alanları ve `Super + L` ile kendine ait bir düzen vermedikleriniz, varsayılan düzeni kullanır. Varsayılanı değiştirmek, penceresi olmayan her çalışma alanını ona sıfırlar; üzerinde pencereler olan biri ise sahip olduğu düzeni korur. Dock'a simge durumuna küçültülmüş bir pencere, ayrıldığı çalışma alanında hala bir pencere olarak sayılır. Bunu _Appearance > Workspace Layout_ altında seçin: Tiling, Floating ya da Scrolling. `omarchy hyprland workspace layout default scrolling` bunu bir terminalden ayarlar.

### Pencereleri gruplama

Pencereler `Super + G` kullanılarak gruplanabilir. Bir gruba girdiğinizde, o etkinken başlattığınız her pencere gruba ait olur. Bu gruplanmış pencereler arasında `Super + Ctrl + Arrow Left/Right` kullanarak ya da sıralı olarak gruplanmış pencerelere doğrudan gitmek için `Super + Alt + 1/2/3/4` kullanarak gezinebilirsiniz.

Bir pencereyi `Super + Alt + G` ile gruptan çıkarabilir ya da tekrar `Super + G` tuşuna basarak tüm grubu dağıtabilirsiniz. Son olarak, grup dışındaki pencereleri `Super + Alt + Arrows` ile grubun içine taşıyabilirsiniz.

### Pencereleri dışarı çıkarma

Bir pencereyi `Super + O` ile çalışma alanı tahsisinden dışarı çıkarabilirsiniz. Bu, onu gittiğiniz her çalışma alanında sizi takip eden yüzen bir pencere olarak sabitler. Video oynatıcılar ve benzerleri için harikadır.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad çalışma alanı

O anda bulunduğunuz çalışma alanının üzerine binen özel, tam boyutlu bir scratchpad çalışma alanı vardır. Üzerindekilere `Super + S` kullanarak erişirsiniz ve pencereleri oraya `Super + Alt + S` kullanarak yerleştirirsiniz.

Mevcut çalışma alanından ayrılmadan hızlıca etkileşim kurmak istediğiniz kontroller ya da bir terminal için iyi çalışır.

### Quake konsolu

Son olarak, o anda bulunduğunuz çalışma alanının üzerine aşağı açılan yarım yükseklikte bir Quake konsolu vardır. Onu `Super + the key above Tab` ile açıp kapatırsınız (ABD düzenlerinde grave) ve oraya `Super + Shift + the key above Tab` kullanarak bir pencere yerleştirirsiniz.

İlk açıldığında, varsayılan agent'ınızı başlatır ya da henüz bir tane seçmediyseniz bir tane seçmenizi ister. Konsol tek bir pencere tutarken, ekranı kaplamak yerine ortalanmış bir panel olarak aşağı açılır. Ona ikinci bir uygulama koyarsanız tam genişliğe geri döner, böylece ikisinin yan yana oturacak yeri olur.

Bir pencereyi scratchpad'den ya da konsoldan çıkarmak için, onu `Super + Shift + 1` gibi bir tuşla doğrudan başka bir çalışma alanına gönderin.

### Alışmak biraz zaman alıyor!

Masaüstünüzde bu şekilde gezinmeye alışmak biraz zaman alır, ama alıştığınızda geleneksel fareyle çalışan bir masaüstü deneyimine geri dönmek zor olacaktır!
