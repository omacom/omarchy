package main

import (
	"bufio"
	"encoding/json"
	"io"
	"net"
	"os"
	"path/filepath"
	"regexp"
	"strings"
	"sync"
	"syscall"
	"time"
)

// message is one of the DevTools protocol, in either direction.
type message struct {
	ID        *int64          `json:"id,omitempty"`
	Method    string          `json:"method,omitempty"`
	Params    json.RawMessage `json:"params,omitempty"`
	SessionID string          `json:"sessionId,omitempty"`
	Result    json.RawMessage `json:"result,omitempty"`
	Error     json.RawMessage `json:"error,omitempty"`
}

func encoded(value any) json.RawMessage {
	text, err := json.Marshal(value)
	if err != nil {
		panic(err) // only what this program made itself is encoded
	}
	return text
}

// What a reader may fall behind before it is taken to have stopped reading, in bytes.
const behind = 256 << 20

// outbox is what waits for a reader. A goroutine writes it, so a slow reader holds up nobody else.
type outbox struct {
	sync.Mutex
	more    sync.Cond
	waiting []byte
	size    int // with what is being written
	closed  bool
}

func newOutbox(to io.Writer, broken func()) *outbox {
	o := &outbox{}
	o.more.L = o
	go func() {
		for {
			o.Lock()
			for len(o.waiting) == 0 && !o.closed {
				o.more.Wait()
			}
			part := o.waiting
			o.waiting = nil
			o.Unlock()
			if len(part) == 0 {
				return
			}
			if _, err := to.Write(part); err != nil {
				broken()
				return
			}
			o.Lock()
			o.size -= len(part)
			o.Unlock()
		}
	}()
	return o
}

func (o *outbox) add(m message, end byte) {
	text := append(encoded(m), end)
	o.Lock()
	defer o.Unlock()
	o.waiting = append(o.waiting, text...)
	o.size += len(text)
	o.more.Signal()
}

func (o *outbox) full() bool {
	o.Lock()
	defer o.Unlock()
	return o.size > behind
}

func (o *outbox) close() {
	o.Lock()
	defer o.Unlock()
	o.closed = true
	o.more.Signal()
}

type client struct {
	conn net.Conn
	out  *outbox
}

// route is whose a request to the browser is, and what it asked. One of the relay's own has no client.
type route struct {
	client  *client
	id      *int64
	method  string
	target  string
	session string
}

type asker struct {
	client *client
	id     *int64
}

type download struct {
	from, to  string
	suggested string
	selected  bool
}

// scope is what a command that downloads a file has asked for.
type scope struct{ from, to, frame, guid string }

// relay keeps one session per tab, so a page's numbering lives as long as the page, and passes the protocol on between the
// browser and the commands. All of its state belongs to run: everything else sends it work.
type relay struct {
	work chan func()
	done chan struct{}
	stop func()

	browser     *outbox
	clients     map[*client]bool
	routes      map[int64]route
	next        int64
	sessions    map[string]string  // by target, kept for the life of the page
	attaching   map[string][]asker // by target, waiting for its session
	dialogs     map[string]object  // by session, what the page has open
	ready       map[string]bool    // sessions whose page reports to us and holds its file choosers
	asked       map[string]bool    // sessions whose page asked for a file since a command last looked
	looking     map[string]bool    // monitors showing the agent's workspace: file choosers are the person's then
	downloads   string
	downloader  *client
	scope       *scope
	downloading map[string]download
}

func newRelay(toBrowser io.Writer) *relay {
	r := &relay{work: make(chan func()), done: make(chan struct{}), clients: map[*client]bool{}, routes: map[int64]route{},
		sessions: map[string]string{}, attaching: map[string][]asker{}, dialogs: map[string]object{}, ready: map[string]bool{},
		asked: map[string]bool{}, looking: map[string]bool{}, downloading: map[string]download{}}
	r.stop = sync.OnceFunc(func() { close(r.done) })
	r.browser = newOutbox(toBrowser, r.stop)
	r.downloads, _ = filepath.Abs(under("XDG_DOWNLOAD_DIR", "Downloads"))
	return r
}

