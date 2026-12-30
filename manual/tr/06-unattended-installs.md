# Katılımsız Kurulumlar

Bu bölüm, Omarchy'yi birçok makineye veya sanal makineye (VM) kuran ve her seferinde kurulum programının sorularını yanıtlamak istemeyenler için. Kendi bilgisayarınızı kuruyorsanız geçebilirsiniz.

Omarchy ISO'su, klavyenin başında kimse olmadan kendini kurabilir. Yanıtlarını, küçük ikinci bir sürücüdeki birkaç dosya olarak verirsiniz. Kurulum programı, bu dosyaları taşıyan `cidata` etiketli ikinci bir sürücü bulursa dosyaları kopyalar, kurulum sihirbazını tamamen atlar ve kendi kendine bitmiş sisteme yeniden başlar. Özel bir ISO derlemesi ve fazladan bir önyükleme menüsü girdisi yok: böyle bir sürücü takılı değilse hiçbir şey değişmez ve normal sihirbazı görürsünüz.

Bu, Omarchy'yi tek kullanımlık geliştirme ortamları için harika bir temel imaj hâline getirir: Proxmox'ta veya Packer ile bir VM oluşturun, önyükleyin, yeniden başladığında disk parolasını bir kez yazın, SSH ile bağlanın. `cidata` etiketi Omarchy'nin icadı değil. Bulut makinelerini yapılandırmak için standart araç olan cloud-init'in `NoCloud` sürücüleri için kullandığı etiket; bu yüzden yaygın sanallaştırma araçlarının hepsi zaten böyle bir sürücüyü nasıl bağlayacağını biliyor.

## Yapılandırma dosyaları

Dosyalar, kurulum programının kendi sihirbazının yazdıklarının tam olarak aynısı; bu yüzden bir başlangıç seti edinmenin en kolay yolu, etkileşimli bir kurulum çalıştırmak (örneğin bir VM içinde) ve `/root` içine yazdıklarını kopyalamak:

| Dosya | Zorunlu | Amaç |
|------|----------|---------|
| `user_configuration.json` | Evet | Disk, ana bilgisayar adı, saat dilimi, klavye |
| `user_credentials.json` | Evet | Kullanıcı adı ve parola karması ve disk şifreleme parolası |
| `authorized_keys` | Hayır | SSH açık anahtarları, satır başına bir tane |
| `tailscale_authkey` | Hayır | İlk önyüklemede tailnet'inize (özel Tailscale ağınız) katılmak için Tailscale auth key |

Bunları doldururken birkaç ayrıntı:

- `user_credentials.json` için parola karmasını `openssl passwd -6 "yourpassword"` ile oluşturun.
- Disk şifreleme parolası, `user_credentials.json` içinde en üst düzeyde `encryption_password` olarak yer alır. Kurulum programı onu buradan okur, `user_configuration.json` içindeki `disk_encryption` bloğundan değil. O olmadan, hazırlık ertelenmedikçe kurulum bir diske dokunmadan önce durur.
- git commit'leri için ad ve e-posta, kurulumun parçası değil. Makine ayağa kalktığında, örneğin SSH üzerinden, `omarchy setup git --name "Jane Doe" --email jane@example.com` ile ayarlayın.

Disk parolasını barındırdığı için cidata sürücüsüne, olduğu gibi bir sır muamelesi yapın.

### Henüz sahibi olmadan kurulum

`user_credentials.json` yerine `defer-provisioning` adlı boş bir dosya da bırakabilirsiniz. Bu, etkileşimli olarak da tetikleyebildiğiniz [başka bir sahip için hazırlama kurulumunun](02-getting-started.md) aynısını çalıştırır: makine, hiçbir kişisel ayrıntı olmadan kurulur ve onu ilk kim önyüklerse klavyesini seçer ve kullanıcısını oluşturur. Bu, sürücünün hiç kimsenin kimlik bilgilerini taşımaması gereken imajlama düzenekleri için olan moddur.

## SSH erişimi

`authorized_keys` mevcut olduğunda kurulum, anahtarları kullanıcının `~/.ssh/authorized_keys` dosyası olarak ayarlar, `sshd`'yi (SSH oturum açmalarını kabul eden hizmet) etkinleştirir ve güvenlik duvarını ona açar. Standart bir Omarchy kurulumu, bu hizmet devre dışı ve port kapalı olarak gelir; bu yüzden katılımsız bir makineye aksi hâlde ulaşılamazdı. Kurulum yalnızca anahtarlarınızı ekler. SSH daemon'ının diğer kimlik doğrulama ayarlarının hiçbirini gevşetmez.

`tailscale_authkey` mevcut olduğunda makine bunun yerine ilk önyüklemede tailnet'inize katılır: Tailscale, ISO'nun birlikte gelen paketlerinden kurulur, güvenlik duvarı tailnet arayüzüne izin verir ve bir arka plan işi, makine gerçekten ağa kavuşur kavuşmaz katılma işlemini çalıştırır ve başarılı olana kadar yeniden dener. Tek bir sürücü imajının birçok makineye hizmet edebilmesi için yeniden kullanılabilir, önceden yetkilendirilmiş bir anahtar kullanın.

## cidata sürücüsünü oluşturma

Doğru etikete sahip herhangi bir dosya sistemi çalışır. Küçük bir ISO, kolay yoldur:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Ardından onu Omarchy ISO'sunun yanına VM'ye bağlayın. İşte eksiksiz bir Proxmox örneği:

```bash
qm create 101 --name my-omarchy \
  --bios ovmf --machine q35 --cpu host --cores 4 --memory 8192 \
  --ostype l26 --scsihw virtio-scsi-single \
  --efidisk0 local-lvm:0,efitype=4m,pre-enrolled-keys=0 \
  --scsi0 local-lvm:40,discard=on,iothread=1 \
  --net0 virtio,bridge=vmbr0 --vga virtio --serial0 socket \
  --ide2 local:iso/omarchy.iso,media=cdrom \
  --ide3 local:iso/cidata.iso,media=cdrom \
  --boot order='scsi0;ide2'

qm start 101
```

Önyükleme sırası diski bilerek ilk sırada listeler: boş disk ilk önyüklemede ISO'ya düşer ve kurulan sistem ondan sonra hep diskten önyüklenir.

## Önyüklemede disk parolası

Her kurulum şifrelidir; bu yüzden katılımsız kurulumlar tamamen katılımsız değildir: birinin her önyüklemede disk parolasını yine de yazması gerekir.

- Başında kimse olmadan önyüklenmesi gereken bir makine, ilk önyüklemesinden sonra [Parolasız oturum açmayı](49-security.md#passwordless-login) açabilir.
- `defer-provisioning` ile ilk önyükleme, kurulum için kendi kilidini açar ve orada seçilen parola, ondan sonra sürücünün kilidini açar.
