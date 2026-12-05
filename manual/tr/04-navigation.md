# Gezinme

Omarchy'de her şey klavyeyle olur — _HER ŞEY!_ Sistem ilk başladığında, üst çubuk ve dock ile birlikte boş bir çalışma alanı karşınıza gelir ve dock'taki bir uygulamaya ya da çubuktaki Omarchy logosuna tıklayabilirsiniz. Ama hızlı yol, Omarchy Menüsünü açmak için `Super + Space` tuşlarına basmaktır ve buradan hemen hemen her şeyi yapabilirsiniz.

Ama Omarchy menüsü, çoğu zaman sistemi kullanmanın ana yolu olarak bile tasarlanmadı. Bundan daha hızlı olabiliriz! En önemli uygulamaların hepsi doğrudan tek tek kısayol tuşlarına bağlıdır. Terminali `Super + Return` ile, bir tarayıcıyı `Super + Shift + Return` ile başlatırsınız. Birini ardı ardına deneyin, Hyprland'in döşeme büyüsünü iş başında göreceksiniz:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Ardından yan yana değil üst üste dizmek için `Super + J` tuşlarına basabilirsiniz:

 ![navigation-stacked](images/navigation-stacked.webp)

Yan yana konumlarına geri döndürmek için tekrar `Super + J` tuşlarına basın. Ardından pencereleri takas etmek için tarayıcıdayken `Super + Shift + Arrow Right` tuşlarını deneyin.

Şimdi Activity izleyicisini başlatmak için `Super + Shift + T` tuşlarını deneyin. Bu, sürükleyebileceğiniz bir başlık çubuğu ve simge durumuna küçültme, ekranı kaplama, döşeme ve kapatma düğmeleriyle birlikte yüzen bir pencere olarak görünür. Nerede olursa olsun her yüzen pencere bir tane alır. Döşeme düğmesini ya da `Super + T` tuşlarını kullanarak döşeyebilirsiniz (ve tekrar yüzen hale getirmek için ona tekrar basın, çünkü döşenmiş bir pencerenin başlık çubuğu yoktur). Şimdi dosya yöneticisini açmak için `Super + Shift + F` tuşlarına basın. Düzgün bir dörtlü düzeniniz olacak:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Aktif olmasını istediğiniz pencereler arasında `Super + Arrow` ile gezinirsiniz. Bu, odağı değiştirir ve imleci yeni uygulamanın merkezine taşır. Bir ekranın kenarında, o taraftaki monitöre devam eder.

`Super + Shift + 2` tuşlarına basarsanız, o anda odaklanılan uygulamayı ikinci çalışma alanına taşırsınız. `Super + Shift + 1` onu geri taşır. (Ve `Super + Shift + Alt + 2`, o anda odaklanılan uygulamayı ona geçiş yapmadan ikinci çalışma alanına taşır).

Birden fazla monitörde, her monitörün kendine ait 1'den 10'a kadar çalışma alanları vardır. `Super + 2`, üzerinde olduğunuz monitörün ikinci çalışma alanına gider ve her monitörün üst çubuğu kendi çalışma alanlarını ve gösterdiğini gösterir. `Super + Tab`, üzerinde olduğunuz monitördeki çalışma alanları arasında dolaşır. `Super + Shift + Ctrl + Arrows`, üzerinde olduğunuz pencereyi o yöndeki monitöre, onun gösterdiği çalışma alanının üzerine taşır ve `Super + Shift + Alt + Arrows`, üzerinde olduğunuz çalışma alanını o yöndeki monitörün üzerine taşır, orada boşsa aynı numarayı alır. Bir monitör, fişini çektiğinizde çalışma alanlarını korur: başka bir ekranınkiler arasına, onun zaten sahip olduklarından sonra numaralandırılarak katılırlar ve monitör geri geldiğinde eski numaralarının altına geri dönerler.

`Super` tuşunu basılı tutup fareyle bir pencereye tıklarsanız, onun oturduğu yeri yeniden düzenleyebilirsiniz. `Super` tuşunu basılı tutup farenin sağ düğmesini kullanırsanız, pencereyi serbestçe yeniden boyutlandırabilirsiniz.

Bir pencereyi `Super + W` ya da `Super + Q` ile kapatırsınız (ve tüm pencereleri `Ctrl + Alt + Delete` ile kapatırsınız).

Ayrıca `Super + F` ile tam ekrana, hatta `Super + Alt + F` ile yalnızca tam genişliğe (üst çubuğu koruyarak) ya da `Super + Ctrl + F` ile bir pencere içinde tam ekrana geçebilirsiniz (YouTube için iyidir!).

### Dwindle ve scrolling düzeni