// do has the relay's own goroutine do it, and says whether it still runs.
func (r *relay) do(work func()) bool {
	select {
	case r.work <- work:
		return true
	case <-r.done:
		return false
	}
}

// each does something with every part of a stream that ends in a certain byte, in order.
func (r *relay) each(from io.Reader, end byte, with func([]byte)) {
	for in := bufio.NewReaderSize(from, 1<<16); ; {
		part, err := in.ReadBytes(end)
		if err != nil || !r.do(func() { with(part[:len(part)-1]) }) {
			return
		}
	}
}

func (r *relay) call(to *client, id *int64, method string, params any, session string) {
	r.next++
	ours := r.next
	asked, raw := route{client: to, id: id, method: method, session: session}, encoded(params)
	if method == "Target.attachToTarget" {
		asked.target = text(fields(raw)["targetId"])
	}
	r.routes[ours] = asked
	r.browser.add(message{ID: &ours, Method: method, Params: raw, SessionID: session}, 0)
}

// own is a call of the relay's own, whose answer nobody waits for.
func (r *relay) own(method string, params object, session string) {
	r.call(nil, nil, method, params, session)
}

func (r *relay) answer(to *client, m message) {
	if !r.clients[to] {
		return
	}
	if to.out.add(m, '\n'); to.out.full() {
		r.drop(to)
	}
}

func (r *relay) result(to *client, id *int64, result object) {
	r.answer(to, message{ID: id, Result: encoded(result)})
}

func (r *relay) refuse(to *client, id *int64, why string) {
	r.answer(to, message{ID: id, Error: encoded(object{"message": why})})
}

func (r *relay) drop(c *client) {
	if !r.clients[c] {
		return
	}
	delete(r.clients, c)
	c.out.close()
	c.conn.Close()
	if c == r.downloader {
		r.downloader, r.scope = nil, nil
		r.saveTo(nil, nil, r.downloads, "allow")
	}
}

// saveTo sets where downloads go. The events that end one still name it after the ordinary directory is back.
func (r *relay) saveTo(to *client, id *int64, path, how string) {
	r.call(to, id, "Browser.setDownloadBehavior", object{"behavior": how, "downloadPath": path, "eventsEnabled": true}, "")
}

func fields(raw json.RawMessage) object {
	all := object{}
	json.Unmarshal(raw, &all)
	return all
}

func text(value any) string {
	said, _ := value.(string)
	return said
}

var guidShape = regexp.MustCompile(`^[0-9a-f-]{36}$`)

// saving is the downloads that are being given their name, which the helper finishes before it ends.
var saving sync.WaitGroup

// downloadEvent marks the download a command waits for, and says whether the event is to wait for the file's final name.
func (r *relay) downloadEvent(m *message) bool {
	data := fields(m.Params)
	guid := text(data["guid"])
	if m.Method == "Browser.downloadWillBegin" {
		if r.scope == nil || !guidShape.MatchString(guid) {
			return false
		}
		d := download{from: r.scope.from, to: r.scope.from, suggested: text(data["suggestedFilename"])}
		if text(data["frameId"]) == r.scope.frame && r.scope.guid == "" {
			r.scope.guid = guid
			d.to, d.selected = r.scope.to, true
			data["omarchySelected"] = true
			m.Params = encoded(data)
		}
		r.downloading[guid] = d
		return false
	}
	state := text(data["state"])
	d, ours := r.downloading[guid]
	if !ours || state != "completed" && state != "canceled" {
		return false
	}
	delete(r.downloading, guid)
	if path := text(data["filePath"]); path != "" && path != filepath.Join(d.from, guid) {
		return false // the browser started it before this command set its directory
	}
	data["omarchySelected"] = d.selected
	m.Params = encoded(data)
	if state == "canceled" {
		return false
	}
	finished := *m
	saving.Go(func() { // a copy to a slow mount must not hold up the relay
		if path, size, err := nameDownload(d.from, d.to, guid, d.suggested); err != nil {
			data["omarchyDownloadError"] = err.Error()
		} else {
			data["filePath"], data["receivedBytes"] = path, size
		}
		finished.Params = encoded(data)
		r.do(func() { r.broadcast(finished) })
	})
	return true
}

