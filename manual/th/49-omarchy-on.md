# Omarchy บน...

### เครื่อง Mac ที่ใช้ Apple Silicon

Omarchy สำหรับ Apple Silicon ทำงานบน Mac รุ่น M1, M2 และ M3 และ MacBook Neo และติดตั้งควบคู่ไปกับ macOS ดู [Omarchy สำหรับ Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) ในบทว่าด้วยการรองรับ Mac

### ลองใช้ Omarchy บน Mac

[Try Omarchy](https://github.com/omacom/try-omarchy) รัน Omarchy ใน virtual machine บนเครื่อง Mac ที่ใช้ Apple Silicon ทุกเครื่องที่ใช้ macOS 15 หรือใหม่กว่า โดยไม่ต้องแบ่งพาร์ติชันหรือติดตั้งอะไรควบคู่กับ macOS เลย

### แล็ปท็อป NVIDIA RTX Spark

ASUS ProArt P14 และ Dell XPS 16 Creator Edition รองรับอย่างสมบูรณ์ ติดตั้งด้วย ARM ISO ตามที่อธิบายใน [เริ่มต้นใช้งาน](02-getting-started.md) อัปเดตเฟิร์มแวร์ของแล็ปท็อปก่อน: บนเฟิร์มแวร์รุ่นก่อนวางจำหน่าย NVIDIA GPU จะเริ่มทำงานไม่ได้ และเดสก์ท็อปจะถูกวาดด้วยโปรเซสเซอร์แทน

### NVIDIA DGX Spark

DGX Spark รันเดสก์ท็อป Omarchy แบบเต็มรูปแบบ จึงเป็นคอมพิวเตอร์สำหรับใช้ทุกวันของคุณได้ด้วย รวมถึงเป็นเครื่องสำหรับ [โมเดลในเครื่อง](17-ai.md#local-models) ติดตั้งด้วย ARM ISO

### แล็ปท็อป Snapdragon

ติดตั้งด้วย Snapdragon ISO ASUS Zenbook A14 และ Zenbook A16 รองรับดีที่สุด ตามมาติด ๆ ด้วย Lenovo Yoga Slim 7x รุ่นเหล่านี้ก็ใช้งานได้เช่นกัน: ASUS Zenbook 14, Vivobook S 15 และ S 16 และ ProArt PZ13; Lenovo IdeaPad Slim 5x และ IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 และ Surface Pro 11; HP OmniBook X 14 และ OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; และ Anduril BlueChip ดูเพิ่มเติมที่ [Are We ARM Yet?](https://arewearmyet.com/)

Omarchy จะติดตั้งเฟิร์มแวร์เสียง แบตเตอรี่ และกราฟิกสำหรับรุ่นของคุณ จึงใช้งานได้แม้บนเครื่องที่ไม่เคยมี Windows มาก่อนเลย

### Raspberry Pi 4

Raspberry Pi 4 Model B รัน Omarchy จาก ARM ISO ได้ พร้อม Bluetooth และจอแสดงผลสูงสุดถึง 1440p

### VirtualBox

VirtualBox เป็นโปรแกรมรัน VM ยอดนิยม [คุณรัน Omarchy ข้างในนั้นได้เช่นกัน](https://github.com/omacom/omarchy/discussions/176) แต่ประสิทธิภาพอาจจะไม่ค่อยดีนัก

### VMware Workstation บน Windows 11

โปรแกรมรัน VM ยอดนิยมอีกตัวสำหรับ Windows [Omarchy ก็ถูกตั้งค่าใช้งานข้างในนั้นมาแล้วเช่นกัน](https://github.com/omacom/omarchy/discussions/572)

### Steam Deck

Steam Deck รันบน Arch ซึ่งหมายความว่าคุณรัน Omarchy บน Steam Deck ของคุณได้ Altynbek Orumbayev มี [สคริปต์ติดตั้งแบบครบถ้วนและคำอธิบายวิธีทำ](https://github.com/aorumbayev/deckarchy) เจ๋งแค่ไหนกัน!

### NixOS

Omarchy จริง ๆ แล้วคือ Arch + Hyprland แต่ Henry Sipp ได้ [พอร์ตแก่นของการตั้งค่านี้ไปยัง NixOS](https://github.com/henrysipp/omarchy-nix) ดังนั้นถ้าคุณโดนยา nix เข้าให้แล้ว นี่คือจุดเริ่มต้นที่ดี มันอาจจะตามการเปลี่ยนแปลงล่าสุดของ Omarchy ทันหรือไม่ทันก็ได้ แต่ก็ยังเจ๋งไม่น้อยอยู่ดี!

### อย่างอื่น!

ถ้าคุณกำลังพยายามทำให้ Omarchy ทำงานบนการกำหนดค่าที่ไม่ใช่ค่าเริ่มต้น คุณควรเข้าร่วมช่อง #omarchy-on-other บน [Discord ของชุมชนเรา](https://discord.gg/tXFUdasqhY)
