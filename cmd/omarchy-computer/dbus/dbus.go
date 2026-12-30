// Package dbus is as much of D-Bus as a program needs that calls a service and listens to what it says.
package dbus

import (
	"bufio"
	"cmp"
	"encoding/binary"
	"encoding/hex"
	"errors"
	"fmt"
	"io"
	"math"
	"net"
	"net/url"
	"os"
	"strconv"
	"strings"
	"sync"
	"time"
)

const (
	callKind = iota + 1
	replyKind
	errorKind
	signalKind
)

// Message is a reply, a signal or a call, whose values are read off its body in turn.
type Message struct {
	Sender, Path, Face, Member string
	Body                       Reader
	kinds, refusal             string // of its body's values, and an error's name
	kind                       byte
	serial, answers            uint32
}

// Conn is a connection to a bus, which several may use at once.
type Conn struct {
	sock    net.Conn
	got     chan *Message
	lock    sync.Mutex
	calls   chan *Message // nil until this program serves
	serial  uint32
	waiting map[uint32]chan *Message // for a reply each, nil once the bus is gone
}

// unread is how many signals may wait to be read. A program that leaves more has stopped listening, and is cut off: it
// must not go on as if nothing was said.
const unread = 1 << 14

// Session is the address of the session's bus.
func Session() string {
	return cmp.Or(os.Getenv("DBUS_SESSION_BUS_ADDRESS"), "unix:path=/run/user/"+strconv.Itoa(os.Getuid())+"/bus")
}

// Dial connects to a bus by its address, or the session's own without one.
func Dial(address string) (*Conn, error) {
	if address == "" {
		address = Session()
	}
	err := errors.New("no bus at " + address)
	for one := range strings.SplitSeq(address, ";") {
		path, ok := strings.CutPrefix(one, "unix:")
		if !ok {
			continue
		}
		for pair := range strings.SplitSeq(path, ",") {
			key, value, _ := strings.Cut(pair, "=")
			value, _ = url.PathUnescape(value)
			if key == "abstract" {
				value = "@" + value
			} else if key != "path" {
				continue
			}
			var c *Conn
			if c, err = open(value); err == nil {
				return c, nil
			}
		}
	}
	return nil, err
}

func open(path string) (*Conn, error) {
	sock, err := net.Dial("unix", path)
	if err != nil {
		return nil, err
	}
	c, in := &Conn{sock: sock, got: make(chan *Message, unread), waiting: map[uint32]chan *Message{}}, bufio.NewReader(sock)
	sock.SetDeadline(time.Now().Add(5 * time.Second))
	fmt.Fprintf(sock, "\x00AUTH EXTERNAL %s\r\n", hex.EncodeToString([]byte(strconv.Itoa(os.Getuid()))))
	if said, err := in.ReadString('\n'); err != nil || !strings.HasPrefix(said, "OK") {
		sock.Close()
		return nil, errors.Join(errors.New("the bus did not let this program in"), err)
	}
	io.WriteString(sock, "BEGIN\r\n")
	sock.SetDeadline(time.Time{})
	go func() {
		defer c.over()
		for {
			m, err := read(in)
			if err != nil {
				return
			}
			into := c.got
			if m.kind == callKind {
				c.lock.Lock()
				into = c.calls
				c.lock.Unlock()
				if into == nil {
					continue
				}
			}
			if m.kind == signalKind || m.kind == callKind {
				select {
				case into <- m:
				default:
					return
				}
				continue
			}
			c.lock.Lock()
			reply := c.waiting[m.answers]
			delete(c.waiting, m.answers)
			c.lock.Unlock()
			if reply != nil {
				reply <- m
			}
		}
	}()
	if _, err = c.Call("org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus", "Hello", nil); err != nil {
		sock.Close()
	}
	return c, err
}

func (c *Conn) Close() { c.sock.Close() }

func (c *Conn) over() {
	c.sock.Close()
	c.lock.Lock()
	defer c.lock.Unlock()
	for _, reply := range c.waiting {
		close(reply)
	}
	c.waiting = nil
	close(c.got)
	if c.calls != nil {
		close(c.calls)
	}
}

// Got is where signals arrive, each before the reply to any call that it came before. It is closed when the bus is gone.
func (c *Conn) Got() <-chan *Message { return c.got }

// Listen has the bus pass on a service's signals, and tells which connection they must be from: anyone may send one here.
func (c *Conn) Listen(service, face string) (owner string, err error) {
	bus := func(member, arg string) (*Message, error) {
		return c.Call("org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus", member, new(Body).String(arg))
	}
	if _, err := bus("AddMatch", "type='signal',sender='"+service+"',interface='"+face+"'"); err != nil {
		return "", err
	}
	m, err := bus("GetNameOwner", service)
	if err != nil {
		return "", err
	}
	return m.Body.String(), nil
}

