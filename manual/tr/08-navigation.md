# Pencereler ve Çalışma Alanları

Omarchy döşemeli bir masaüstüdür: pencereler üst üste binmek yerine ekranı dolduracak şekilde dizilir ve aralarında, ayrıca çalışma alanları (sanal masaüstleri) arasında klavyeden geçiş yaparsınız. Omarchy'de her şey klavyeyle olur. _HER ŞEY!_

Sistem ilk başladığında, üst çubuk ve dock ile boş bir çalışma alanı görürsünüz ve dock'taki bir uygulamaya ya da üst çubuktaki Omarchy logosuna tıklayabilirsiniz. Ama hızlı yol `Super + Space` tuşlarına basıp Omarchy menüsünü açmaktır ve buradan hemen hemen her şeyi yapabilirsiniz.

![Üstte üst çubuk ve altta sabitlenmiş uygulamaların dock'u ile boş bir çalışma alanı](images/navigation-dock.webp)

Ama Omarchy menüsü çoğu zaman sistemi kullanmanın ana yolu olarak bile tasarlanmadı. Bundan daha hızlı olabilirsiniz! En önemli uygulamaların hepsi doğrudan tek tek kısayol tuşlarına bağlıdır. Terminali `Super + Return` ile, bir tarayıcıyı `Super + Shift + Return` ile başlatırsınız. Birbiri ardına deneyin, Hyprland'in döşeme büyüsünü iş başında göreceksiniz:

![Yan yana döşenmiş bir tarayıcı ve bir terminal](images/navigation-browser-terminal.webp)

Ardından `Super + J` tuşlarına basarak bunları yan yana yerine üst üste istifleyebilirsiniz:

![Terminalin üstüne istiflenmiş tarayıcı](images/navigation-stacked.webp)

Yan yana konumlarına döndürmek için `Super + J` tuşlarına tekrar basın. Ardından tarayıcıdayken `Super + Shift + Arrow Right` tuşlarını deneyerek pencereleri takas edin.

Şimdi Activity Monitor'ü başlatmak için `Super + Shift + T` tuşlarını deneyin. Bu, sürükleyebileceğiniz bir başlık çubuğu ve simge durumuna küçültme, ekranı kaplama, döşeme ve kapatma düğmeleriyle kayan bir pencere olarak görünür. Her kayan pencere, nerede olursa olsun böyle bir çubuk alır. Döşeme düğmesiyle ya da `Super + T` ile döşeyebilirsiniz (döşenmiş bir pencerenin başlık çubuğu olmadığı için aynı tuşa tekrar basmak onu tekrar kayan yapar). Şimdi dosya yöneticisini açmak için `Super + Shift + F` tuşlarına basın. Düzenli bir dörtlü kurulumunuz olacak:

![Dört döşenmiş pencere: tarayıcı, terminal, activity monitor ve dosya yöneticisi](images/navigation-fourway-tiling.webp)

### Etrafta dolaşma

Bunlar bütün gün kullanacağınız kısayol tuşlarıdır. Tam liste [hotkeys](10-hotkeys.md) içindedir ve `Super + K` bunu ekranda gösterir.

| Kısayol | İşlev |
| --- | --- |
| `Super + Arrow` | Odağı o yöndeki pencereye taşır. İmleç onun merkezine gider ve bir ekranın kenarında odak o taraftaki monitöre devam eder |
| `Super + Shift + Arrow` | Pencereyi o yöndeki pencereyle takas eder |
| `Super + 2` | İkinci çalışma alanına gider |
| `Super + Shift + 2` | Odaktaki pencereyi ikinci çalışma alanına taşır (`Super + Shift + 1` onu geri taşır) |
| `Super + Shift + Alt + 2` | Odaktaki pencereyi ona geçiş yapmadan ikinci çalışma alanına taşır |
| `Super + W` veya `Super + Q` | Pencereyi kapatır |
| `Ctrl + Alt + Delete` | Tüm pencereleri kapatır |
| `Super + F` | Tam ekran |
| `Super + Alt + F` | Üst çubuğu koruyarak tam genişlik |
| `Super + Ctrl + F` | Pencere içinde tam ekran (YouTube için iyi!) |

`Super` tuşunu basılı tutup fareyle bir pencereye tıklarsanız onun oturduğu yeri yeniden düzenleyebilirsiniz. `Super` tuşunu basılı tutup farenin sağ düğmesini kullanırsanız pencereyi serbestçe yeniden boyutlandırabilirsiniz.

### Birden fazla monitör

Birden fazla monitörle, her monitörün kendine ait 1'den 10'a kadar çalışma alanları vardır ve her monitörün üst çubuğu kendi çalışma alanlarını ve gösterdiğini gösterir.

- `Super + 2` üzerinde bulunduğunuz monitörün ikinci çalışma alanına gider.
- `Super + Tab` üzerinde bulunduğunuz monitördeki çalışma alanları arasında dolaşır.
- `Super + Shift + Ctrl + Arrows` üzerinde bulunduğunuz pencereyi o yöndeki monitöre, onun gösterdiği çalışma alanına taşır.
- `Super + Shift + Alt + Arrows` üzerinde bulunduğunuz çalışma alanını o yöndeki monitöre taşır; orada boşsa aynı numarayı alır.

Bir monitör, fişini çektiğinizde çalışma alanlarını korur: bunlar başka bir ekranınkine katılır, onun zaten sahip olduklarından sonra numaralandırılır ve monitör döndüğünde eski numaralarının altına geri gider.

### Dwindle ve kaydırmalı yerleşim karşılaştırması

Omarchy'nin varsayılan yerleşimi dwindle olarak adlandırılır. Bir çalışma alanında açtığınız tüm pencereleri, onları küçültmek zorunda kalsa bile her zaman görünür tutar.

![Bir çalışma alanını paylaşan üç pencereyle dwindle yerleşimi](images/navigation-dwindle-layout.webp)

Ama bir çalışma alanını, pencerelerin ekranın görünür kenarının ötesinde yan yana sıralandığı kaydırmalı yerleşime döndürmeyi de seçebilirsiniz. Ya da onu, pencerelerin serbestçe üst üste bindiği ve kendiniz yerleştirdiğiniz kayan yerleşim yapabilirsiniz.

![İki tam yükseklikte pencere ve çalışma alanı yerleşiminin kaydırmalı olarak ayarlandığına dair bir bildirimle kaydırmalı yerleşim](images/navigation-scrolling-layout.webp)

`Super + L` tuşlarına basmak tek bir çalışma alanını kayan yapar, tekrar basmak onu kaydırmalı yapar ve üçüncü bir basış onu dwindle'a döndürür. `Super + Alt + L` bunlardan diğer yönde geçer.

Üst çubuk, üzerinde bulunduğunuz çalışma alanını yerleşimiyle işaretler: dwindle için bir kare, kayan için bir üçgen ve kaydırmalı için bir daire. O işarete tıklamak da yerleşimi döndürür, dizüstü bilgisayarlarda bulunan ekran tuşu da öyle.

Seçim çalışma alanı başınadır ve kalıcıdır. Yani 1. çalışma alanını gezinmek için dwindle'da ve 2. çalışma alanını kod için kaydırmalıda tutabilirsiniz ve yeniden başlatmadan sonra da o şekilde geri gelirler.

Zaten kayan bir pencere (`Super + T` ile çıkardığınız ya da her zaman kayan açılan bir uygulama) çalışma alanı döşemeye geri döndüğünde kayan kalır.

### Varsayılan yerleşim

Yeni çalışma alanları ve `Super + L` ile kendine ait bir yerleşim vermedikleriniz varsayılan yerleşimi kullanır. Bunu _Appearance > Workspace Layout_ altında seçin: Tiling, Floating veya Scrolling. `omarchy hyprland workspace layout default scrolling` bunu bir terminalden ayarlar.

Varsayılanı değiştirmek, penceresi olmayan her çalışma alanını ona sıfırlar; üzerinde pencereler olan biri sahip olduğu yerleşimi korur. Dock'a simge durumuna küçültülmüş bir pencere hâlâ ayrıldığı çalışma alanındaki bir pencere olarak sayılır.

### Kayan çalışma alanları

Kayan bir çalışma alanı geleneksel bir masaüstü gibi çalışır: pencereler üst üste biner ve onları kendiniz taşıyıp boyutlandırırsınız. Her pencere, temanızın renklerinde, simge durumuna küçültme, ekranı kaplama, döşeme ve kapatma düğmeleriyle bir başlık çubuğu alır.

![Her birinde başlık çubuğu ile simge durumuna küçültme, ekranı kaplama, döşeme ve kapatma düğmeleri olan, üst üste binen pencerelerle kayan bir çalışma alanı](images/navigation-floating-workspace.webp)

- Bir pencereyi öne getirmek için tıklayın.
- Onu herhangi bir kenardan ya da köşeden yeniden boyutlandırın.
- Üst çubuğu görünürde tutarken pencereyi ekranı kaplatmak için bir başlık çubuğuna çift tıklayın ve eski boyutunu geri almak için tekrar çift tıklayın.
- `Super + M` de odaktaki pencereyi simge durumuna küçültür. Simge durumuna küçültülmüş bir pencere dock'ta bekler; uygulamasına tıklayarak onu geri getirin.

Chrome ve diğer Chromium tabanlı tarayıcılar aynı başlık çubuğunu alır, çünkü Omarchy onları sistem başlık çubuğunu kullanacak şekilde ayarlar. Kendi çerçevesine geri çevirdiğiniz bir tarayıcı başlık çubuğunu atlar ve bunun yerine kendi başlığını kullanır; `Super + Alt + F` onu ekranı kaplatır ve `Super + M` onu simge durumuna küçültür.

### Dock

Her çalışma alanının, sabitlenmiş uygulamalarınız, çalışan her şey ve her uygulamanın bir ızgarasını açan bir uygulamalar düğmesiyle bir dock'u vardır. `Super + Alt + Space` ve Omarchy menüsündeki _Apps_ de o ızgarayı açar. Bir çalışma alanı boşken dock dışarıda kalır ve çalışma alanının bir penceresi olduğunda işaretçi kenarına ulaşana kadar gizlenir. Tam ekran bir pencere onu tamamen gizler.

![Dosya yöneticisi ve Neovim olmak üzere iki döşenmiş pencerenin üzerinde gösterilen dock](images/navigation-dock-windows.webp)

![Bir arama alanı ve kurulu her uygulama için bir simgeyle uygulamalar ızgarası](images/navigation-apps-grid.webp)

| Bunu yapın | Bunun için |
| --- | --- |
| Bir uygulamaya tıklayın | Onu açar ya da penceresini öne getirir. Pencereleri arasında dolaşmak için tekrar tıklayın |
| Bir uygulamaya orta tıklayın | Yeni bir pencere açar |
| Bir uygulamaya sağ tıklayın | Onu dock'ta tutar, çıkarır ya da kapatır |
| Bir simgeyi dock boyunca sürükleyin | Onu taşır. Çalışan bir uygulamayı diğerlerinin arasına sürüklemek onu orada tutar |
| Uygulamalar düğmesini ekranın başka bir kenarına doğru sürükleyin | Dock'u oraya taşır |
| Uygulamalar düğmesine sağ tıklayın | _Position_, _Layout_, _Visibility_ ve _Background_ ayarlarını yapar |
| Izgaradaki bir uygulamaya sağ tıklayın ya da `Delete` tuşuna basın | Onu kaldırır |

Birkaç uygulama bir tıklamaya farklı yanıt verir. Files yalnızca üzerinde bulunduğunuz çalışma alanından bir pencereyi geri getirir ve aksi hâlde yeni bir tane açar. Terminal ve Agent her zaman başka bir pencere başlatır, ancak simge durumuna küçültülmüş bir pencere önce geri gelir. Dock'ta tuttuğunuz uygulamalar çalışmıyorken soluktur.

Uygulamalar düğmesinin menüsü, Omarchy menüsündeki _Appearance_ ve bir terminaldeki komutların hepsi aynı ayarları değiştirir:

| Ayar | Ne işe yarar | Omarchy menüsünde | Bir terminalden |
| --- | --- | --- | --- |
| _Position_ | Dock'un oturduğu ekran kenarını seçer | _Appearance > Dock > Dock Position_ | `omarchy dock position left` |
| _Layout_ | [Varsayılan yerleşimi](#the-default-layout) ayarlar | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Dock'u her zaman açık tutar, ilk uygulamanın onu gizlemesini sağlar ya da her zaman gizli tutar | _Appearance > Dock > Dock Visibility_ | `omarchy dock visibility always` |
| _Background_ | Simgeleri her zaman _Glassy_ ya da _Clear_ tutar | _Appearance > Dock > Dock Background_ | `omarchy dock background glassy` |

Bir arka plan ayarlamadıkça, simgeler boş bir çalışma alanında çıplak durur ve çalışma alanının bir penceresi olduğunda arkalarındaki her şeyi bulanıklaştıran cam gibi bir rafta durur.

Dock'u kapatmak için _Appearance > Dock > Dock Visibility > Disable Dock_ seçeneğini ya da `omarchy dock visibility off` komutunu kullanın.

### Pencereleri gruplama

Bir grup, sekmeler gibi tek bir döşemeyi paylaşan birkaç penceredir. Pencereleri `Super + G` kullanarak gruplarsınız. Bir gruptayken, o etkin iken başlattığınız her pencere gruba ait olur. Bu gruplanmış pencereler arasında `Super + Ctrl + Arrow Left/Right` kullanarak ya da sıralı olarak gruplanmış pencerelere doğrudan gitmek için `Super + Alt + 1/2/3/4` kullanarak geçiş yapabilirsiniz.

Bir pencereyi `Super + Alt + G` ile gruptan çıkarabilir ya da `Super + G` tuşlarına tekrar basarak tüm grubu dağıtabilirsiniz. Son olarak, grup dışındaki pencereleri `Super + Alt + Arrows` ile içine taşıyabilirsiniz.

### Pencereleri çıkarma

Bir pencereyi `Super + O` ile çalışma alanı tahsisinden çıkarabilirsiniz. Bu, onu gittiğiniz her çalışma alanında sizi takip eden kayan bir pencere olarak sabitler. Video oynatıcılar ve benzerleri için harika.

![İki döşenmiş pencerenin üzerinde kayan şekilde çıkarılmış activity monitor](images/navigation-popped-window.webp)

### Scratchpad çalışma alanı

Üzerinde bulunduğunuz çalışma alanının üstüne binen özel, tam boyutlu bir scratchpad çalışma alanı vardır. Üzerindekilere `Super + S` kullanarak erişirsiniz ve oraya `Super + Alt + S` kullanarak pencere yerleştirirsiniz.

Mevcut çalışma alanından ayrılmadan hızlıca etkileşim kurmak istediğiniz kontroller ya da bir terminal için iyi çalışır.

### Quake konsolu

Son olarak, üzerinde bulunduğunuz çalışma alanının üzerine aşağı açılan yarım yükseklikte bir Quake konsolu vardır. Onu `Super + the key above Tab` (US yerleşimlerinde grave) ile açıp kapatırsınız ve oraya `Super + Shift + the key above Tab` kullanarak bir pencere yerleştirirsiniz.

İlk açıldığında, varsayılan [agent](32-ai.md) uygulamanızı başlatır ya da henüz bir tane seçmediyseniz bir tane seçmenizi ister. Konsol tek bir pencere barındırırken, ekranı kaplamak yerine ortalanmış bir panel olarak aşağı açılır. Üzerine ikinci bir uygulama koyarsanız tam genişliğe geri döner, böylece ikisinin yan yana oturacak yeri olur.

Bir pencereyi scratchpad'den ya da konsoldan taşımak için onu `Super + Shift + 1` gibi bir şeyle doğrudan başka bir çalışma alanına gönderin.

### Alışmak biraz zaman alır!

Masaüstünüzde bu şekilde gezinmeye alışmak biraz zaman alır, ama alıştığınızda geleneksel fareyle çalışan bir masaüstü deneyimine geri dönmek zor olacak!
