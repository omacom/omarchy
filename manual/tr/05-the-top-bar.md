# Üst Çubuk

Ekranınızın üst kısmındaki şerit, Omarchy çubuğudur. Bu, sonradan eklenmiş bir durum çubuğu değil, Omarchy kabuğunun bir parçasıdır; menüyü, bildirimleri, OSD açılır pencerelerini ve kilit ekranını da çizen, uzun süre çalışan tek Quickshell sürecidir. Bu yüzden her şeyle mükemmel şekilde uyumlu bir temaya sahiptir ve bir panel yeni bir uygulama başlatmak yerine anında açılır.

Aynı zamanda masaüstünün her zaman ekranda olan tek parçasıdır, bu yüzden o küçük simgelerin ne işe yaradığını bilmeye değer.

## Varsayılan olarak üzerinde ne var

Çubuğun üç bölümü vardır. Solda Omarchy logosu (menü başlatıcısı) ve çalışma alanı göstergeleri yer alır. Ortada durum göstergelerini, saati, Elsewhen'i (bir dünya saati), hava durumunu ve bir Omarchy güncelleme rozetini görürsünüz. Sağda: sistem tepsisi, klavye düzeni (birden fazla düzen veya giriş yöntemi yapılandırıldığında), ajanlar, bluetooth, ses, ağ, ekran ve güç.

Bunlardan birkaçı yalnızca söyleyecek bir şeyleri olduğunda görünür. Klavye düzeni yalnızca birden fazla düzen veya giriş yöntemi yapılandırdıysanız görünür. Güncelleme rozeti yalnızca bekleyen bir Omarchy güncellemesi olduğunda görünür. Sağda iki widget daha bulunur ve bunlar yalnızca geçerli olduklarında görünür: web kameranız kullanılırken resmine ait gama, kontrast ve doygunluk ayarlarıyla bir kamera widget'ı ve o mikrofon takılıyken bir Shure MV7+ widget'ı.

## Etrafta tıklamak

Neredeyse her widget sol, sağ ve orta tıklamada bir şey yapar ve birkaçı kaydırmaya yanıt verir. İnsanların kaçırdığı kısım burasıdır — iyi şeylerin çoğu sağ ve orta düğmelerde gizlidir.

| Widget | Sol | Sağ | Orta / kaydırma |
| --- | --- | --- | --- |
| Menü | Omarchy menüsü | Yeni terminal | — |
| Çalışma Alanları | O çalışma alanına bu monitörde odaklan | — | Kaydırma: sonraki/önceki çalışma alanı |
| Saat | Takvim açılır penceresi | Etiket biçimini döngüyle değiştir | Orta: saat dilimi seçici |
| Dünya saati | Dünya saati paneli | Yenile | Orta: yenile |
| Hava Durumu | Tahmin açılır penceresi | Tam hava durumunu bildirim olarak göster | Orta: yenile |
| Ses | Ses paneli | Sessize al | Orta: panel · kaydırma: ses seviyesi |
| Mikrofon | Mikrofonu sessize al | — | Orta: ses paneli · kaydırma: giriş ses seviyesi |
| Ağ | Ağ paneli | — | — |
| Bluetooth | Bluetooth paneli | Radyoyu aç/kapat | — |
| Ekran | Ekran paneli | — | Kaydırma: parlaklık |
| Güç | Güç paneli | Pil yüzdesini aç/kapat | — |
| Medya | Oynat/duraklat | Kapak resmi açılır penceresi | Orta: sonraki · kaydırma: önceki/sonraki |
| Ajanlar | Ajanlar paneli | Ajanınızı başlat | Orta: kullanımı yenile |
| Tepsi | Çekmeceyi göstermek için üzerine gel | Yönetmek için köşe işaretine sağ tıkla | — |
| Omarchy güncellemesi | Güncellemeyi çalıştır | — | — |

O tablodaki her şey kutudan çıktığı haliyle çubuğunuzda değildir. Medya widget'ı (MPRIS şimdi çalıyor, kayan bir parça ve sanatçı bilgisiyle) ve mikrofon widget'ı, ikisi de yerleşik olmalarına rağmen varsayılan olarak kapalıdır — isterseniz aşağıda anlatıldığı gibi ekleyin.

## Paneller

Bir çubuk simgesine tıklamak, bir ipucu yerine kaydırıcılara, listelere ve klavye gezinmesine sahip düzgün bir açılır pencere olan bir panel açar. Her birinin bir kısayol tuşu da vardır, böylece 16 piksellik bir simgeye hiç nişan almak zorunda kalmazsınız:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Ses |
| `Super + Ctrl + N` | Ağ |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Ekran |
| `Super + Ctrl + P` | Güç |
| `Super + Ctrl + Alt + D` | Takvim |
| `Super + Ctrl + Alt + E` | Dünya saati |
| `Super + Ctrl + X` | Ajanlar |
| `Super + Ctrl + 1-9` | Sağ bölümdeki n'inci paneli aç/kapat |

Paneller salt gösterim amaçlı değildir. İşleri gerçekten yaptığınız yer onlardır:

