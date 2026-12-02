# Gezinme

Omarchy'de her şey klavyeyle olur — _HER ŞEY!_ Sistem ilk başladığında, yalnızca fareyle kelimenin tam anlamıyla hiçbir şey yapamazsınız. Ama `Super + Space` tuşlarına basarak Omarchy Menüsünü açabilirsiniz ve buradan neredeyse her şeyi yapabilirsiniz.

Ama Omarchy menüsünün, çoğu zaman sistemi kullanmanın ana yolu olması bile amaçlanmıyor. Bundan daha hızlı olabiliriz! En önemli uygulamaların tümü doğrudan tek tek kısayol tuşlarına bağlıdır. Terminali `Super + Return` ile, tarayıcıyı `Super + Shift + Return` ile başlatırsınız. Birini diğerinin ardından deneyin; Hyprland döşemesinin büyüsünü iş başında göreceksiniz:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Ardından `Super + J` tuşlarına basarak bunları yan yana yerine üst üste yığabilirsiniz:

 ![navigation-stacked](images/navigation-stacked.webp)

Onları yan yana konumlarına geri döndürmek için `Super + J` tuşlarına tekrar basın. Ardından, pencereleri değiştirmek için tarayıcıdayken `Super + Shift + Arrow Right` tuşlarını deneyin.

Şimdi Activity izleyicisini başlatmak için `Super + Shift + T` tuşlarını deneyin. Bu, sürükleyebileceğiniz bir başlık çubuğu ve simge durumuna küçültme, ekranı kaplama, döşeme ve kapatma düğmeleriyle birlikte yüzen bir pencere olarak görünür. Her yüzen pencere, nerede olursa olsun bir tane alır. Onu döşeme düğmesini veya `Super + T` tuşlarını kullanarak döşeyebilirsiniz (ve döşenmiş bir pencerenin başlık çubuğu olmadığı için, yeniden yüzen yapmak üzere aynı tuşlara tekrar basın). Şimdi dosya yöneticisini açmak için `Super + Shift + F` tuşlarına basın. Düzenli bir dörtlü kurulumunuz olacak:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Etkin olmasını istediğiniz pencere arasında `Super + Arrow` ile gezinirsiniz. Bu, odağı değiştirir ve imleci yeni uygulamanın merkezine taşır. Bir ekranın kenarında, o taraftaki monitörde devam eder.

`Super + Shift + 2` tuşlarına basarsanız, o anda odaklanılan uygulamayı ikinci çalışma alanına taşırsınız. `Super + Shift + 1` onu geri taşır. (Ve `Super + Shift + Alt + 2`, o anda odaklanılan uygulamayı, ona geçmeden ikinci çalışma alanına taşır).

Birden fazla monitörde, her monitörün kendine ait 1'den 10'a kadar çalışma alanları vardır. `Super + 2`, üzerinde bulunduğunuz monitörün ikinci çalışma alanına gider ve her monitörün üst çubuğu kendi çalışma alanlarını ve gösterdiğini gösterir. `Super + Tab`, üzerinde bulunduğunuz monitördeki çalışma alanları arasında geçiş yapar. `Super + Shift + Ctrl + Arrows`, üzerinde bulunduğunuz pencereyi o yöndeki monitöre, onun gösterdiği çalışma alanına taşır ve `Super + Shift + Alt + Arrows`, üzerinde bulunduğunuz çalışma alanını o yöndeki monitöre taşır; orada, boşsa aynı numarayı alır. Bir monitör, fişini çektiğinizde çalışma alanlarını korur: bunlar başka bir ekranınkine katılır, onun zaten sahip olduklarından sonra numaralandırılır ve monitör geri geldiğinde eski numaralarının altına geri döner.

`Super` tuşunu basılı tutup fareyle bir pencereye tıklarsanız, onun oturduğu yeri yeniden düzenleyebilirsiniz. `Super` tuşunu basılı tutup farenin sağ düğmesini kullanırsanız, pencereyi serbestçe yeniden boyutlandırabilirsiniz.

Bir pencereyi `Super + W` veya `Super + Q` ile kapatırsınız (ve tüm pencereleri `Ctrl + Alt + Delete` ile kapatırsınız).

Ayrıca `Super + F` ile tam ekrana, hatta `Super + Alt + F` ile yalnızca tam genişliğe (üst çubuğu koruyarak) veya `Super + Ctrl + F` ile bir pencere içinde tam ekrana geçebilirsiniz (YouTube için iyi!).

### Dwindle ve kayan düzen karşılaştırması

