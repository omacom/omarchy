package main

import (
	"bufio"
	"encoding/binary"
	"encoding/hex"
	"errors"
	"io"
	"net/url"
	"os"
	"strconv"
	"strings"
	"syscall"
)

// The part of D-Bus that the helper needs, since Go's standard library has none:
// one connection to the session bus, and messages that carry strings and numbers.
// https://dbus.freedesktop.org/doc/dbus-specification.html

const (
	typeCall   = 1
	typeReturn = 2
	typeError  = 3
	typeSignal = 4

	flagNoReply = 1

	// The largest message that the specification allows.
	maxMessage = 128 << 20
)

// Header fields, by their code.
const (
	fieldPath        = 1
	fieldInterface   = 2
	fieldMember      = 3
	fieldErrorName   = 4
	fieldReplySerial = 5
	fieldDestination = 6
	fieldSender      = 7
	fieldSignature   = 8
	fieldCount       = 10
)

var errMalformed = errors.New("malformed message from the bus")

type message struct {
	kind, flags byte
	serial      uint32
	replySerial uint32
	texts       [fieldCount]string // the header fields that are text
	body        []any              // string or uint32
}

type bus struct {
	conn   io.ReadWriter
	in     *bufio.Reader
	serial uint32
}

// sessionAddress is where the session bus listens. An address that is set but empty
// means that there is none.
func sessionAddress() string {
	if address, set := os.LookupEnv("DBUS_SESSION_BUS_ADDRESS"); set {
		return address
	}
	return "unix:path=" + url.PathEscape(os.Getenv("XDG_RUNTIME_DIR")+"/bus")
}

// socketPaths reads the sockets out of an address such as
// "unix:path=/run/user/1000/bus,guid=1234;unix:abstract=/tmp/dbus-1".
func socketPaths(address string) (paths []string) {
	for option := range strings.SplitSeq(address, ";") {
		keys, isUnix := strings.CutPrefix(option, "unix:")
		if !isUnix {
			continue
		}
		for pair := range strings.SplitSeq(keys, ",") {
			key, value, _ := strings.Cut(pair, "=")
			value, err := url.PathUnescape(value)
			if err != nil || value == "" {
				continue
			}
			switch key {
			case "path":
				paths = append(paths, value)
			case "abstract":
				paths = append(paths, "@"+value)
			}
		}
	}
	return paths
}

func connectSession() (*bus, error) {
	err := errors.New("no session bus")
	for _, path := range socketPaths(sessionAddress()) {
		var fd int
		if fd, err = syscall.Socket(syscall.AF_UNIX, syscall.SOCK_STREAM|syscall.SOCK_CLOEXEC, 0); err != nil {
			return nil, err
		}
		conn := os.NewFile(uintptr(fd), path)
		if err = syscall.Connect(fd, &syscall.SockaddrUnix{Name: path}); err == nil {
			var b *bus
			if b, err = login(conn); err == nil {
				return b, nil
			}
		}
		conn.Close()
	}
	return nil, err
}

// login says who we are, which the bus checks against the socket itself.
func login(conn io.ReadWriter) (*bus, error) {
	uid := hex.EncodeToString([]byte(strconv.Itoa(os.Getuid())))
	if _, err := io.WriteString(conn, "\x00AUTH EXTERNAL "+uid+"\r\n"); err != nil {
		return nil, err
	}
	in := bufio.NewReader(conn)
	answer, err := in.ReadString('\n')
	if err != nil {
		return nil, err
	}
	if !strings.HasPrefix(answer, "OK ") {
		return nil, errors.New("the bus refused the login")
	}
	_, err = io.WriteString(conn, "BEGIN\r\n")
	return &bus{conn: conn, in: in}, err
}

func (b *bus) call(member string, body ...any) error {
	return b.send(message{kind: typeCall, texts: [fieldCount]string{
		fieldPath: busPath, fieldInterface: busName, fieldMember: member, fieldDestination: busName,
	}, body: body})
}

func (b *bus) reply(to message, body ...any) error {
	if to.flags&flagNoReply != 0 {
		return nil
	}
	return b.send(message{kind: typeReturn, replySerial: to.serial, texts: [fieldCount]string{
		fieldDestination: to.texts[fieldSender],
	}, body: body})
}

func (b *bus) replyError(to message, name, text string) error {
	if to.flags&flagNoReply != 0 {
		return nil
	}
	return b.send(message{kind: typeError, replySerial: to.serial, texts: [fieldCount]string{
		fieldDestination: to.texts[fieldSender], fieldErrorName: name,
	}, body: []any{text}})
}

func (b *bus) send(m message) error {
	b.serial++
	m.serial = b.serial
	_, err := b.conn.Write(m.encode())
	return err
}

func pad(data []byte, to int) []byte {
	for len(data)%to != 0 {
		data = append(data, 0)
	}
	return data
}

