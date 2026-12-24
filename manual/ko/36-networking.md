# 네트워킹

Wi-Fi에 연결하려면 [상단 바](09-the-top-bar.md)의 네트워크 아이콘을 클릭하거나 `Super + Ctrl + N`을 누르세요. 그 패널은 Wi-Fi 네트워크를 검색하고, 신호 강도를 보여주며, 연결합니다. Ethernet은 아무것도 할 필요가 없습니다. 꽂으면 바로 작동합니다.

터미널에 머무르는 편이 좋다면 `nmtui`가 같은 제어 기능을 제공하며, `omarchy network` 명령어 그룹도 있습니다. [아래](#networking-from-the-terminal)에서 다룹니다. 그 뒤에는 표준 Linux 네트워킹 서비스인 NetworkManager가 있습니다.

## 호텔 및 공항 Wi-Fi에 로그인하기

호텔, 공항, 커피숍에서는 Wi-Fi 접속은 허용하지만 웹 페이지에서 로그인하거나 약관에 동의하기 전까지는 인터넷을 차단하는 경우가 많습니다. Omarchy는 네트워크가 이런 상태일 때 이를 알아챕니다.

1. 네트워크 패널(`Super + Ctrl + N`)에서 평소처럼 네트워크에 연결합니다.
2. 네트워크가 _Sign-in required_로 표시되고, 패널에 _Sign into network_ 버튼이 나타납니다. 이를 클릭합니다.
3. 네트워크의 로그인 페이지가 작은 플로팅 창에서 열립니다. 로그인하거나 약관에 동의합니다.
4. 온라인 상태가 되면 창이 저절로 닫힙니다.

[Tailscale](#tailscale) 출구 노드를 사용하고 있다면, 로그인하는 동안 Omarchy가 이를 일시 중지합니다. 터널을 통해서는 로그인 페이지에 접근할 수 없기 때문입니다. 온라인 상태가 되면 같은 출구 노드를 다시 켭니다. 두 경우 모두 알림으로 알려줍니다.

대신 패널에 _Limited internet access_라고 표시되면, 네트워크가 제공할 로그인 페이지가 없는 것입니다. 연결은 되어 있지만, 그 뒤의 인터넷이 응답하지 않는 상태입니다.

## Wi-Fi 공유하기

긴 비밀번호를 큰 소리로 읽어주는 대신, Wi-Fi에 연결된 상태에서 Omarchy 메뉴(`Super + Space`)의 _Setup > Network > QR Code_를 실행하세요. 그러면 어떤 휴대전화 카메라로든 스캔해서 접속할 수 있는 QR 코드가 화면에 나타납니다. 일단 있다는 걸 알게 되면 생각보다 자주 쓰게 되는 기능 중 하나입니다.

비밀번호 자체가 정말 필요하다면 `omarchy network password <interface>`가 이를 출력합니다.

## 직장 및 대학교 Wi-Fi

eduroam이나 직장 Wi-Fi의 경우, 소속 기관의 Linux 설정 안내를 따르세요. 기관이 제공하는 연결 프로필을 사용하거나, 기관이 지정한 인증 방식, 신뢰하는 인증서, 서버 이름을 NetworkManager에 설정하세요.

Omarchy 네트워크 패널과 그 Wi-Fi 명령어는 사용자 이름과 암호로 PEAP/MSCHAPv2 프로필을 만들 수 있습니다. 둘 다 서버 인증서 설정을 비워 두므로, 컴퓨터가 해당 네트워크가 소속 기관의 것인지 확인할 수 없습니다.

## 숨겨진 네트워크

이름을 브로드캐스트하지 않는 네트워크는 목록에 나타나지 않으므로, 터미널에서 이름으로 접속합니다.

```
nmcli --ask device wifi connect "Basement" hidden yes
```

메시지가 나타나면 Wi-Fi 비밀번호를 입력하세요. NetworkManager는 다음을 위해 연결을 저장합니다.

## Ethernet에 고정 IP 사용하기

Ethernet은 주소를 자동으로 받습니다. 서버용이나 DHCP가 없는 네트워크용처럼 고정 주소가 필요하다면 터미널에서 설정하세요.

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp`는 자동 주소 할당을 복원하고, `omarchy network ethernet status`는 링크 속도와 현재 주소를 보여줍니다. `--dns`로 DNS를 설정하면 유선 프로필이 그 설정을 유지합니다. 시스템 전체에서 자동 DNS를 복원하려면 _Setup > Network > DNS > DHCP_를 선택하세요.

## 터미널에서 네트워킹하기

네트워크 패널이 하는 모든 일에는 명령어가 있으며, 여러분의 에이전트도 바로 그것을 사용합니다.

| 명령어 | 하는 일 |
| --- | --- |
| `omarchy network wifi status` | 무선 상태, 연결, 신호, 대역 및 IP |
| `omarchy network wifi list --rescan` | 근처 네트워크(저장된 네트워크는 `--known`) |
| `omarchy network wifi connect <ssid>` | 네트워크에 접속 |
| `omarchy network wifi disconnect` | 현재 네트워크에서 나가기 |
| `omarchy network wifi forget <ssid>` | 저장된 네트워크 삭제 |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi 무선 |
| `omarchy network ethernet status` | 유선 인터페이스, 링크 속도 및 IP |
| `omarchy network ethernet static`, `dhcp` | 고정 또는 자동 주소 |

대부분에 `--json`을 추가하면 스크립트가 읽을 수 있는 출력을 얻을 수 있습니다.

## DNS

Omarchy는 DHCP를 통해 네트워크가 제공하는 DNS를 그대로 사용합니다. _Setup > Network > DNS_에서 기기 전체에 대해 이를 바꿀 수 있으며, Cloudflare와 Google은 클릭 한 번으로 선택할 수 있습니다. 직접 서버를 입력하려면 _Custom_을 선택하세요.

터미널에서는 `omarchy dns`가 현재 제공자를 출력하고, `omarchy dns Cloudflare`가 제공자를 설정합니다.

## Wi-Fi 대역 고정하기

라우터가 2.4GHz, 5GHz, 6GHz를 같은 네트워크 이름으로 묶어 두면 노트북이 가끔 느린 대역에 매달립니다. `omarchy network band`는 현재 어느 대역에 있는지 보여주고, `omarchy network band 5`는 이를 고정합니다. 다시 자동으로 선택하게 하려면 `auto`를 사용하세요.

이는 특정 액세스 포인트가 아니라 대역을 고정하므로, AP 사이에서는 평소처럼 로밍합니다.

## 속도는 얼마나 빠를까?

_Trigger > Speed Test > Network Speed Test_는 한 쌍의 다이얼로 실제 업로드 및 다운로드 속도를 측정합니다. 터미널에서는 `omarchy network speedtest down` 또는 `up`입니다. 이는 Omarchy 자체 서비스를 기준으로 측정하고 자체 테스트 전송만 계산하므로, 동시에 실행 중인 다른 다운로드는 결과를 느리게 할 수는 있지만 결과에 더해지지는 않습니다. (벤치마크할 다른 병목이 궁금하다면, 그 메뉴 바로 옆에 디스크 속도 테스트도 있습니다.)

## 컴퓨터 이름 바꾸기

컴퓨터의 이름은 다른 기기가 네트워크와 Tailscale에서 보는 이름입니다. 설정 중에 선택했으며, Omarchy 메뉴의 _Setup > Network > Hostname_이나 터미널의 `omarchy setup hostname workshop`으로 바꿉니다.

이름에는 문자, 숫자, 하이픈을 사용할 수 있으며 최대 63자까지 가능합니다. 하이픈으로 시작하거나 끝날 수는 없습니다.

## 방화벽

방화벽은 기본으로 켜져 있으며 들어오는 모든 트래픽을 차단합니다. 단 하나의 예외가 있습니다. 바로 포트 53317로, LocalSend 파일 공유([GUIs](20-guis.md) 참조)가 처음부터 바로 작동하게 합니다.

이 컴퓨터에 원격으로 로그인하기 위한 SSH는 _Setup > Security > SSH > Allow SSH Logins_로 켜기 전까지는 꺼져 있습니다. 이를 켜면 서비스가 시작되고, 브루트포스에 대해 속도 제한이 걸린 포트 22가 열리며, 키가 승인됩니다. Docker도 잠겨 있어 컨테이너가 실수로 세상에 자신을 노출할 수 없습니다. 전체 이야기는 [보안](49-security.md#the-firewall)을 참조하세요.

## Tailscale

[Tailscale](https://tailscale.com/)은 인터넷을 통해 모든 컴퓨터와 서버에 간단하고 안전하게 접근할 수 있게 해주는 메시 VPN입니다. _Install > Service > Tailscale_로 설치하세요.

그러면 상단 바에 Tailscale 패널이 생깁니다. 여기서 tailnet(Tailscale이 여러분의 개인 기기 네트워크를 부르는 이름)에 연결하고 연결을 끊으며, 계정을 전환하고, 출구 노드를 선택합니다. 여러분의 기기와 Mullvad 지역이 모두 그 목록에 나타납니다.

패널에서는 기기들을 탐색할 수도 있으며, Tailscale의 파일 전송 기능인 Taildrop이 바로 거기에 있습니다.

| 키 | 선택한 기기에서 |
| --- | --- |
| `s` | 파일 보내기 |
| `c` | IP 복사 |
| `n` | 이름 복사 |
| `d` | 전체 DNS 이름 복사 |

터미널에서 이에 대응하는 명령어는 `omarchy tailscale send <machine> [file...]`입니다. 여러분에게 전송된 파일은 자동으로 `~/Downloads`에 도착하고, 도착을 알리는 알림은 여러분이 클릭해서 열거나 닫을 때까지 기다립니다. 따라서 자리를 비운 사이에 도착한 파일도 돌아왔을 때 그대로 거기에 있습니다.

설치하면 Tailscale 관리 콘솔용 웹 앱도 추가됩니다.

### 다른 tailnet에 연결하기

Tailscale은 한 번에 하나의 tailnet에만 연결되므로, 홈 tailnet에서 직장 기기에 접근하려면 왔다 갔다 전환해야 합니다. 브리지가 그 수고를 덜어줍니다. Tailscale 패널에서 다른 연결을 선택하고 `b`를 누르거나(또는 그 브리지 버튼을 누르고), 브라우저에서 로그인하면, Tailscale은 그대로 둔 채 그 기기들이 ssh를 통해 `<machine>.<tailnet>.local`에서 응답합니다.

```
ssh server.example.com.local
```

이는 git, rsync, scp, 원격 터미널처럼 ssh를 거치는 모든 것을 포괄합니다. `https://server.example.com/app.git` 같은 Git 리모트도 표준 포트에서 작동합니다. 그 웹사이트들은 브리지 후 브라우저가 재시작되면 `https://server.example.com`이나 기기의 `ts.net` 이름처럼 자체 이름으로 Chromium, Chrome, Brave에서 열립니다. Omarchy가 대신 재시작해 주겠다고 제안합니다. 브리지가 중단된 동안에는 해당 사이트들이 직접 연결되므로, Tailscale 자체가 그 tailnet에 있을 때도 여전히 열립니다. 브리지는 다른 tailnet에 자체 기기로 나타나며, 이 기기의 이름 뒤에 `-bridge`를 붙인 이름을 사용합니다. 그리고 `b`를 한 번 더 누를 때까지 매 로그인마다 다시 시작합니다. `b`를 다시 누르면 로그아웃되며, 누군가가 관리 콘솔에서 제거할 때까지 다른 tailnet의 기기 목록에 오프라인 상태로 남습니다. 그 기기들은 패널의 Machines 아래에도 ssh가 접근하는 이름으로 나타나며, Taildrop은 여러분의 기기와 양방향으로 작동합니다. 패널에서 파일을 보내고, 그 기기들이 브리지로 보낸 파일은 다른 파일과 마찬가지로 `~/Downloads`에 도착합니다. 터미널에서 이에 대응하는 명령어는 `omarchy tailscale bridge add|remove|list`입니다.

## 다른 VPN

Tailscale과 NordVPN은 _Install > Service_ 아래에 설치 프로그램이 있습니다([상용 앱과 서비스](22-commercial-apps-services.md) 참조). 고용주나 제공자가 설정 파일로 건네주는 VPN의 경우, 터미널에서 NetworkManager를 직접 사용합니다. 네트워크 패널은 VPN 연결을 나열하지 않으므로, 켜고 끄는 것도 거기서 합니다.

**WireGuard**는 설치할 것이 없습니다. 받은 `.conf` 파일로 다음과 같이 합니다.

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

연결 이름은 파일 이름을 따릅니다. NetworkManager는 가져온 터널에 대해 자동 연결을 활성화합니다. 손으로 시작하고 싶은 연결이라면 `nmcli connection modify work connection.autoconnect no`를 실행하세요. 원본 설정 파일에는 개인 키가 포함되어 있으므로 비공개로 유지하세요.

**OpenVPN**은 먼저 NetworkManager 플러그인이 필요한데, 이는 미리 설치되어 있지 않습니다.

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask`는 VPN이 사용자 이름과 비밀번호를 요구하면 이를 묻습니다. `nmtui`에서도 _Activate a connection_ 아래에서 두 종류 모두 켜고 끌 수 있습니다.

## 작동이 멈췄을 때

재부팅하기 전에, 문제가 있는 부분만 따로 재시작해 보세요. Omarchy 메뉴의 _Update > Hardware > Wi-Fi_입니다. [문제 해결](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working)을 참조하세요.

Wi-Fi와 Bluetooth 하드웨어가 überhaupt 작동하는지 확인하려면 `omarchy rollcall`을 실행하세요. [내 하드웨어가 모두 작동하고 있을까?](50-troubleshooting.md#is-all-my-hardware-working)를 참조하세요.