Omarchy'nin varsayılan düzeni dwindle olarak adlandırılır. Açtığınız tüm pencereleri, onları küçültmek zorunda kalsa bile, tek bir çalışma alanında her zaman görünür tutar.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ama bir çalışma alanını, pencerelerin görünür ekran kenarının ötesinde yan yana sıralandığı kayan düzene çevirmeyi de seçebilirsiniz. Ya da onu, pencerelerin serbestçe üst üste bindiği ve onları kendiniz yerleştirdiğiniz yüzen düzene getirebilirsiniz.

`Super + L` tuşlarına basmak tek bir çalışma alanını yüzen yapar, tekrar basmak onu kayan yapar ve üçüncü bir basış onu dwindle düzenine geri döndürür. `Super + Alt + L` bunlar arasında diğer yönde gider. Zaten yüzen bir pencere — `Super + T` ile çıkardığınız bir pencere veya her zaman yüzen açılan bir uygulama — çalışma alanı döşemeye geri döndüğünde yüzen kalır. Üst çubuk, üzerinde bulunduğunuz çalışma alanını düzeniyle işaretler: dwindle için bir kare, yüzen için bir üçgen ve kayan için bir daire. O işarete tıklamak da düzeni değiştirir; buna sahip dizüstü bilgisayarlardaki ekran tuşu da öyle yapar.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Seçim çalışma alanı başına yapılır ve kalıcıdır. Yani 1. çalışma alanını göz atma için dwindle düzeninde, 2. çalışma alanını kod için kayan düzende tutabilirsiniz ve yeniden başlatmadan sonra o şekilde geri gelirler.

Kayan düzeni varsayılan olarak kullanmak isterseniz, bunu `~/.config/hypr/looknfeel.lua` içinde ayarlayabilirsiniz:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Yüzen çalışma alanları

Yüzen bir çalışma alanı geleneksel bir masaüstü gibi çalışır: pencereler üst üste biner ve onları kendiniz taşıyıp boyutlandırırsınız. Her pencere, temanızın renklerinde, simge durumuna küçültme, ekranı kaplama, döşeme ve kapatma düğmeleri olan bir başlık çubuğu alır. `Super + M` de odaklanılan pencereyi simge durumuna küçültür. Simge durumuna küçültülmüş bir pencere dock'ta bekler; geri getirmek için uygulamasına tıklayın. Bir pencereyi öne getirmek için ona tıklayın. Onu herhangi bir kenardan veya köşeden yeniden boyutlandırın. Üst çubuğu görünürde tutarken pencereyi ekranı kaplatmak için bir başlık çubuğuna çift tıklayın ve eski boyutunu geri almak için tekrar çift tıklayın. Chrome ve diğer Chromium tabanlı tarayıcılar, Disks ve Document Viewer başlık çubuğunu atlar ve bunun yerine kendi üst bilgilerini kullanır; `Super + Alt + F` onları ekranı kaplatır ve `Super + M` onları simge durumuna küçültür.

Her çalışma alanının bir dock'u vardır; sabitlediğiniz uygulamalarınız, çalışan her şey ve uygulamalar düğmesinin arkasında her uygulamanın bir ızgarası bulunur; `Super + Alt + Space` ve Omarchy menüsündeki _Uygulamalar_ da onu açar. Kaldırmak için ızgaradaki bir uygulamaya sağ tıklayın veya `Delete` tuşuna basın. Açmak veya penceresini öne getirmek için bir uygulamaya tıklayın; pencereleri arasında geçiş yapmak için tekrar tıklayın. Files yalnızca üzerinde bulunduğunuz çalışma alanından bir pencereyi geri getirir ve aksi takdirde yeni bir tane açar; Terminal ve Agent her zaman başka bir tane başlatır, ancak simge durumuna küçültülmüş bir pencere önce geri gelir. Orta tıklama yeni bir pencere açar. Bir simgeyi taşımak için dock boyunca sürükleyin; çalışan bir uygulamayı diğerlerinin arasına sürüklemek onu orada tutar. Bir uygulamayı dock'ta tutmak, çıkarmak veya kapatmak için sağ tıklayın. Dock, bir çalışma alanı boşken dışarıda kalır ve çalışma alanının bir penceresi olduğunda, işaretçi kenarına ulaşana kadar gizlenir. Tam ekran bir pencere onu tamamen gizler. Dock'u oraya taşımak için uygulamalar düğmesini ekranın başka bir kenarına doğru sürükleyin. Bir kenar seçmek için _Konum_, varsayılan düzeni _Görünüm > Çalışma Alanı Düzeni_'nin yaptığı gibi ayarlamak için _Düzen_ ve dock'u her zaman açık tutmak, ilk uygulamanın onu gizlemesini sağlamak veya her zaman gizli tutmak için _Görünürlük_ seçenekleri için ona sağ tıklayın. `omarchy dock visibility always` bunu bir terminalden ayarlar. Simgeler, arkalarındaki her şeyi bulanıklaştıran camsı bir rafın üzerinde durur; aynı menüdeki _Arka Plan > Temiz_, _Görünüm > Dock > Dock Arka Planı > Dock'u Temizle_ ve `omarchy dock background none` komutunun yaptığı gibi, bunun yerine onları çıplak bırakır. Konum ayrıca _Görünüm > Dock > Dock Konumu_ altındadır ve `omarchy dock position left` bunu bir terminalden ayarlar. Dock'ta tuttuğunuz uygulamalar, çalışmadıkları sırada soluktur. Dock'u kapatmak için _Görünüm > Dock > Dock Görünürlüğü > Dock'u Devre Dışı Bırak_ seçeneğini veya `omarchy dock visibility off` komutunu kullanın.