func (r *relay) broadcast(m message) {
	for c := range r.clients {
		r.answer(c, m)
	}
}

// left is whether a client has closed its end, which may not have been read yet.
func left(c *client) bool {
	raw, err := c.conn.(syscall.Conn).SyscallConn()
	if err != nil {
		return true
	}
	gone := false
	err = raw.Control(func(fd uintptr) {
		n, _, err := syscall.Recvfrom(int(fd), make([]byte, 1), syscall.MSG_PEEK|syscall.MSG_DONTWAIT)
		gone = err != syscall.EAGAIN && n <= 0
	})
	return gone || err != nil
}

func (r *relay) fromClient(c *client, m message) {
	if r.downloader != nil && r.downloader != c && left(r.downloader) {
		r.drop(r.downloader)
	}
	if !strings.HasPrefix(m.Method, "omarchy.") {
		if r.browser.full() {
			r.refuse(c, m.ID, "The agent's browser has stopped taking commands")
			return
		}
		params := m.Params
		if params == nil {
			params = encoded(object{})
		}
		r.call(c, m.ID, m.Method, params, m.SessionID)
		return
	}
	params := fields(m.Params)
	session := text(params["sessionId"])
	switch m.Method {
	case "omarchy.session":
		// One session per tab, shared by every command, so what the agent's script keeps on the page outlives the command that
		// put it there.
		target := text(params["targetId"])
		if session, known := r.sessions[target]; known {
			r.result(c, m.ID, object{"sessionId": session})
			return
		}
		r.attaching[target] = append(r.attaching[target], asker{c, m.ID})
		if len(r.attaching[target]) == 1 {
			r.own("Target.attachToTarget", object{"targetId": target, "flatten": true}, "")
		}
	case "omarchy.asked":
		r.result(c, m.ID, object{"asked": r.asked[session]})
		delete(r.asked, session)
	case "omarchy.dialog":
		r.result(c, m.ID, object{"dialog": r.dialogs[session]})
	case "omarchy.downloadDirectory":
		if err := r.downloadFor(c, params); err != nil {
			r.refuse(c, m.ID, err.Error())
			return
		}
		r.saveTo(c, m.ID, r.scope.from, "allowAndName")
	case "omarchy.releaseDownloadDirectory":
		if c != r.downloader {
			r.result(c, m.ID, object{})
			return
		}
		r.downloader, r.scope = nil, nil
		r.saveTo(c, m.ID, r.downloads, "allow")
	}
}

func (r *relay) downloadFor(c *client, params object) error {
	if r.downloader != nil && r.downloader != c {
		return fail("Another command is downloading a file")
	}
	frame, folder := text(params["frame"]), params["folder"]
	if frame == "" || len(frame) > 128 {
		return fail("The download command needs its tab's frame")
	}
	if err := os.MkdirAll(r.downloads, 0o700); err != nil {
		return err
	}
	base, err := filepath.EvalSymlinks(r.downloads)
	if err != nil {
		return err
	}
	to := base
	if folder != nil {
		name := text(folder)
		if name == "" || name == "." || name == ".." || strings.ContainsFunc(name, func(c rune) bool { return c == '/' || c == '\\' || c < 32 }) {
			return fail("Give one folder name inside Downloads")
		}
		to = filepath.Join(base, name)
		if err := os.Mkdir(to, 0o700); err != nil && !os.IsExist(err) {
			return err
		}
		if at, err := os.Lstat(to); err != nil || !at.IsDir() {
			return fail("Choose a Downloads folder that is a directory")
		}
	}
	r.downloader, r.scope = c, &scope{from: base, to: to, frame: frame}
	return nil
}

