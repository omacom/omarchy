# Omarchy takvim ve medya çalışması

Tarih: 28 Eylül 2026. Durum: İstenen kurulum ve temel görünüm düzeltmeleri tamamlandı.
Kullanıcı kalan kullanım %10'a düştüğünde durup Markdown notu bırakılmasını istedi.
Hesabın kalan kullanım yüzdesi araçlardan görülemiyor; bu dosya devam için kaydedildi.

## Takvim

- GNOME Calendar ve bağımsız GNOME Online Accounts GTK kuruldu. Tam GNOME masaüstü kurulmadı; Omarchy/Hyprland devam ediyor.
- Kullanıcı Google hesabına giriş yaptı. Evolution Data Server üzerinden gelecek haftanın 6 etkinliği başarıyla okundu.
- Özel iCal URL'si kullanılmıyor. Parolalar ve OAuth tokenları bu eklentide tutulmuyor.
- Kişisel eklenti: `/home/semihmutlu/.config/omarchy/plugins/semihmutlu.calendar/`.
- `agenda.py`: etkinlikleri GNOME Calendar ile ortak EDS kaynağından okur; tekrarları ve saat dilimlerini libical/EDS çözer. Seçili takvimleri okur, kişi doğum günü kaynağını dışlar.
- `Panel.qml`: yedi günlük ajanda; dakikada bir yerel okuma, beş dakikada bir backend yenilemesi; Yenile düğmesi anında yenileme ister. Ağ/backend nedeniyle uzak değişiklikler anlık olmayabilir.
- Etkinliğe tıklama GNOME Calendar'ı ilgili güne açar. Düzenleme uygulamada yapılır; çubuk içinde editör yok.
- `Model.js`: bugünkü etkinlik çubukta başlığıyla durur (`18 dk sonra · ders`, devam edende `Şimdi`). Yarın ve sonraki günler çubukta yalnız gün ve saat olur (`Yarın 11:00`); ders adı ipucunda ve ajanda listesinde kalır. Tüm gün etkinliği bugün yaklaşan toplantıyı gizlemez.
- Arayüz Türkçeleştirildi. Başlıklarda gün + tarih var. Tek etkinlik takvimi varsa her satırdaki yinelenen e-posta gizlenir; birden fazla varsa kaynak bilgisi korunur.
- Eski `mrmoe.ics-calendar` eklentisi silinmedi; bar yeni kişisel eklentiyi kullanıyor.

## Medya

- `omarchy plugin clone omarchy.media` ile kişisel kopya oluşturuldu.
- Konum: `/home/semihmutlu/.config/omarchy/plugins/semihmutlu.media/`.
- Büyük albüm kapağı, okunaklı başlık, geçen/toplam süre, desteklenen oynatıcılarda sürüklenebilir ilerleme çubuğu, oynatıcı adları/durumları eklendi.
- Bar yazısı kayan metin yerine sabit ve uzunluk sınırlandırılmış metin oldu.
- Seçilen duraklatılmış oynatıcının başka çalan oynatıcıya geri atlaması düzeltildi.
- Sağ tık panelinde Düz, Bas, Rock, Caz ve Yavaş profilleri var. PipeWire filtre zinciri seçili çıkışa uygulanır; ana ses sunucusu yeniden başlatılmaz. Şarkı türünü kendisi seçmez.

## Doğrulama

- Değişen QML dosyaları qmllint'ten geçti.
- EDS/libical için dört izole test geçti: eski günlük tekrar ve EXDATE, yerel tüm gün tarihi, Berlin yaz/kış saati geçişi, iptal edilen etkinlik.
- Dokuz etiket kontrolü geçti: yarın, yaklaşan, devam eden, bitmiş, tüm gün, zamanlı etkinlik önceliği, başka gün, gece yarısı geçişi, tarihli gün başlığı.
- Canlı Google verisi hatasız geldi. Takvim ve medya panelleri ekran görüntüleriyle doğrulandı.
- Son shell yeniden başlatmasından sonraki kontrol edilen loglarda yeni eklenti hatası yoktu.
- Spotify canlı durum sorgusu çalışıyor. Kullanıcının dinlemesini bozmamak için gerçek oynat/duraklat veya seek gönderilmedi; ilerleme çubuğu görsel olarak doğrulandı.

## Yedekler ve devam

- Bar yapılandırması: `/home/semihmutlu/.config/omarchy/shell.json`.
- İlk medya yedeği: `/home/semihmutlu/.local/state/omarchy/backups/media-upgrade-20260928-135106/shell.json`.
- Takvim kurulumu öncesi yedek: `/home/semihmutlu/.local/state/omarchy/backups/native-calendar-20260928-135613/shell.json`.
- Son etiket düzeltmeleri öncesi kopyalar: `/tmp/omarchy-widget-upgrade/basics-before/`.
- Test ve geçici hazırlık dosyaları: `/tmp/omarchy-widget-upgrade/` (yeniden başlatma sonrası kalıcılık garantisi yok).
- Hesap yönetimi: `gnome-online-accounts-gtk`. Takvim: `gnome-calendar`.
- JavaScript bağımlılığı değişiklikleri bazen hot reload ile görünmedi; `omarchy restart shell` ile temiz yükleme yapıldı.
- Bekleyen zorunlu iş yok. Yeni istek olursa mevcut kişisel eklentiler üzerinden devam edin; `/usr/share/omarchy` paket dosyalarını değiştirmeyin.