// Pending is a call that was sent, whose reply is waited for when it is wanted.
type Pending struct {
	c      *Conn
	serial uint32
	reply  chan *Message
	what   string
	err    error
}

// Call asks a service for something, and waits for its reply.
func (c *Conn) Call(service, path, face, member string, body *Body) (*Message, error) {
	return c.Send(service, path, face, member, body).Wait(2 * time.Second)
}

// Send asks a service for something without waiting, so that many questions cost one wait and not one each.
func (c *Conn) Send(service, path, face, member string, body *Body) *Pending {
	if body == nil {
		body = &Body{}
	}
	fields := newFields()
	fields.add(1, "o", path)
	if face != "" { // which a call may leave out
		fields.add(2, "s", face)
	}
	fields.add(3, "s", member)
	fields.add(6, "s", service)
	c.lock.Lock()
	defer c.lock.Unlock()
	if c.waiting == nil {
		return &Pending{err: errGone}
	}
	p := &Pending{c: c, serial: c.serial + 1, reply: make(chan *Message, 1), what: service + " " + member}
	c.waiting[p.serial] = p.reply
	if err := c.write(callKind, fields, body); err != nil {
		delete(c.waiting, p.serial)
		return &Pending{err: err}
	}
	return p
}

// newFields is the start of a message's header fields. Their array begins 16 bytes in, which its padding counts from.
func newFields() *Body { return &Body{data: make([]byte, 16)} }

func (b *Body) add(code byte, kind, value string) {
	b.align(8)
	b.data = append(b.data, code)
	b.signature(kind)
	if kind == "g" {
		b.signature(value)
	} else {
		b.String(value)
	}
}

// write sends a message, while the lock is held.
func (c *Conn) write(kind byte, fields, body *Body) error {
	if body.kinds != "" {
		fields.add(8, "g", body.kinds)
	}
	c.serial++
	head := &Body{data: []byte{'l', kind, 0, 1}}
	head.Uint32(uint32(len(body.data)))
	head.Uint32(c.serial)
	head.Uint32(uint32(len(fields.data) - 16))
	head.data = append(head.data, fields.data[16:]...)
	head.align(8)
	c.sock.SetWriteDeadline(time.Now().Add(2 * time.Second))
	_, err := c.sock.Write(append(head.data, body.data...))
	if err != nil {
		c.sock.Close() // what was written of it makes nonsense of all after it
	}
	return err
}

var errGone = errors.New("the bus closed the connection")

// Refused is a service's answer that it did not do what was asked: the error's name on the bus, and in words.
type Refused struct{ Name, Reason string }

func (r *Refused) Error() string { return r.Reason }

// ErrLate is of a call that was not answered in time, which may have been carried out all the same.
var ErrLate = errors.New("was not answered")

// Wait is for the reply, at most that long.
func (p *Pending) Wait(most time.Duration) (*Message, error) {
	if p.err != nil {
		return nil, p.err
	}
	late := time.NewTimer(most)
	defer late.Stop()
	var m *Message
	var open bool
	select {
	case m, open = <-p.reply:
	case <-late.C:
		select {
		case m, open = <-p.reply: // it came in time, and was only looked at late
		default:
			p.c.lock.Lock()
			delete(p.c.waiting, p.serial)
			p.c.lock.Unlock()
			return nil, fmt.Errorf("%s %w", p.what, ErrLate)
		}
	}
	if !open {
		return nil, errGone
	}
	if m.kind == errorKind {
		return nil, &Refused{m.refusal, m.Body.String()}
	}
	return m, nil
}

func read(in *bufio.Reader) (*Message, error) {
	fixed := make([]byte, 16)
	if _, err := io.ReadFull(in, fixed); err != nil {
		return nil, err
	}
	if fixed[0] != 'l' {
		return nil, errors.New("a message in another byte order")
	}
	size, head := binary.LittleEndian.Uint32(fixed[4:]), binary.LittleEndian.Uint32(fixed[12:])
	if size > 1<<26 || head > 1<<26 {
		return nil, errors.New("a message beyond what the bus allows")
	}
	rest := make([]byte, (int(head)+7)/8*8+int(size))
	if _, err := io.ReadFull(in, rest); err != nil {
		return nil, err
	}
	m := &Message{kind: fixed[1], serial: binary.LittleEndian.Uint32(fixed[8:]), Body: Reader{data: rest[len(rest)-int(size):]}}
	for r := (Reader{data: rest[:head]}); r.at < int(head) && !r.short; {
		r.align(8)
		code := r.byte()
		switch kind := r.signature(); kind {
		case "u":
			if value := r.Uint32(); code == 5 {
				m.answers = value
			}
		case "g":
			if value := r.signature(); code == 8 {
				m.kinds = value
			}
		default:
			switch value := r.String(); code {
			case 1:
				m.Path = value
			case 2:
				m.Face = value
			case 3:
				m.Member = value
			case 4:
				m.refusal = value
			case 7:
				m.Sender = value
			}
		}
	}
	return m, nil
}

