package main

import (
	"bufio"
	"crypto/ecdsa"
	"crypto/elliptic"
	"crypto/rand"
	"crypto/tls"
	"crypto/x509"
	"fmt"
	"math/big"
	"net"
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
