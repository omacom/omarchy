package main

import (
	"bufio"
	"crypto/ecdsa"
	"crypto/elliptic"
	"crypto/rand"
	"crypto/tls"
	"crypto/x509"
	"fmt"
	"io"
	"math/big"
	"net"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	"strconv"
	"strings"
	"sync"
	"sync/atomic"
	"testing"
	"time"
)

// needsSites skips a test where there is no list of what one site is, as in the container CI builds in. It has these run on Omarchy.
func needsSites(t *testing.T) {
	if !installed("psl") {
		t.Skip("psl is not installed")
	}
}

func TestConfirming(t *testing.T) {
	needsSites(t)
	for _, c := range []struct{ host, from, subject, text, code, link string }{
		{"www.notely.so", "hi@mail.notely.so", "Your code", "<p>Your temporary code is:</p><b>482913</b><p>(c) 2027 Notely</p>", "482913", ""},
		{"chatter.com", "no-reply@chatter.com", "Chatter confirmation code: K7B-9QF", "<div>K7B-9QF</div>", "K7B-9QF", ""},
		{"chatter.com", "no-reply@chatter.com", "Welcome", "Use the code 119 204 to go on, or 55 of us will wait. Your verification code: 119204", "119204", ""},
		{"app.boardly.co.uk", "team@boardly.co.uk", "Confirm your address", "<style>p { width: 482913px }</style><p>Hello</p><a href='https://click.mailer.example/x1'><span>Confirm my email</span></a><p>500 Main Street, 94107</p>", "", "https://click.mailer.example/x1"},
		{"boardly.com", "team@boardly.com", "Verify your email", "<style>p { width: 482913px }</style><p>Hello</p><a href='https://app.boardly.com/t/1'><span>Get started</span></a><p>500 Main Street, 94107</p>", "", "https://app.boardly.com/t/1"},
		{"boardly.com", "team@boardly.com", "Your sign-in code", "<b>482913</b> is your code", "", ""},
		{"boardly.com", "team@boardly.com", "Confirm your email", "<div><a href='/login'>Log in</a> Your verification code: 482913</div>", "482913", ""},
		{"boardly.com", "team@boardly.com", "Your code", "Sign in with this code: 482913", "", ""},
		{"boardly.com", "team@boardly.com", "Your code", "To sign in, enter code 482913", "", ""},
		{"boardly.com", "team@boardly.com", "Your code", "<p>Your verification code is 482913.</p><table><tr><td>500 Main Street</td><td>94107</td></tr></table>", "482913", ""},
		{"boardly.com", "team@boardly.com", "Confirm your email address", "<style>p { width: 482913px }</style><p>Hello</p><a href='https://boardly.com/login'><span>Log in</span></a><p>500 Main Street, 94107</p><style>p { width: 482913px }</style><p>Hello</p><a href='https://boardly.com/start'><span>Continue</span></a><p>500 Main Street, 94107</p><style>p { width: 482913px }</style><p>Hello</p><a href='https://boardly.com/c/1'><span>Confirm my email</span></a><p>500 Main Street, 94107</p>", "", "https://boardly.com/c/1"},
		{"boardly.com", "team@boardly.com", "Ten things to try", "<style>p { width: 482913px }</style><p>Hello</p><a href='https://example.com/guide'><span>Get started with boards</span></a><p>500 Main Street, 94107</p>", "", ""},
		{"boardly.com", "team@boardly.com", "Reset your password", "<style>p { width: 482913px }</style><p>Hello</p><a href='https://boardly.com/r'><span>Confirm it is you</span></a><p>500 Main Street, 94107</p>", "", ""},
		{"boardly.com", "team@boardly.com", "Confirm your email", "<style>p { width: 482913px }</style><p>Hello</p><a href='https://boardly.com/verify/1'><span>Confirm your email</span></a><p>500 Main Street, 94107</p><p>ZIP code 94105</p>", "", "https://boardly.com/verify/1"},
		{"boardly.com", "team@boardly.com", "Your code", "<p>Your verification code is</p><p>2027 Boardly Inc</p>", "", ""},
		{"boardly.com", "team@boardly.com", "Your code", "<p>Your code:</p><p><b>482913</b> (expires in 10 minutes)</p>", "482913", ""},
		{"boardly.com", "team@boardly.com", "Your code", "<p>Hello</p><p>94107</p><p>Boardly</p><p>Here</p><p>is</p><p>your code</p>", "", ""},
		{"boardly.com", "team@boardly.com", "Your code", "<b>482913</b><p>If you forgot your password, use this code to reset your password</p>", "", ""},
		{"boardly.com", "team@boardly.com", "Your code", "<b>482913</b> is your code<p>Manage payment settings</p>", "482913", ""},
		{"boardly.com", "team@boardly.com", "Welcome", "Confirm your address by opening this:\n\n<https://boardly.com/x1?a=1&copy=2>.\n\nHelp: <help@boardly.com>", "", "https://boardly.com/x1?a=1&copy=2"},
		{"boardly.com", "team@boardly.com", "Confirm your email", "<p>Your code is</p><b>482913</b><p>Forgot your password? Reset your password in settings.</p>", "482913", ""},
		{"boardly.com", "team@boardly.com", "Your code", "<p>We got a request to reset your password.</p><b>482913</b>", "", ""},
		{"boardly.com", "team@boardly.com", "Welcome", "Please confirm your email.\nHelp: https://boardly.com/help\nVerify: https://boardly.com/verify?id=abc", "", "https://boardly.com/verify?id=abc"},
		{"boardly.com", "team@boardly.com", "Welcome", "Please confirm your email.\nVisit https://boardly.com/\n\nVerify: https://boardly.com/x1", "", "https://boardly.com/x1"},
		{"boardly.com", "team@boardly.com", "Confirm your email", "Please confirm your email.\nOpen https://boardly.com/x1\n\nTrouble confirming your email? Visit https://boardly.com/help", "", "https://boardly.com/x1"},
		{"boardly.com", "team@boardly.com", "Confirm your email", "Please confirm your email.\nOpen https://boardly.com/x1", "", "https://boardly.com/x1"},
		{"boardly.com", "team@boardly.com", "Confirm your email", "Please confirm your email.\n  Open https://boardly.com/x1", "", "https://boardly.com/x1"},
		{"boardly.com", "team@boardly.com", "Confirm your email", "<a data-href='https://boardly.com/c/2' href='https://boardly.com/c/1'>Confirm my email</a>", "", "https://boardly.com/c/1"},
		{"boardly.com", "team@boardly.com", "Confirm your email", "<a href='\r\n https://boardly.com/c?a=1&amp;b=2&region=eu&copy=3 '>Confirm my email</a>", "", "https://boardly.com/c?a=1&b=2&region=eu&copy=3"},
		{"boardly.net", "team@boardly.com", "Your code", "<b>482913</b> is your code", "", ""},
		{"boardly.com", "team@boardly.com", "Your code", "Your login code is 482913, do not share it.", "", ""},
		{"boardly.com", "team@other.com", "Your code", "<b>482913</b> is your code", "", ""},
		{"boardly.com", "team@boardly-login.com", "Verify your email", "<style>p { width: 482913px }</style><p>Hello</p><a href='https://boardly.com/x'><span>Verify</span></a><p>500 Main Street, 94107</p>", "", ""},
		{"evil.github.io", "x@victim.github.io", "Your code", "<b>482913</b> is your code", "", ""},
		{"boardly.com", "team@boardly.com", "Your verification code", "<p>Reset your password with this code</p><b>482913</b>", "", ""},
		{"boardly.com", "team@boardly.com", "Your code", "Your code:\n**482913**\nIf you did not ask, reset your password", "482913", ""},
		{"localhost", "team@localhost", "Confirm your email", "<a href='http://localhost:8080/confirm/1'>Confirm my email</a>", "", "http://localhost:8080/confirm/1"},
		{"localhost", "team@localhost", "Confirm your email", "<a href='http://localhost.:8080/confirm/1'>Confirm my email</a>", "", "http://localhost.:8080/confirm/1"},
		{"localhost", "team@localhost", "Confirm your email", "<a href='file://localhost/etc/passwd'>Confirm my email</a>", "", ""},
		{"localhost", "team@localhost", "Confirm your email", "<a href='file://localhost./etc/passwd'>Confirm my email</a>", "", ""},
		{"localhost", "team@localhost", "Confirm your email", "<a href='javascript:void(0)//confirm'>Confirm my email</a>", "", ""},
		{"localhost", "team@localhost", "Confirm your email", "<a href='http://evil.example/confirm/1'>Confirm my email</a>", "", ""},
		{"127.0.0.1", "team@127.0.0.1", "Confirm your email", "<a href='http://127.0.0.1:8080/confirm/1'>Confirm my email</a>", "", "http://127.0.0.1:8080/confirm/1"},
		{"127.0.0.1", "team@127.0.0.1", "Confirm your email", "<a href='file://127.0.0.1/etc/passwd'>Confirm my email</a>", "", ""},
	} {
		found := confirming(c.host, letter{time.Now(), c.from, c.subject, c.text})
		if found == nil {
			found = &mailed{}
		}
		if found.Code != c.code || found.Link != c.link {
			t.Errorf("%s, %q, %q: got %+v", c.host, c.subject, c.text, *found)
		}
	}
}

