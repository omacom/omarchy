# Pencereler ve Çalışma Alanları

Omarchy döşemeli bir masaüstüdür: pencereler üst üste binmek yerine ekranı dolduracak şekilde kendilerini düzenler ve siz de aralarında, ayrıca çalışma alanları (sanal masaüstleri) arasında klavyeden geçiş yaparsınız. Omarchy'de her şey klavye üzerinden gerçekleşir. _HER ŞEY!_

Bunu öğrenmenin en hızlı yolu Omi'nin size göstermesine izin vermektir: Omarchy menüsünde _Öğren > Omi ile Tur_ seçeneğini seçin veya yeni bir kurulumda aldığınız bildirime tıklayın. O birkaç uygulama açar, onları etrafta taşır ve sonra kısayol tuşlarını sizin denemenizi sağlar. Bu birkaç dakika sürer, ses kapalıysa açar ve `Super + D` ile durur.

Sistem ilk başladığında, üst çubuk ve dock ile birlikte boş bir çalışma alanı alırsınız ve dock'taki bir uygulamaya veya üst çubuktaki Omarchy logosuna tıklayabilirsiniz. Ancak hızlı yol, Omarchy menüsünü ortaya çıkarmak için `Super + Space` tuşlarına basmaktır ve buradan hemen hemen her şeyi yapabilirsiniz.

