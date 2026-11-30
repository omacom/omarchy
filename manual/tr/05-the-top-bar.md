# Üst Bar

Ekranınızın üstü boyunca uzanan şerit Omarchy barıdır. Bu, sonradan eklenmiş bir durum çubuğu değil, Omarchy kabuğunun bir parçasıdır; menüyü, bildirimleri, OSD açılır pencerelerini ve kilit ekranını da çizen, uzun ömürlü tek Quickshell sürecidir. Bu yüzden her şeyle kusursuz biçimde temalanır ve bir panel, yeni bir uygulama başlatmak yerine anında açılır.

Aynı zamanda masaüstünün her zaman ekranda olan tek parçasıdır, bu yüzden bütün o küçük simgelerin ne işe yaradığını bilmeye değer.

## Varsayılan olarak üzerinde neler var

Barın üç bölümü vardır. Sol tarafta Omarchy logosu (menü başlatıcısı) ve çalışma alanı göstergeleri bulunur. Merkezde durum göstergelerini, saati, Elsewhen'i (bir dünya saati), hava durumunu ve bir Omarchy güncelleme rozetini alırsınız. Sağda: sistem tepsisi, klavye düzeni (birden fazla düzen veya giriş yöntemi yapılandırıldığında), ajanlar, bluetooth, ağ, ses, ekran ve güç.

Bunlardan birkaçı yalnızca söyleyecek bir şeyi olduğunda görünür. Klavye düzeni yalnızca birden fazla düzen veya giriş yöntemi yapılandırdıysanız görünür. Güncelleme rozeti yalnızca bekleyen bir Omarchy güncellemesi olduğunda görünür.

## Etrafta tıklamak

Neredeyse her widget sol, sağ ve orta tıklamada bir şey yapar ve birkaçı kaydırmaya yanıt verir. İnsanların kaçırdığı kısım burasıdır — iyi şeylerin çoğu sağ ve orta düğmelerde saklanır.

| Widget | Sol | Sağ | Orta / kaydırma |
| --- | --- | --- | --- |
| Menü | Omarchy menüsü | Yeni terminal | — |
| Çalışma Alanları | Bu monitörde o çalışma alanına odaklan | — | Kaydırma: sonraki/önceki çalışma alanı |
| Saat | Takvim açılır penceresi | Etiket biçimini döngüyle değiştir | Orta: saat dilimi seçici |
| Dünya saati | Dünya saati paneli | Yenile | Orta: yenile |
| Hava Durumu | Hava tahmini açılır penceresi | Tam hava durumunu bildirim olarak göster | Orta: yenile |
| Ses | Ses paneli | Sessize al | Orta: panel · kaydırma: ses düzeyi |
| Mikrofon | Mikrofonu sessize al | — | Orta: ses paneli · kaydırma: giriş ses düzeyi |
| Ağ | Ağ paneli | — | — |
| Bluetooth | Bluetooth paneli | Radyoyu aç/kapat | — |
| Ekran | Ekran paneli | — | Kaydırma: parlaklık |
| Güç | Güç paneli | Pil yüzdesini aç/kapat | — |
| Medya | Oynat/duraklat | Kapak resmi açılır penceresi | Orta: sonraki · kaydırma: önceki/sonraki |
| Ajanlar | Ajanlar paneli | Ajanınızı başlatın | Orta: kullanımı yenile |
| Tepsi | Çekmeceyi göstermek için üzerine gelin | Yönetmek için chevron simgesine sağ tıklayın | — |
| Omarchy güncellemesi | Güncellemeyi çalıştırın | — | — |

Bu tablodaki her şey kutudan çıktığı haliyle barınızda değildir. Medya widget'ı (kayan bir parça ve sanatçı bilgisiyle MPRIS şimdi çalıyor) ve mikrofon widget'ı, ikisi de yerleşiktir ama varsayılan olarak kapalıdır — isterseniz aşağıda anlatıldığı gibi ekleyin.

## Paneller

Bir bar simgesine tıklamak bir panel açar; bu, bir araç ipucu değil, kaydırıcıları, listeleri ve klavye gezintisi olan düzgün bir açılır penceredir. Her birinin bir kısayolu da vardır, böylece 16 piksellik bir simgeyi hedeflemek zorunda hiç kalmazsınız:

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

Paneller salt gösterge değildir. İşi gerçekten yaptığınız yer onlardır:

