package dbus

import "strings"

// Serve takes a name on the bus, and returns the calls made to this program from then on, each to be answered with Reply
// or Refuse. It is closed when the bus is gone.
func (c *Conn) Serve(name string) (<-chan *Message, error) {
	c.lock.Lock()
	if c.waiting == nil {
		c.lock.Unlock()
		return nil, errGone
	}
	if c.calls == nil {
		c.calls = make(chan *Message, unread)
	}
	c.lock.Unlock()
	_, err := c.Call("org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus", "RequestName", new(Body).String(name).Uint32(0))
	return c.calls, err
}

// Reply answers a call.
func (c *Conn) Reply(to *Message, body *Body) error { return c.answer(replyKind, "", to, body) }

// Refuse answers a call with an error, by its name on the bus and in words.
func (c *Conn) Refuse(to *Message, name, reason string) error {
	return c.answer(errorKind, name, to, new(Body).String(reason))
}

// Tell sends one program a signal.
func (c *Conn) Tell(program, path, face, member string, body *Body) error {
	fields := newFields()
	fields.add(1, "o", path)
	fields.add(2, "s", face)
	fields.add(3, "s", member)
	fields.add(6, "s", program)
	c.lock.Lock()
	defer c.lock.Unlock()
	return c.write(signalKind, fields, body)
}

// Whole is what a message holds, to be passed on as it came.
func (m *Message) Whole() *Body { return &Body{data: m.Body.data, kinds: m.kinds} }

func (c *Conn) answer(kind byte, name string, to *Message, body *Body) error {
	if body == nil {
		body = &Body{}
	}
	fields := newFields()
	if name != "" {
		fields.add(4, "s", name)
	}
	fields.align(8)
	fields.data = append(fields.data, 5)
	fields.signature("u")
	fields.Uint32(to.serial)
	fields.add(6, "s", to.Sender)
	c.lock.Lock()
	defer c.lock.Unlock()
	return c.write(kind, fields, body)
}

func (r *Reader) Byte() byte { return r.byte() }

// Skip passes over values of these kinds.
func (r *Reader) Skip(kinds string) {
	for kinds != "" {
		one := kinds[:length(kinds)]
		kinds = kinds[len(one):]
		switch one[0] {
		case 'y':
			r.take(1)
		case 'n', 'q':
			r.align(2)
			r.take(2)
		case 'x', 't', 'd':
			r.align(8)
			r.take(8)
		case 's', 'o':
			_ = r.String()
		case 'g':
			r.signature()
		case 'v':
			r.Skip(r.signature())
		case '(', '{':
			r.align(8)
			r.Skip(one[1 : len(one)-1])
		case 'a':
			size := int(r.Uint32())
			if strings.ContainsRune("xtd({", rune(one[1])) {
				r.align(8) // which the size leaves out
			}
			r.take(size)
		default:
			r.Uint32()
		}
	}
}

// length is of the first kind among these.
func length(kinds string) int {
	depth := 0
	for i, c := range kinds {
		switch c {
		case '(', '{':
			depth++
			continue
		case ')', '}':
			depth--
		case 'a':
			continue
		}
		if depth == 0 {
			return i + 1
		}
	}
	return len(kinds)
}
