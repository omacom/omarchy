// Package dbus is as much of D-Bus as a program needs that calls a service and listens to what it says.
package dbus

import (
	"bufio"
	"encoding/binary"
	"encoding/hex"
	"errors"
	"fmt"
	"io"
	"net"
	"net/url"
	"os"
	"strconv"
	"strings"
	"time"
)

const (
	callKind = iota + 1
	replyKind
	errorKind
	signalKind
)

// Message is a reply or a signal, whose values are read off its body in turn.
type Message struct {
	Sender, Member string
	Body           Reader
	kind           byte
	answers        uint32
}

type Conn struct {
	sock    net.Conn
	serial  uint32
	got     chan *Message
	Signals []*Message // those that came while a call waited for its reply
}

// Dial connects to a bus by its address, or the session's own without one.
func Dial(address string) (*Conn, error) {
	if address == "" {
		address = os.Getenv("DBUS_SESSION_BUS_ADDRESS")
	}
	if address == "" {
		address = "unix:path=/run/user/" + strconv.Itoa(os.Getuid()) + "/bus"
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
	c, in := &Conn{sock: sock, got: make(chan *Message, 64)}, bufio.NewReader(sock)
	sock.SetDeadline(time.Now().Add(5 * time.Second))
	fmt.Fprintf(sock, "\x00AUTH EXTERNAL %s\r\n", hex.EncodeToString([]byte(strconv.Itoa(os.Getuid()))))
	if said, err := in.ReadString('\n'); err != nil || !strings.HasPrefix(said, "OK") {
		sock.Close()
		return nil, errors.Join(errors.New("the bus did not let this program in"), err)
	}
	io.WriteString(sock, "BEGIN\r\n")
	sock.SetDeadline(time.Time{})
	go func() {
		defer close(c.got)
		for {
			m, err := read(in)
			if err != nil {
				return
			}
			c.got <- m
		}
	}()
	if _, err = c.Call("org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus", "Hello", nil); err != nil {
		sock.Close()
	}
	return c, err
}

func (c *Conn) Close() { c.sock.Close() }

// Got is where messages arrive while no call is waiting. It is closed when the bus is gone.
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

// Call asks a service for something, and waits for its reply.
func (c *Conn) Call(service, path, face, member string, body *Body) (*Message, error) {
	if body == nil {
		body = &Body{}
	}
	c.serial++
	head := &Body{}
	head.data = []byte{'l', callKind, 0, 1}
	head.Uint32(uint32(len(body.data)))
	head.Uint32(c.serial)
	fields := &Body{data: make([]byte, 16)} // the array starts 16 bytes in, which its padding counts from
	add := func(code byte, kind, value string) {
		fields.align(8)
		fields.data = append(fields.data, code)
		fields.signature(kind)
		if kind == "g" {
			fields.signature(value)
		} else {
			fields.String(value)
		}
	}
	add(1, "o", path)
	add(2, "s", face)
	add(3, "s", member)
	add(6, "s", service)
	if body.kinds != "" {
		add(8, "g", body.kinds)
	}
	head.Uint32(uint32(len(fields.data) - 16))
	head.data = append(head.data, fields.data[16:]...)
	head.align(8)
	c.sock.SetWriteDeadline(time.Now().Add(2 * time.Second))
	if _, err := c.sock.Write(append(head.data, body.data...)); err != nil {
		return nil, err
	}
	late := time.After(2 * time.Second)
	for {
		select {
		case m, open := <-c.got:
			switch {
			case !open:
				return nil, errors.New("the bus closed the connection")
			case m.kind == signalKind:
				c.Signals = append(c.Signals, m)
			case m.answers == c.serial && m.kind == errorKind:
				return nil, errors.New(m.Body.String())
			case m.answers == c.serial:
				return m, nil
			}
		case <-late:
			return nil, fmt.Errorf("%s did not answer %s", service, member)
		}
	}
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
	m := &Message{kind: fixed[1], Body: Reader{data: rest[len(rest)-int(size):]}}
	for r := (Reader{data: rest[:head]}); r.at < int(head) && !r.short; {
		r.align(8)
		code := r.byte()
		switch kind := r.signature(); kind {
		case "u":
			if value := r.Uint32(); code == 5 {
				m.answers = value
			}
		case "g":
			r.signature()
		default:
			switch value := r.String(); code {
			case 3:
				m.Member = value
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
			switch value := h.Value.(type) {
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
		}
	})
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