func (r *relay) fromBrowser(m message) {
	if m.ID != nil {
		asked := r.routes[*m.ID]
		delete(r.routes, *m.ID)
		switch {
		case asked.client != nil:
			m.ID = asked.id
			r.answer(asked.client, m)
		case asked.method == "SystemInfo.getProcessInfo":
			r.watch(m.Result)
		case asked.method == "Target.attachToTarget":
			if session := text(fields(m.Result)["sessionId"]); session != "" {
				r.attached(asked.target, session, false)
				return
			}
			for _, waiting := range r.attaching[asked.target] {
				r.answer(waiting.client, message{ID: waiting.id, Error: m.Error})
			}
			delete(r.attaching, asked.target)
		}
		return
	}
	switch m.Method {
	case "Browser.downloadWillBegin", "Browser.downloadProgress":
		if r.downloadEvent(&m) {
			return
		}
	case "Target.attachedToTarget":
		params := fields(m.Params)
		info, _ := params["targetInfo"].(object)
		session, waiting := text(params["sessionId"]), params["waitingForDebugger"] == true
		if info["type"] == "page" {
			r.attached(text(info["targetId"]), session, waiting)
		} else if waiting { // nothing else is left paused
			r.own("Runtime.runIfWaitingForDebugger", object{}, session)
		}
	case "Target.detachedFromTarget":
		gone := text(fields(m.Params)["sessionId"])
		for target, session := range r.sessions {
			if session == gone {
				delete(r.sessions, target)
			}
		}
		delete(r.dialogs, gone)
		delete(r.asked, gone)
		delete(r.ready, gone)
		for ours, asked := range r.routes { // which the browser answers no more
			if asked.session == gone {
				delete(r.routes, ours)
				r.refuse(asked.client, asked.id, "The tab has closed")
			}
		}
	case "Page.fileChooserOpened":
		r.asked[m.SessionID] = true
	case "Page.javascriptDialogOpening":
		params := fields(m.Params)
		r.dialogs[m.SessionID] = object{"type": params["type"], "message": params["message"], "defaultPrompt": params["defaultPrompt"]}
	case "Page.javascriptDialogClosed":
		delete(r.dialogs, m.SessionID)
	}
	r.broadcast(m)
}

// watch ends the relay with the browser's own process: its helpers keep the pipe open after it exits.
func (r *relay) watch(result json.RawMessage) {
	var info struct {
		ProcessInfo []struct {
			Type string
			ID   int
		}
	}
	json.Unmarshal(result, &info)
	for _, p := range info.ProcessInfo {
		if p.Type == "browser" {
			go func() {
				waitExit(p.ID)
				r.stop()
			}()
			return
		}
	}
}

// waitExit returns once a process that is not a child of this one has ended.
func waitExit(pid int) {
	const pidfdOpen = 434 // on every architecture
	fd, _, _ := syscall.Syscall(pidfdOpen, uintptr(pid), syscall.O_NONBLOCK, 0)
	if watched := os.NewFile(fd, "pidfd"); watched != nil && int(fd) > 0 {
		defer watched.Close()
		if raw, err := watched.SyscallConn(); err == nil {
			raw.Read(func(uintptr) bool { return !alive(pid) })
		}
	}
	for alive(pid) { // only where that could not be watched
		time.Sleep(time.Second)
	}
}

