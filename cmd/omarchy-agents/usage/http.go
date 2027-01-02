package usage

import (
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"net"
	"net/http"
	"net/url"
	"strings"
	"syscall"
	"time"
)

// HTTPError describes why an HTTP JSON request produced no usable answer.
type HTTPError struct {
	Status    int
	Transport bool
	CutShort  bool
	Body      []byte
	Headers   http.Header
}

func (e *HTTPError) Error() string {
	if e.Status != 0 {
		return fmt.Sprintf("HTTP %d", e.Status)
	}
	if e.Transport {
		return "unreachable"
	}
	if e.CutShort {
		return "reply cut short"
	}
	return "invalid answer"
}

var testRoundTripper http.RoundTripper

type readTimeoutConn struct {
	net.Conn
	timeout time.Duration
}

func (c *readTimeoutConn) Read(p []byte) (int, error) {
	if c.timeout > 0 {
		_ = c.Conn.SetReadDeadline(time.Now().Add(c.timeout))
	}
	return c.Conn.Read(p)
}

func isHTTPTransportErr(err error) bool {
	if err == nil || errors.Is(err, io.ErrUnexpectedEOF) || errors.Is(err, context.DeadlineExceeded) {
		return false
	}
	var netErr net.Error
	if errors.As(err, &netErr) {
		return true
	}
	var sysErr syscall.Errno
	return errors.As(err, &sysErr)
}

// OpenJSON performs an HTTP request with no redirects, a bounded body limit,
// a per-read socket timeout, and a total deadline of 3*timeout (matching collectors.py open_json).
func OpenJSON(method, rawURL string, headers map[string]string, body []byte, timeout time.Duration, limit int64) (any, error) {
	if timeout <= 0 {
		timeout = 10 * time.Second
	}
	if limit <= 0 {
		limit = HTTPBodyLimit
	}
	ctx, cancel := context.WithTimeout(context.Background(), 3*timeout)
	defer cancel()

	var bodyReader io.Reader
	if body != nil {
		bodyReader = bytes.NewReader(body)
	}
	req, err := http.NewRequestWithContext(ctx, method, rawURL, bodyReader)
	if err != nil {
		return nil, &HTTPError{}
	}
	for k, v := range headers {
		if strings.ContainsAny(v, "\r\n") || strings.ContainsAny(k, "\r\n") {
			return nil, &HTTPError{}
		}
		req.Header.Set(k, v)
	}

	var rt http.RoundTripper
	if testRoundTripper != nil {
		rt = testRoundTripper
	} else {
		dialer := &net.Dialer{Timeout: timeout}
		transport := &http.Transport{
			Proxy: http.ProxyFromEnvironment,
			DialContext: func(ctx context.Context, network, addr string) (net.Conn, error) {
				conn, err := dialer.DialContext(ctx, network, addr)
				if err != nil {
					return nil, err
				}
				return &readTimeoutConn{Conn: conn, timeout: timeout}, nil
			},
			TLSHandshakeTimeout:   timeout,
			ResponseHeaderTimeout: timeout,
		}
		defer transport.CloseIdleConnections()
		rt = transport
	}
	client := &http.Client{
		Transport: rt,
		CheckRedirect: func(*http.Request, []*http.Request) error {
			return http.ErrUseLastResponse
		},
	}

	resp, err := client.Do(req)
	if err != nil {
		// Distinguish header/protocol corruption from transport failures.
		var urlErr *url.Error
		if errors.As(err, &urlErr) {
			msg := urlErr.Err.Error()
			if strings.Contains(msg, "malformed HTTP") || strings.Contains(msg, "invalid header") {
				return nil, &HTTPError{CutShort: true}
			}
		}
		return nil, &HTTPError{Transport: true}
	}
	defer resp.Body.Close()

	if resp.StatusCode >= 300 {
		errBody, _ := io.ReadAll(io.LimitReader(resp.Body, limit))
		return nil, &HTTPError{
			Status:  resp.StatusCode,
			Body:    errBody,
			Headers: resp.Header,
		}
	}

	data, err := io.ReadAll(io.LimitReader(resp.Body, limit+1))
	if err != nil {
		if !errors.Is(ctx.Err(), context.DeadlineExceeded) && isHTTPTransportErr(err) {
			return nil, &HTTPError{Transport: true}
		}
		return nil, &HTTPError{CutShort: true}
	}
	if int64(len(data)) > limit {
		return nil, &HTTPError{}
	}
	if resp.ContentLength > 0 && int64(len(data)) < resp.ContentLength {
		return nil, &HTTPError{CutShort: true}
	}
	var parsed any
	if err := json.Unmarshal(data, &parsed); err != nil {
		return nil, &HTTPError{}
	}
	return parsed, nil
}