// A mail that is attached to another says nothing for it.
func TestReadLetter(t *testing.T) {
	l, ok := readLetter([]byte(strings.ReplaceAll(`From: hi@notely.so
Content-Type: multipart/mixed; boundary=a

--a
Content-Type: text/plain

Your code: 482913
--a
Content-Type: multipart/alternative; boundary=b
Content-Disposition: attachment

--b
Content-Type: text/html

<b>Your code: 111111</b>
--b--
--a--
`, "\n", "\r\n")))
	if !ok || !strings.Contains(l.text, "482913") {
		t.Errorf("got %q", l.text)
	}
}

func TestSenderOf(t *testing.T) {
	for said, want := range map[string]string{
		"Boardly <team@boardly.com>":                   "team@boardly.com",
		"Boardly, Inc. <team@boardly.com>":             "team@boardly.com",
		"Boardly: Accounts <team@boardly.com>":         "team@boardly.com",
		"Boardly, Inc. <team..ops@boardly.com>":        "",
		"x@other.com, Boardly <team@boardly.com>":      "",
		"Other <x@other.com>, Bo <team@boardly.com>":   "",
		"Boardly, Inc. <team@boardly.com>, <x@y.com>":  "",
		"Boardly, team@boardly.com <team@boardly.com>": "",
	} {
		if got := senderOf(said); got != want {
			t.Errorf("%q: got %q, want %q", said, got, want)
		}
	}
}