- **Ses** bir ana ses seviyesi kaydırıcısına, bir çıkış aygıtı seçicisine ve uygulama başına bir karıştırıcıya sahiptir, böylece diğer her şeyi etkilemeden o tek tarayıcı sekmesinin sesini kısabilirsiniz.
- **Ağ** Wi-Fi ağlarını tarar, sinyal gücünü gösterir, bağlanır ve bir DNS sağlayıcısı seçmenize olanak tanır.
- **Bluetooth** aygıtlarınızı bağlanma/bağlantıyı kesme ve pil seviyeleriyle birlikte listeler.
- **Güç** pilinizin şarjını, boyutunu ve sağlığını gösterir, ekranın açık kaldığı sürenin yanında son 24 saatteki pil seviyesini ve prize takılı geçen süreyi grafik halinde gösterir (bir saatin üzerine gelerek o saatte ne kullanıldığını görün), son uykunun ne kadar pil kullandığını gösterir, pili korumak için şarjı sınırlar (seyahat edeceğiniz zamanlar için tek seferlik %100'e tam doldurma seçeneğiyle) ve güç profillerini değiştirir (pil ve AC için ayrı bir seçimi hatırlar).
- **Ekran** her seferinde tek bir ekranı, parlaklığı, metin boyutu, ölçeği, çözünürlüğü ve yenileme hızıyla birlikte gösterir. Birden fazla ekran varken aşağıdaki harita hepsini göreli boyutlarıyla gösterir: düzenlemek için birini diğerinin yanına sürükleyin, döndürmek için birine sağ tıklayın veya tüm kurulumu Uzat ile Yansıt arasında değiştirin. Daha derin hikâye için [monitörler](33-monitors.md) sayfasına bakın.
- **Saat** ISO hafta numaraları ve aylar arasında geçişle birlikte aylık bir ızgara açar.
- **Dünya saati** her şehir için, hava durumu ve gününün nasıl geçtiğiyle birlikte bir satır tutar. Arama yalnızca saat dilimlerini değil kasabaları da bulur, böylece Fort Lauderdale, New York değil Fort Lauderdale'dir. Üstteki satır yanlış şehri adlandırıyorsa ona tıklayın ve nerede olduğunuzu söyleyin; başka bir saat dilimindeki bir yeri seçerseniz sistem saati de oraya taşınır, bu da seyahat ederken kullanışlıdır. Bir şehrin üzerine gelin ve orada kimin yaşadığını söylemek için kişi düğmesine tıklayın — düz isimler veya yüzlerini de getirmek için `@` GitHub kullanıcı adları.

Her panel fare kadar klavyeyi de kabul eder: ok tuşları hareket ettirir, Return etkinleştirir, Tab komşu panele geçer ve Escape kapatır.

`Super + Ctrl + 1-9`, kendi paneli olmadığı için tepsiyi atlayarak sağ bölümdeki panelleri soldan sağa doğru sayar. Böylece sayı, işaret edeceğiniz simgeyle eşleşir.

### Tailscale ve Dropbox

İki widget daha, eşleşen hizmeti **Install → Service** bölümünden kurduktan sonra çubukta görünür ve ikisi de yalnızca durum bildirmekten fazlasını yaptığı için bilinmeye değerdir.

**Tailscale** paneli tailnet'e bağlanır ve bağlantıyı keser, hesaplar arasında geçiş yapar ve bir çıkış düğümü seçer (kendi makineleriniz ve Mullvad bölgeleriniz o listede görünür). Ayrıca makinelerinize göz atar — ve bir makine seçiliyken `s`, dosyaları Taildrop üzerinden ona gönderir; bu, telefonunuza veya başka bir dizüstü bilgisayara dosya taşımanın en hızlı yoludur. `c` makinenin IP'sini, `n` adını ve `d` tam DNS adını kopyalar. İsterseniz tıklamak için her makine satırında bir gönder düğmesi de vardır. Terminalden aynı işlem `omarchy tailscale send <machine> [file...]` şeklindedir.

**Dropbox** paneli oturum açmayı yönetir, ne kadar depolama alanı kullandığınızı gösterir ve yakın zamanda eşitlenen dosyaları listeler.

Hizmetlerden herhangi birini kaldırmak, widget'ını çubuktan geri alır.

## Göstergeler

Ortadaki küçük küme, göstergeler widget'ıdır. Bunlar açtığınız modlara ait durum simgeleridir: rahatsız etme, gece ışığı, sıraya alınmış bir [hatırlatıcı](09-reminders.md), etkin bir ekran kaydı ve uyanık kal, ayrıca parolasız sudo veya [parolasız oturum açma](48-security.md#passwordless-login) açıkken kırmızı uyarılar. Mod etkin olduğunda yanarlar ve aksi halde gözden uzak dururlar — etkin olmayanların oturacağı yere, hemen yanlarına gelerek onlara göz atın. Bir göstergeye tıklamak o modu açar veya kapatır. Bir tanesi yalnızca durum içindir: birisi gliff üzerinden bu makineye bağlanırken bir uzak oturum kırmızı yanar.

Bunların her zaman görünür olmasını tercih ederseniz widget üzerinde `alwaysShow` değerini `true` olarak ayarlayın. Yalnızca bazılarını önemsiyorsanız istediklerinizi `items` içinde listeleyin: `["Dnd", "Reminder", "NightLight"]`. Birden fazla göstergeler widget'ınız olabilir, böylece farklı bölümler farklı alt kümeleri gösterebilir.

## Çubuğu yeniden düzenlemek

Çubuk kendini yapılandırır. Öğeleri taşımak için bir yapılandırma dosyası açmanız gerekmez.

Çubuğun ortası civarındaki boş bir alanı tutup başka bir ekran kenarına doğru sürükleyin; çubuk oraya taşınır — sol, sağ, üst veya alt, hepsi çalışır ve her widget uyum sağlar (dikey çubuklar kompakt, yalnızca simgeli biçimlere döner). Aynı sürüklemeyi tıklayıp basılı tutmak da başlatır. Çubuğun arka planını şeffaftan camsıya ve opağa döngüyle değiştirmek için aynı boş alana çift sol tıklayın. Herhangi bir widget'ı yeniden sıralamak veya başka bir bölüme atmak için sürükleyin; diğer widget'lar, ineceği yerde yer açmak için kayarak birbirinden ayrılır.

Çubuğun ortası bir kutudur: içindeki her şey tek bir grup olarak ortalı kalır ve iki yanındaki widget'lar kenarlarından sarkar. Bir widget'ı sürüklerken kutu bir ana hat olarak veya boşken çubuk boyunca bir çizgi olarak görünür ve içine veya yanına bırakabilirsiniz. Bir bırakma kutuya inecekse kutu, widget'ı içine alacak şekilde büyür.

Etrafta olmasını istediğiniz ama her zaman görünürde olmasını istemediğiniz bir widget tepsinin çekmecesine gidebilir: onu tepsinin üzerine sürükleyin, çekmece onu almak için açılır. Uygulama simgelerinden sonra orada durur, çekmece her göründüğünde görünür ve paneli açıkken çekmecesini açık tutar. Geri koymak için onu çubuğa geri sürükleyin.

Bir menüden seçmeyi tercih ederseniz **Appearance → Menu Bar** konum seçeneğini barındırır ve **Bar Background** çubuğun nasıl çizileceğini seçer: **Opaque Bar**, **Glassy Bar** (saydam, arkası bulanıklaştırılmış) veya **Clear Bar**.

Aynı şeylerin komutları da vardır; [dotfiles](31-dotfiles.md) kurulumu için istediğiniz şey budur:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Bir widget'ı tamamen eklemek veya kaldırmak için eklenti komutlarını kullanın. `omarchy plugin list`, kabuğun bildiği her widget'ı kimliğiyle birlikte yazdırır ve ardından:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Çubuğu gizlemek

`Super + Shift + Space`, kabuğu öldürmeden çubuğu kapatır ve geri açar — paneller ve kısayol tuşları çalışmaya devam eder, yalnızca pikselleri geri alırsınız. Menüde **Appearance → Menu Bar → Hide Bar** altında da bulunur.

## Yapılandırma dosyası

Bunların hepsi `~/.config/omarchy/shell.json` içinde, `bar` anahtarının altında saklanır. İşte kırpılmış bir sürümü:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Her widget beş düzen dizisinden birindeki tek bir girdidir ve ayarları o girdinin üzerinde satır içinde bulunur — ayrı bir ayar dosyası ve `config` alt nesnesi yoktur. Saatin `format`, `formatAlt` (sağ tıklamanın döngüyle geçtiği değer) ve `verticalFormat` değerlerinin hepsi tam orada, `{ "id": "omarchy.clock" }` üzerinde bulunur.

`center`, çubuğun ortasındaki kutudur: içindeki her şey ekranda tek bir grup olarak ortalanır. `centerBegin` ve `centerEnd` kutunun iki yanından sarkar; böylece hava durumu ve güncelleme rozeti gelip giderken saat tam ortada kalır. `center` içine birden fazla widget koyarsanız birlikte ortalanırlar; boş bırakırsanız `centerBegin` ve `centerEnd` çubuğun ortasında buluşur.

İçselleştirmeye değer bir kural: **kendi `shell.json` dosyanız olduktan sonra, esas olan odur**. Hiçbir şeyi özelleştirinceye kadar kabuk Omarchy'nin varsayılan dosyasını okur. Bir widget'ı sürüklediğiniz, `omarchy bar` çalıştırdığınız veya dosyayı kendiniz düzenlediğiniz anda o artık sizindir — derin birleştirme yoktur, bu yüzden gelecekteki Omarchy sürümlerindeki yeni varsayılan widget'lar çubuğunuzda otomatik olarak görünmez. Ne zaman temiz bir sayfa isterseniz `omarchy bar defaults`, ürünle gelen düzeni geri koyar.

Aynı dosya, `bar` anahtarının dışında, üst seviyede boşta kalma zamanlamalarınızı da barındırır: boşta kalmanızın üzerinden geçen saniye cinsinden `idle.screensaver` ve `idle.lock`. Böylece varsayılan ekran koruyucu 150 saniyede devreye girer ve kilit 300 saniyede devreye girer.
