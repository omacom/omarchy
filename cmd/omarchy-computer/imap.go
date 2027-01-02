package main

import (
	"bufio"
	"bytes"
	"crypto/tls"
	"encoding/base64"
	"errors"
	"io"
	"mime"
	"mime/multipart"
	"mime/quotedprintable"
	"net"
	"net/mail"
	"regexp"
	"slices"
	"strconv"
	"strings"
	"time"

	"golang.org/x/text/encoding/htmlindex"
)

// imap is a mail server, as much of it as looking for a mail takes.
type imap struct {
	host, user, password string
	port                 int
}

type session struct {
	net.Conn
	in  *bufio.Reader
	tag int
}

// answer is a line of the server's, with the text that it announced the length of.
type answer struct {
	line string
	body []byte
}

var announced = regexp.MustCompile(`\{(\d+)\}$`)

const (
	largestMail       = 64 << 20
	longestLine       = 1 << 20
	maxMultipartDepth = 32
)

// next is the server's next line, which is never longer than a server that works would make it.
func (s *session) next() (string, error) {
	line, err := s.in.ReadSlice('\n')
	return string(line), err
}

func (s *session) command(said string) (all []answer, err error) {
	s.tag++
	tag := "a" + strconv.Itoa(s.tag) + " "
	s.SetDeadline(time.Now().Add(20 * time.Second))
	if _, err := io.WriteString(s, tag+said+"\r\n"); err != nil {
		return nil, err
	}
	for held := 0; ; {
		line, err := s.next()
		if err != nil {
			return nil, err
		}
		a := answer{line: strings.TrimRight(line, "\r\n")}
		if done, ok := strings.CutPrefix(a.line, tag); ok {
			upper := strings.ToUpper(done)
			if upper != "OK" && !strings.HasPrefix(upper, "OK ") {
				return nil, errors.New(done)
			}
			return all, nil
		}
		if held += len(line); held > largestMail {
			return nil, errors.New("more mail than can be read")
		}
		for size := announced.FindStringSubmatch(a.line); size != nil; size = announced.FindStringSubmatch(a.line) {
			n, err := strconv.Atoi(size[1])
			if err != nil || n < 0 || n > largestMail {
				return nil, errors.New("a mail too large to read")
			}
			if held+n > largestMail {
				return nil, errors.New("more mail than can be read")
			}
			held += n
			a.body = make([]byte, n)
			if _, err := io.ReadFull(s.in, a.body); err != nil {
				return nil, err
			}
			rest, err := s.next()
			if err != nil {
				return nil, err
			}
			if held += len(rest); held > largestMail {
				return nil, errors.New("more mail than can be read")
			}
			a.line = strings.TrimSuffix(a.line, size[0]) + strings.TrimRight(rest, "\r\n")
		}
		all = append(all, a)
	}
}

func hasCapability(lines []answer, want string) bool {
	for _, a := range lines {
		fields := strings.Fields(a.line)
		if len(fields) < 3 || fields[0] != "*" || !strings.EqualFold(fields[1], "CAPABILITY") {
			continue
		}
		for _, cap := range fields[2:] {
			if strings.EqualFold(cap, want) {
				return true
			}
		}
	}
	return false
}

func (m *imap) open() (*session, error) {
	s, err := m.enter()
	if err != nil {
		return nil, fail("%s did not let the agent in: %v", m.host, err)
	}
	return s, nil
}