// imapServer is a mail server with these mails, and what was asked of it.
type imapServer struct {
	sync.Mutex
	mails []letter
	asked []string
}

func (s *imapServer) serve(listener net.Listener) {
	for {
		conn, err := listener.Accept()
		if err != nil {
			return
		}
		go func() {
			defer conn.Close()
			fmt.Fprint(conn, "* OK ready\r\n")
			for lines := bufio.NewScanner(conn); lines.Scan(); {
				tag, what, ok := strings.Cut(lines.Text(), " ")
				if !ok {
					return // the TLS that is tried first
				}
				s.Lock()
				s.asked = append(s.asked, what)
				verb := strings.ToUpper(what)
				switch {
				case strings.HasPrefix(verb, "LOGIN") && !strings.Contains(what, `"secret"`):
					fmt.Fprintf(conn, "%s NO wrong\r\n", tag)
					s.Unlock()
					continue
				case strings.HasPrefix(verb, "UID SEARCH"):
					fmt.Fprint(conn, "* SEARCH")
					for n := range s.mails {
						fmt.Fprintf(conn, " %d", n+1)
					}
					fmt.Fprint(conn, "\r\n")
				case strings.HasPrefix(verb, "UID FETCH"):
					n, _ := strconv.Atoi(strings.Fields(what)[2])
					l := s.mails[n-1]
					raw := "From: Notely <hi@notely.so>\r\nTo: ida@example.com\r\nSubject: " + l.subject +
						"\r\nMIME-Version: 1.0\r\nContent-Type: text/html; charset=utf-8\r\n\r\n" + l.text + "\r\n"
					fmt.Fprintf(conn, "* 1 FETCH (UID 1 INTERNALDATE \"%s\" BODY[] {%d}\r\n%s)\r\n", l.at.UTC().Format("02-Jan-2006 15:04:05 -0700"), len(raw), raw)
				}
				fmt.Fprintf(conn, "%s OK done\r\n", tag)
				s.Unlock()
				if verb == "LOGOUT" {
					return
				}
			}
		}()
	}
}

