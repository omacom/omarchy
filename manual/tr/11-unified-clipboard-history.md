# Pano

Omarchy, terminal de dahil olmak üzere (neredeyse) her yerde çalışan tek bir pano kısayol tuşu seti ve hem metin hem de görselleri tutan bir pano geçmişi sunar.

| Kısayol | İşlev |
| ------- | ----------- |
| `Super + A` | Tümünü seç |
| `Super + C` | Kopyala |
| `Super + X` | Kes |
| `Super + V` | Yapıştır |
| `Super + Ctrl + V` | Pano geçmişi |

Linux'ta genellikle, terminalde kopyalayıp yapıştırmak için `Ctrl + Shift + C/V`, diğer her yerde yapmak için de `Ctrl + C/V` kullanmanız gerekir. Linux'ta doğup büyümemiş hiç kimse için buna alışmak zordur! Mac'ten geliyorsanız Super'dan Ctrl'a geçiş de öyle. Birleşik kısayol tuşları her iki sorunu da çözüyor.

Odaklanmış bir metin alanındaki veya `Ctrl + A`'yı destekleyen başka bir uygulamadaki her şeyi kopyalamak için `Super + A`, ardından `Super + C` kullanın. Bir terminalde `Ctrl + A`, metnini seçmek yerine komut satırının başına gider.

_Çoğu [kodlama ajanının](32-ai.md) görselleri yapıştırmak için `Ctrl + V`, metni yapıştırmak için ise `Super + V` kullanacağını unutmayın._

### Pano geçmişi

`Super + Ctrl + V`, Omarchy kabuğu tarafından sağlanan ve hem metin hem de görseller için çalışan pano geçmişini açar.

| Tuş | İşlev |
| --- | --- |
| `Return` | Girdiyi doğrudan içinde bulunduğunuz uygulamaya yapıştır |
| `Shift + Return` | Yalnızca panoya kopyala |
| `Alt + Return` | Aç |
| `Delete` | Geçmişten kaldır |
| `Shift + Delete` | Tüm geçmişi temizle |

![Seçili olanın önizlemesiyle birlikte son kopyalamaları listeleyen pano geçmişi](images/clipboard-history.webp)

Ayrıca yazmaya başlayarak geçmişte arama da yapabilirsiniz:

!["reminder" yazılarak tek bir girdiye daraltılmış pano geçmişi](images/clipboard-history-search.webp)
