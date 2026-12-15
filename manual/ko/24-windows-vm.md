# Windows VM

Microsoft Office처럼 꼭 있어야 하는 Windows 프로그램이 있을 때는, Omarchy 데스크톱에서 바로 가상 머신(VM)으로 Windows 11을 실행할 수 있다. 일반 애플리케이션용이다: GPU 패스스루가 없으므로 게임이나 영상 편집에는 적합하지 않다. x86_64와 aarch64 컴퓨터에서 사용할 수 있다(aarch64에서는 Windows 11 on Arm을 설치하며, Omarchy를 실행하는 Apple Silicon Mac도 포함한다).

## 설치하기

시작하기 전에 두 가지를 확인하라:

- **가상화.** 컴퓨터에 Linux에 내장된 가상화인 KVM이 필요한데, 대부분의 컴퓨터가 지원한다. x86_64에서는 가끔 BIOS에서 꺼져 있고, aarch64에서는 Linux가 하이퍼바이저 모드(EL2)에 접근할 수 있는 상태로 부팅해야 한다. KVM을 사용할 수 없으면 설치 프로그램이 알려준다.
- **디스크 공간.** Windows에 할당하는 만큼에 더해 이미지 자체를 위해 약 10GB가 필요하다.

그다음:

1. Omarchy 메뉴(`Super + Space`)에서 _설치 > Windows_를 선택하라.
2. RAM을 얼마나, CPU 코어를 몇 개, 디스크를 얼마나 넘길지 답하라(64GB 이상이 합리적인 최소선이다).
3. Windows 사용자 이름과 비밀번호를 고르라. 비워 두면 `docker` / `admin`이 된다.
4. 다운로드를 기다려라. 10-15분이 정상이며, 브라우저에서 `http://127.0.0.1:8006`으로 진행 상황을 확인할 수 있다. 브라우저는 콘솔을 열기 전에 같은 사용자 이름과 비밀번호를 묻는다.

![Omarchy의 창에서 실행 중인, Outlook이 열려 있는 Windows 데스크톱](images/windows-vm.webp)

## 사용하기

설치가 끝나면 Omarchy 메뉴(`Super + Space`)에서 _Windows_를 실행하라. VM이 이미 실행 중이 아니면 시작하고, Windows 자체 원격 데스크톱 프로토콜인 RDP로 전체 화면으로 연결한다. 콜드 스타트 시 15-30초 정도 기다려라.

세션은 소리, 마이크, 공유 클립보드를 지원하므로 Linux와 Windows 사이에 텍스트를 복사하는 것이 그냥 된다. 해상도는 창을 따라가며, Omarchy가 디스플레이 배율을 전달하므로 HiDPI 화면에서도 흐릿하게 엉망이 되지 않는다.

창을 닫으면 VM이 자동으로 종료된다. 안에 무언가 계속 작업하게 두고 실행 상태로 남겨 두고 싶다면, 대신 `omarchy windows vm launch --keep-alive`로 실행하라.

나머지 제어는 같은 명령에 있다:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## 파일 공유

홈 디렉터리의 `~/Windows` 디렉터리는 VM과 자동으로 공유된다. Windows에서 접근할 수 있게 하려는 파일은 거기에 넣어라. VM 자체의 가상 디스크는 `~/.windows`에 있다.

Windows는 파일 시스템의 다른 어떤 것에도 닿을 수 없으므로, Windows 쪽의 악성 요소로부터 안전하다. 네트워크의 어떤 것도 Windows에 닿을 수 없다: 그 포트는 localhost에서만 응답하고, 8006 포트의 웹 콘솔은 Windows 사용자 이름과 비밀번호를 묻기 때문에 다른 로컬 계정이 VM을 조종할 수 없다.

두 폴더 모두 소유한 디렉터리를 가리키는 심링크일 수 있는데, 가상 디스크를 더 큰 드라이브에 두고 싶을 때 편리하다. 설치 프로그램은 실제로 `~/.windows`를 담고 있는 파일시스템의 여유 공간을 측정한다. 두 폴더는 별도의 디렉터리로 유지하고, 하나를 다른 하나 안에 넣지 마라: 제거 시 디스크 디렉터리는 비우고 공유 디렉터리는 남기며, Omarchy는 둘을 구분할 수 없으면 어떤 것도 제거하지 않는다.

## 라이선스

설치되는 버전은 정품 인증되지 않은 Windows 11 Pro이다. 제한된 기능을 사용하려면 직접 라이선스 키가 필요하다.

이 컴퓨터가 Windows와 함께 출고되었다면, Omarchy를 설치한 뒤에도 OEM 키는 펌웨어에 그대로 남아 있다. `omarchy windows key`로 출력하라. 그 키는 이 컴퓨터에 묶여 있다. 이 하드웨어에 다시 설치한 Windows는 정품 인증하겠지만, 보통 VM은 정품 인증하지 못한다.

## 변경 또는 제거

나중에 리소스 할당을 바꾸려면 터미널에서 `omarchy windows vm install`을 실행하라. 답한 내용으로 VM의 구성을 다시 쓴다.

VM의 Docker Compose 파일은 `/var/lib/omarchy/windows/docker-compose.yml`에 있으며 root가 소유하므로, 내 계정으로 실행 중인 프로세스는 이를 다시 쓸 수 없다. 직접 편집해야 한다면(예를 들어 USB 장치를 마운트하기 위해) `sudo`로 편집하고, 모든 옵션은 [Dockur Windows 프로젝트](https://github.com/dockur/windows)에서 확인하라.

전체를 없애려면 Omarchy 메뉴에서 _제거 > Windows_를 사용하라. `~/.windows`에 있는 VM 디스크와 Windows 안에 설치된 모든 것이 삭제되므로, 필요한 것은 먼저 VM 밖으로 복사하라. 공유하는 `~/Windows` 폴더는 그대로 남는다.