func TestWaitMail(t *testing.T) {
	needsSites(t)
	t.Setenv("XDG_STATE_HOME", t.TempDir())
	listener, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		t.Fatal(err)
	}
	defer listener.Close()
	const code, second = "<p>Your code:</p><b>482913</b>", time.Second
	server := &imapServer{mails: []letter{{time.Now().Add(-15 * time.Minute), "", "Your code", "<b>111111</b> is your code"}, {time.Now(), "", "Your code", code}}}
	go server.serve(listener)
	account := mailbox{Kind: "imap", Address: "ida@example.com", Name: "Ida", Host: "127.0.0.1", Port: listener.Addr().(*net.TCPAddr).Port}
	password, opened := "secret", theirMail
	defer func() { theirMail = opened }()
	theirMail = func() (box, error) {
		m := mailAccount()
		return &imap{host: m.Host, port: m.Port, user: m.Address, password: password}, nil
	}
	refused := func(why string) {
		t.Helper()
		if got, err := waitMail("notely.so", second); err == nil || !strings.Contains(err.Error(), why) {
			t.Errorf("want %q, got %v, %v", why, got, err)
		}
	}
	coded := func(host string, wait time.Duration) {
		t.Helper()
		if got, err := waitMail(host, wait); err != nil || got.Code != "482913" {
			t.Errorf("want the code, got %v, %v", got, err)
		}
	}
	filled := func(address string) {
		if err := mailFilled("www.notely.so", address, time.Now()); err != nil {
			t.Fatal(err)
		}
	}
	refused("Nothing is expected")
	keep(mailFile, []byte(plain(account)))
	filled("someone@example.com")
	refused("Nothing is expected")
	filled("Ida@example.com")
	coded("app.notely.so", second) // not the one from before it was asked for
	server.Lock()
	for _, what := range server.asked {
		if strings.HasPrefix(what, "SELECT") || strings.Contains(what, "FETCH") && !strings.Contains(what, "BODY.PEEK") {
			t.Errorf("the person's mail must be left unread: %s", what)
		}
	}
	server.Unlock()
	mailUsed("notely.so")
	refused("Nothing is expected")

	set := func(mails ...letter) {
		server.Lock()
		server.mails = mails
		server.Unlock()
	}
	set(letter{time.Now().Add(second), "", "Confirm your email", "<a href='https://127.0.0.1:1/x'>Confirm</a>"})
	filled("ida@example.com")
	refused("does not lead to notely.so")
	if got := hushed("https://notely.so/verify/abcdef?token=5"); got != "https://notely.so/\u2026" {
		t.Error(got)
	}
	set()
	refused("No mail from")
	time.AfterFunc(500*time.Millisecond, func() { set(letter{time.Now(), "", "Your code", code}) })
	coded("notely.so", 2*second) // it lasts as long as it was told
	password = "wrong"
	refused("did not let the agent in")
	password = "secret"

	// Proton's Bridge may speak TLS from the start on the same port, with a certificate of its own.
	key, _ := ecdsa.GenerateKey(elliptic.P256(), rand.Reader)
	template := &x509.Certificate{SerialNumber: big.NewInt(1), NotAfter: time.Now().Add(time.Hour)}
	certificate, _ := x509.CreateCertificate(rand.Reader, template, template, &key.PublicKey, key)
	sealed, err := tls.Listen("tcp", "127.0.0.1:0", &tls.Config{Certificates: []tls.Certificate{{Certificate: [][]byte{certificate}, PrivateKey: key}}})
	if err != nil {
		t.Fatal(err)
	}
	defer sealed.Close()
	go server.serve(sealed)
	account.Port = sealed.Addr().(*net.TCPAddr).Port
	keep(mailFile, []byte(plain(account)))
	coded("notely.so", second)
}

var siteTestSeq atomic.Int64

func TestSiteConcurrent(t *testing.T) {
	dir := t.TempDir()
	script := "#!/bin/bash\nhost=\"\"\nfor a in \"$@\"; do host=\"$a\"; done\nprintf \"%s\\n\" \"${host#*.}\"\n"
	if err := os.WriteFile(filepath.Join(dir, "psl"), []byte(script), 0o755); err != nil {
		t.Fatal(err)
	}
	t.Setenv("PATH", dir+string(os.PathListSeparator)+os.Getenv("PATH"))

	run := siteTestSeq.Add(1)
	sharedHost := fmt.Sprintf("shared.race-%d.test", run)
	sharedWant := fmt.Sprintf("race-%d.test", run)
	var wg sync.WaitGroup
	for id := range 16 {
		wg.Go(func() {
			if got := site(sharedHost); got != sharedWant {
				t.Errorf("shared: got %q, want %q", got, sharedWant)
			}
			host := fmt.Sprintf("sub.race-%d-%d.test", run, id)
			want := fmt.Sprintf("race-%d-%d.test", run, id)
			if got := site(host); got != want {
				t.Errorf("%s: got %q, want %q", host, got, want)
			}
		})
	}
	wg.Wait()
}