func (m *imap) enter() (*session, error) {
	at, dialer := net.JoinHostPort(m.host, strconv.Itoa(m.port)), &net.Dialer{Timeout: 20 * time.Second}
	here := isLocalHost(m.host)
	// Bridge's own certificate nobody else vouches for, and nothing leaves this machine.
	config := &tls.Config{ServerName: m.host, InsecureSkipVerify: here}
	greeted := func(sock net.Conn) (*session, error) {
		s := &session{Conn: sock, in: bufio.NewReaderSize(sock, longestLine)}
		sock.SetDeadline(time.Now().Add(20 * time.Second))
		said, err := s.next()
		trimmed := strings.ToUpper(strings.TrimRight(said, "\r\n"))
		if err == nil && trimmed != "* OK" && !strings.HasPrefix(trimmed, "* OK ") {
			err = errors.New(strings.TrimSpace(said))
		}
		return s, err
	}
	var s *session
	if m.port == 993 || here {
		// Bridge can be set to either on the one port. Its greeting where it speaks plainly is no answer to this, and ends it at once.
		sock, err := tls.DialWithDialer(dialer, "tcp", at, config)
		plainly := tls.RecordHeaderError{}
		if err == nil {
			if s, err = greeted(sock); err != nil {
				sock.Close()
			}
		}
		if err != nil && !(here && errors.As(err, &plainly)) {
			return nil, err
		}
	}
	if s == nil {
		sock, err := dialer.Dial("tcp", at)
		if err != nil {
			return nil, err
		}
		if s, err = greeted(sock); err == nil {
			var can []answer
			if can, err = s.command("CAPABILITY"); err == nil && hasCapability(can, "STARTTLS") {
				if _, err = s.command("STARTTLS"); err == nil {
					if s.in.Buffered() > 0 {
						err = errors.New("unexpected data before TLS handshake")
					} else {
						tlsConn := tls.Client(sock, config)
						tlsConn.SetDeadline(time.Now().Add(20 * time.Second))
						if err = tlsConn.Handshake(); err == nil {
							// What came before the encryption began is not to be read as part of it.
							s.Conn = tlsConn
							s.in = bufio.NewReaderSize(s.Conn, longestLine)
						}
					}
				}
			} else if err == nil && !here {
				err = errors.New("it takes a password only in the clear, so it was not given one")
			}
		}
		if err != nil {
			sock.Close()
			return nil, err
		}
	}
	if strings.ContainsAny(m.user+m.password, "\r\n\x00") {
		s.Close()
		return nil, errors.New("the username or password holds a control character")
	}
	quote := func(text string) string { return `"` + strings.NewReplacer(`\`, `\\`, `"`, `\"`).Replace(text) + `"` }
	if _, err := s.command("LOGIN " + quote(m.user) + " " + quote(m.password)); err != nil {
		s.Close()
		return nil, err
	}
	return s, nil
}

func (s *session) leave() { s.command("LOGOUT"); s.Close() }

var cameAt = regexp.MustCompile(`INTERNALDATE "([^"]+)"`)
var forged = regexp.MustCompile(`(?i)\bdmarc=fail`)

// recent is the mail since then. It is looked at without marking it as read.
func (m *imap) recent(_ string, since time.Time) (found []letter, err error) {
	s, err := m.open()
	if err != nil {
		return nil, err
	}
	defer s.leave()
	stopped := func(err error) error { return fail("%s stopped answering: %v", m.host, err) }
	if _, err := s.command("EXAMINE INBOX"); err != nil {
		return nil, stopped(err)
	}
	said, err := s.command("UID SEARCH SINCE " + since.Add(-24*time.Hour).UTC().Format("2-Jan-2006"))
	if err != nil {
		return nil, stopped(err)
	}
	var numbers []string
	for _, a := range said {
		if all, ok := strings.CutPrefix(a.line, "* SEARCH"); ok {
			numbers = append(numbers, strings.Fields(all)...)
		}
	}
	numbers = numbers[max(0, len(numbers)-15):]
	for _, number := range slices.Backward(numbers) {
		got, err := s.command("UID FETCH " + number + " (INTERNALDATE BODY.PEEK[])")
		if err != nil {
			return nil, stopped(err)
		}
		for _, a := range got {
			when := cameAt.FindStringSubmatch(a.line)
			if when == nil || a.body == nil {
				continue
			}
			at, err := time.Parse("_2-Jan-2006 15:04:05 -0700", when[1])
			if err != nil || at.Before(since) {
				continue
			}
			if l, ok := readLetter(a.body); ok {
				l.at = at
				found = append(found, l)
			}
			break
		}
	}
	return found, nil
}

var headerWords = &mime.WordDecoder{CharsetReader: decoded}

func decoded(charset string, from io.Reader) (io.Reader, error) {
	set, err := htmlindex.Get(charset)
	if err != nil {
		return nil, err
	}
	return set.NewDecoder().Reader(from), nil
}

var noQuotes = regexp.MustCompile(`^[^<>@]*(<[^<>]+>)$`) // a name that lacks the quotes it needs, and an address

// senderOf is the address a mail is from, or "" where that is not one alone. Many leave out the quotes that a name such as
// Boardly, Inc. needs. Such a name is passed over, unless it holds an address too, which the server may have gone by instead.
func senderOf(said string) string {
	said = noQuotes.ReplaceAllString(strings.TrimSpace(said), "$1")
	from, err := (&mail.AddressParser{WordDecoder: headerWords}).Parse(said)
	if err != nil {
		return ""
	}
	return from.Address
}

// readLetter is a mail as it was sent, unless the person's own server says that who sent it is not who it says.
func readLetter(raw []byte) (l letter, ok bool) {
	m, err := mail.ReadMessage(bytes.NewReader(raw))
	if err != nil || forged.MatchString(m.Header.Get("Authentication-Results")) { // the first is that server's
		return l, false
	}
	l.subject, err = headerWords.DecodeHeader(m.Header.Get("Subject"))
	if err != nil {
		l.subject = m.Header.Get("Subject")
	}
	if l.from = senderOf(m.Header.Get("From")); l.from == "" {
		return l, false
	}
	texts := map[string]string{}
	gatherText(m.Header.Get("Content-Type"), m.Header.Get("Content-Transfer-Encoding"), m.Header.Get("Content-Disposition"), m.Body, texts, 0)
	if l.text = texts["text/html"]; l.text == "" {
		l.text = texts["text/plain"]
	}
	return l, true
}

func isAttachment(disposition string) bool {
	if disp, _, err := mime.ParseMediaType(disposition); err == nil {
		return disp == "attachment"
	}
	first, _, _ := strings.Cut(disposition, ";")
	return strings.EqualFold(strings.TrimSpace(first), "attachment")
}

// gatherText is the first text of each kind in a mail, in letters that are known here.
func gatherText(kind, encoding, disposition string, body io.Reader, into map[string]string, depth int) {
	if depth > maxMultipartDepth || isAttachment(disposition) {
		return
	}
	media, params, err := mime.ParseMediaType(kind)
	if err != nil {
		media = "text/plain"
	}
	if strings.HasPrefix(media, "multipart/") {
		boundary := params["boundary"]
		if boundary == "" {
			return
		}
		for parts := multipart.NewReader(body, boundary); ; {
			part, err := parts.NextRawPart()
			if err != nil {
				return
			}
			gatherText(part.Header.Get("Content-Type"), part.Header.Get("Content-Transfer-Encoding"), part.Header.Get("Content-Disposition"), part, into, depth+1)
		}
	}
	if into[media] != "" || !strings.HasPrefix(media, "text/") {
		return
	}
	switch strings.ToLower(strings.TrimSpace(encoding)) {
	case "base64":
		body = base64.NewDecoder(base64.StdEncoding, body)
	case "quoted-printable":
		body = quotedprintable.NewReader(body)
	}
	if set := params["charset"]; set != "" {
		if body, err = decoded(set, body); err != nil {
			return
		}
	}
	all, _ := io.ReadAll(io.LimitReader(body, largestMail))
	into[media] = string(all)
}
