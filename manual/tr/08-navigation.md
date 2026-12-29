# Pencereler ve Çalışma Alanları

Omarchy döşemeli bir masaüstüdür: pencereler üst üste binmek yerine ekranı dolduracak şekilde düzenlenir ve aralarında, ayrıca çalışma alanları (sanal masaüstleri) arasında klavyeden geçiş yaparsınız. Omarchy'de her şey klavyeyle olur. _HER ŞEY!_

Sistem ilk başladığında, üst çubuk ve dock ile birlikte boş bir çalışma alanı elde edersiniz ve dock'taki bir uygulamaya ya da üst çubuktaki Omarchy logosuna tıklayabilirsiniz. Ama hızlı yol, Omarchy menüsünü göstermek için `Super + Space` tuşlarına basmaktır ve buradan hemen hemen her şeyi yapabilirsiniz.

![Üstte üst çubuk ve altta sabitlenmiş uygulamaların dock'u ile boş bir çalışma alanı](images/navigation-dock.webp)

Ama Omarchy menüsü, çoğu zaman sistemi kullanmanın ana yolu olarak bile tasarlanmamıştır. Bundan daha hızlı olabilirsiniz! En önemli uygulamaların hepsi doğrudan ayrı kısayol tuşlarına bağlıdır. Terminali `Super + Return` ile ve bir tarayıcıyı `Super + Shift + Return` ile başlatırsınız. Birini diğerinin ardından deneyin, Hyprland'in döşemesinin büyüsünü iş başında göreceksiniz:

![Yan yana döşenmiş bir tarayıcı ve bir terminal](images/navigation-browser-terminal.webp)

Ardından bunları yan yana yerine üst üste dizmek için `Super + J` tuşlarına basabilirsiniz:

![Terminalin üstüne dizilmiş tarayıcı](images/navigation-stacked.webp)

Yan yana konumlarına döndürmek için tekrar `Super + J` tuşlarına basın. Ardından tarayıcıdayken pencereleri takas etmek için `Super + Shift + Arrow Right` tuşlarını deneyin.

Şimdi Activity Monitor'ü başlatmak için `Super + Shift + T` tuşlarını deneyin. Bu, sürükleyebileceğiniz bir başlık çubuğu ve simge durumuna küçültme, ekranı kaplama, döşeme ve kapatma düğmeleriyle birlikte yüzen bir pencere olarak görünür. Her yüzen pencere, nerede olursa olsun bir tane alır. Döşeme düğmesini ya da `Super + T` tuşlarını kullanarak döşeyebilirsiniz (ve döşenmiş bir pencerenin başlık çubuğu olmadığı için tekrar yüzen hale getirmek üzere aynı tuşa tekrar basabilirsiniz). Şimdi dosya yöneticisini açmak için `Super + Shift + F` tuşlarına basın. Düzenli bir dörtlü kurulumunuz olacak:

![Dört döşenmiş pencere: tarayıcı, terminal, activity monitor ve dosya yöneticisi](images/navigation-fourway-tiling.webp)

### Gezinme

Bunlar bütün gün kullanacağınız kısayol tuşlarıdır. Tam liste [kısayollar](10-hotkeys.md) içindedir ve `Super + K` bunu ekranda gösterir.

| Kısayol | İşlev |
| --- | --- |
| `Super + Arrow` | Odağı o yöndeki pencereye taşıyın. İmleç onun ortasına gider ve bir ekranın kenarında odak, o taraftaki monitöre devam eder |
| `Super + Shift + Arrow` | Pencereyi o yöndeki pencereyle takas edin |
| `Super + 2` | İkinci çalışma alanına gidin |
| `Super + Shift + 2` | Odaklanılan pencereyi ikinci çalışma alanına taşıyın (`Super + Shift + 1` onu geri taşır) |
| `Super + Shift + Alt + 2` | Odaklanılan pencereyi ona geçiş yapmadan ikinci çalışma alanına taşıyın |
| `Super + W` veya `Super + Q` | Pencereyi kapatın |
| `Ctrl + Alt + Delete` | Tüm pencereleri kapatın |
| `Super + F` | Tam ekran |
| `Super + Alt + F` | Üst çubuğu koruyarak tam genişlik |
| `Super + Ctrl + F` | Pencere içinde tam ekran (YouTube için iyidir!) |

`Super` tuşunu basılı tutar ve fareyle bir pencereye tıklarsanız, onun nerede duracağını yeniden düzenleyebilirsiniz. `Super` tuşunu basılı tutar ve farede sağ düğmeyi kullanırsanız, pencereyi serbestçe yeniden boyutlandırabilirsiniz.

### Birden fazla monitör

Birden fazla monitörle, her monitörün kendine ait 1'den 10'a kadar çalışma alanları vardır ve her monitörün üst çubuğu kendi çalışma alanlarını ve gösterdiği çalışma alanını gösterir.

- `Super + 2`, üzerinde olduğunuz monitörün ikinci çalışma alanına gider.
- `Super + Tab`, üzerinde olduğunuz monitördeki çalışma alanları arasında geçiş yapar.
- `Super + Shift + Ctrl + Arrows`, üzerinde olduğunuz pencereyi o yöndeki monitöre, onun gösterdiği çalışma alanına taşır.
- `Super + Shift + Alt + Arrows`, üzerinde olduğunuz çalışma alanını o yöndeki monitörün üzerine taşır; orada boşsa aynı numarayı alır.

Bir monitör, fişini çektiğinizde çalışma alanlarını korur: bunlar başka bir ekranınkine katılır, onun zaten sahip olduklarından sonra numaralandırılır ve monitör geri geldiğinde eski numaralarının altına geri döner.

### Dwindle ve kaydırmalı düzen

Omarchy'nin varsayılan düzeni dwindle olarak adlandırılır. Açtığınız tüm pencereleri, onları küçültmek zorunda kalsa bile, tek bir çalışma alanında her zaman görünür tutar.

![Tek bir çalışma alanını paylaşan üç pencereyle dwindle düzeni](images/navigation-dwindle-layout.webp)

Ama bir çalışma alanını, pencerelerin ekranın görünür kenarının ötesinde yan yana sıralandığı kaydırmalı düzene dönüştürmeyi de seçebilirsiniz. Ya da pencerelerin serbestçe üst üste bindiği ve onları kendiniz yerleştirdiğiniz yüzen düzene getirebilirsiniz.

![İki tam yükseklikte pencere ve çalışma alanı düzeninin kaydırmalı olarak ayarlandığına dair bir bildirimle kaydırmalı düzen](images/navigation-scrolling-layout.webp)

`Super + L` tuşlarına basmak tek bir çalışma alanını yüzen yapar, tekrar basmak onu kaydırmalı yapar ve üçüncü bir basış onu dwindle'a döndürür. `Super + Alt + L` bunlardan diğer yönde geçer.

Üst çubuk, üzerinde olduğunuz çalışma alanını düzeniyle işaretler: dwindle için bir kare, yüzen için bir üçgen ve kaydırmalı için bir daire. O işarete tıklamak da düzeni değiştirir ve dizüstü bilgisayarlarda bulunan ekran tuşu da öyle yapar.

Seçim çalışma alanı başına yapılır ve kalıcıdır. Yani 1. çalışma alanını gezinmek için dwindle'da ve 2. çalışma alanını kod için kaydırmalıda tutabilirsiniz ve bunlar yeniden başlatmanın ardından o şekilde geri gelir.

Her durumda yüzen bir pencere (`Super + T` ile çıkardığınız bir pencere ya da her zaman yüzen açılan bir uygulama), çalışma alanı döşemeye geri döndüğünde yüzen kalır.

### Varsayılan düzen

Yeni çalışma alanları ve `Super + L` ile kendine ait bir düzen vermedikleriniz, varsayılan düzeni kullanır. Bunu _Görünüm > Çalışma Alanı Düzeni_ altında seçin: Döşeme, Yüzen veya Kaydırmalı. `omarchy hyprland workspace layout default scrolling` bunu bir terminalden ayarlar.

Varsayılanı değiştirmek, penceresi olmayan her çalışma alanını ona sıfırlar; üzerinde pencereler olan biri ise sahip olduğu düzeni korur. Dock'a simge durumuna küçültülmüş bir pencere, hâlâ ayrıldığı çalışma alanındaki bir pencere olarak sayılır.

### Yüzen çalışma alanları

Yüzen bir çalışma alanı geleneksel bir masaüstü gibi çalışır: pencereler üst üste biner ve onları kendiniz taşıyıp boyutlandırırsınız. Her pencere, temanızın renklerinde, simge durumuna küçültme, ekranı kaplama, döşeme ve kapatma düğmeleriyle birlikte bir başlık çubuğu alır.

![Her birinde başlık çubuğu ve simge durumuna küçültme, ekranı kaplama, döşeme ve kapatma düğmeleri olan üst üste binen pencerelerle yüzen bir çalışma alanı](images/navigation-floating-workspace.webp)

- Öne getirmek için bir pencereye tıklayın.
- Onu herhangi bir kenardan ya da köşeden yeniden boyutlandırın.
- Üst çubuğu görünürde tutarken pencereyi ekranı kaplamak için bir başlık çubuğuna çift tıklayın ve eski boyutunu geri almak için tekrar çift tıklayın.
- `Super + M` de odaklanılan pencereyi simge durumuna küçültür. Simge durumuna küçültülmüş bir pencere dock'ta bekler; geri getirmek için uygulamasına tıklayın.

Chrome ve diğer Chromium tabanlı tarayıcılar aynı başlık çubuğunu alır, çünkü Omarchy onları sistem başlık çubuğunu kullanacak şekilde ayarlar. Kendi çerçevesine geri çevirdiğiniz bir tarayıcı başlık çubuğunu atlar ve bunun yerine kendi üstbilgisini kullanır; `Super + Alt + F` onu ekranı kaplar ve `Super + M` onu simge durumuna küçültür.

### Dock

Her çalışma alanında, sabitlenmiş uygulamalarınız, çalışan her şey ve her uygulamanın ızgarasını açan bir uygulamalar düğmesiyle birlikte bir dock bulunur. `Super + Alt + Space` ve Omarchy menüsündeki _Uygulamalar_ da o ızgarayı açar. Dock, bir çalışma alanı boşken dışarıda durur ve çalışma alanında bir pencere olduğunda, işaretçi kenarına ulaşana kadar gizlenir. Tam ekran bir pencere onu tamamen gizler.

![İki döşenmiş pencerenin, dosya yöneticisi ve Neovim'in üzerinde gösterilen dock](images/navigation-dock-windows.webp)

![Bir arama alanı ve yüklü her uygulama için bir simgeyle uygulamalar ızgarası](images/navigation-apps-grid.webp)

| Bunu yapın | Bunun için |
| --- | --- |
| Bir uygulamaya tıklayın | Onu açın ya da penceresini öne getirin. Pencereleri arasında geçiş yapmak için tekrar tıklayın |
| Bir uygulamaya orta tıklayın | Yeni bir pencere açın |
| Bir uygulamaya sağ tıklayın | Onu dock'ta tutun, çıkarın ya da kapatın |
| Bir simgeyi dock boyunca sürükleyin | Onu taşıyın. Çalışan bir uygulamayı diğerlerinin arasına sürüklemek onu orada tutar |
| Uygulamalar düğmesini ekranın başka bir kenarına doğru sürükleyin | Dock'u oraya taşıyın |
| Uygulamalar düğmesine sağ tıklayın | _Konum_, _Düzen_, _Görünürlük_ ve _Arka Plan_ ayarlarını yapın |
| Izgaradaki bir uygulamaya sağ tıklayın ya da `Delete` tuşuna basın | Onu kaldırın |

Birkaç uygulama tıklamaya farklı yanıt verir. Dosyalar yalnızca üzerinde olduğunuz çalışma alanından bir pencereyi geri getirir ve aksi halde yeni bir tane açar. Terminal ve Agent her zaman başka bir pencere başlatır, ancak simge durumuna küçültülmüş bir pencere önce geri gelir. Dock'ta tuttuğunuz uygulamalar çalışmıyorken soluktur.

Uygulamalar düğmesinin menüsü, Omarchy menüsündeki _Görünüm_ ve bir terminaldeki komutların hepsi aynı ayarları değiştirir:

| Ayar | Ne yapar | Omarchy menüsünde | Bir terminalden |
| --- | --- | --- | --- |
| _Konum_ | Dock'un oturduğu ekran kenarını seçer | _Görünüm > Dock > Konum_ | `omarchy dock position left` |
| _Düzen_ | [varsayılan düzeni](#the-default-layout) ayarlar | _Görünüm > Çalışma Alanı Düzeni_ | `omarchy hyprland workspace layout default scrolling` |
| _Görünürlük_ | Dock'u her zaman açık tutar, ilk uygulamanın onu gizlemesini sağlar ya da her zaman gizli tutar | _Görünüm > Dock > Görünürlük_ | `omarchy dock visibility always` |
| _Arka Plan_ | Simgeleri her zaman _Camsı_ ya da _Saydam_ tutar | _Görünüm > Dock > Arka Plan_ | `omarchy dock background glassy` |

Bir arka plan ayarlamadıkça, simgeler boş bir çalışma alanında çıplak durur ve çalışma alanında bir pencere olduğunda, arkalarında ne varsa bulanıklaştıran camsı bir raf üzerinde durur.

Dock'u kapatmak için _Görünüm > Dock > Görünürlük > Devre Dışı Bırak_ seçeneğini ya da `omarchy dock visibility off` komutunu kullanın. O zaman, çubukta bir [pencere listesi veya menü çubuğu](09-the-top-bar.md#a-taskbar-or-a-menu-bar) olmadığı sürece, yalnızca bir pencere simge durumuna küçültüldüğünde o pencereyi geri alabilmeniz için dışarı çıkar.

### Masaüstü simgeleri

Masaüstü, geldiği haliyle çıplaktır. _Görünüm > Masaüstü Simgeleri_, bilgisayarınız, ev klasörünüz, belgeleriniz, diskiniz, ağınız, tarayıcınız, terminaliniz, ayarlarınız ve çöpünüz için masaüstünün sol ya da sağ tarafına simgeler yerleştirir. Açmak için birine çift tıklayın.

Yalnızca bazılarına sahip olmak için, istediklerinizi sırayla adlandırın:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Pencereleri gruplama

Bir grup, sekmeler gibi tek bir döşemeyi paylaşan birkaç penceredir. Pencereleri `Super + G` kullanarak gruplarsınız. Bir gruba girdikten sonra, o aktifken başlattığınız her pencere gruba ait olur. Bu gruplandırılmış pencereler arasında `Super + Ctrl + Arrow Left/Right` tuşlarını kullanarak ya da sıralı olarak gruplandırılmış pencerelere doğrudan gitmek için `Super + Alt + 1/2/3/4` tuşlarını kullanarak geçiş yapabilirsiniz.

Bir pencereyi `Super + Alt + G` ile gruplamanın dışına taşıyabilir ya da tekrar `Super + G` tuşlarına basarak tüm grubu dağıtabilirsiniz. Son olarak, grubun dışındaki pencereleri `Super + Alt + Arrows` ile içine taşıyabilirsiniz.

### Pencereleri çıkarma

Bir pencereyi `Super + O` ile çalışma alanı tahsisinden çıkarabilirsiniz. Bu, onu gittiğiniz her çalışma alanında sizi takip eden yüzen bir pencere olarak sabitler. Video oynatıcılar ve benzerleri için harikadır.

![İki döşenmiş pencerenin üzerinde çıkarılmış ve yüzen activity monitor](images/navigation-popped-window.webp)

### Scratchpad çalışma alanı

Şu anda üzerinde olduğunuz çalışma alanının üzerine binen özel, tam boyutlu bir scratchpad çalışma alanı vardır. Üzerindekilere `Super + S` kullanarak erişirsiniz ve oraya `Super + Alt + S` kullanarak pencereler yerleştirirsiniz.

Mevcut çalışma alanından ayrılmadan hızlıca etkileşim kurmak istediğiniz kontroller ya da bir terminal için iyi çalışır.

### Quake konsolu

Son olarak, şu anda üzerinde olduğunuz çalışma alanının üzerine açılan yarı yükseklikte bir Quake konsolu vardır. Onu `Super + the key above Tab` ile açıp kapatın (ABD düzenlerinde grave) ve oraya `Super + Shift + the key above Tab` kullanarak bir pencere yerleştirin.

İlk açıldığında bir terminal başlatır. Orada bunun yerine varsayılan [ajanınızı](32-ai.md) isterseniz, onu _Kurulum > Klavye > Qconsole_ altında seçin. Bu ayar var olmadan önce kurulan makineler, siz değiştirene kadar ajanda kalır.

Konsol tek bir pencere tutarken, ekranı kaplamak yerine ortalanmış bir panel olarak açılır. Üzerine ikinci bir uygulama koyun, iki tanesinin yan yana oturması için alan olması amacıyla tam genişliğe geri döner.

Bir pencereyi scratchpad'den ya da konsoldan taşımak için, onu `Super + Shift + 1` gibi bir şeyle doğrudan başka bir çalışma alanına gönderin.

### Alışması biraz zaman alıyor!

Masaüstünüzde bu şekilde gezinmeye alışmak biraz zaman alır, ama alıştığınızda geleneksel fareyle sürülen bir masaüstü deneyimine geri dönmek zor olacaktır!