func TestLeadsToHardening(t *testing.T) {
	needsSites(t)
	var srv *httptest.Server
	srv = httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		switch r.URL.Path {
		case "/to-local":
			http.Redirect(w, r, "http://localhost:8080/confirm/ok", http.StatusFound)
		case "/to-evil-http":
			http.Redirect(w, r, "http://evil.example/confirm/ok", http.StatusFound)
		case "/to-file":
			http.Redirect(w, r, "file://localhost/etc/passwd", http.StatusFound)
		default:
			w.WriteHeader(http.StatusOK)
		}
	}))
	defer srv.Close()

	if got := leadsTo(srv.URL+"/confirm/ok", "127.0.0.1"); got != srv.URL+"/confirm/ok" {
		t.Errorf("local http confirm link rejected: got %q", got)
	}
	if got := leadsTo("http://localhost.:8080/confirm/1", "localhost"); got != "http://localhost.:8080/confirm/1" {
		t.Errorf("local fqdn http confirm link rejected: got %q", got)
	}
	if got := leadsTo(srv.URL+"/to-local", "localhost"); got != "http://localhost:8080/confirm/ok" {
		t.Errorf("local http redirect to localhost failed: got %q", got)
	}
	for _, c := range []struct{ link, own string }{
		{"file://localhost/etc/passwd", "localhost"},
		{"file://localhost./etc/passwd", "localhost"},
		{"javascript:alert(1)", "localhost"},
		{"http://evil.example/confirm", "localhost"},
		{srv.URL + "/to-evil-http", "localhost"},
		{srv.URL + "/to-file", "localhost"},
		{srv.URL + "/confirm/ok", "boardly.com"},
		{"http://boardly.com/confirm", "boardly.com"},
	} {
		if got := leadsTo(c.link, c.own); got != "" {
			t.Errorf("leadsTo(%q, %q) = %q, want empty", c.link, c.own, got)
		}
	}
}