func (r *relay) attached(target, session string, waiting bool) {
	if r.sessions[target] == "" {
		r.sessions[target] = session
	}
	if !r.ready[session] {
		r.ready[session] = true
		r.own("Page.enable", object{}, session)
		// A file chooser is the desktop portal's window, not the browser's, and would open on the person's screen: the page's
		// ask is held and reported instead.
		r.own("Page.setInterceptFileChooserDialog", object{"enabled": len(r.looking) == 0}, session)
		// Some seconds into a hidden workspace the browser takes its window for covered, and from then on drops every click and
		// key while answering that they went through. A page held to have focus stays awake.
		r.own("Emulation.setFocusEmulationEnabled", object{"enabled": true}, session)
	}
	if waiting {
		r.own("Runtime.runIfWaitingForDebugger", object{}, session)
	}
	for _, a := range r.attaching[target] {
		r.result(a.client, a.id, object{"sessionId": r.sessions[target]})
	}
	delete(r.attaching, target)
}

// lookingChanged runs a change to which monitors show the agent's workspace. While the person has it open, a page's file
// chooser opens for them to choose in.
func (r *relay) lookingChanged(change func()) {
	before := len(r.looking) > 0
	change()
	if after := len(r.looking) > 0; after != before {
		for session := range r.ready {
			r.own("Page.setInterceptFileChooserDialog", object{"enabled": !after}, session)
		}
	}
}

func (r *relay) fromHyprland(line string) {
	event, data, _ := strings.Cut(line, ">>")
	r.lookingChanged(func() {
		switch event {
		case "activespecial":
			comma := strings.LastIndex(data, ",")
			if name, monitor := data[:max(comma, 0)], data[comma+1:]; name == agentWorkspace() {
				r.looking[monitor] = true
			} else {
				delete(r.looking, monitor)
			}
		case "monitorremoved": // one unplugged while showing the workspace says nothing else
			delete(r.looking, data)
		}
	})
}

// run relays until the browser is gone. The events of Hyprland may be nil.
func (r *relay) run(fromBrowser io.Reader, server net.Listener, events io.Reader) {
	r.own("SystemInfo.getProcessInfo", object{}, "")
	// Every new page, a popup included, is held until it holds its file choosers, so none opens one first.
	r.own("Target.setAutoAttach", object{"autoAttach": true, "waitForDebuggerOnStart": true, "flatten": true,
		"filter": []object{{"type": "page"}}}, "")
	// Downloads go straight to the Downloads folder, so no save dialog opens on the person's screen.
	r.saveTo(nil, nil, r.downloads, "allow")
	// The clipboard is the person's: no page reads it, or writes it on the strength of a press the agent made.
	for _, name := range []string{"clipboard-read", "clipboard-write"} {
		r.own("Browser.setPermission", object{"permission": object{"name": name}, "setting": "denied"}, "")
	}
	go func() {
		r.each(fromBrowser, 0, func(raw []byte) {
			var m message
			if json.Unmarshal(raw, &m) == nil {
				r.fromBrowser(m)
			}
		})
		r.stop()
	}()
	go func() {
		for {
			conn, err := server.Accept()
			if err != nil {
				return
			}
			c := &client{conn: conn}
			c.out = newOutbox(conn, func() { go r.do(func() { r.drop(c) }) })
			go func() {
				r.do(func() { r.clients[c] = true })
				r.each(conn, '\n', func(raw []byte) {
					var m message
					if json.Unmarshal(raw, &m) == nil {
						r.fromClient(c, m)
					}
				})
				r.do(func() { r.drop(c) })
			}()
		}
	}()
	if events != nil {
		go func() {
			r.each(events, '\n', func(line []byte) { r.fromHyprland(string(line)) })
			// Without its events there is no telling when the person stops looking: choosers are held.
			r.do(func() { r.lookingChanged(func() { clear(r.looking) }) })
		}()
	}
	// Not answering at all: a first start on a fresh machine takes over ten seconds, so this allows a minute.
	slow := time.AfterFunc(time.Minute, func() {
		r.do(func() {
			if _, waiting := r.routes[1]; waiting {
				r.stop()
			}
		})
	})
	defer slow.Stop()
	for {
		select {
		case work := <-r.work:
			work()
		case <-r.done:
			return
		}
	}
}
