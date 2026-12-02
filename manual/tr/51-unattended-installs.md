# Katılımsız Kurulumlar

Omarchy ISO'su, klavye başında kimse olmadan kendini kurabilir. Kurulum programı, yapılandırma dosyalarını taşıyan `cidata` etiketli ikinci bir sürücü bulursa dosyaları kopyalar, kurulum sihirbazını tamamen atlar ve kendi kendine bitmiş sisteme yeniden başlar. Özel bir ISO derlemesi yok, fazladan bir önyükleme menüsü girdisi yok — böyle bir sürücü takılı değilse hiçbir şey değişmez ve normal sihirbazı alırsınız.

Bu, Omarchy'yi tek kullanımlık geliştirme ortamları için harika bir temel imaj haline getirir: Proxmox'ta veya Packer ile bir VM oluşturun, önyükleyin, yeniden başladığında disk parolasını bir kez yazın, SSH ile bağlanın. `cidata`, cloud-init `NoCloud` etiketidir, bu yüzden yaygın sanallaştırma araçlarının tamamı böyle bir sürücüyü nasıl takacağını zaten bilir.

## Yapılandırma dosyaları

Dosyalar, kurulum programının kendi sihirbazının yazdığı dosyaların tam olarak aynısıdır, bu yüzden bir başlangıç seti elde etmenin en kolay yolu etkileşimli bir kurulum çalıştırmak (örneğin bir VM'de) ve `/root` içine yazdıklarını kopyalamaktır:

| File | Required | Purpose |
|------|----------|---------|
| `user_configuration.json` | Evet | Disk, ana bilgisayar adı, saat dilimi, klavye |
| `user_credentials.json` | Evet | Kullanıcı adı ve parola karması ve LUKS parola ifadesi |
| `authorized_keys` | Hayır | SSH genel anahtarları, satır başına bir tane |
| `tailscale_authkey` | Hayır | İlk önyüklemede tailnet'inize katılmak için Tailscale kimlik doğrulama anahtarı |

`user_credentials.json` için parola karmasını `openssl passwd -6 "yourpassword"` ile oluşturun.

Git commit'leri için ad ve e-posta, kurulumun bir parçası değildir. Makine açıldıktan sonra, örneğin SSH üzerinden, `omarchy setup git --name "Jane Doe" --email jane@example.com` ile bir kez ayarlayın.

`user_credentials.json` yerine `defer-provisioning` adlı boş bir dosya da bırakabilirsiniz. Bu, etkileşimli olarak tetikleyebildiğiniz [başka bir sahip için hazırlama kurulumu](02-getting-started.md) ile aynı kurulumu çalıştırır: makine hiçbir kişisel bilgi olmadan kurulur ve onu ilk önyükleyen kişi klavyesini seçip kullanıcısını oluşturur. Bu, sürücünün hiç kimsenin kimlik bilgilerini taşımaması gereken imajlama düzenekleri için olan moddur.

## SSH erişimi

`authorized_keys` mevcut olduğunda kurulum, anahtarları kullanıcının `~/.ssh/authorized_keys` dosyası olarak ayarlar, `sshd` hizmetini etkinleştirir ve güvenlik duvarını onun için açar. (Stok bir Omarchy kurulumu openssh'yi hizmet devre dışıyken ve port kapalıyken sunar, bu yüzden katılımsız bir makineye başka türlü ulaşılamazdı.) Kurulum yalnızca anahtarlarınızı ekler — SSH arka plan programının diğer kimlik doğrulama ayarlarının hiçbirini gevşetmez.

`tailscale_authkey` mevcut olduğunda, makine bunun yerine ilk önyüklemede tailnet'inize katılır: Tailscale, ISO'nun birlikte gelen paketlerinden kurulur, güvenlik duvarı tailnet arayüzüne izin verir ve bir arka plan işi, makine gerçekten ağa bağlanır bağlanmaz katılımı çalıştırır ve başarılı olana kadar dener. Tek bir sürücü imajının birçok makineye hizmet edebilmesi için yeniden kullanılabilir, önceden yetkilendirilmiş bir anahtar kullanın.

## cidata sürücüsünü oluşturma

Doğru etikete sahip herhangi bir dosya sistemi çalışır. Küçük bir ISO oluşturmak kolay yoldur:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Ardından bunu Omarchy ISO'sunun yanında VM'ye takın. İşte tam bir Proxmox örneği:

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

Önyükleme sırası, diski bilerek ilk sıraya koyar: boş disk ilk önyüklemede ISO'ya düşer ve kurulu sistem ondan sonra hep diskten önyüklenir.

## İki uyarı

Her kurulum şifrelidir, bu yüzden katılımsız kurulumlar tam anlamıyla katılımsız değildir — birinin her önyüklemede LUKS parola ifadesini yazması yine de gerekir. Kimse orada olmadan önyüklenmesi gereken bir makine, ilk önyüklemesinden sonra [Parolasız giriş](48-security.md#passwordless-login) özelliğini açabilir. `defer-provisioning` ile ilk önyükleme, kurulum için kendini açar ve orada seçilen parola ondan sonra sürücüyü açar.

Parola ifadesi, `user_credentials.json` içinde en üst düzeyde `encryption_password` olarak yer alır — archinstall onu orada okur, `user_configuration.json` içindeki `disk_encryption` bloğundan değil — bu yüzden cidata sürücüsüne olduğu gibi bir sır muamelesi yapın. Parola ifadesi olmadan, sağlama ertelenmediği sürece kurulum bir diske dokunmadan önce durur.
