# เครื่องมือสำหรับนักพัฒนา

## โปรแกรมแก้ไขข้อความทางเลือก

Omarchy มาพร้อม Plain เป็นโปรแกรมแก้ไขข้อความเริ่มต้นในระบบที่ติดตั้งใหม่ และมี [Neovim](https://neovim.io/) ติดตั้งไว้พร้อมแล้ว แต่ถ้าคุณอยากได้ตัวที่กระแสหลักกว่าและคุ้นเคยกว่า คุณสามารถเปิด Omarchy Menu (`Super + Space`) แล้วดูตัวเลือกภายใต้ _Install > Editor_ เรามี VSCode, Cursor, Zed, Sublime Text, Helix, Vim และ Emacs ลงไว้ตรงนั้น ถ้าไม่พบสิ่งที่คุณต้องการ ลองดู _Install > Package_ แล้วเช็กว่าไม่มีใน Arch package ดู (และถ้ายังไม่มี ลอง _Install > AUR_ เพื่อเช็ก AUR)

โปรแกรมแก้ไข `vi` ฉบับดั้งเดิมก็มีให้ใช้งานตั้งแต่แกะกล่อง รัน `vi filename` เพื่อแก้ไขไฟล์ใน terminal ได้เลย

มีการรองรับการจับคู่ธีมให้สำหรับ `VSCode`, `Cursor`, `VSCodium` และ `Helix`

คุณสามารถตั้งโปรแกรมแก้ไขเริ่มต้นของทั้งระบบได้ภายใต้ `Setup > Defaults > Editor`

## สภาพแวดล้อม

Omarchy รองรับการตั้งค่าสภาพแวดล้อมสำหรับงานพัฒนาได้อย่างครบครันผ่านหัวข้อ _Install > Development_ ใน Omarchy Menu (`Super + Space`) แน่นอนว่าคุณจะพบ _Ruby on Rails_ แต่ยังมี runtime หลักทั้งสามตัวสำหรับ JavaScript (Node.js, Bun, Deno) อีกด้วย รวมถึง PHP framework ยอดนิยมอย่าง Laravel และ Symfony โอ๊ยแล้วก็ยังมี Go, Rust, Python, Java, Elixir (พร้อม Phoenix), .NET, OCaml, Zig, Clojure และ Scala อีกด้วย คือมีให้เลือกเยอะมากจริงๆ!

สภาพแวดล้อมเหล่านี้ส่วนใหญ่จัดการโดย [Mise](https://mise.jdx.dev/) มันคือเครื่องมือที่ช่วยให้คุณติดตั้งและรันภาษาโปรแกรมหลายเวอร์ชันบนเครื่องเดียวกัน เป็นเหมือน rbenv หรือ rvm สำหรับ Ruby หรือ virtualenv สำหรับ Python แต่ใช้งานกับสภาพแวดล้อมต่างๆ ได้เยอะมาก

ยกตัวอย่างเช่น ถ้าจะติดตั้ง Ruby คุณก็รัน `mise use -g ruby` ซึ่งจะติดตั้ง Ruby และตั้งให้เป็นค่าเริ่มต้นของระบบเลย หรือถ้าโปรเจกต์ของคุณมีไฟล์ .ruby-version ก็แค่รัน `mise i` ที่โฟลเดอร์หลักของโปรเจกต์นั้นเลย

## CLI tools ที่ติดตั้งมาพร้อมแล้ว

`uv`, Node.js และ `playwright-cli` (สำหรับให้ agent ควบคุม browser โดยใช้ Chrome ที่ติดตั้งไว้) มาพร้อมในลักษณะ packages และ `omarchy update` จะช่วยให้พวกมันเป็นเวอร์ชันล่าสุดอยู่เสมอพร้อมกับส่วนอื่นๆ ของระบบ [Hunk](https://github.com/modem-dev/hunk) และ GitHub, Basecamp, Cloudflare และ HEY CLIs อยู่แค่คลิกเดียวภายใต้ _Install > CLI_ แล้วก็ [coding agents](17-ai.md) ภายใต้ _Install > AI > CLI_

mise จะจัดการเฉพาะ runtime ที่คุณตั้งจาก _Install > Development_ เท่านั้น; Omarchy จะไม่ติดตั้งอะไรผ่านมันเองโดยพลการ รัน `omarchy update` เพื่ออัปเดตพวกมันพร้อมกับส่วนอื่นๆ ของ Omarchy ส่วน alias `mup` จะอัปเดตเฉพาะเครื่องมือที่ mise จัดการเท่านั้น ถ้าคุณอยากเพิ่มเครื่องมืออื่นเข้ามาในการตั้งค่าของคุณเอง ให้ใช้ `mise use -g <tool>`

## Docker

[Docker](https://www.docker.com/) แทบไม่ต้องแนะนำตัวอะไรแล้ว มันช่วยให้คุณรัน container แบบแยกขาดจากกันได้ และ Omarchy จะติดตั้งทุกสิ่งที่จำเป็นเพื่อให้ใช้งานได้ดี รวมถึง Docker เองและ [Docker Compose](https://docs.docker.com/compose/)

โดยค่าเริ่มต้น ผู้ใช้ของคุณ *ไม่ได้* อยู่ใน group `docker` group นั้นมีสิทธิเท่ากับ root โดยไม่ต้องใช้รหัสผ่าน — ขอย้ำว่าอะไรก็ตามที่อยู่ใน group นี้สามารถ `docker run -v /:/host` แล้วเข้ายึดเครื่องได้ทันที — ดังนั้นสคริปต์หรือ dependency ตัวที่หลุดมาเพียงตัวเดียวที่รันภายใต้ผู้ใช้ของคุณจะเหลืออีกแค่คำสั่งเดียวก็จะกลายเป็น root ได้ ดังนั้นบน command line คุณต้องรัน Docker ด้วย `sudo` (`sudo docker ps`, `sudo docker compose up`) ส่วนเครื่องมือกราฟิกที่คุยกับ daemon — นั่นคือ Windows VM — จะขออนุญาตเมื่อจำเป็นต้องใช้ ถ้าคุณอยากได้ความสะดวกของ setup แบบไม่มีกลุ่ม `docker` กลับมา และเข้าใจข้อแลกเปลี่ยนนี้ดีแล้ว เปิดใช้งานได้จาก **Setup > Security > Sudoless Docker** (หรือรัน `omarchy-setup-security-sudoless-docker`) ซึ่งจะเพิ่มคุณเข้าไปใน group `docker` หลังจากแสดงคำเตือนแล้ว หลังจากนั้น `docker` ธรรมดาและ alias `d` ก็จะทำงานโดยไม่ต้องใช้ `sudo` ได้อีกครั้ง

คุณสามารถตั้งฐานข้อมูลยอดนิยมสำหรับงานพัฒนาในเครื่องใน Docker ได้โดยใช้ _Install > Development > Docker DB_ ใน Omarchy menu

## GitHub CLI

[GitHub CLI](https://cli.github.com/) คือ `gh` สำหรับจัดการ repositories, issues และ pull requests จาก terminal _Setup > Git_ จะติดตั้งมันให้เมื่อคุณเลือกที่จะลงชื่อเข้าใช้ GitHub ตรงนั้น: มันจะเปิดหน้า token ใหม่ของ GitHub พร้อมใส่ชื่อคอมพิวเตอร์ของคุณและ scopes ที่ถูกต้องให้แล้ว ดังนั้นคุณแค่ต้องสร้าง token แล้ววางกลับเข้ามา หรือจะติดตั้งแยกเดี่ยวๆ จาก _Install > CLI > GitHub_ ก็ได้ หลังจากนั้น `gh repo clone org/repo` ก็จะ clone repository มาให้ คุณยังรัน `gh --help` เพื่อดูคำสั่งต่างๆ ของมันได้ด้วย

[Lazygit](https://github.com/jesseduffield/lazygit) ติดตั้งมาพร้อมแล้วสำหรับใช้งาน Git โดยตรง