- **Ses** bir ana ses düzeyi kaydırıcısına, bir çıkış cihazı seçicisine ve uygulama başına bir karıştırıcıya sahiptir, böylece diğer her şeyi ellemeden o tek tarayıcı sekmesinin sesini kısabilirsiniz.
- **Ağ** Wi-Fi taraması yapar, sinyal gücünü gösterir, bağlanır ve bir DNS sağlayıcısı seçmenize izin verir.
- **Bluetooth** cihazlarınızı bağlanma/bağlantı kesme ve pil düzeyleriyle listeler.
- **Güç** pil istatistiklerini gösterir, son 24 saatteki pil düzeyini ve güçte geçen süreyi ekran açık sürenizle birlikte grafikler (bir saatin üzerine gelerek ne kullandığını görün), pili korumak için şarjı sınırlar, güç profillerini değiştirir (pil ve AC için ayrı bir seçimi hatırlar) ve bazı sistem bilgilerini yazdırır.
- **Ekran** bir parlaklık kaydırıcısı, metin boyutu, monitör ölçekleme ön ayarları ve — birden fazla ekranınız olduğunda — monitör başına kontroller taşır. Daha derin hikâye için [monitörler](33-monitors.md) bölümüne bakın.
- **Saat** ISO hafta numaraları ve ay adımıyla bir aylık ızgara açar.
- **Dünya saati** şehir başına, hava durumuyla ve gününün nasıl geçtiğiyle birlikte bir satır tutar. Arama saat dilimlerinin yanı sıra kasabaları da bulur, bu yüzden Fort Lauderdale New York değil, Fort Lauderdale'dir. Üstteki satır yanlış şehri adlandırıyorsa ona tıklayın ve nerede olduğunuzu söyleyin; başka bir saat diliminde bir yer seçerseniz sistem saati de oraya taşınır, bu da seyahat ederken kullanışlıdır. Bir şehrin üzerine gelin ve orada kimin yaşadığını söylemek için kişi düğmesine tıklayın — düz isimler, ya da yüzlerini de beraber getirmek için `@` GitHub tanıtıcıları.

Her panel fare kadar klavyeyi de kabul eder: oklar hareket eder, Return etkinleştirir, Tab komşu panele adım atar ve Escape kapatır.

`Super + Ctrl + 1-9` sağ bölümdeki panelleri soldan sağa sayar, tepsinin kendi paneli olmadığı için onu atlar. Böylece sayı işaret edeceğiniz simgeyle eşleşir.

### Tailscale ve Dropbox

İki widget daha, eşleşen servisi **Yükle → Servis** bölümünden yükledikten sonra barda görünür ve ikisini de bilmeye değer çünkü durum bildirmekten fazlasını yaparlar.

**Tailscale** paneli tailnet'e bağlanır ve bağlantısını keser, hesaplar arasında geçiş yapar ve bir çıkış düğümü seçer (kendi makineleriniz ve Mullvad bölgeleri de o listede görünür). Makinelerinize de göz atar — ve biri seçiliyken `s` ona Taildrop üzerinden dosya gönderir, bu da bir dosyayı telefonunuza veya başka bir dizüstü bilgisayara taşımanın en hızlı yoludur. `c` makinenin IP'sini, `n` adını ve `d` tam DNS adını kopyalar. Her makine satırında bir gönder düğmesi de vardır, tıklamayı tercih ederseniz diye. Terminalden aynı şey `omarchy tailscale send <machine> [file...]` komutudur.

**Dropbox** paneli girişi halleder, ne kadar depolama kullandığınızı gösterir ve yakın zamanda eşitlenen dosyaları listeler.

Servislerden birini kaldırmak widget'ını da bardan geri kaldırır.

## Göstergeler

Merkezdeki küçük küme göstergeler widget'ıdır. Bunlar açtığınız modlar için durum simgeleridir: rahatsız etme, gece ışığı, kuyruğa alınmış bir [hatırlatıcı](09-reminders.md), aktif bir ekran kaydı ve uyanık kal, ayrıca parolasız sudo açıkken veya birisi uzak bir oturuma bağlıyken uyarılar. Mod aktifken yanarlar ve aksi halde yoldan çekilirler — onlara göz atmak için pasif olanların oturacağı yere, hemen yanlarına gelin. Bir göstergeye tıklamak o modu açıp kapatır. Bir tane daha yalnızca durum içindir: birisi bu makineye gliff üzerinden bağlıyken uzak bir oturum kırmızı yanar.

Her zaman görünür olmalarını tercih ederseniz widget üzerinde `alwaysShow` değerini `true` olarak ayarlayın. Ve yalnızca bazılarını önemsiyorsanız istediklerinizi `items` içinde listeleyin: `["Dnd", "Reminder", "NightLight"]`. Birden fazla gösterge widget'ınız olabilir, böylece farklı bölümler farklı alt kümeler gösterebilir.

## Barı yeniden düzenlemek