// TrustedEndpoint checks that a URL uses HTTPS (or HTTP only on loopback)
// and contains no embedded userinfo credentials.
func TrustedEndpoint(rawURL string) bool {
	u, err := url.Parse(rawURL)
	if err != nil || u.User != nil {
		return false
	}
	host := strings.ToLower(u.Hostname())
	loopback := host == "localhost" || host == "127.0.0.1" || host == "::1"
	return u.Scheme == "https" || (u.Scheme == "http" && loopback)
}

// URLHost extracts the lowercased hostname without trailing dot.
func URLHost(raw any) string {
	s := strings.TrimSpace(Str(raw))
	if s == "" {
		return ""
	}
	u, err := url.Parse(s)
	if err != nil {
		return ""
	}
	return strings.TrimRight(strings.ToLower(u.Hostname()), ".")
}

// ProviderHosts maps known provider hostnames to collector IDs.
var ProviderHosts = map[string]string{
	"api.z.ai":          "zai",
	"open.bigmodel.cn":  "zai",
	"ollama.com":        "ollama",
	"api.minimax.io":    "minimax",
	"api.minimaxi.com":  "minimax",
	"api.deepseek.com":  "deepseek",
	"api.moonshot.ai":   "kimi",
	"api.moonshot.cn":   "kimi",
	"api.kimi.com":      "kimi",
	"api.kimi.ai":       "kimi",
	"aliyuncs.com":      "qwen",
	"alibabacloud.com":  "qwen",
	"qwen.ai":           "qwen",
	"openrouter.ai":     "openrouter",
	"api.synthetic.new": "synthetic",
	"kimchi.dev":        "kimchi",
}

// SelfHosted reports whether a base URL points at user-owned hardware.
func SelfHosted(raw any) bool {
	host := URLHost(raw)
	if host == "" {
		return false
	}
	if host == "localhost" {
		return true
	}
	if ip := net.ParseIP(host); ip != nil {
		// Include RFC 6598 shared address space (100.64.0.0/10, used by Tailscale).
		if ip4 := ip.To4(); ip4 != nil && ip4[0] == 100 && ip4[1] >= 64 && ip4[1] <= 127 {
			return true
		}
		return ip.IsLoopback() || ip.IsPrivate() || ip.IsLinkLocalUnicast() || ip.IsLinkLocalMulticast()
	}
	if !strings.Contains(host, ".") {
		return true
	}
	for _, suf := range []string{".home", ".lan", ".local", ".internal", ".localdomain", ".home.arpa", ".ts.net"} {
		if strings.HasSuffix(host, suf) {
			return true
		}
	}
	return false
}

// EndpointOwner returns the collector that bills a base URL, "local", or "".
func EndpointOwner(raw any) string {
	host := URLHost(raw)
	if host == "" {
		return ""
	}
	for name, provider := range ProviderHosts {
		if host == name || strings.HasSuffix(host, "."+name) {
			return provider
		}
	}
	if SelfHosted(raw) {
		return "local"
	}
	return ""
}

// CloudModel reports whether a model carries an Ollama cloud tag.
func CloudModel(model any) bool {
	text := strings.ToLower(Str(model))
	idx := strings.LastIndex(text, ":")
	if idx < 0 {
		return false
	}
	tag := text[idx+1:]
	return tag == "cloud" || strings.HasSuffix(tag, "-cloud")
}