// Body is what a call is given, written in turn.
type Body struct {
	data  []byte
	kinds string
}

func (b *Body) align(to int) {
	for len(b.data)%to != 0 {
		b.data = append(b.data, 0)
	}
}

func (b *Body) signature(kinds string) {
	b.data = append(append(append(b.data, byte(len(kinds))), kinds...), 0)
}

func (b *Body) Uint32(value uint32) *Body {
	b.align(4)
	b.data, b.kinds = binary.LittleEndian.AppendUint32(b.data, value), b.kinds+"u"
	return b
}

func (b *Body) Int32(value int32) *Body {
	b.Uint32(uint32(value))
	b.kinds = b.kinds[:len(b.kinds)-1] + "i"
	return b
}

func (b *Body) String(value string) *Body {
	value = strings.ReplaceAll(value, "\x00", "")
	b.Uint32(uint32(len(value)))
	b.data, b.kinds = append(append(b.data, value...), 0), b.kinds[:len(b.kinds)-1]+"s"
	return b
}

// array writes a list whose items start at a multiple of align.
func (b *Body) array(kinds string, align int, items func()) *Body {
	was := b.kinds
	b.Uint32(0)
	size := len(b.data) - 4
	b.align(align)
	start := len(b.data)
	items()
	binary.LittleEndian.PutUint32(b.data[size:], uint32(len(b.data)-start))
	b.kinds = was + kinds
	return b
}

func (b *Body) Strings(all ...string) *Body {
	return b.array("as", 4, func() {
		for _, one := range all {
			b.String(one)
		}
	})
}

// Hint is a named value: a string, a byte or a bool.
type Hint struct {
	Name  string
	Value any
}

func (b *Body) Hints(all ...Hint) *Body {
	return b.array("a{sv}", 8, func() {
		for _, h := range all {
			b.align(8)
			b.String(h.Name)
			b.Variant(h.Value)
		}
	})
}

// Variant is a value that says itself what it is: a string, a byte or a bool.
func (b *Body) Variant(value any) *Body {
	was := b.kinds
	switch value := value.(type) {
	case string:
		b.signature("s")
		b.String(value)
	case byte:
		b.signature("y")
		b.data = append(b.data, value)
	case bool:
		b.signature("b")
		if value {
			b.Uint32(1)
		} else {
			b.Uint32(0)
		}
	}
	b.kinds = was + "v"
	return b
}

// Reader reads a body in turn. Past its end it gives nothing.
type Reader struct {
	data  []byte
	at    int
	short bool
}

func (r *Reader) take(n int) []byte {
	if n < 0 || r.at+n > len(r.data) {
		r.short = true
		return make([]byte, 4)
	}
	r.at += n
	return r.data[r.at-n : r.at]
}

func (r *Reader) align(to int) { r.at = (r.at + to - 1) / to * to }

func (r *Reader) byte() byte { return r.take(1)[0] }

func (r *Reader) Uint32() uint32 {
	r.align(4)
	return binary.LittleEndian.Uint32(r.take(4))
}

func (r *Reader) text(size int) string {
	if text := r.take(size + 1); !r.short {
		return string(text[:size])
	}
	return ""
}

func (r *Reader) signature() string { return r.text(int(r.byte())) }

func (r *Reader) String() string { return r.text(int(r.Uint32())) }

func (r *Reader) Strings() (all []string) {
	size := int(r.Uint32())
	for end := r.at + size; r.at < end && !r.short; {
		all = append(all, r.String())
	}
	return all
}

func (r *Reader) Int32() int32 { return int32(r.Uint32()) }

func (r *Reader) Bool() bool { return r.Uint32() != 0 }

func (r *Reader) Double() float64 {
	r.align(8)
	if b := r.take(8); !r.short {
		return math.Float64frombits(binary.LittleEndian.Uint64(b))
	}
	return 0
}

// Each reads a list, whose items start at a multiple of align.
func (r *Reader) Each(align int, item func()) {
	size := int(r.Uint32())
	r.align(align)
	for end := r.at + size; r.at < end && !r.short; {
		if item(); align == 8 && r.at < end {
			r.align(8)
		}
	}
}

// Struct is before the first value of one.
func (r *Reader) Struct() { r.align(8) }

// Variant is the kind of the value that follows.
func (r *Reader) Variant() string { return r.signature() }