![Üstte üst çubuk ve altta sabitlenmiş uygulamaların dock'u ile boş bir çalışma alanı](images/navigation-dock.webp)

Ancak Omarchy menüsünün çoğu zaman sistemi çalıştırmanın ana yolu olması bile amaçlanmamıştır. Bundan daha hızlı olabilirsiniz! En önemli uygulamaların tümü doğrudan ayrı kısayol tuşlarına bağlıdır. Terminali `Super + Return` ile ve bir tarayıcıyı `Super + Shift + Return` ile başlatırsınız. Birbiri ardına deneyin, Hyprland döşemesinin büyüsünü iş başında göreceksiniz:

![Yan yana döşenmiş bir tarayıcı ve bir terminal](images/navigation-browser-terminal.webp)

Ardından `Super + J` tuşlarına basarak onları yan yana yerine üst üste istifleyebilirsiniz:

![Terminalin üstüne istiflenmiş tarayıcı](images/navigation-stacked.webp)

Yan yana konumlarına döndürmek için tekrar `Super + J` tuşlarına basın. Ardından pencereleri takas etmek için tarayıcıdayken `Super + Shift + Arrow Right` tuşlarını deneyin.

Şimdi Activity Monitor'ü başlatmak için `Super + Shift + T` tuşlarını deneyin. Bu, sürükleyebileceğiniz bir başlık çubuğu ve onu küçültme, büyütme, döşeme ve kapatma düğmeleriyle birlikte yüzen bir pencere olarak görünecektir. Her yüzen pencere, nerede olursa olsun bir tane alır. Onu döşeme düğmesini veya `Super + T` kullanarak döşeyebilirsiniz (ve tekrar yüzen hale getirmek için buna tekrar basın, çünkü döşemeli bir pencerenin başlık çubuğu yoktur). Şimdi dosya yöneticisini açmak için `Super + Shift + F` tuşlarına basın. Düzgün bir dörtlü düzeniniz olacak:

![Dört döşemeli pencere: tarayıcı, terminal, etkinlik izleyicisi ve dosya yöneticisi](images/navigation-fourway-tiling.webp)

### Etrafta dolaşma

Bunlar bütün gün kullanacağınız kısayol tuşlarıdır. Tam liste [kısayol tuşları](10-hotkeys.md) içindedir ve `Super + K` onu ekranda gösterir.

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + Arrow` | Odağı o yöndeki pencereye taşır. İmleç onun merkezine gider ve bir ekranın kenarında odak o taraftaki monitöre devam eder |
| `Super + Shift + Arrow` | Pencereyi o yöndeki pencereyle takas eder |
| `Super + 2` | İkinci çalışma alanına gider |
| `Super + Shift + 2` | Odaklanmış pencereyi ikinci çalışma alanına taşır (`Super + Shift + 1` onu geri taşır) |
| `Super + Shift + Alt + 2` | Odaklanmış pencereyi ona geçiş yapmadan ikinci çalışma alanına taşır |
| `Super + W` veya `Super + Q` | Pencereyi kapatır |
| `Ctrl + Alt + Delete` | Tüm pencereleri kapatır |
| `Super + F` | Tam ekran |
| `Super + Alt + F` | Üst çubuğu koruyarak tam genişlik |
| `Super + Ctrl + F` | Pencere içinde tam ekran (YouTube için harika!) |

`Super` tuşunu basılı tutar ve fareyle bir pencereye tıklarsanız, onun oturduğu yeri yeniden düzenleyebilirsiniz. `Super` tuşunu basılı tutar ve farede sağ düğmeyi kullanırsanız, pencereyi serbestçe yeniden boyutlandırabilirsiniz.

### Birden fazla monitör

Birden fazla monitörle, her monitörün kendine ait 1'den 10'a kadar çalışma alanları vardır ve her monitörün üst çubuğu kendi çalışma alanlarını ve gösterdiğini gösterir.

- `Super + 2` üzerinde bulunduğunuz monitörün ikinci çalışma alanına gider.
- `Super + Tab` üzerinde bulunduğunuz monitördeki çalışma alanları arasında geçiş yapar.
- `Super + Shift + Ctrl + Arrows` üzerinde bulunduğunuz pencereyi o yöndeki monitöre, onun gösterdiği çalışma alanına taşır.
- `Super + Shift + Alt + Arrows` üzerinde bulunduğunuz çalışma alanını o yöndeki monitörün üzerine taşır, burada boşsa aynı numarayı alır.

Bir monitör fişini çektiğinizde çalışma alanlarını korur: onlar başka bir ekranınkine katılır, onun zaten sahip olduklarından sonra numaralandırılır ve monitör geri döndüğünde eski numaralarının altına geri giderler.

### Dwindle ve kayan yerleşim

Omarchy'nin varsayılan yerleşimine dwindle denir. Tek bir çalışma alanında açtığınız tüm pencereleri, onları küçültmek zorunda kalsa bile her zaman görünür tutar.

![Tek bir çalışma alanını paylaşan üç pencereyle dwindle yerleşimi](images/navigation-dwindle-layout.webp)

Ancak bir çalışma alanını, pencerelerin ekranın görünür kenarının ötesinde yan yana sıralandığı kayan yerleşime çevirmeyi de seçebilirsiniz. Veya onu, pencerelerin serbestçe üst üste bindiği ve onları kendiniz yerleştirdiğiniz yüzen yapabilirsiniz.

![İki tam yükseklikte pencere ve çalışma alanı yerleşiminin kayan olarak ayarlandığını belirten bir bildirim ile kayan yerleşim](images/navigation-scrolling-layout.webp)

`Super + L` tuşlarına basmak tek bir çalışma alanını yüzen yapar, tekrar basmak onu kayan yapar ve üçüncü bir basış onu dwindle'a döndürür. `Super + Alt + L` diğer yönden içlerinden geçer.

Üst çubuk, üzerinde bulunduğunuz çalışma alanını yerleşimiyle işaretler: dwindle için bir kare, yüzen için bir üçgen ve kayan için bir daire. Bu işarete tıklamak da yerleşimi döndürür ve sahip olan dizüstü bilgisayarlardaki ekran tuşu da öyle yapar.

Seçim çalışma alanı başınadır ve kalıcıdır. Yani 1. çalışma alanını gezinmek için dwindle'da ve 2. çalışma alanını kod için kayanda tutabilirsiniz ve onlar bir yeniden başlatmadan sonra bu şekilde geri gelirler.

Her halükarda yüzen bir pencere (`Super + T` ile dışarı çıkardığınız veya her zaman yüzen açılan bir uygulama) çalışma alanı döşemeye geri döndüğünde yüzen kalır.

### Varsayılan yerleşim

Yeni çalışma alanları ve `Super + L` ile kendilerine ait bir yerleşim vermedikleriniz varsayılan yerleşimi kullanır. Onu _Görünüm > Çalışma Alanı Yerleşimi_ altında seçin: Döşeme, Yüzen veya Kayan. `omarchy hyprland workspace layout default scrolling` onu bir terminalden ayarlar.

Varsayılanı değiştirmek, penceresi olmayan her çalışma alanını ona sıfırlar, üzerinde pencereleri olan ise sahip olduğu yerleşimi korur. Dock'a küçültülmüş bir pencere hâlâ ayrıldığı çalışma alanındaki bir pencere olarak sayılır.

### Yüzen çalışma alanları

Yüzen bir çalışma alanı geleneksel bir masaüstü gibi çalışır: pencereler üst üste biner ve onları kendiniz taşır ve boyutlandırırsınız. Her pencere, temanızın renklerinde, küçültme, büyütme, döşeme ve kapatma düğmeleriyle bir başlık çubuğu alır.

![Her birinde başlık çubuğu ve küçültme, büyütme, döşeme ve kapatma düğmeleri olan üst üste binen pencerelerle yüzen bir çalışma alanı](images/navigation-floating-workspace.webp)

- Öne getirmek için bir pencereye tıklayın.
- Onu herhangi bir kenardan veya köşeden yeniden boyutlandırın.
- Üst çubuğu görünürde tutarken pencereyi büyütmek için bir başlık çubuğuna çift tıklayın ve eski boyutunu geri almak için tekrar yapın.
- `Super + M` odaklanmış pencereyi de küçültür. Küçültülmüş bir pencere dock'ta bekler; onu geri getirmek için uygulamasına tıklayın.

Chrome ve diğer Chromium tabanlı tarayıcılar aynı başlık çubuğunu alır, çünkü Omarchy onları sistem başlık çubuğunu kullanacak şekilde ayarlar. Kendi çerçevesine geri döndürdüğünüz bir tarayıcı başlık çubuğunu atlar ve bunun yerine kendi başlığını kullanır; `Super + Alt + F` onu büyütür ve `Super + M` onu küçültür.

### Dock

Her çalışma alanının, sabitlenmiş uygulamalarınız, çalışan her şey ve her uygulamanın bir ızgarasını açan bir uygulamalar düğmesiyle bir dock'u vardır. `Super + Alt + Space` ve Omarchy menüsündeki _Uygulamalar_ da bu ızgarayı açar. Dock, bir çalışma alanı boşken dışarıda kalır ve çalışma alanının bir penceresi olduğunda işaretçi onun kenarına ulaşana kadar gizlenir. Tam ekran bir pencere onu tamamen gizler.

![İki döşemeli pencere, dosya yöneticisi ve Neovim üzerinde gösterilen dock](images/navigation-dock-windows.webp)

![Bir arama alanı ve kurulu her uygulama için bir simge ile uygulamalar ızgarası](images/navigation-apps-grid.webp)

| Bunu yapın | Bunun için |
| --- | --- |
| Bir uygulamaya tıklayın | Onu açın veya penceresini öne getirin. Pencereleri arasında geçiş yapmak için tekrar tıklayın |
| Bir uygulamaya orta tıklayın | Yeni bir pencere açın |
| Bir uygulamaya sağ tıklayın | Onu dock'ta tutun, çıkarın veya kapatın |
| Bir simgeyi dock boyunca sürükleyin | Onu taşıyın. Çalışan bir uygulamayı diğerlerinin arasına sürüklemek onu orada tutar |
| Uygulamalar düğmesini ekranın başka bir kenarına doğru sürükleyin | Dock'u oraya taşıyın |
| Uygulamalar düğmesine sağ tıklayın | _Konum_, _Yerleşim_, _Görünürlük_ ve _Arka Plan_ ayarlarını yapın |
| Izgarada bir uygulamaya sağ tıklayın veya `Delete` tuşuna basın | Onu kaldırın |

Birkaç uygulama tıklamaya farklı cevap verir. Files yalnızca üzerinde bulunduğunuz çalışma alanından bir pencereyi geri getirir ve aksi takdirde yeni bir tane açar. Terminal ve Agent her zaman başka bir pencere başlatır, ancak küçültülmüş bir pencere önce geri gelir. Dock'ta tuttuğunuz uygulamalar çalışmıyorken solukturlar.

Uygulamalar düğmesinin menüsü, Omarchy menüsündeki _Görünüm_ ve bir terminaldeki komutların tümü aynı ayarları değiştirir:

| Ayar | Ne işe yarar | Omarchy menüsünde | Bir terminalden |
| --- | --- | --- | --- |
| _Konum_ | Dock'un oturduğu ekran kenarını seçer | _Görünüm > Dock > Konum_ | `omarchy dock position left` |
| _Yerleşim_ | [Varsayılan yerleşimi](#the-default-layout) ayarlar | _Görünüm > Çalışma Alanı Yerleşimi_ | `omarchy hyprland workspace layout default scrolling` |
| _Görünürlük_ | Dock'u her zaman açık tutar, ilk uygulamanın onu gizlemesini sağlar veya her zaman gizli tutar | _Görünüm > Dock > Görünürlük_ | `omarchy dock visibility always` |
| _Arka Plan_ | Simgeleri her zaman _Glassy_ veya _Clear_ tutar | _Görünüm > Dock > Arka Plan_ | `omarchy dock background glassy` |

Bir arka plan ayarlamadıkça, simgeler boş bir çalışma alanında çıplak durur ve çalışma alanının bir penceresi olduğunda arkalarındaki her şeyi bulanıklaştıran cam gibi bir rafta durur.

Dock'u kapatmak için _Görünüm > Dock > Görünürlük > Devre Dışı Bırak_ veya `omarchy dock visibility off` kullanın. Daha sonra yalnızca bir pencere küçültüldüğünde, o pencereyi geri alabilmeniz için dışarı çıkar, çubukta bir [pencere listesi veya menü çubuğu](09-the-top-bar.md#a-taskbar-or-a-menu-bar) olmadıkça.

### Masaüstü simgeleri

Masaüstü geldiği haliyle çıplaktır. _Görünüm > Masaüstü Simgeleri_ bilgisayarınız, ev klasörünüz, belgeleriniz, diskiniz, ağınız, tarayıcınız, terminaliniz, ayarlarınız ve çöpünüz için simgeleri onun sol veya sağ tarafına koyar. Açmak için birine çift tıklayın.

Yalnızca bazılarına sahip olmak için, istediklerinizi sırayla adlandırın:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Pencereleri gruplama

Bir grup, sekmeler gibi tek bir döşemeyi paylaşan birkaç penceredir. Pencereleri `Super + G` kullanarak gruplarsınız. Bir gruba girdikten sonra, bu aktifken başlattığınız her pencere gruba ait olacaktır. Bu gruplandırılmış pencereler arasında `Super + Ctrl + Arrow Left/Right` kullanarak veya sırayla gruplandırılmış pencerelere doğrudan gitmek için `Super + Alt + 1/2/3/4` kullanarak hareket edebilirsiniz.

Bir pencereyi `Super + Alt + G` ile gruplandırmanın dışına taşıyabilir veya tekrar `Super + G` tuşlarına basarak tüm grubu dağıtabilirsiniz. Son olarak, grup dışındaki pencereleri `Super + Alt + Arrows` ile içine taşıyabilirsiniz.

### Pencereleri dışarı çıkarma

Bir pencereyi `Super + O` ile çalışma alanı tahsisinden dışarı çıkarabilirsiniz. Bu onu, gittiğiniz her çalışma alanında sizi takip eden yüzen bir pencere olarak sabitler. Video oynatıcılar ve benzerleri için harika.

![İki döşemeli pencerenin üzerinde dışarı çıkarılmış ve yüzen etkinlik izleyicisi](images/navigation-popped-window.webp)

### Karalama defteri çalışma alanı

Şu anda üzerinde bulunduğunuz çalışma alanının üzerinde katman olarak duran özel, tam boyutlu bir karalama defteri çalışma alanı vardır. Üzerindekilere `Super + S` kullanarak erişirsiniz ve pencereleri oraya `Super + Alt + S` kullanarak yerleştirirsiniz.

Mevcut çalışma alanından ayrılmadan hızlıca etkileşimde bulunmak istediğiniz kontroller veya bir terminal için iyi çalışır.

### Quake konsolu

Son olarak, şu anda üzerinde bulunduğunuz çalışma alanının üzerine açılan yarım yükseklikte bir Quake konsolu vardır. Onu `Super + the key above Tab` (ABD düzenlerinde grave) ile açıp kapatın ve oraya bir pencereyi `Super + Shift + the key above Tab` kullanarak yerleştirin.

İlk açıldığında, bir terminal başlatır. Orada bunun yerine varsayılan [ajanınızı](32-ai.md) tercih ederseniz, onu _Kurulum > Klavye > Qconsole_ altında seçin. Bu ayar var olmadan önce kurulan makineler, siz değiştirene kadar ajanda kalır.

Konsol tek bir pencere tutarken, ekranı kapsamak yerine ortalanmış bir panel olarak açılır. Üzerine ikinci bir uygulama koyun ve iki tanesinin yan yana oturacak alanı olması için tam genişliğe geri döner.

Bir pencereyi karalama defterinden veya konsoldan taşımak için, onu `Super + Shift + 1` gibi bir şeyle doğrudan başka bir çalışma alanına gönderin.

### Alışmak biraz zaman alıyor!

Masaüstünüzde bu şekilde dolaşmaya alışmak biraz zaman alır, ancak bir kez alıştığınızda geleneksel fareyle yönetilen bir masaüstü deneyimine geri dönmek zor olacaktır!