Yeni çalışma alanları ve `Super + L` ile kendine ait bir düzen vermediğiniz tüm çalışma alanları varsayılan düzeni kullanır. Varsayılanı değiştirmek, penceresi olmayan her çalışma alanını ona sıfırlar; üzerinde pencereler olan bir çalışma alanı ise sahip olduğu düzeni korur. Dock'a simge durumuna küçültülmüş bir pencere, hâlâ ayrıldığı çalışma alanında bir pencere olarak sayılır. Onu _Görünüm > Çalışma Alanı Düzeni_ altında seçin: Döşeme, Yüzen veya Kayan. `omarchy hyprland workspace layout default scrolling` bunu bir terminalden ayarlar.

### Pencereleri gruplama

Pencereler `Super + G` kullanılarak gruplandırılabilir. Bir grubun içine girdiğinizde, o etkin iken başlattığınız her pencere gruba ait olur. Bu gruplanmış pencereler arasında `Super + Ctrl + Arrow Left/Right` kullanarak veya doğrudan sıralı gruplanmış pencerelere gitmek için `Super + Alt + 1/2/3/4` kullanarak hareket edebilirsiniz.

Bir pencereyi `Super + Alt + G` ile grubun dışına taşıyabilir veya `Super + G` tuşlarına tekrar basarak tüm grubu dağıtabilirsiniz. Son olarak, grup dışındaki pencereleri `Super + Alt + Arrows` ile grubun içine taşıyabilirsiniz.

### Pencereleri çıkarma

Bir pencereyi `Super + O` ile çalışma alanı tahsisinden çıkarabilirsiniz. Bu, onu gittiğiniz her çalışma alanında sizi takip eden yüzen bir pencere olarak sabitler. Video oynatıcılar ve benzerleri için harika.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Karalama alanı çalışma alanı

Üzerinde bulunduğunuz çalışma alanının üstüne binen özel, tam boyutlu bir karalama alanı çalışma alanı vardır. Üzerindekilere `Super + S` kullanarak erişirsiniz ve pencereleri oraya `Super + Alt + S` kullanarak yerleştirirsiniz.

Mevcut çalışma alanından ayrılmadan hızlıca etkileşim kurmak istediğiniz kontroller veya bir terminal için iyi çalışır.

### Quake konsolu

Son olarak, üzerinde bulunduğunuz çalışma alanının üzerine inen yarım yükseklikte bir Quake konsolu vardır. Onu `Super + the key above Tab` (ABD düzenlerinde grave) ile açıp kapatın ve oraya `Super + Shift + the key above Tab` kullanarak bir pencere yerleştirin.

İlk açıldığında, varsayılan agent'ınızı başlatır veya henüz bir tane seçmediyseniz bir tane seçmenizi ister. Konsol tek bir pencere tutarken, ekranı kaplamak yerine ortalanmış bir panel olarak iner. Üzerine ikinci bir uygulama koyun; iki uygulamanın yan yana oturması için alana sahip olması amacıyla tam genişliğe geri döner.

Bir pencereyi karalama alanından veya konsoldan taşımak için, onu `Super + Shift + 1` gibi bir tuşla doğrudan başka bir çalışma alanına gönderin.

### Alışmak biraz zaman alıyor!

Masaüstünüzde bu şekilde gezinmeye alışmak biraz zaman alır, ama alıştığınızda geleneksel fareyle sürülen bir masaüstü deneyimine geri dönmek zor olacak!
