# 무인 설치

Omarchy ISO는 키보드 앞에 아무도 없어도 스스로를 설치할 수 있다. 설치 프로그램이 구성 파일을 담은 `cidata`라는 레이블의 두 번째 드라이브를 발견하면, 그 파일들을 복사해 오고, 설정 마법사를 완전히 건너뛰고, 완성된 시스템으로 스스로 재부팅한다. 특별한 ISO 빌드도, 추가 부팅 메뉴 항목도 없다 — 그런 드라이브가 연결되어 있지 않으면 아무것도 달라지지 않고 평소처럼 마법사가 실행된다.

덕분에 Omarchy는 일회용 개발 환경을 위한 베이스 이미지로 훌륭하다: Proxmox나 Packer로 VM을 만들고, 부팅하고, 재시작하면 디스크 비밀번호를 한 번 입력한 뒤 SSH로 접속하면 된다. `cidata`는 cloud-init의 `NoCloud` 레이블이라, 흔히 쓰이는 가상화 도구는 모두 그런 드라이브를 연결하는 방법을 이미 알고 있다.

## 구성 파일

이 파일들은 설치 프로그램의 마법사가 직접 작성하는 것과 정확히 같으므로, 시작 세트를 얻는 가장 쉬운 방법은 대화형 설치를 한 번 실행하고(예를 들어 VM에서) 그 결과가 `/root`에 쓴 내용을 복사하는 것이다:

| 파일 | 필수 | 용도 |
|------|----------|---------|
| `user_configuration.json` | 예 | 디스크, 호스트 이름, 시간대, 키보드 |
| `user_credentials.json` | 예 | 사용자 이름과 비밀번호 해시, 그리고 LUKS 암호 문구 |
| `authorized_keys` | 아니요 | SSH 공개 키, 한 줄에 하나씩 |
| `tailscale_authkey` | 아니요 | 첫 부팅 시 tailnet에 가입하기 위한 Tailscale 인증 키 |

`user_credentials.json`용 비밀번호 해시는 `openssl passwd -6 "yourpassword"`로 생성한다.

git 커밋에 쓰이는 이름과 이메일은 설치에 포함되지 않는다. 컴퓨터가 부팅된 뒤, 예를 들어 SSH를 통해 `omarchy setup git --name "Jane Doe" --email jane@example.com`으로 한 번 설정하면 된다.

`user_credentials.json` 대신 `defer-provisioning`이라는 이름의 빈 파일을 넣어 둘 수도 있다. 그러면 대화형으로도 실행할 수 있는 [다른 소유자를 위해 준비하는 설치](02-getting-started.md)와 같은 설치가 실행된다: 개인 정보를 전혀 넣지 않고 컴퓨터를 설치하고, 처음 부팅하는 사람이 자신의 키보드를 선택하고 자신의 사용자를 만든다. 드라이브에 누구의 자격 증명도 담겨서는 안 되는 이미징 장비용 모드가 바로 이것이다.

## SSH 액세스

`authorized_keys`가 있으면, 설치 프로그램은 그 키들을 사용자의 `~/.ssh/authorized_keys`로 설정하고, `sshd`를 활성화하고, 방화벽에서 이를 허용한다. (기본 Omarchy 설치에서는 openssh가 포함되어 있지만 서비스는 비활성화되어 있고 포트는 닫혀 있으므로, 그렇지 않으면 무인 설치된 컴퓨터에 접속할 수 없게 된다.) 설치 프로그램은 당신의 키만 추가한다 — SSH 데몬의 다른 어떤 인증 설정도 완화하지 않는다.

`tailscale_authkey`가 있으면, 대신 컴퓨터가 첫 부팅 시 당신의 tailnet에 가입한다: Tailscale은 ISO에 함께 포함된 패키지에서 설치되고, 방화벽은 tailnet 인터페이스를 허용하고, 컴퓨터에 실제로 네트워크가 연결되는 즉시 백그라운드 작업이 가입을 실행하며 성공할 때까지 재시도한다. 하나의 드라이브 이미지로 많은 컴퓨터에 서비스를 제공할 수 있도록 재사용 가능하고 사전 승인된 키를 사용하라.

## cidata 드라이브 만들기

레이블만 doğru이면 어떤 파일 시스템이든 작동한다. 작은 ISO가 가장 쉬운 방법이다:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

그런 다음 Omarchy ISO와 함께 VM에 연결한다. 다음은 Proxmox 전체 예시이다:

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

부팅 순서에서 디스크를 일부러 먼저 나열했다: 비어 있는 디스크는 첫 부팅 시 ISO로 넘어가고, 그 이후로는 설치된 시스템이 항상 디스크에서 부팅된다.

## 두 가지 주의 사항

모든 설치는 암호화되므로, 무인 설치는 완전히 무인이 아니다 — 부팅할 때마다 누군가 여전히 LUKS 암호 문구를 입력해야 한다. 아무도 없는 상태로 부팅되어야 하는 컴퓨터는 첫 부팅 후 [비밀번호 없는 로그인](48-security.md#passwordless-login)을 켤 수 있다. `defer-provisioning`을 사용하면 첫 부팅 시 설정을 위해 스스로 잠금이 해제되고, 거기서 선택한 비밀번호가 그 이후로 드라이브의 잠금을 해제한다.

암호 문구는 `user_credentials.json`의 최상위 수준에 `encryption_password`로 들어간다 — archinstall은 `user_configuration.json`의 `disk_encryption` 블록이 아니라 거기서 읽는다 — 그러므로 cidata 드라이브를 그 자체로 비밀 취급하라. 프로비저닝을 연기하지 않는 한, 암호 문구가 없으면 설치는 디스크를 건드리기도 전에 중단된다.