// noProperties is a dictionary of properties without any in it.
type noProperties struct{}

func appendValue(data []byte, value any) []byte {
	data = pad(data, 4)
	switch value := value.(type) {
	case uint32:
		return binary.LittleEndian.AppendUint32(data, value)
	case string:
		data = binary.LittleEndian.AppendUint32(data, uint32(len(value)))
		return append(append(data, value...), 0)
	case noProperties:
		return pad(binary.LittleEndian.AppendUint32(data, 0), 8)
	}
	panic("only strings, numbers and noProperties")
}

func (m message) encode() []byte {
	var body []byte
	signature := ""
	for _, value := range m.body {
		body = appendValue(body, value)
		switch value.(type) {
		case string:
			signature += "s"
		case noProperties:
			signature += "a{sv}"
		default:
			signature += "u"
		}
	}
	m.texts[fieldSignature] = signature

	data := []byte{'l', m.kind, m.flags, 1}
	data = binary.LittleEndian.AppendUint32(data, uint32(len(body)))
	data = binary.LittleEndian.AppendUint32(data, m.serial)
	data = append(data, 0, 0, 0, 0) // the length of the fields, once it is known
	if m.replySerial != 0 {
		data = appendValue(append(data, fieldReplySerial, 1, 'u', 0), m.replySerial)
	}
	for code, text := range m.texts {
		if text == "" {
			continue
		}
		data = append(pad(data, 8), byte(code), 1)
		switch code {
		case fieldSignature:
			data = append(append(data, 'g', 0, byte(len(text))), text...)
			data = append(data, 0)
		case fieldPath:
			data = appendValue(append(data, 'o', 0), text)
		default:
			data = appendValue(append(data, 's', 0), text)
		}
	}
	binary.LittleEndian.PutUint32(data[12:], uint32(len(data)-16))
	return append(pad(data, 8), body...)
}

// reader takes values out of a part of a message. The first thing that does not fit
// sets bad, and everything after it is empty.
type reader struct {
	data  []byte
	at    int
	order binary.ByteOrder
	bad   bool
}

func (r *reader) take(count int) []byte {
	if r.bad || count < 0 || count > len(r.data)-r.at {
		r.bad = true
		return nil
	}
	r.at += count
	return r.data[r.at-count : r.at]
}

func (r *reader) align(to int) { r.take((to - r.at%to) % to) }

func (r *reader) number() uint32 {
	r.align(4)
	if data := r.take(4); data != nil {
		return r.order.Uint32(data)
	}
	return 0
}

func (r *reader) text() string {
	text := string(r.take(int(r.number())))
	r.take(1)
	return text
}

func (r *reader) signature() string {
	length := r.take(1)
	if length == nil {
		return ""
	}
	text := string(r.take(int(length[0])))
	r.take(1)
	return text
}

// receive waits for the next message. A body with anything but strings and numbers
// comes without its values: no method here takes one.
func (b *bus) receive() (m message, err error) {
	start := make([]byte, 16)
	if _, err = io.ReadFull(b.in, start); err != nil {
		return m, err
	}
	var order binary.ByteOrder = binary.LittleEndian
	if start[0] == 'B' {
		order = binary.BigEndian
	}
	m.kind, m.flags, m.serial = start[1], start[2], order.Uint32(start[8:])
	bodySize, fieldsSize := uint64(order.Uint32(start[4:])), uint64(order.Uint32(start[12:]))
	fieldsPadded := (fieldsSize + 7) / 8 * 8
	if bodySize+fieldsPadded > maxMessage {
		return m, errMalformed
	}
	rest := make([]byte, fieldsPadded+bodySize)
	if _, err = io.ReadFull(b.in, rest); err != nil {
		return m, err
	}

	fields := reader{data: rest[:fieldsSize], order: order}
	for fields.at < len(fields.data) && !fields.bad {
		fields.align(8)
		code := fields.take(1)
		var value any
		switch fields.signature() {
		case "s", "o":
			value = fields.text()
		case "g":
			value = fields.signature()
		case "u":
			value = fields.number()
		default:
			fields.bad = true
		}
		if fields.bad {
			break
		}
		if text, isText := value.(string); isText && code[0] < fieldCount {
			m.texts[code[0]] = text
		} else if number, isNumber := value.(uint32); isNumber && code[0] == fieldReplySerial {
			m.replySerial = number
		}
	}

	values := reader{data: rest[fieldsPadded:], order: order}
	for _, kind := range m.texts[fieldSignature] {
		switch kind {
		case 's':
			m.body = append(m.body, values.text())
		case 'u':
			m.body = append(m.body, values.number())
		default:
			values.bad = true
		}
		if values.bad {
			m.body = nil
			break
		}
	}
	return m, nil
}