func TestIMAPHardening(t *testing.T) {
	if !hasCapability([]answer{{line: "* CAPABILITY IMAP4rev1 STARTTLS AUTH=PLAIN"}}, "STARTTLS") {
		t.Error("expected exact STARTTLS capability match")
	}
	if !hasCapability([]answer{{line: "* capability imap4rev1 starttls"}}, "STARTTLS") {
		t.Error("expected case-insensitive STARTTLS capability match")
	}
	for _, line := range []string{
		"* CAPABILITY IMAP4rev1 STARTTLS-DISABLED",
		"* CAPABILITY IMAP4rev1 XSTARTTLS",
		"* OK STARTTLS supported",
		"* CAPABILITY",
	} {
		if hasCapability([]answer{{line: line}}, "STARTTLS") {
			t.Errorf("unexpected STARTTLS match on %q", line)
		}
	}

	// Self-signed cert for loopback STARTTLS test.
	key, err := ecdsa.GenerateKey(elliptic.P256(), rand.Reader)
	if err != nil {
		t.Fatal(err)
	}
	template := &x509.Certificate{SerialNumber: big.NewInt(1), NotAfter: time.Now().Add(time.Hour)}
	certDER, err := x509.CreateCertificate(rand.Reader, template, template, &key.PublicKey, key)
	if err != nil {
		t.Fatal(err)
	}
	tlsCfg := &tls.Config{Certificates: []tls.Certificate{{Certificate: [][]byte{certDER}, PrivateKey: key}}}

	// 1. STARTTLS happy path: upgrades connection and authenticates only over TLS.
	t.Run("starttls_upgrade", func(t *testing.T) {
		ln, err := net.Listen("tcp", "127.0.0.1:0")
		if err != nil {
			t.Fatal(err)
		}
		defer ln.Close()
		var loginOverTLS atomic.Bool
		go func() {
			for {
				conn, err := ln.Accept()
				if err != nil {
					return
				}
				go func(c net.Conn) {
					defer c.Close()
					fmt.Fprint(c, "* OK ready\r\n")
					r := bufio.NewReader(c)
					for {
						line, err := r.ReadString('\n')
						if err != nil {
							return
						}
						tag, cmd, ok := strings.Cut(strings.TrimRight(line, "\r\n"), " ")
						if !ok {
							return // initial implicit-TLS probe
						}
						switch strings.ToUpper(cmd) {
						case "CAPABILITY":
							fmt.Fprintf(c, "* CAPABILITY IMAP4rev1 STARTTLS\r\n%s OK done\r\n", tag)
						case "STARTTLS":
							fmt.Fprintf(c, "%s OK begin TLS\r\n", tag)
							tc := tls.Server(c, tlsCfg)
							if err := tc.Handshake(); err != nil {
								return
							}
							c = tc
							r = bufio.NewReader(tc)
						default:
							if strings.HasPrefix(strings.ToUpper(cmd), "LOGIN ") {
								if _, isTLS := c.(*tls.Conn); isTLS {
									loginOverTLS.Store(true)
								}
								fmt.Fprintf(c, "%s OK logged in\r\n", tag)
							} else {
								fmt.Fprintf(c, "%s OK\r\n", tag)
								if strings.EqualFold(cmd, "LOGOUT") {
									return
								}
							}
						}
					}
				}(conn)
			}
		}()

		client := &imap{host: "127.0.0.1", port: ln.Addr().(*net.TCPAddr).Port, user: "ida@example.com", password: "secret"}
		s, err := client.enter()
		if err != nil {
			t.Fatalf("STARTTLS enter failed: %v", err)
		}
		s.leave()
		if !loginOverTLS.Load() {
			t.Error("LOGIN was not sent over upgraded TLS connection")
		}
	})

	// 2. STARTTLS buffered plaintext injection must be rejected before handshake/LOGIN.
	t.Run("starttls_plaintext_injection", func(t *testing.T) {
		ln, err := net.Listen("tcp", "127.0.0.1:0")
		if err != nil {
			t.Fatal(err)
		}
		defer ln.Close()
		var sawLogin atomic.Bool
		go func() {
			for {
				conn, err := ln.Accept()
				if err != nil {
					return
				}
				go func(c net.Conn) {
					defer c.Close()
					fmt.Fprint(c, "* OK ready\r\n")
					r := bufio.NewReader(c)
					for {
						line, err := r.ReadString('\n')
						if err != nil {
							return
						}
						tag, cmd, ok := strings.Cut(strings.TrimRight(line, "\r\n"), " ")
						if !ok {
							return
						}
						switch strings.ToUpper(cmd) {
						case "CAPABILITY":
							fmt.Fprintf(c, "* CAPABILITY IMAP4rev1 STARTTLS\r\n%s OK done\r\n", tag)
						case "STARTTLS":
							fmt.Fprintf(c, "%s OK begin TLS\r\n* OK injected\r\n", tag)
						default:
							if strings.HasPrefix(strings.ToUpper(cmd), "LOGIN ") {
								sawLogin.Store(true)
							}
							return
						}
					}
				}(conn)
			}
		}()

		client := &imap{host: "127.0.0.1", port: ln.Addr().(*net.TCPAddr).Port, user: "ida@example.com", password: "secret"}
		s, err := client.enter()
		if err == nil {
			s.Close()
			t.Fatal("expected STARTTLS injection to fail")
		}
		if !strings.Contains(err.Error(), "unexpected data before TLS handshake") {
			t.Errorf("unexpected error: %v", err)
		}
		if sawLogin.Load() {
			t.Error("LOGIN sent after rejected STARTTLS injection")
		}
	})

	// 3. Rejects NUL byte in credentials before sending LOGIN.
	t.Run("credentials_nul_rejected", func(t *testing.T) {
		ln, err := net.Listen("tcp", "127.0.0.1:0")
		if err != nil {
			t.Fatal(err)
		}
		defer ln.Close()
		var sawLogin atomic.Bool
		go func() {
			for {
				conn, err := ln.Accept()
				if err != nil {
					return
				}
				go func(c net.Conn) {
					defer c.Close()
					fmt.Fprint(c, "* OK ready\r\n")
					for lines := bufio.NewScanner(c); lines.Scan(); {
						tag, cmd, ok := strings.Cut(lines.Text(), " ")
						if !ok {
							return
						}
						if strings.HasPrefix(strings.ToUpper(cmd), "LOGIN ") {
							sawLogin.Store(true)
						}
						fmt.Fprintf(c, "%s OK\r\n", tag)
					}
				}(conn)
			}
		}()

		client := &imap{host: "127.0.0.1", port: ln.Addr().(*net.TCPAddr).Port, user: "ida@example.com", password: "sec\x00ret"}
		if s, err := client.enter(); err == nil {
			s.Close()
			t.Fatal("expected NUL password to fail")
		}
		if sawLogin.Load() {
			t.Error("LOGIN sent despite NUL byte in password")
		}
	})

	// 4. command() strict OK matching and literal size / multi-literal cap checks.
	t.Run("command_status_and_literals", func(t *testing.T) {
		runCmd := func(reply string) error {
			c1, c2 := net.Pipe()
			defer c1.Close()
			go func() {
				defer c2.Close()
				r := bufio.NewReader(c2)
				_, _ = r.ReadString('\n')
				_, _ = io.WriteString(c2, reply)
			}()
			s := &session{Conn: c1, in: bufio.NewReaderSize(c1, longestLine)}
			_, err := s.command("NOOP")
			return err
		}

		if err := runCmd("a1 OK\r\n"); err != nil {
			t.Errorf("bare a1 OK failed: %v", err)
		}
		if err := runCmd("a1 OKAY\r\n"); err == nil {
			t.Error("a1 OKAY must be rejected")
		}
		if err := runCmd("* 1 FETCH (BODY[] {99999999999999999999}\r\n"); err == nil || !strings.Contains(err.Error(), "too large") {
			t.Errorf("overflow literal: got %v", err)
		}
		if err := runCmd(fmt.Sprintf("* 1 FETCH (BODY[] {%d}\r\n", largestMail+1)); err == nil || !strings.Contains(err.Error(), "too large") {
			t.Errorf("oversized literal: got %v", err)
		}
		// Two literals on one line whose combined size exceeds largestMail must fail before allocating the second.
		multi := fmt.Sprintf("* 1 FETCH (A {16}\r\n0123456789abcdef B {%d}\r\n", largestMail-8)
		if err := runCmd(multi); err == nil || !strings.Contains(err.Error(), "more mail than can be read") {
			t.Errorf("multi-literal overflow: got %v", err)
		}
	})
}