Omarchy'nin varsayılan düzenine dwindle denir. Açtığınız tüm pencereleri tek bir çalışma alanında her zaman görünür tutar, onları küçültmek zorunda kalsa bile.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ama bir çalışma alanını, pencerelerin yan yana, ekranın görünür kenarının ötesine dizildiği scrolling düzenine çevirmeyi de seçebilirsiniz. Ya da pencerelerin serbestçe üst üste bindiği ve onları kendiniz yerleştirdiğiniz yüzen düzene getirebilirsiniz.

`Super + L` tuşlarına basmak tek bir çalışma alanını yüzen yapar, tekrar basmak onu scrolling yapar ve üçüncü bir basış onu dwindle düzenine geri döndürür. `Super + Alt + L` bunların arasında öteki yönden gider. Zaten yüzen bir pencere — `Super + T` ile dışarı çıkardığınız ya da her zaman yüzen açılan bir uygulama — çalışma alanı döşemeye geri döndüğünde yüzen kalmaya devam eder. Üst çubuk, üzerinde olduğunuz çalışma alanını düzeniyle işaretler: dwindle için bir kare, yüzen için bir üçgen ve scrolling için bir daire. O işarete tıklamak da düzeni dolaştırır, buna sahip dizüstü bilgisayarlardaki ekran tuşu da öyle yapar.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Seçim çalışma alanı başınadır ve kalıcıdır. Yani çalışma alanı 1'i gezinmek için dwindle üzerinde, çalışma alanı 2'yi kod için scrolling üzerinde tutabilirsiniz ve yeniden başlatmanın ardından o şekilde geri gelirler.

Scrolling düzenini varsayılan olarak kullanmak isterseniz, bunu `~/.config/hypr/looknfeel.lua` içinde ayarlayabilirsiniz:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Yüzen çalışma alanları

Yüzen bir çalışma alanı geleneksel bir masaüstü gibi çalışır: pencereler üst üste biner ve onları kendiniz taşıyıp boyutlandırırsınız. Her pencere, temanızın renklerinde, simge durumuna küçültme, ekranı kaplama, döşeme ve kapatma düğmeleri olan bir başlık çubuğu alır. `Super + M` de odaklanılan pencereyi simge durumuna küçültür. Simge durumuna küçültülmüş bir pencere dock'ta bekler; geri getirmek için uygulamasına tıklayın. İleri getirmek için bir pencereye tıklayın. Onu herhangi bir kenardan ya da köşeden yeniden boyutlandırın. Üst çubuğu görünürde tutarak pencereyi ekranı kaplatmak için bir başlık çubuğuna çift tıklayın, eski boyutunu geri almak için tekrar çift tıklayın. Chrome ve Chromium tabanlı diğer tarayıcılar aynı başlık çubuğunu alır, çünkü Omarchy onları sistem başlık çubuğunu kullanacak şekilde ayarlar. Kendi çerçevesine geri çevirdiğiniz bir tarayıcı başlık çubuğunu atlar ve bunun yerine kendi başlığını kullanır; `Super + Alt + F` onu ekranı kaplatır ve `Super + M` onu simge durumuna küçültür.

Her çalışma alanının, sabitlenmiş uygulamalarınız, çalışan her şey ve uygulamalar düğmesinin arkasındaki her uygulamanın bir ızgarası ile birlikte bir dock'ı vardır; bunu `Super + Alt + Space` ve Omarchy menüsündeki _Uygulamalar_ da açar. Kaldırmak için ızgaradaki bir uygulamaya sağ tıklayın ya da `Delete` tuşuna basın. Açmak ya da penceresini ileri getirmek için bir uygulamaya tıklayın; pencereleri arasında dolaşmak için tekrar tıklayın. Files yalnızca üzerinde olduğunuz çalışma alanından bir pencereyi geri getirir, aksi halde yeni bir tane açar ve Terminal ile Agent her zaman bir başkasını başlatır, ancak simge durumuna küçültülmüş bir pencere önce geri gelir. Orta tıklama yeni bir pencere açar. Taşımak için bir simgeyi dock boyunca sürükleyin; çalışan bir uygulamayı diğerlerinin arasına sürüklemek onu orada tutar. Bir uygulamayı dock'ta tutmak, çıkarmak ya da kapatmak için sağ tıklayın. Dock, bir çalışma alanı boşken dışarıda kalır ve çalışma alanının bir penceresi olduğunda, işaretçi kenarına ulaşana kadar gizlenir. Tam ekran bir pencere onu tamamen gizler. Dock'ı oraya taşımak için uygulamalar düğmesini ekranın başka bir kenarına doğru sürükleyin. Bir kenar seçmek için _Konum_, varsayılan düzeni _Görünüm > Çalışma Alanı Düzeni_ gibi ayarlamak için _Düzen_ ve dock'ı her zaman açık tutmak, ilk uygulamanın onu gizlemesini sağlamak ya da her zaman gizli tutmak için _Görünürlük_ seçenekleri için ona sağ tıklayın. `omarchy dock visibility always` bunu bir terminalden ayarlar. Simgeler boş bir çalışma alanında çıplak durur ve çalışma alanının bir penceresi olduğunda, arkalarındaki her şeyi bulanıklaştıran camsı bir raf üzerinde durur; aynı menüdeki _Arka Plan_, _Görünüm > Dock > Dock Arka Planı_ ve `omarchy dock background glassy` gibi, onları bunun yerine her zaman _Camsı_ ya da _Şeffaf_ tutar. Konum da _Görünüm > Dock > Dock Konumu_ altındadır ve `omarchy dock position left` onu bir terminalden ayarlar. Dock'ta tuttuğunuz uygulamalar çalışmadıkları sırada soluktur. Dock'ı kapatmak için _Görünüm > Dock > Dock Görünürlüğü > Dock'ı Devre Dışı Bırak_ seçeneğini ya da `omarchy dock visibility off` komutunu kullanın.