Bar kendini yapılandırır. Bir şeyleri taşımak için bir yapılandırma dosyası açmanız gerekmez.

Merkez civarındaki boş bir bar parçasını yakalayın ve başka bir ekran kenarına doğru sürükleyin, bar oraya taşınır — sol, sağ, üst veya alt, hepsi çalışır ve her widget uyum sağlar (dikey barlar kompakt, yalnızca simgeden oluşan biçimlere geri döner). Tıklayıp basılı tutmak aynı sürüklemeyi başlatır. Aynı boş alana çift sol tıklamak bar arka planını şeffaftan camsıya, oradan opağa döngüyle geçirir. Ve herhangi bir widget'ı yeniden sıralamak veya başka bir bölüme atmak için sürükleyin; diğer widget'lar ineceği yerde yer açmak için kayarak ayrılır.

Barın ortası bir kutudur: içinde ne varsa tek grup olarak ortalanmış kalır ve iki yanındaki widget'lar kenarlarından sarkar. Bir widget'ı sürüklerken kutu bir dış çizgi olarak, boşken bar boyunca bir çizgi olarak görünür ve içine veya yanına bırakabilirsiniz. Bir bırakma kutuya inecek olduğunda kutu widget'ı içine almak için büyür.

Etrafta olmasını ama her zaman görünür olmasını istemediğiniz bir widget tepsinin çekmecesine girebilir: onu tepsinin üzerine sürükleyin, çekmece onu almak için açılır. Orada uygulama simgelerinden sonra oturur, çekmece her göründüğünde ortaya çıkar ve paneli açıkken çekmecesini açık tutar. Geri koymak için barın üzerine geri sürükleyin.

Bir menüden seçmeyi tercih ederseniz **Görünüm → Menü Çubuğu** konumu içerir ve **Bar Arka Planı** barın nasıl çizileceğini seçer: **Opak Bar**, **Camsı Bar** (arkasındakiler bulanıklaştırılmış, saydam) veya **Şeffaf Bar**.

Aynı şeylerin komutları da vardır, bir [dotfiles](31-dotfiles.md) kurulumu için istediğiniz de budur:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Bir widget'ı tamamen eklemek veya kaldırmak için eklenti komutlarını kullanın. `omarchy plugin list` kabuğun bildiği her widget'ı kimliğiyle yazdırır ve ardından:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Barı gizlemek

`Super + Shift + Space` kabuğu öldürmeden barı kapatır ve geri açar — paneller ve kısayollar çalışmaya devam eder, yalnızca pikselleri geri alırsınız. Menüde **Görünüm → Menü Çubuğu → Barı Gizle** altında da vardır.

## Yapılandırma dosyası

Tamamı `~/.config/omarchy/shell.json` içinde, `bar` anahtarı altında saklanır. İşte kırpılmış bir sürümü:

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

Her widget beş düzen dizisinden birindeki bir girdidir ve ayarları o girdinin üzerinde satır içinde bulunur — ayrı bir ayar dosyası ve `config` alt nesnesi yoktur. Saatin `format`, `formatAlt` (sağ tıklamanın döngüyle geçtiği) ve `verticalFormat` değerlerinin hepsi tam orada, `{ "id": "omarchy.clock" }` üzerinde yaşar.

`center` barın ortasındaki kutudur: içindeki her şey ekran üzerinde tek grup olarak ortalanır. `centerBegin` ve `centerEnd` kutunun iki yanından sarkar, saat hava durumu ve güncelleme rozeti gelip giderken bile böylece tam merkezde kalır. `center` içine birden fazla widget koyarsanız birlikte ortalanırlar; boş bırakırsanız `centerBegin` ve `centerEnd` barın ortasında buluşur.

İçselleştirmeye değer bir kural: **kendi `shell.json` dosyanız olduğunda artık ölçüt odur**. Herhangi bir şeyi özelleştirene kadar kabuk Omarchy'nin varsayılan dosyasını okur. Bir widget'ı sürüklediğiniz, `omarchy bar` çalıştırdığınız veya dosyayı kendiniz düzenlediğiniz anda sahibi siz olursunuz — derin birleştirme yoktur, bu yüzden gelecek Omarchy sürümlerindeki yeni varsayılan widget'lar barınızda otomatik olarak görünmez. Temiz bir sayfa istediğinizde `omarchy bar defaults` gönderilen düzeni geri koyar.

Aynı dosya `bar` anahtarının dışında, üst düzeyde boşta kalma zamanlamalarınızı da tutar: `idle.screensaver` ve `idle.lock`, ikisi de boşta kaldığınızdan bu yana saniye cinsindendir. Böylece varsayılan ekran koruyucu 150 saniyede ve kilit 300 saniyede devreye girer.