func TestReadLetterHardening(t *testing.T) {
	// Leading whitespace on Content-Disposition: attachment must still skip the part.
	l, ok := readLetter([]byte(strings.ReplaceAll(`From: hi@notely.so
Content-Type: multipart/mixed; boundary=a

--a
Content-Type: text/plain

Your code: 482913
--a
Content-Type: text/html
Content-Disposition:   attachment; filename="fake.html"

<b>Your code: 999999</b>
--a--
`, "\n", "\r\n")))
	if !ok || !strings.Contains(l.text, "482913") || strings.Contains(l.text, "999999") {
		t.Errorf("whitespace-padded attachment leaked: ok=%v text=%q", ok, l.text)
	}

	// Missing multipart boundary must not panic or hang.
	l, ok = readLetter([]byte("From: hi@notely.so\r\nContent-Type: multipart/mixed\r\n\r\nbody\r\n"))
	if !ok || l.text != "" {
		t.Errorf("empty boundary multipart: ok=%v text=%q", ok, l.text)
	}

	// Deeply nested multipart must stop at maxMultipartDepth without stack overflow.
	var b strings.Builder
	b.WriteString("From: hi@notely.so\r\n")
	for i := range maxMultipartDepth + 10 {
		fmt.Fprintf(&b, "Content-Type: multipart/mixed; boundary=b%d\r\n\r\n--b%d\r\n", i, i)
	}
	b.WriteString("Content-Type: text/plain\r\n\r\nYour code: 777777\r\n")
	for i := maxMultipartDepth + 9; i >= 0; i-- {
		fmt.Fprintf(&b, "--b%d--\r\n", i)
	}
	l, ok = readLetter([]byte(b.String()))
	if !ok || l.text != "" {
		t.Errorf("excessively nested multipart should stop before leaf: ok=%v text=%q", ok, l.text)
	}
}