Yeni çalışma alanları ve `Super + L` ile kendine ait bir düzen vermedikleriniz, varsayılan düzeni kullanır. Varsayılanı değiştirmek, penceresi olmayan her çalışma alanını ona sıfırlar, penceresi olan ise sahip olduğu düzeni korur. Dock'a simge durumuna küçültülmüş bir pencere, ayrıldığı çalışma alanında hâlâ bir pencere olarak sayılır. Onu _Görünüm > Çalışma Alanı Düzeni_ altında seçin: Döşeme, Yüzen ya da Scrolling. `omarchy hyprland workspace layout default scrolling` onu bir terminalden ayarlar.

### Pencereleri gruplama

Pencereler `Super + G` kullanılarak gruplandırılabilir. Bir grubun içinde olduğunuzda, o aktifken başlattığınız her pencere gruba ait olur. Bu gruplandırılmış pencereler arasında `Super + Ctrl + Arrow Left/Right` kullanarak ya da sıralı olarak gruplandırılmış pencerelere doğrudan gitmek için `Super + Alt + 1/2/3/4` kullanarak hareket edebilirsiniz.

Bir pencereyi `Super + Alt + G` ile gruplandırmanın dışına taşıyabilir ya da tekrar `Super + G` tuşlarına basarak tüm grubu dağıtabilirsiniz. Son olarak, grubun dışındaki pencereleri `Super + Alt + Arrows` ile içine taşıyabilirsiniz.

### Pencereleri dışarı çıkarma

Bir pencereyi `Super + O` ile çalışma alanı tahsisinin dışına çıkarabilirsiniz. Bu, onu hangi çalışma alanına giderseniz gidin sizi takip eden yüzen bir pencere olarak sabitler. Video oynatıcılar ve benzerleri için harikadır.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad çalışma alanı

O anda üzerinde olduğunuz çalışma alanının üzerine binen özel, tam boyutlu bir scratchpad çalışma alanı vardır. Üzerindekilere `Super + S` kullanarak erişirsiniz ve pencereleri oraya `Super + Alt + S` kullanarak yerleştirirsiniz.

Mevcut çalışma alanından ayrılmadan hızlıca etkileşim kurmak istediğiniz kontroller ya da bir terminal için iyi çalışır.

### Quake konsolu

Son olarak, o anda üzerinde olduğunuz çalışma alanının üzerine açılan yarım yükseklikte bir Quake konsolu vardır. Onu `Super + Tab'ın üstündeki tuş` (ABD düzenlerinde grave) ile açıp kapatırsınız ve oraya `Super + Shift + Tab'ın üstündeki tuş` kullanarak bir pencere yerleştirirsiniz.

İlk açıldığında, varsayılan agent'ınızı başlatır ya da henüz bir tane seçmediyseniz bir tane seçmenizi ister. Konsol tek bir pencere tutarken, ekranı kaplamak yerine ortalanmış bir panel olarak açılır. Üzerine ikinci bir uygulama koyun, tam genişliğe geri döner, böylece ikisinin yan yana oturacak yeri olur.

Bir pencereyi scratchpad'den ya da konsoldan taşımak için, onu `Super + Shift + 1` gibi bir tuşla doğrudan başka bir çalışma alanına gönderin.

### Alışması biraz zaman alıyor!

Masaüstünüzde bu şekilde gezinmeye alışmak biraz zaman alır, ama bir kez alıştığınızda, geleneksel fareyle sürülen bir masaüstü deneyimine geri dönmek zor olacaktır!
