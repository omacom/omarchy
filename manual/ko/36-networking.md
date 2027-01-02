# 네트워킹

Wi-Fi에 연결하려면 [상단 바](09-the-top-bar.md)의 네트워크 아이콘을 클릭하거나 `Super + Ctrl + N`을 누르세요. 그 패널은 Wi-Fi 네트워크를 스캔하고, 신호 강도를 보여주며, 연결해 줍니다. Ethernet은 아무것도 필요 없습니다. 꽂기만 하면 바로 동작합니다.

터미널에 머무르고 싶다면 `nmtui`가 같은 컨트롤을 제공하고, `omarchy network` 명령어 그룹도 있습니다. [아래](#networking-from-the-terminal)에서 다룹니다. 그 뒤에서는 표준 Linux 네트워킹 서비스인 NetworkManager가 동작하고 있습니다.

## 호텔 및 공항 Wi-Fi에 로그인하기

호텔, 공항, 커피숍은 종종 Wi-Fi에 접속은 허용하지만, 웹 페이지에서 로그인하거나 약관에 동의하기 전까지는 인터넷을 차단합니다. Omarchy는 네트워크가 그렇게 동작할 때 이를 알아챕니다.

1. 평소와 같이 네트워크 패널(`Super + Ctrl + N`)에서 네트워크에 연결하세요.
2. 네트워크가 _Sign-in required_로 표시되고, 패널에 _Sign into network_ 버튼이 나타납니다. 클릭하세요.
3. 네트워크의 로그인 페이지가 작은 플로팅 창에서 열립니다. 로그인하거나 약관에 동의하세요.
4. 온라인 상태가 되면 창이 저절로 닫힙니다.

[Tailscale](#tailscale) exit node를 사용 중이라면, Omarchy는 로그인하는 동안 이를 일시 중단합니다. 로그인 페이지는 터널을 통해 도달할 수 없기 때문입니다. 그리고 온라인 상태가 되면 같은 exit node를 다시 켭니다. 알림이 두 동작을 모두 알려줍니다.

대신 패널에 _Limited internet access_라고 표시된다면, 그 네트워크는 제공할 로그인 페이지가 없는 것입니다. 연결은 되어 있지만, 그 뒤의 인터넷이 응답하지 않는 상태입니다.

## Wi-Fi 공유하기

긴 비밀번호를 소리 내어 읽어주는 대신, Wi-Fi에 연결된 상태에서 Omarchy 메뉴(`Super + Space`)에서 _Setup > Network > QR Code_를 실행하세요. 화면에 QR 코드가 표시되고, 어떤 휴대폰 카메라로든 스캔해 접속할 수 있습니다. 있다는 걸 알게 되면 예상보다 자주 쓰게 될 것 중 하나입니다.

비밀번호 자체가 정말 필요하다면, `omarchy network password <interface>`가 출력해 줍니다.

## 직장 및 대학교 Wi-Fi

eduroam이나 직장 Wi-Fi의 경우, 소속 기관의 Linux 설정 지침을 따르세요. 기관이 제공하는 연결 프로필을 사용하거나, 기관이 지정한 인증 방식, 신뢰하는 인증서, 서버 이름을 NetworkManager에 구성하세요.

Omarchy 네트워크 패널과 그 Wi-Fi 명령어는 사용자 이름과 암호 문구로 PEAP/MSCHAPv2 프로필을 만들 수 있습니다. 둘 다 서버 인증서 설정을 비워 두기 때문에, 컴퓨터는 해당 네트워크가 소속 기관의 것인지 확인할 수 없습니다.

## 숨은 네트워크

이름을 브로드캐스트하지 않는 네트워크는 목록에 나타나지 않으므로, 터미널에서 이름으로 접속합니다.

```
nmcli --ask device wifi connect "Basement" hidden yes
```

메시지가 표시되면 Wi-Fi 비밀번호를 입력하세요. NetworkManager는 다음번을 위해 연결을 저장합니다.

## Ethernet에 고정 IP 설정하기

Ethernet은 주소를 자동으로 받습니다. 서버용이거나 DHCP가 없는 네트워크처럼 고정 주소가 필요하다면, 터미널에서 설정하세요.

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp`는 자동 주소 할당을 복원하고, `omarchy network ethernet status`는 링크 속도와 현재 주소를 보여줍니다. `--dns`로 DNS를 설정하면 유선 프로필이 그 설정을 유지합니다. 시스템 전체에 자동 DNS를 복원하려면 _Setup > Network > DNS > DHCP_를 선택하세요.

## 터미널에서 네트워킹하기

네트워크 패널이 하는 모든 일에는 명령어가 있고, 그것은 에이전트가 사용하는 것이기도 합니다.

| 명령어 | 하는 일 |
| --- | --- |
| `omarchy network wifi status` | 라디오, 연결, 신호, 대역, IP |
| `omarchy network wifi list --rescan` | 주변 네트워크(저장된 것은 `--known`) |
| `omarchy network wifi connect <ssid>` | 네트워크에 접속하기 |
| `omarchy network wifi disconnect` | 현재 네트워크에서 나가기 |
| `omarchy network wifi forget <ssid>` | 저장된 네트워크 삭제하기 |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi 라디오 |
| `omarchy network ethernet status` | 유선 인터페이스, 링크 속도, IP |
| `omarchy network ethernet static`, `dhcp` | 고정 또는 자동 주소 |

대부분에 `--json`을 추가하면 스크립트가 읽을 수 있는 출력을 얻을 수 있습니다.

## DNS

Omarchy는 네트워크가 DHCP를 통해 제공하는 DNS를 그대로 사용합니다. _Setup > Network > DNS_에서 전체 기기에 대해 이를 재정의할 수 있으며, 여기서 Cloudflare와 Google을 클릭 한 번으로 선택할 수 있습니다. 직접 서버를 입력하려면 _Custom_을 선택하세요.

터미널에서는 `omarchy dns`가 현재 제공업체를 출력하고, `omarchy dns Cloudflare`가 하나를 설정합니다.

## Wi-Fi 대역 고정하기

라우터가 2.4GHz, 5GHz, 6GHz를 같은 네트워크 이름으로 묶어 두면, 노트북이 가끔 느린 대역에 매달립니다. `omarchy network band`는 현재 어느 대역에 있는지 보여주고, `omarchy network band 5`는 그 대역으로 고정합니다. 다시 자동으로 선택하게 하려면 `auto`를 사용하세요.

이는 특정 액세스 포인트가 아니라 대역을 고정하므로, AP 사이에서는 평소처럼 로밍을 계속합니다.

## 얼마나 빠를까요?

_Trigger > Speed Test > Network_는 한 쌍의 다이얼로 실제 업로드 및 다운로드 속도를 측정합니다. 터미널에서는 `omarchy network speedtest down` 또는 `up`입니다. Omarchy 자체 서비스에 대해 측정하고 자체 테스트 전송만 셉니다. 따라서 동시에 실행 중인 다른 다운로드가 결과를 느리게 만들 수는 있지만, 그 양이 결과에 더해지지는 않습니다. (그 메뉴 바로 옆에는 디스크 속도 테스트도 있으니, 다른 병목을 벤치마크하고 있다면 써보세요.)

## 컴퓨터 이름 바꾸기

컴퓨터 이름은 다른 기기가 네트워크와 Tailscale에서 보는 이름입니다. 설정 중에 선택했던 것이며, Omarchy 메뉴의 _Setup > Network > Hostname_ 또는 터미널에서 `omarchy setup hostname workshop`으로 바꿀 수 있습니다.

이름은 문자, 숫자, 하이픈을 사용할 수 있고, 최대 63자까지 가능하며, 하이픈으로 시작하거나 끝날 수 없습니다.

## 방화벽

방화벽은 기본적으로 켜져 있으며 들어오는 모든 트래픽을 차단합니다. 단 하나 예외가 있습니다. 포트 53317로, LocalSend 파일 공유([GUIs](20-guis.md) 참조)가 바로 동작하도록 하기 위해서입니다.

원격으로 이 기기에 로그인하기 위한 SSH는, _Setup > Security > SSH > Allow Logins_로 켜기 전까지는 꺼져 있습니다. 이를 켜면 서비스가 시작되고, 무차별 대입에 대해 속도 제한이 걸린 포트 22가 열리며, 키가 승인됩니다. Docker도 잠겨 있어, 컨테이너가 실수로 세상에 자신을 노출할 수 없습니다. 전체 이야기는 [보안](49-security.md#the-firewall)을 참조하세요.

## Tailscale

[Tailscale](https://tailscale.com/)은 인터넷을 통해 모든 컴퓨터와 서버에 도달하는 것을 간단하고 안전하게 만들어주는 메시 VPN입니다. _Install > Service > Tailscale_로 설치하세요.

그러면 상단 바에 Tailscale 패널이 생깁니다. 이는 tailnet(Tailscale이 당신의 개인 기기 네트워크를 부르는 이름)에 연결하고 연결을 끊고, 계정을 전환하고, exit node를 선택합니다. 당신의 기기와 Mullvad 지역이 모두 그 목록에 표시됩니다.

패널은 기기들을 탐색하기도 하고, 바로 거기에 Tailscale의 파일 전송인 Taildrop이 있습니다.

| 키 | 선택한 기기에 대해 |
| --- | --- |
| `s` | 파일 보내기 |
| `c` | 해당 IP 복사하기 |
| `n` | 해당 이름 복사하기 |
| `d` | 해당 전체 DNS 이름 복사하기 |

터미널에서 동등한 명령은 `omarchy tailscale send <machine> [file...]`입니다. 당신에게 전송된 파일은 자동으로 `~/Downloads`에 들어가며, 도착을 알리는 알림은 당신이 클릭해 열거나 닫을 때까지 기다립니다. 따라서 자리를 비운 사이에 도착한 파일도 돌아왔을 때 여전히 거기 있습니다.

설치하면 Tailscale 관리 콘솔용 웹 앱도 추가됩니다.

### 다른 tailnet에 도달하기

Tailscale은 한 번에 하나의 tailnet에만 있습니다. 그래서 홈 tailnet에서 직장 기기에 도달하려면 앞뒤로 전환해야 합니다. 브리지가 그 수고를 덜어줍니다. Tailscale 패널에서 다른 연결을 선택하고 `b`(또는 그 브리지 버튼)를 누른 뒤 브라우저에서 로그인하면, Tailscale이 그대로 있는 동안 그 기기들은 `<machine>.<tailnet>.local`에서 ssh로 응답합니다.

```
ssh server.example.com.local
```

이는 git, rsync, scp, 원격 터미널처럼 ssh를 거치는 모든 것을 커버합니다. `https://server.example.com/app.git` 같은 Git 리모트도 표준 포트에서 동작합니다. 그 웹사이트들은 브리징 후 브라우저가 재시작되면, `https://server.example.com`이나 해당 기기의 `ts.net` 이름 같은 고유 이름으로 Chromium, Chrome, Brave에서 열립니다. Omarchy가 재시작을 대신해 주겠다고 제안합니다. 브리지가 내려가 있는 동안에는 해당 사이트들이 직접 연결되므로, Tailscale 자체가 그 tailnet에 있을 때도 여전히 열립니다. 브리지는 다른 tailnet에 자체 기기로 나타나며, 이 기기 이름 뒤에 `-bridge`를 붙인 이름을 가집니다. 그리고 당신이 `b`를 다시 누르기 전까지 매 로그인마다 다시 시작됩니다. `b`를 다시 누르면 로그아웃되며, 누군가 관리 콘솔에서 제거하기 전까지는 다른 tailnet의 기기 목록에 오프라인으로 남습니다. 그 기기들은 패널의 Machines 아래에도, ssh가 도달하는 이름으로 표시됩니다. 그리고 Taildrop은 거기서도 당신의 기기들과 양방향으로 동작합니다. 패널에서 파일을 보내고, 그들이 브리지로 보낸 것은 다른 모든 경우와 같이 `~/Downloads`에 들어갑니다. 터미널에서 동등한 명령은 `omarchy tailscale bridge add|remove|list`입니다.

## 다른 VPN

Tailscale과 NordVPN은 _Install > Service_ 아래에 설치 프로그램이 있습니다([상업용 앱 및 서비스](22-commercial-apps-services.md) 참조). 고용주나 제공업체가 구성 파일로 건네주는 VPN의 경우, 터미널에서 NetworkManager를 직접 사용합니다. 네트워크 패널은 VPN 연결을 목록에 표시하지 않으므로, 켜고 끄는 것도 거기서 합니다.

**WireGuard**는 아무것도 설치할 필요가 없습니다. 받은 `.conf` 파일로 다음과 같이 합니다.

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

연결 이름은 파일 이름을 따릅니다. NetworkManager는 가져온 터널에 대해 자동 연결을 활성화합니다. 손으로 시작하고 싶은 연결의 경우, `nmcli connection modify work connection.autoconnect no`를 실행하세요. 원래 구성 파일에는 개인 키가 포함되어 있으니 비공개로 유지하세요.

**OpenVPN**은 먼저 NetworkManager 플러그인이 필요한데, 이는 사전 설치되어 있지 않습니다.

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask`는 VPN이 사용자 이름과 비밀번호를 요구하면 이를 묻습니다. `nmtui`도 _Activate a connection_ 아래에서 두 종류 중 어느 것도 켜고 끌 수 있습니다.

## 동작이 멈췄을 때

재부팅하기 전에, 문제가 있는 부분만 따로 재시작해 보세요. Omarchy 메뉴에서 _Update > Hardware > Wi-Fi_입니다. [문제 해결](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working)을 참조하세요.

Wi-Fi 및 Bluetooth 하드웨어가 überhaupt 동작하는지 확인하려면 `omarchy rollcall`을 실행하세요. [내 하드웨어가 모두 동작하나요?](50-troubleshooting.md#is-all-my-hardware-working)를 참조하세요.
